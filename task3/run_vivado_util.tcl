# Vivado batch script to synthesize the Task 3 DNN core and emit utilization/timing reports.
# Set TARGET_PART to your exact Xilinx device before running.

set SCRIPT_DIR [file dirname [file normalize [info script]]]
cd $SCRIPT_DIR

read_verilog -sv dnn.sv
read_verilog -sv vivado_dnn_top.sv

# DE1-SoC uses an Intel FPGA, so there is no 1:1 Vivado device mapping.
# Pick the Xilinx device you actually want area/timing for.
# Examples:
#   xc7a35tcpg236-1      (Basys 3)
#   xc7a100tcsg324-1     (Arty A7-100T)
#   xc7z020clg400-1      (ZedBoard)
#   xczu49dr-ffvf1760-2-e (ZCU216 RFSoC)
set TARGET_PART xczu49dr-ffvf1760-2-e

synth_design -top vivado_dnn_top -part $TARGET_PART

report_utilization -hierarchical -file vivado_utilization_hier.rpt
report_utilization -file vivado_utilization.rpt
report_timing_summary -file vivado_timing_summary.rpt

write_checkpoint -force vivado_dnn_synth.dcp
