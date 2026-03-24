TOPLEVEL_LANG = verilog
SIM = icarus
COMPILE_ARGS += -DCOCOTB_SIM
# Use custom VCD dumping in the wrapper testbench.
# cocotb uses WAVES=1 for FST and WAVES=0 for -none (suppress dumps),
# so keep this at a different value to avoid both behaviors.
WAVES ?= 2

VERILOG_SOURCES = ../../rtl/avalon_param_source.sv tb_avalon_param_source_wrap.sv
TOPLEVEL = tb_avalon_param_source_wrap
COCOTB_TEST_MODULES = test_avalon_param_source

include $(shell cocotb-config --makefiles)/Makefile.sim
