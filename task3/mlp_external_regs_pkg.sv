package mlp_external_regs_pkg;

  localparam int unsigned REG_CONTROL      = 0;
  localparam int unsigned REG_PROG_LAYER   = 1;
  localparam int unsigned REG_NIN          = 2;
  localparam int unsigned REG_NOUT         = 3;
  localparam int unsigned REG_RELU         = 4;
  localparam int unsigned REG_WEIGHT_BASE  = 5;
  localparam int unsigned REG_BIAS_BASE    = 6;
  localparam int unsigned REG_ACT_IN_BASE  = 7;
  localparam int unsigned REG_ACT_OUT_BASE = 8;
  localparam int unsigned REG_STATUS       = 15;

  typedef struct packed {
    logic [31:0] nin;
    logic [31:0] nout;
    logic        relu_en;
    logic [31:0] weight_base;
    logic [31:0] bias_base;
    logic [31:0] act_in_base;
    logic [31:0] act_out_base;
  } layer_desc_t;

endpackage
