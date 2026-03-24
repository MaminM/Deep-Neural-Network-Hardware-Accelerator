
// =====================================
//     Mase Hardware
//     Model: top
//     17/02/2026 18:50:50
// =====================================
`timescale 1ns/1ps
module top #(
    parameter fc1_DATA_IN_0_PRECISION_0 = 8,
    parameter fc1_DATA_IN_0_PRECISION_1 = 3,
    parameter fc1_DATA_IN_0_TENSOR_SIZE_DIM_0 = 4,
    parameter fc1_DATA_IN_0_PARALLELISM_DIM_0 = 4,
    parameter fc1_DATA_IN_0_TENSOR_SIZE_DIM_1 = 1,
    parameter fc1_DATA_IN_0_PARALLELISM_DIM_1 = 1,
    parameter fc1_WEIGHT_PRECISION_0 = 8,
    parameter fc1_WEIGHT_PRECISION_1 = 3,
    parameter fc1_WEIGHT_TENSOR_SIZE_DIM_0 = 4,
    parameter fc1_WEIGHT_PARALLELISM_DIM_0 = 4,
    parameter fc1_WEIGHT_TENSOR_SIZE_DIM_1 = 8,
    parameter fc1_WEIGHT_PARALLELISM_DIM_1 = 4,
    parameter fc1_BIAS_PRECISION_0 = 8,
    parameter fc1_BIAS_PRECISION_1 = 3,
    parameter fc1_BIAS_TENSOR_SIZE_DIM_0 = 8,
    parameter fc1_BIAS_PARALLELISM_DIM_0 = 4,
    parameter fc1_BIAS_TENSOR_SIZE_DIM_1 = 1,
    parameter fc1_BIAS_PARALLELISM_DIM_1 = 1,
    parameter fc1_DATA_OUT_0_PRECISION_0 = 8,
    parameter fc1_DATA_OUT_0_PRECISION_1 = 3,
    parameter fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0 = 8,
    parameter fc1_DATA_OUT_0_PARALLELISM_DIM_0 = 4,
    parameter fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1 = 1,
    parameter fc1_DATA_OUT_0_PARALLELISM_DIM_1 = 1,
    parameter relu_DATA_IN_0_PRECISION_0 = 8,
    parameter relu_DATA_IN_0_PRECISION_1 = 3,
    parameter relu_DATA_IN_0_TENSOR_SIZE_DIM_0 = 8,
    parameter relu_DATA_IN_0_PARALLELISM_DIM_0 = 4,
    parameter relu_DATA_IN_0_TENSOR_SIZE_DIM_1 = 1,
    parameter relu_DATA_IN_0_PARALLELISM_DIM_1 = 1,
    parameter relu_INPLACE = 0,
    parameter relu_DATA_OUT_0_PRECISION_0 = 8,
    parameter relu_DATA_OUT_0_PRECISION_1 = 3,
    parameter relu_DATA_OUT_0_TENSOR_SIZE_DIM_0 = 8,
    parameter relu_DATA_OUT_0_PARALLELISM_DIM_0 = 4,
    parameter relu_DATA_OUT_0_TENSOR_SIZE_DIM_1 = 1,
    parameter relu_DATA_OUT_0_PARALLELISM_DIM_1 = 1,
    parameter DATA_IN_0_PRECISION_0 = 8,
    parameter DATA_IN_0_PRECISION_1 = 3,
    parameter DATA_IN_0_TENSOR_SIZE_DIM_0 = 8,
    parameter DATA_IN_0_PARALLELISM_DIM_0 = 4,
    parameter DATA_IN_0_TENSOR_SIZE_DIM_1 = 1,
    parameter DATA_IN_0_PARALLELISM_DIM_1 = 1,
    parameter DATA_OUT_0_PRECISION_0 = 8,
    parameter DATA_OUT_0_PRECISION_1 = 3,
    parameter DATA_OUT_0_TENSOR_SIZE_DIM_0 = 8,
    parameter DATA_OUT_0_PARALLELISM_DIM_0 = 4,
    parameter DATA_OUT_0_TENSOR_SIZE_DIM_1 = 1,
    parameter DATA_OUT_0_PARALLELISM_DIM_1 = 1
) (
    input clk,
    input rst,

    // Parameter load control
    input fc1_param_start,
    input [31:0] fc1_weight_base_addr,
    input [31:0] fc1_bias_base_addr,
    output fc1_weight_done,
    output fc1_bias_done,

    // External memory read master for fc1 weight vectors
    input fc1_weight_master_waitrequest,
    output [31:0] fc1_weight_master_address,
    output fc1_weight_master_read,
    input [fc1_WEIGHT_PRECISION_0*fc1_WEIGHT_PARALLELISM_DIM_0*fc1_WEIGHT_PARALLELISM_DIM_1-1:0] fc1_weight_master_readdata,
    input fc1_weight_master_readdatavalid,

    // External memory read master for fc1 bias vectors
    input fc1_bias_master_waitrequest,
    output [31:0] fc1_bias_master_address,
    output fc1_bias_master_read,
    input [fc1_BIAS_PRECISION_0*fc1_BIAS_PARALLELISM_DIM_0*fc1_BIAS_PARALLELISM_DIM_1-1:0] fc1_bias_master_readdata,
    input fc1_bias_master_readdatavalid,

    input  [DATA_IN_0_PRECISION_0-1:0] data_in_0 [DATA_IN_0_PARALLELISM_DIM_0*DATA_IN_0_PARALLELISM_DIM_1-1:0],
    input  data_in_0_valid,
    output data_in_0_ready,
    output  [DATA_OUT_0_PRECISION_0-1:0] data_out_0 [DATA_OUT_0_PARALLELISM_DIM_0*DATA_OUT_0_PARALLELISM_DIM_1-1:0],
    output  data_out_0_valid,
    input data_out_0_ready
);

// --------------------------
//   fc1 signals
// --------------------------
logic [fc1_DATA_IN_0_PRECISION_0-1:0]  fc1_data_in_0        [fc1_DATA_IN_0_PARALLELISM_DIM_0*fc1_DATA_IN_0_PARALLELISM_DIM_1-1:0];
logic                             fc1_data_in_0_valid;
logic                             fc1_data_in_0_ready;
logic [fc1_WEIGHT_PRECISION_0-1:0]  fc1_weight        [fc1_WEIGHT_PARALLELISM_DIM_0*fc1_WEIGHT_PARALLELISM_DIM_1-1:0];
logic                             fc1_weight_valid;
logic                             fc1_weight_ready;
logic [fc1_BIAS_PRECISION_0-1:0]  fc1_bias        [fc1_BIAS_PARALLELISM_DIM_0*fc1_BIAS_PARALLELISM_DIM_1-1:0];
logic                             fc1_bias_valid;
logic                             fc1_bias_ready;
logic [fc1_DATA_OUT_0_PRECISION_0-1:0]  fc1_data_out_0        [fc1_DATA_OUT_0_PARALLELISM_DIM_0*fc1_DATA_OUT_0_PARALLELISM_DIM_1-1:0];
logic                             fc1_data_out_0_valid;
logic                             fc1_data_out_0_ready;
// --------------------------
//   relu signals
// --------------------------
logic [relu_DATA_IN_0_PRECISION_0-1:0]  relu_data_in_0        [relu_DATA_IN_0_PARALLELISM_DIM_0*relu_DATA_IN_0_PARALLELISM_DIM_1-1:0];
logic                             relu_data_in_0_valid;
logic                             relu_data_in_0_ready;
logic [relu_DATA_OUT_0_PRECISION_0-1:0]  relu_data_out_0        [relu_DATA_OUT_0_PARALLELISM_DIM_0*relu_DATA_OUT_0_PARALLELISM_DIM_1-1:0];
logic                             relu_data_out_0_valid;
logic                             relu_data_out_0_ready;

localparam FC1_WEIGHT_OUT_DEPTH = ((fc1_WEIGHT_TENSOR_SIZE_DIM_0 + fc1_WEIGHT_PARALLELISM_DIM_0 - 1) / fc1_WEIGHT_PARALLELISM_DIM_0) * ((fc1_WEIGHT_TENSOR_SIZE_DIM_1 + fc1_WEIGHT_PARALLELISM_DIM_1 - 1) / fc1_WEIGHT_PARALLELISM_DIM_1);
localparam FC1_BIAS_OUT_DEPTH = ((fc1_BIAS_TENSOR_SIZE_DIM_0 + fc1_BIAS_PARALLELISM_DIM_0 - 1) / fc1_BIAS_PARALLELISM_DIM_0) * ((fc1_BIAS_TENSOR_SIZE_DIM_1 + fc1_BIAS_PARALLELISM_DIM_1 - 1) / fc1_BIAS_PARALLELISM_DIM_1);

// --------------------------
//   Component instantiation
// --------------------------

// fc1
fixed_linear #(
    .DATA_IN_0_PRECISION_0(fc1_DATA_IN_0_PRECISION_0),
    .DATA_IN_0_PRECISION_1(fc1_DATA_IN_0_PRECISION_1),
    .DATA_IN_0_TENSOR_SIZE_DIM_0(fc1_DATA_IN_0_TENSOR_SIZE_DIM_0),
    .DATA_IN_0_PARALLELISM_DIM_0(fc1_DATA_IN_0_PARALLELISM_DIM_0),
    .DATA_IN_0_TENSOR_SIZE_DIM_1(fc1_DATA_IN_0_TENSOR_SIZE_DIM_1),
    .DATA_IN_0_PARALLELISM_DIM_1(fc1_DATA_IN_0_PARALLELISM_DIM_1),
    .WEIGHT_PRECISION_0(fc1_WEIGHT_PRECISION_0),
    .WEIGHT_PRECISION_1(fc1_WEIGHT_PRECISION_1),
    .WEIGHT_TENSOR_SIZE_DIM_0(fc1_WEIGHT_TENSOR_SIZE_DIM_0),
    .WEIGHT_PARALLELISM_DIM_0(fc1_WEIGHT_PARALLELISM_DIM_0),
    .WEIGHT_TENSOR_SIZE_DIM_1(fc1_WEIGHT_TENSOR_SIZE_DIM_1),
    .WEIGHT_PARALLELISM_DIM_1(fc1_WEIGHT_PARALLELISM_DIM_1),
    .BIAS_PRECISION_0(fc1_BIAS_PRECISION_0),
    .BIAS_PRECISION_1(fc1_BIAS_PRECISION_1),
    .BIAS_TENSOR_SIZE_DIM_0(fc1_BIAS_TENSOR_SIZE_DIM_0),
    .BIAS_PARALLELISM_DIM_0(fc1_BIAS_PARALLELISM_DIM_0),
    .BIAS_TENSOR_SIZE_DIM_1(fc1_BIAS_TENSOR_SIZE_DIM_1),
    .BIAS_PARALLELISM_DIM_1(fc1_BIAS_PARALLELISM_DIM_1),
    .DATA_OUT_0_PRECISION_0(fc1_DATA_OUT_0_PRECISION_0),
    .DATA_OUT_0_PRECISION_1(fc1_DATA_OUT_0_PRECISION_1),
    .DATA_OUT_0_TENSOR_SIZE_DIM_0(fc1_DATA_OUT_0_TENSOR_SIZE_DIM_0),
    .DATA_OUT_0_PARALLELISM_DIM_0(fc1_DATA_OUT_0_PARALLELISM_DIM_0),
    .DATA_OUT_0_TENSOR_SIZE_DIM_1(fc1_DATA_OUT_0_TENSOR_SIZE_DIM_1),
    .DATA_OUT_0_PARALLELISM_DIM_1(fc1_DATA_OUT_0_PARALLELISM_DIM_1)
) fc1_inst (
    .clk(clk),
    .rst(rst),

    .data_in_0(fc1_data_in_0),
    .data_in_0_valid(fc1_data_in_0_valid),
    .data_in_0_ready(fc1_data_in_0_ready),
        
    .weight(fc1_weight),
    .weight_valid(fc1_weight_valid),
    .weight_ready(fc1_weight_ready),
        
    .bias(fc1_bias),
    .bias_valid(fc1_bias_valid),
    .bias_ready(fc1_bias_ready),
        
    .data_out_0(fc1_data_out_0),
    .data_out_0_valid(fc1_data_out_0_valid),
    .data_out_0_ready(fc1_data_out_0_ready)
);

avalon_param_source #(
    .ADDR_WIDTH(32),
    .MEM_DATA_WIDTH(fc1_WEIGHT_PRECISION_0 * fc1_WEIGHT_PARALLELISM_DIM_0 * fc1_WEIGHT_PARALLELISM_DIM_1),
    .ELEMENT_WIDTH(fc1_WEIGHT_PRECISION_0),
    .ELEMENT_COUNT(fc1_WEIGHT_PARALLELISM_DIM_0 * fc1_WEIGHT_PARALLELISM_DIM_1),
    .OUT_DEPTH(FC1_WEIGHT_OUT_DEPTH)
) fc1_weight_source_0 (
    .clk(clk),
    .rst(rst),

    .start(fc1_param_start),
    .base_addr(fc1_weight_base_addr),
    .busy(),
    .done(fc1_weight_done),

    .data_out(fc1_weight),
    .data_out_ready(fc1_weight_ready),
    .data_out_valid(fc1_weight_valid),

    .master_waitrequest(fc1_weight_master_waitrequest),
    .master_address(fc1_weight_master_address),
    .master_read(fc1_weight_master_read),
    .master_readdata(fc1_weight_master_readdata),
    .master_readdatavalid(fc1_weight_master_readdatavalid)
);

avalon_param_source #(
    .ADDR_WIDTH(32),
    .MEM_DATA_WIDTH(fc1_BIAS_PRECISION_0 * fc1_BIAS_PARALLELISM_DIM_0 * fc1_BIAS_PARALLELISM_DIM_1),
    .ELEMENT_WIDTH(fc1_BIAS_PRECISION_0),
    .ELEMENT_COUNT(fc1_BIAS_PARALLELISM_DIM_0 * fc1_BIAS_PARALLELISM_DIM_1),
    .OUT_DEPTH(FC1_BIAS_OUT_DEPTH)
) fc1_bias_source_0 (
    .clk(clk),
    .rst(rst),

    .start(fc1_param_start),
    .base_addr(fc1_bias_base_addr),
    .busy(),
    .done(fc1_bias_done),

    .data_out(fc1_bias),
    .data_out_ready(fc1_bias_ready),
    .data_out_valid(fc1_bias_valid),

    .master_waitrequest(fc1_bias_master_waitrequest),
    .master_address(fc1_bias_master_address),
    .master_read(fc1_bias_master_read),
    .master_readdata(fc1_bias_master_readdata),
    .master_readdatavalid(fc1_bias_master_readdatavalid)
);

// relu
fixed_relu #(
    .DATA_IN_0_PRECISION_0(relu_DATA_IN_0_PRECISION_0),
    .DATA_IN_0_PRECISION_1(relu_DATA_IN_0_PRECISION_1),
    .DATA_IN_0_TENSOR_SIZE_DIM_0(relu_DATA_IN_0_TENSOR_SIZE_DIM_0),
    .DATA_IN_0_PARALLELISM_DIM_0(relu_DATA_IN_0_PARALLELISM_DIM_0),
    .DATA_IN_0_TENSOR_SIZE_DIM_1(relu_DATA_IN_0_TENSOR_SIZE_DIM_1),
    .DATA_IN_0_PARALLELISM_DIM_1(relu_DATA_IN_0_PARALLELISM_DIM_1),
    .INPLACE(relu_INPLACE),
    .DATA_OUT_0_PRECISION_0(relu_DATA_OUT_0_PRECISION_0),
    .DATA_OUT_0_PRECISION_1(relu_DATA_OUT_0_PRECISION_1),
    .DATA_OUT_0_TENSOR_SIZE_DIM_0(relu_DATA_OUT_0_TENSOR_SIZE_DIM_0),
    .DATA_OUT_0_PARALLELISM_DIM_0(relu_DATA_OUT_0_PARALLELISM_DIM_0),
    .DATA_OUT_0_TENSOR_SIZE_DIM_1(relu_DATA_OUT_0_TENSOR_SIZE_DIM_1),
    .DATA_OUT_0_PARALLELISM_DIM_1(relu_DATA_OUT_0_PARALLELISM_DIM_1)
) relu_inst (
    .clk(clk),
    .rst(rst),

    .data_in_0(relu_data_in_0),
    .data_in_0_valid(relu_data_in_0_valid),
    .data_in_0_ready(relu_data_in_0_ready),
        
    .data_out_0(relu_data_out_0),
    .data_out_0_valid(relu_data_out_0_valid),
    .data_out_0_ready(relu_data_out_0_ready)
);


// --------------------------
//   Interconnections
// --------------------------
    
assign data_in_0_ready = fc1_data_in_0_ready;
assign fc1_data_in_0_valid    = data_in_0_valid;
assign fc1_data_in_0    = data_in_0;

assign data_out_0_valid = relu_data_out_0_valid;
assign relu_data_out_0_ready    = data_out_0_ready;
assign data_out_0 = relu_data_out_0;

assign fc1_data_out_0_ready  = relu_data_in_0_ready;
assign relu_data_in_0_valid    = fc1_data_out_0_valid;
assign relu_data_in_0 = fc1_data_out_0;

endmodule
    