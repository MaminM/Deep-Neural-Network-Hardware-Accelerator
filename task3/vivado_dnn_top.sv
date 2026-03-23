module vivado_dnn_top (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        slave_read,
    input  logic        slave_write,
    input  logic [3:0]  slave_address,
    input  logic [31:0] slave_writedata,
    output logic        slave_waitrequest,
    output logic [31:0] slave_readdata,
    input  logic        master_waitrequest,
    input  logic [31:0] master_readdata,
    input  logic        master_readdatavalid,
    output logic [31:0] master_address,
    output logic        master_read,
    output logic        master_write,
    output logic [31:0] master_writedata
);

    // Pass-through wrapper for Vivado synthesis/utilization runs.
    // Keeping all DNN interfaces as top-level ports avoids trimming logic
    // due to constant tie-offs and makes utilization numbers more realistic.
    dnn u_dnn (
        .clk(clk),
        .rst_n(rst_n),
        .slave_waitrequest(slave_waitrequest),
        .slave_address(slave_address),
        .slave_read(slave_read),
        .slave_readdata(slave_readdata),
        .slave_write(slave_write),
        .slave_writedata(slave_writedata),
        .master_waitrequest(master_waitrequest),
        .master_address(master_address),
        .master_read(master_read),
        .master_readdata(master_readdata),
        .master_readdatavalid(master_readdatavalid),
        .master_write(master_write),
        .master_writedata(master_writedata)
    );

endmodule
