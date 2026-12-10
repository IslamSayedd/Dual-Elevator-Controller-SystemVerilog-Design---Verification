onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -color Yellow /Elevator_Assign_tb/clk_tb
add wave -noupdate -color Coral -format Literal /Elevator_Assign_tb/rst_n_tb
add wave -noupdate -expand -group INPUTS -color Aquamarine -radix binary /Elevator_Assign_tb/up_call_tb
add wave -noupdate -expand -group INPUTS -color Aquamarine -radix binary /Elevator_Assign_tb/down_call_tb
add wave -noupdate -expand -group INPUTS -color Aquamarine /Elevator_Assign_tb/e1_location_tb
add wave -noupdate -expand -group INPUTS -color Aquamarine /Elevator_Assign_tb/e2_location_tb
add wave -noupdate -expand -group INPUTS -color Aquamarine -format Literal /Elevator_Assign_tb/e1_empty_tb
add wave -noupdate -expand -group INPUTS -color Aquamarine -format Literal /Elevator_Assign_tb/e2_empty_tb
add wave -noupdate -expand -group INPUTS -color Aquamarine -format Literal /Elevator_Assign_tb/e1_moving_up_tb
add wave -noupdate -expand -group INPUTS -color Aquamarine -format Literal /Elevator_Assign_tb/e1_moving_down_tb
add wave -noupdate -expand -group INPUTS -color Aquamarine -format Literal /Elevator_Assign_tb/e2_moving_up_tb
add wave -noupdate -expand -group INPUTS -color Aquamarine -format Literal /Elevator_Assign_tb/e2_moving_down_tb
add wave -noupdate -expand -group OUTPUTS -color {Medium Orchid} -radix binary /Elevator_Assign_tb/e1_up_assign_tb
add wave -noupdate -expand -group OUTPUTS -color {Medium Orchid} -radix binary /Elevator_Assign_tb/e1_down_assign_tb
add wave -noupdate -expand -group OUTPUTS -color {Medium Orchid} -radix binary /Elevator_Assign_tb/e2_up_assign_tb
add wave -noupdate -expand -group OUTPUTS -color {Medium Orchid} -radix binary /Elevator_Assign_tb/e2_down_assign_tb
add wave -noupdate -color Orange -radix unsigned /Elevator_Assign_tb/wrong_tests
add wave -noupdate -color Orange -radix unsigned /Elevator_Assign_tb/correct_tests
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/previous_up_call
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/previous_down_call
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/waiting_up_calls
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/waiting_down_calls
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/current_up_requests
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/current_down_requests
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/next_waiting_up_calls
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/next_waiting_down_calls
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/next_e1_up_assign
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/next_e1_down_assign
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/next_e2_up_assign
add wave -noupdate -expand -group DUT -color {Spring Green} -radix binary /Elevator_Assign_tb/DUT/next_e2_down_assign
add wave -noupdate -expand -group DUT -color {Spring Green} -format Literal /Elevator_Assign_tb/DUT/e1_is_free
add wave -noupdate -expand -group DUT -color {Spring Green} -format Literal /Elevator_Assign_tb/DUT/e2_is_free
add wave -noupdate -expand -group DUT -color {Spring Green} -format Literal /Elevator_Assign_tb/DUT/e1_received_call
add wave -noupdate -expand -group DUT -color {Spring Green} -format Literal /Elevator_Assign_tb/DUT/e2_received_call
add wave -noupdate -expand -group DUT -color {Spring Green} -format Literal /Elevator_Assign_tb/DUT/current_call_exists
add wave -noupdate -expand -group DUT -color {Spring Green} -format Literal /Elevator_Assign_tb/DUT/e1_can_serve_call
add wave -noupdate -expand -group DUT -color {Spring Green} -format Literal /Elevator_Assign_tb/DUT/e2_can_serve_call
add wave -noupdate -expand -group DUT -color {Spring Green} -format Literal /Elevator_Assign_tb/DUT/call_assigned
add wave -noupdate -expand -group DUT -color {Spring Green} -format Literal /Elevator_Assign_tb/DUT/selected_elevator
add wave -noupdate -expand -group DUT -color {Spring Green} -radix unsigned /Elevator_Assign_tb/DUT/e1_distance
add wave -noupdate -expand -group DUT -color {Spring Green} -radix unsigned /Elevator_Assign_tb/DUT/e2_distance
add wave -noupdate -expand -group DUT -color {Spring Green} -radix unsigned /Elevator_Assign_tb/DUT/elevator1_current_floor
add wave -noupdate -expand -group DUT -color {Spring Green} -radix unsigned /Elevator_Assign_tb/DUT/elevator2_current_floor
add wave -noupdate -expand -group DUT -color {Spring Green} -radix unsigned /Elevator_Assign_tb/DUT/floor_index
add wave -noupdate -expand -group DUT -color {Spring Green} -radix unsigned /Elevator_Assign_tb/DUT/direction
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {93685 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 187
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {230568 ps}
