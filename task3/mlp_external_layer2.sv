`timescale 1ns / 1ps

/*
 * Layer 2 only: 1000 -> 1000 with ReLU
 */
module mlp_external_layer2 #(
    parameter DATA_PRECISION_0 = 32,
    parameter DATA_PRECISION_1 = 16,
    parameter WEIGHT_PRECISION_0 = 32,
    parameter WEIGHT_PRECISION_1 = 16,
    parameter BIAS_PRECISION_0 = 32,
    parameter BIAS_PRECISION_1 = 16,

    parameter IN_FEATURES = 1000,
    parameter OUT_FEATURES = 1000,
    parameter BATCH = 1,

    parameter IN_PAR_0 = 4,
    parameter IN_PAR_1 = 1,
    parameter OUT_PAR_0 = 4,
    parameter OUT_PAR_1 = 1
) (
    input logic clk,
    input logic rst,

    input logic [DATA_PRECISION_0-1:0] data_in_0[IN_PAR_0*IN_PAR_1-1:0],
    input logic data_in_0_valid,
    output logic data_in_0_ready,

    input logic [WEIGHT_PRECISION_0-1:0] weight[OUT_PAR_0 * IN_PAR_0-1:0],
    input logic weight_valid,
    output logic weight_ready,

    input logic [BIAS_PRECISION_0-1:0] bias[OUT_PAR_0-1:0],
    input logic bias_valid,
    output logic bias_ready,

    output logic [DATA_PRECISION_0-1:0] data_out_0[OUT_PAR_0*OUT_PAR_1-1:0],
    output logic data_out_0_valid,
    input logic data_out_0_ready
);

  external_fixed_linear_layer #(
      .HAS_BIAS(1),
      .APPLY_RELU(1),
      .WEIGHTS_PRE_TRANSPOSED(1),

      .DATA_IN_0_PRECISION_0(DATA_PRECISION_0),
      .DATA_IN_0_PRECISION_1(DATA_PRECISION_1),
      .DATA_IN_0_TENSOR_SIZE_DIM_0(IN_FEATURES),
      .DATA_IN_0_TENSOR_SIZE_DIM_1(BATCH),
      .DATA_IN_0_PARALLELISM_DIM_0(IN_PAR_0),
      .DATA_IN_0_PARALLELISM_DIM_1(IN_PAR_1),

      .WEIGHT_PRECISION_0(WEIGHT_PRECISION_0),
      .WEIGHT_PRECISION_1(WEIGHT_PRECISION_1),
      .WEIGHT_TENSOR_SIZE_DIM_0(OUT_FEATURES),
      .WEIGHT_TENSOR_SIZE_DIM_1(IN_FEATURES),
      .WEIGHT_PARALLELISM_DIM_0(OUT_PAR_0),
      .WEIGHT_PARALLELISM_DIM_1(IN_PAR_0),

      .DATA_OUT_0_PRECISION_0(DATA_PRECISION_0),
      .DATA_OUT_0_PRECISION_1(DATA_PRECISION_1),
      .DATA_OUT_0_TENSOR_SIZE_DIM_0(OUT_FEATURES),
      .DATA_OUT_0_TENSOR_SIZE_DIM_1(BATCH),
      .DATA_OUT_0_PARALLELISM_DIM_0(OUT_PAR_0),
      .DATA_OUT_0_PARALLELISM_DIM_1(OUT_PAR_1),

      .BIAS_PRECISION_0(BIAS_PRECISION_0),
      .BIAS_PRECISION_1(BIAS_PRECISION_1),
      .BIAS_TENSOR_SIZE_DIM_0(OUT_FEATURES),
      .BIAS_TENSOR_SIZE_DIM_1(1),
      .BIAS_PARALLELISM_DIM_0(OUT_PAR_0),
      .BIAS_PARALLELISM_DIM_1(1)
  ) layer_i (
      .clk(clk),
      .rst(rst),
      .data_in_0(data_in_0),
      .data_in_0_valid(data_in_0_valid),
      .data_in_0_ready(data_in_0_ready),
      .weight(weight),
      .weight_valid(weight_valid),
      .weight_ready(weight_ready),
      .bias(bias),
      .bias_valid(bias_valid),
      .bias_ready(bias_ready),
      .data_out_0(data_out_0),
      .data_out_0_valid(data_out_0_valid),
      .data_out_0_ready(data_out_0_ready)
  );

endmodule
