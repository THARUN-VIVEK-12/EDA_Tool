create_clock -period 10 -name core [get_ports clk]
set data_inputs [all_inputs -no_clocks]
if {[llength $data_inputs]} {set_input_delay 1.0 -clock core $data_inputs}
set_output_delay 1.0 -clock core [all_outputs]
