#  -------------------------------------------------------------------------------
#  Environment setup
#  -------------------------------------------------------------------------------
set_host_options -max_cores 4
set sh_enable_page_mode false
set search_path "/home/24bec016/RTL2GDSII_template/ref/lib/stdcell_rvt"
set target_library "saed32rvt_tt0p78vn40c.db"
set link_library "* $target_library"

#  -------------------------------------------------------------------------------
#  Read the design
#  -------------------------------------------------------------------------------
read_verilog ../rtl/sync_fifo.v
set_top_module sync_fifo

#  -------------------------------------------------------------------------------
#  Apply constraints
#  -------------------------------------------------------------------------------
create_clock -period 10 [get_ports clk]
set_dont_touch_network [all_clocks]
set_fix_hold [all_clocks]
set_input_delay 2 -clock clk [all_inputs]
set_output_delay 2 -clock clk [all_outputs]
set_load 0.1 [all_outputs]

#  -------------------------------------------------------------------------------
#  Compile the design
#  -------------------------------------------------------------------------------
compile_ultra

#  -------------------------------------------------------------------------------
#  Report and save results
#  -------------------------------------------------------------------------------
report_timing > ../reports/timing.rpt
report_area > ../reports/area.rpt
report_power > ../reports/power.rpt

write -format verilog -hierarchy -output ../results/sync_fifo_netlist.v
write_sdc ../results/sync_fifo.sdc

exit
