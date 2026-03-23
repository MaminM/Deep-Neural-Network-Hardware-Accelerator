`timescale 1ns / 1ps

/*
 * mlp_external_fixed_top
 *
 * Kept intentionally analogous to src/mase_components/vision_models/vit/rtl/fixed_mlp.sv:
 *   linear_1 -> relu -> linear_2 -> relu -> linear_3
 *
 * Main difference: weight/bias tensors are expected as streaming inputs from
 * external-memory readers (DDR/AXI side), instead of local BRAM-backed params.
 */
module mlp_external_fixed_top #(
    parameter DATA_PRECISION_0 = 32,
    parameter DATA_PRECISION_1 = 16,
    parameter WEIGHT_PRECISION_0 = 32,
    parameter WEIGHT_PRECISION_1 = 16,
    parameter BIAS_PRECISION_0 = 32,
    parameter BIAS_PRECISION_1 = 16,

    parameter IN_FEATURES = 784,
    parameter H1_FEATURES = 1000,
    parameter H2_FEATURES = 1000,
    parameter OUT_FEATURES = 10,

    parameter BATCH = 1,

    parameter IN_PAR_0 = 4,
    parameter IN_PAR_1 = 1,
    parameter H1_PAR_0 = 4,
    parameter H1_PAR_1 = 1,
    parameter H2_PAR_0 = 4,
    parameter H2_PAR_1 = 1,
    parameter OUT_PAR_0 = 2,
    parameter OUT_PAR_1 = 1
) (
    input logic clk,
    input logic rst,

    input logic [DATA_PRECISION_0-1:0] data_in_0[IN_PAR_0*IN_PAR_1-1:0],
    input logic data_in_0_valid,
    output logic data_in_0_ready,

    // Layer 1 streamed parameters
    input logic [WEIGHT_PRECISION_0-1:0] weight_l1[H1_PAR_0 * IN_PAR_0-1:0],
    input logic weight_l1_valid,
    output logic weight_l1_ready,
    input logic [BIAS_PRECISION_0-1:0] bias_l1[H1_PAR_0-1:0],
    input logic bias_l1_valid,
    output logic bias_l1_ready,

    // Layer 2 streamed parameters
    input logic [WEIGHT_PRECISION_0-1:0] weight_l2[H2_PAR_0 * H1_PAR_0-1:0],
    input logic weight_l2_valid,
    output logic weight_l2_ready,
    input logic [BIAS_PRECISION_0-1:0] bias_l2[H2_PAR_0-1:0],
    input logic bias_l2_valid,
    output logic bias_l2_ready,

    // Layer 3 streamed parameters
    input logic [WEIGHT_PRECISION_0-1:0] weight_l3[OUT_PAR_0 * H2_PAR_0-1:0],
    input logic weight_l3_valid,
    output logic weight_l3_ready,
    input logic [BIAS_PRECISION_0-1:0] bias_l3[OUT_PAR_0-1:0],
    input logic bias_l3_valid,
    output logic bias_l3_ready,

    output logic [DATA_PRECISION_0-1:0] data_out_0[OUT_PAR_0*OUT_PAR_1-1:0],
    output logic data_out_0_valid,
    input logic data_out_0_ready
);

  logic [DATA_PRECISION_0-1:0] h1_data[H1_PAR_0*H1_PAR_1-1:0];
  logic h1_valid, h1_ready;

  logic [DATA_PRECISION_0-1:0] h2_data[H2_PAR_0*H2_PAR_1-1:0];
  logic h2_valid, h2_ready;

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
      .WEIGHT_TENSOR_SIZE_DIM_0(H1_FEATURES),
      .WEIGHT_TENSOR_SIZE_DIM_1(IN_FEATURES),
      .WEIGHT_PARALLELISM_DIM_0(H1_PAR_0),
      .WEIGHT_PARALLELISM_DIM_1(IN_PAR_0),

      .DATA_OUT_0_PRECISION_0(DATA_PRECISION_0),
      .DATA_OUT_0_PRECISION_1(DATA_PRECISION_1),
      .DATA_OUT_0_TENSOR_SIZE_DIM_0(H1_FEATURES),
      .DATA_OUT_0_TENSOR_SIZE_DIM_1(BATCH),
      .DATA_OUT_0_PARALLELISM_DIM_0(H1_PAR_0),
      .DATA_OUT_0_PARALLELISM_DIM_1(H1_PAR_1),

      .BIAS_PRECISION_0(BIAS_PRECISION_0),
      .BIAS_PRECISION_1(BIAS_PRECISION_1),
      .BIAS_TENSOR_SIZE_DIM_0(H1_FEATURES),
      .BIAS_TENSOR_SIZE_DIM_1(1),
      .BIAS_PARALLELISM_DIM_0(H1_PAR_0),
      .BIAS_PARALLELISM_DIM_1(1)
  ) layer1_i (
      .clk(clk),
      .rst(rst),
      .data_in_0(data_in_0),
      .data_in_0_valid(data_in_0_valid),
      .data_in_0_ready(data_in_0_ready),
      .weight(weight_l1),
      .weight_valid(weight_l1_valid),
      .weight_ready(weight_l1_ready),
      .bias(bias_l1),
      .bias_valid(bias_l1_valid),
      .bias_ready(bias_l1_ready),
      .data_out_0(h1_data),
      .data_out_0_valid(h1_valid),
      .data_out_0_ready(h1_ready)
  );

  external_fixed_linear_layer #(
      .HAS_BIAS(1),
      .APPLY_RELU(1),
      .WEIGHTS_PRE_TRANSPOSED(1),

      .DATA_IN_0_PRECISION_0(DATA_PRECISION_0),
      .DATA_IN_0_PRECISION_1(DATA_PRECISION_1),
      .DATA_IN_0_TENSOR_SIZE_DIM_0(H1_FEATURES),
      .DATA_IN_0_TENSOR_SIZE_DIM_1(BATCH),
      .DATA_IN_0_PARALLELISM_DIM_0(H1_PAR_0),
      .DATA_IN_0_PARALLELISM_DIM_1(H1_PAR_1),

      .WEIGHT_PRECISION_0(WEIGHT_PRECISION_0),
      .WEIGHT_PRECISION_1(WEIGHT_PRECISION_1),
      .WEIGHT_TENSOR_SIZE_DIM_0(H2_FEATURES),
      .WEIGHT_TENSOR_SIZE_DIM_1(H1_FEATURES),
      .WEIGHT_PARALLELISM_DIM_0(H2_PAR_0),
      .WEIGHT_PARALLELISM_DIM_1(H1_PAR_0),

      .DATA_OUT_0_PRECISION_0(DATA_PRECISION_0),
      .DATA_OUT_0_PRECISION_1(DATA_PRECISION_1),
      .DATA_OUT_0_TENSOR_SIZE_DIM_0(H2_FEATURES),
      .DATA_OUT_0_TENSOR_SIZE_DIM_1(BATCH),
      .DATA_OUT_0_PARALLELISM_DIM_0(H2_PAR_0),
      .DATA_OUT_0_PARALLELISM_DIM_1(H2_PAR_1),

      .BIAS_PRECISION_0(BIAS_PRECISION_0),
      .BIAS_PRECISION_1(BIAS_PRECISION_1),
      .BIAS_TENSOR_SIZE_DIM_0(H2_FEATURES),
      .BIAS_TENSOR_SIZE_DIM_1(1),
      .BIAS_PARALLELISM_DIM_0(H2_PAR_0),
      .BIAS_PARALLELISM_DIM_1(1)
  ) layer2_i (
      .clk(clk),
      .rst(rst),
      .data_in_0(h1_data),
      .data_in_0_valid(h1_valid),
      .data_in_0_ready(h1_ready),
      .weight(weight_l2),
      .weight_valid(weight_l2_valid),
      .weight_ready(weight_l2_ready),
      .bias(bias_l2),
      .bias_valid(bias_l2_valid),
      .bias_ready(bias_l2_ready),
      .data_out_0(h2_data),
      .data_out_0_valid(h2_valid),
      .data_out_0_ready(h2_ready)
  );

  external_fixed_linear_layer #(
      .HAS_BIAS(1),
      .APPLY_RELU(0),
      .WEIGHTS_PRE_TRANSPOSED(1),

      .DATA_IN_0_PRECISION_0(DATA_PRECISION_0),
      .DATA_IN_0_PRECISION_1(DATA_PRECISION_1),
      .DATA_IN_0_TENSOR_SIZE_DIM_0(H2_FEATURES),
      .DATA_IN_0_TENSOR_SIZE_DIM_1(BATCH),
      .DATA_IN_0_PARALLELISM_DIM_0(H2_PAR_0),
      .DATA_IN_0_PARALLELISM_DIM_1(H2_PAR_1),

      .WEIGHT_PRECISION_0(WEIGHT_PRECISION_0),
      .WEIGHT_PRECISION_1(WEIGHT_PRECISION_1),
      .WEIGHT_TENSOR_SIZE_DIM_0(OUT_FEATURES),
      .WEIGHT_TENSOR_SIZE_DIM_1(H2_FEATURES),
      .WEIGHT_PARALLELISM_DIM_0(OUT_PAR_0),
      .WEIGHT_PARALLELISM_DIM_1(H2_PAR_0),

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
  ) layer3_i (
      .clk(clk),
      .rst(rst),
      .data_in_0(h2_data),
      .data_in_0_valid(h2_valid),
      .data_in_0_ready(h2_ready),
      .weight(weight_l3),
      .weight_valid(weight_l3_valid),
      .weight_ready(weight_l3_ready),
      .bias(bias_l3),
      .bias_valid(bias_l3_valid),
      .bias_ready(bias_l3_ready),
      .data_out_0(data_out_0),
      .data_out_0_valid(data_out_0_valid),
      .data_out_0_ready(data_out_0_ready)
  );

endmodule
