// =====================================
//      Mase Hardware - Vivado Wrapper
//      Flattened for Block Design
// =====================================
`timescale 1ns/1ps

module top_wrapper #(
    // Keep all original parameters for flexibility
    parameter DATA_IN_0_PRECISION_0 = 8,
    parameter DATA_IN_0_PARALLELISM_DIM_0 = 4,
    parameter DATA_IN_0_PARALLELISM_DIM_1 = 1,
    parameter DATA_OUT_0_PRECISION_0 = 8,
    parameter DATA_OUT_0_PARALLELISM_DIM_0 = 4,
    parameter DATA_OUT_0_PARALLELISM_DIM_1 = 1
) (
    input clk,
    input rst,

    // Flattened Ports
    input  [(DATA_IN_0_PRECISION_0 * DATA_IN_0_PARALLELISM_DIM_0 * DATA_IN_0_PARALLELISM_DIM_1)-1:0] data_in_0_flat,
    input  data_in_0_valid,
    output data_in_0_ready,

    output [(DATA_OUT_0_PRECISION_0 * DATA_OUT_0_PARALLELISM_DIM_0 * DATA_OUT_0_PARALLELISM_DIM_1)-1:0] data_out_0_flat,
    output data_out_0_valid,
    input  data_out_0_ready
);

    // Derived Constants
    localparam IN_COUNT  = DATA_IN_0_PARALLELISM_DIM_0 * DATA_IN_0_PARALLELISM_DIM_1;
    localparam OUT_COUNT = DATA_OUT_0_PARALLELISM_DIM_0 * DATA_OUT_0_PARALLELISM_DIM_1;

    // Internal Arrays for the original 'top' module
    wire [DATA_IN_0_PRECISION_0-1:0]  data_in_0_array  [IN_COUNT-1:0];
    wire [DATA_OUT_0_PRECISION_0-1:0] data_out_0_array [OUT_COUNT-1:0];

    // Unpack: Flat Vector -> Array
    genvar i;
    generate
        for (i = 0; i < IN_COUNT; i = i + 1) begin : unpack_in
            assign data_in_0_array[i] = data_in_0_flat[i*DATA_IN_0_PRECISION_0 +: DATA_IN_0_PRECISION_0];
        end
    endgenerate

    // Pack: Array -> Flat Vector
    genvar j;
    generate
        for (j = 0; j < OUT_COUNT; j = j + 1) begin : pack_out
            assign data_out_0_flat[j*DATA_OUT_0_PRECISION_0 +: DATA_OUT_0_PRECISION_0] = data_out_0_array[j];
        end
    endgenerate

    // Original Module Instance
    top #(
        .DATA_IN_0_PRECISION_0(DATA_IN_0_PRECISION_0),
        .DATA_IN_0_PARALLELISM_DIM_0(DATA_IN_0_PARALLELISM_DIM_0),
        .DATA_IN_0_PARALLELISM_DIM_1(DATA_IN_0_PARALLELISM_DIM_1),
        .DATA_OUT_0_PRECISION_0(DATA_OUT_0_PRECISION_0),
        .DATA_OUT_0_PARALLELISM_DIM_0(DATA_OUT_0_PARALLELISM_DIM_0),
        .DATA_OUT_0_PARALLELISM_DIM_1(DATA_OUT_0_PARALLELISM_DIM_1)
        // Add other parameters here if you need to override them from the block level
    ) core_inst (
        .clk(clk),
        .rst(rst),
        .data_in_0(data_in_0_array),
        .data_in_0_valid(data_in_0_valid),
        .data_in_0_ready(data_in_0_ready),
        .data_out_0(data_out_0_array),
        .data_out_0_valid(data_out_0_valid),
        .data_out_0_ready(data_out_0_ready)
    );

endmodule