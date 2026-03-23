`timescale 1ns / 1ps

/*
 * fixed_linear_sdram
 *
 * Layer-level fixed linear operator backed by off-chip SDRAM.
 * Computes (for batch=1):
 *   y[o] = activation( b[o] + sum_i( w[o,i] * x[i] >> FRAC_BITS ) )
 *
 * Data format: signed fixed-point packed in 32-bit words.
 * Memory layout:
 *   x      at input_base_addr,   contiguous int32 words
 *   W      at weight_base_addr,  row-major [out][in], contiguous int32 words
 *   b      at bias_base_addr,    contiguous int32 words
 *   y      at output_base_addr,  contiguous int32 words
 */
module fixed_linear_sdram #(
    parameter int unsigned ADDR_WIDTH = 32,
    parameter int unsigned DATA_WIDTH = 32,
    parameter int unsigned FRAC_BITS  = 16
) (
    input  logic clk,
    input  logic rst_n,

    // Control
    input  logic start,
    output logic busy,
    output logic done,

    input  logic [ADDR_WIDTH-1:0] input_base_addr,
    input  logic [ADDR_WIDTH-1:0] weight_base_addr,
    input  logic [ADDR_WIDTH-1:0] bias_base_addr,
    input  logic [ADDR_WIDTH-1:0] output_base_addr,
    input  logic [31:0]           in_features,
    input  logic [31:0]           out_features,
    input  logic                  relu_en,

    // Avalon-MM master (word-addressed by byte address, 32-bit data)
    input  logic                  master_waitrequest,
    output logic [ADDR_WIDTH-1:0] master_address,
    output logic                  master_read,
    input  logic [DATA_WIDTH-1:0] master_readdata,
    input  logic                  master_readdatavalid,
    output logic                  master_write,
    output logic [DATA_WIDTH-1:0] master_writedata
);

  typedef enum logic [3:0] {
    S_IDLE,
    S_REQ_BIAS,
    S_WAIT_BIAS,
    S_REQ_WEIGHT,
    S_WAIT_WEIGHT,
    S_REQ_INPUT,
    S_WAIT_INPUT,
    S_ACCUM,
    S_APPLY_ACT,
    S_REQ_WRITE,
    S_WAIT_WRITE,
    S_DONE
  } state_t;

  state_t state, next_state;

  logic [31:0] out_idx;
  logic [31:0] in_idx;

  logic signed [DATA_WIDTH-1:0] bias_val;
  logic signed [DATA_WIDTH-1:0] weight_val;
  logic signed [DATA_WIDTH-1:0] input_val;
  logic signed [63:0]           sum;
  logic signed [DATA_WIDTH-1:0] out_val;

  logic signed [63:0]           mul_q;
  logic [63:0]                  flat_weight_idx;

  logic [ADDR_WIDTH-1:0] bias_addr;
  logic [ADDR_WIDTH-1:0] weight_addr;
  logic [ADDR_WIDTH-1:0] input_addr;
  logic [ADDR_WIDTH-1:0] output_addr;

  assign flat_weight_idx = (out_idx * in_features) + in_idx;

  assign bias_addr = bias_base_addr + (out_idx << 2);
  assign weight_addr = weight_base_addr + (flat_weight_idx[ADDR_WIDTH-1:0] << 2);
  assign input_addr = input_base_addr + (in_idx << 2);
  assign output_addr = output_base_addr + (out_idx << 2);

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state <= S_IDLE;
      out_idx <= 32'd0;
      in_idx <= 32'd0;
      bias_val <= '0;
      weight_val <= '0;
      input_val <= '0;
      sum <= '0;
      out_val <= '0;
      mul_q <= '0;
    end else begin
      state <= next_state;

      case (state)
        S_IDLE: begin
          if (start) begin
            out_idx <= 32'd0;
            in_idx <= 32'd0;
            sum <= '0;
          end
        end

        S_WAIT_BIAS: begin
          if (master_readdatavalid) begin
            bias_val <= $signed(master_readdata);
            sum <= $signed(master_readdata);
            in_idx <= 32'd0;
          end
        end

        S_WAIT_WEIGHT: begin
          if (master_readdatavalid) begin
            weight_val <= $signed(master_readdata);
          end
        end

        S_WAIT_INPUT: begin
          if (master_readdatavalid) begin
            input_val <= $signed(master_readdata);
          end
        end

        S_ACCUM: begin
          mul_q <= $signed(weight_val) * $signed(input_val);
          sum <= sum + (($signed(weight_val) * $signed(input_val)) >>> FRAC_BITS);
          in_idx <= in_idx + 32'd1;
        end

        S_APPLY_ACT: begin
          if (relu_en) begin
            out_val <= (sum < 0) ? '0 : $signed(sum[DATA_WIDTH-1:0]);
          end else begin
            out_val <= $signed(sum[DATA_WIDTH-1:0]);
          end
        end

        S_WAIT_WRITE: begin
          if (!master_waitrequest) begin
            if (out_idx + 32'd1 < out_features) begin
              out_idx <= out_idx + 32'd1;
              in_idx <= 32'd0;
              sum <= '0;
            end
          end
        end

        default: begin
        end
      endcase
    end
  end

  always_comb begin
    next_state = state;

    unique case (state)
      S_IDLE: begin
        if (start && (out_features != 0) && (in_features != 0)) next_state = S_REQ_BIAS;
      end

      S_REQ_BIAS: begin
        if (!master_waitrequest) next_state = S_WAIT_BIAS;
      end

      S_WAIT_BIAS: begin
        if (master_readdatavalid) next_state = S_REQ_WEIGHT;
      end

      S_REQ_WEIGHT: begin
        if (in_idx < in_features) begin
          if (!master_waitrequest) next_state = S_WAIT_WEIGHT;
        end else begin
          next_state = S_APPLY_ACT;
        end
      end

      S_WAIT_WEIGHT: begin
        if (master_readdatavalid) next_state = S_REQ_INPUT;
      end

      S_REQ_INPUT: begin
        if (!master_waitrequest) next_state = S_WAIT_INPUT;
      end

      S_WAIT_INPUT: begin
        if (master_readdatavalid) next_state = S_ACCUM;
      end

      S_ACCUM: begin
        next_state = S_REQ_WEIGHT;
      end

      S_APPLY_ACT: begin
        next_state = S_REQ_WRITE;
      end

      S_REQ_WRITE: begin
        if (!master_waitrequest) next_state = S_WAIT_WRITE;
      end

      S_WAIT_WRITE: begin
        if (!master_waitrequest) begin
          if (out_idx + 32'd1 < out_features) next_state = S_REQ_BIAS;
          else next_state = S_DONE;
        end
      end

      S_DONE: begin
        if (!start) next_state = S_IDLE;
      end

      default: next_state = S_IDLE;
    endcase
  end

  always_comb begin
    master_address = '0;
    master_read = 1'b0;
    master_write = 1'b0;
    master_writedata = '0;

    unique case (state)
      S_REQ_BIAS: begin
        master_address = bias_addr;
        master_read = 1'b1;
      end

      S_REQ_WEIGHT: begin
        if (in_idx < in_features) begin
          master_address = weight_addr;
          master_read = 1'b1;
        end
      end

      S_REQ_INPUT: begin
        master_address = input_addr;
        master_read = 1'b1;
      end

      S_REQ_WRITE, S_WAIT_WRITE: begin
        master_address = output_addr;
        master_write = 1'b1;
        master_writedata = out_val;
      end

      default: begin
      end
    endcase
  end

  assign busy = (state != S_IDLE) && (state != S_DONE);
  assign done = (state == S_DONE);

endmodule
