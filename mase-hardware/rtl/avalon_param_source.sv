`timescale 1ns / 1ps

/*
 * avalon_param_source
 *
 * Streams parameter vectors from external memory over a simple Avalon-MM read
 * master interface. One memory beat corresponds to one output vector beat.
 */
module avalon_param_source #(
    parameter ADDR_WIDTH = 32,
    parameter MEM_DATA_WIDTH = 128,
    parameter ELEMENT_WIDTH = 16,
    parameter ELEMENT_COUNT = 8,
    parameter OUT_DEPTH = 1,
    parameter BYTES_PER_BEAT = MEM_DATA_WIDTH / 8
) (
    input logic clk,
    input logic rst,

    // Control
    input logic start,
    input logic [ADDR_WIDTH-1:0] base_addr,
    output logic busy,
    output logic done,

    // Stream output
    output logic [ELEMENT_WIDTH-1:0] data_out [ELEMENT_COUNT-1:0],
    output logic data_out_valid,
    input logic data_out_ready,

    // Avalon-MM read master
    input logic master_waitrequest,
    output logic [ADDR_WIDTH-1:0] master_address,
    output logic master_read,
    input logic [MEM_DATA_WIDTH-1:0] master_readdata,
    input logic master_readdatavalid
);

  localparam COUNT_WIDTH = (OUT_DEPTH <= 1) ? 1 : $clog2(OUT_DEPTH + 1);

  initial begin
    assert (MEM_DATA_WIDTH == ELEMENT_WIDTH * ELEMENT_COUNT)
    else $fatal("MEM_DATA_WIDTH must equal ELEMENT_WIDTH * ELEMENT_COUNT");
    assert (BYTES_PER_BEAT > 0)
    else $fatal("BYTES_PER_BEAT must be > 0");
  end

  logic active;
  logic pending_read;
  logic data_valid;

  logic [COUNT_WIDTH-1:0] req_count;
  logic [COUNT_WIDTH-1:0] emit_count;

  logic [MEM_DATA_WIDTH-1:0] data_buffer;

  logic issue_read;
  logic consume_data;
  logic [ADDR_WIDTH-1:0] next_read_addr;

  assign consume_data = data_valid && data_out_ready;
  assign next_read_addr = base_addr + (req_count * BYTES_PER_BEAT);

  assign issue_read = active &&
      (req_count < OUT_DEPTH) &&
      !pending_read &&
      !data_valid &&
      !master_waitrequest;

  assign master_address = next_read_addr;
  assign master_read = issue_read;

  assign data_out_valid = data_valid;

  for (genvar i = 0; i < ELEMENT_COUNT; i++) begin : gen_unpack
    assign data_out[i] = data_buffer[ELEMENT_WIDTH*i+ELEMENT_WIDTH-1:ELEMENT_WIDTH*i];
  end

  always_ff @(posedge clk) begin
    if (rst) begin
      active <= 1'b0;
      pending_read <= 1'b0;
      data_valid <= 1'b0;
      req_count <= '0;
      emit_count <= '0;
      data_buffer <= '0;
      done <= 1'b0;
    end else begin
      done <= 1'b0;

      if (start && !active) begin
        active <= 1'b1;
        pending_read <= 1'b0;
        data_valid <= 1'b0;
        req_count <= '0;
        emit_count <= '0;
      end

      if (issue_read) begin
        pending_read <= 1'b1;
        req_count <= req_count + 1'b1;
      end

      if (master_readdatavalid) begin
        data_buffer <= master_readdata;
        data_valid <= 1'b1;
        pending_read <= 1'b0;
      end

      if (consume_data) begin
        data_valid <= 1'b0;

        if (emit_count == OUT_DEPTH - 1) begin
          emit_count <= '0;
          active <= 1'b0;
          done <= 1'b1;
        end else begin
          emit_count <= emit_count + 1'b1;
        end
      end
    end
  end

  assign busy = active;

endmodule
