###################################################################

# Created by write_sdc on Wed May 27 02:49:19 2026

###################################################################
set sdc_version 2.2

set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA
set_load -pin_load 0.1 [get_ports {rd_data[7]}]
set_load -pin_load 0.1 [get_ports {rd_data[6]}]
set_load -pin_load 0.1 [get_ports {rd_data[5]}]
set_load -pin_load 0.1 [get_ports {rd_data[4]}]
set_load -pin_load 0.1 [get_ports {rd_data[3]}]
set_load -pin_load 0.1 [get_ports {rd_data[2]}]
set_load -pin_load 0.1 [get_ports {rd_data[1]}]
set_load -pin_load 0.1 [get_ports {rd_data[0]}]
set_load -pin_load 0.1 [get_ports full]
set_load -pin_load 0.1 [get_ports empty]
create_clock [get_ports clk]  -period 10  -waveform {0 5}
set_input_delay -clock clk  2  [get_ports clk]
set_input_delay -clock clk  2  [get_ports rst_n]
set_input_delay -clock clk  2  [get_ports wr_en]
set_input_delay -clock clk  2  [get_ports rd_en]
set_input_delay -clock clk  2  [get_ports {wr_data[7]}]
set_input_delay -clock clk  2  [get_ports {wr_data[6]}]
set_input_delay -clock clk  2  [get_ports {wr_data[5]}]
set_input_delay -clock clk  2  [get_ports {wr_data[4]}]
set_input_delay -clock clk  2  [get_ports {wr_data[3]}]
set_input_delay -clock clk  2  [get_ports {wr_data[2]}]
set_input_delay -clock clk  2  [get_ports {wr_data[1]}]
set_input_delay -clock clk  2  [get_ports {wr_data[0]}]
set_output_delay -clock clk  2  [get_ports {rd_data[7]}]
set_output_delay -clock clk  2  [get_ports {rd_data[6]}]
set_output_delay -clock clk  2  [get_ports {rd_data[5]}]
set_output_delay -clock clk  2  [get_ports {rd_data[4]}]
set_output_delay -clock clk  2  [get_ports {rd_data[3]}]
set_output_delay -clock clk  2  [get_ports {rd_data[2]}]
set_output_delay -clock clk  2  [get_ports {rd_data[1]}]
set_output_delay -clock clk  2  [get_ports {rd_data[0]}]
set_output_delay -clock clk  2  [get_ports full]
set_output_delay -clock clk  2  [get_ports empty]
