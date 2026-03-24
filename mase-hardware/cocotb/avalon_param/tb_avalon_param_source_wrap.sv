`timescale 1ns / 1ps

module tb_avalon_param_source_wrap;
  localparam ADDR_WIDTH = 32;
  localparam MEM_DATA_WIDTH = 16;
  localparam ELEMENT_WIDTH = 8;
  localparam ELEMENT_COUNT = 2;
  localparam OUT_DEPTH = 4;

  logic clk;
  logic rst;

  logic start;
  logic [ADDR_WIDTH-1:0] base_addr;
  logic busy;
  logic done;

  logic [ELEMENT_WIDTH-1:0] data_out [ELEMENT_COUNT-1:0];
  logic data_out_valid;
  logic data_out_ready;

  logic master_waitrequest;
  logic [ADDR_WIDTH-1:0] master_address;
  logic master_read;
  logic [MEM_DATA_WIDTH-1:0] master_readdata;
  logic master_readdatavalid;

  logic [MEM_DATA_WIDTH-1:0] data_out_packed;

`ifdef COCOTB_SIM
  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, tb_avalon_param_source_wrap);
  end
`endif

  avalon_param_source #(
      .ADDR_WIDTH(ADDR_WIDTH),
      .MEM_DATA_WIDTH(MEM_DATA_WIDTH),
      .ELEMENT_WIDTH(ELEMENT_WIDTH),
      .ELEMENT_COUNT(ELEMENT_COUNT),
      .OUT_DEPTH(OUT_DEPTH)
  ) dut (
      .clk(clk),
      .rst(rst),
      .start(start),
      .base_addr(base_addr),
      .busy(busy),
      .done(done),
      .data_out(data_out),
      .data_out_valid(data_out_valid),
      .data_out_ready(data_out_ready),
      .master_waitrequest(master_waitrequest),
      .master_address(master_address),
      .master_read(master_read),
      .master_readdata(master_readdata),
      .master_readdatavalid(master_readdatavalid)
  );

  for (genvar i = 0; i < ELEMENT_COUNT; i++) begin : gen_pack
    assign data_out_packed[ELEMENT_WIDTH*i+ELEMENT_WIDTH-1:ELEMENT_WIDTH*i] = data_out[i];
  end

endmodule
