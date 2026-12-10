onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -color Goldenrod -itemcolor Goldenrod /Single_Elevator_Controller_tb/clk_tb
add wave -noupdate -color Red -format Literal -itemcolor Red /Single_Elevator_Controller_tb/rst_n_tb
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/assigned_up_calls_tb
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/assigned_down_calls_tb
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/requested_floors_tb
add wave -noupdate -radix unsigned /Single_Elevator_Controller_tb/Elevators_Location_tb
add wave -noupdate -format Literal -radix binary /Single_Elevator_Controller_tb/doors_status_tb
add wave -noupdate -format Literal /Single_Elevator_Controller_tb/DUT/up
add wave -noupdate -color Magenta -format Literal -itemcolor Magenta /Single_Elevator_Controller_tb/up_tb
add wave -noupdate -color Magenta -format Literal -itemcolor Magenta /Single_Elevator_Controller_tb/check_result/expected_up
add wave -noupdate -format Literal /Single_Elevator_Controller_tb/DUT/down
add wave -noupdate -color Gold -format Literal -itemcolor Gold /Single_Elevator_Controller_tb/down_tb
add wave -noupdate -color Gold -format Literal -itemcolor Gold /Single_Elevator_Controller_tb/check_result/expected_down
add wave -noupdate -color Cyan -format Literal -itemcolor Cyan /Single_Elevator_Controller_tb/stop_tb
add wave -noupdate -color Cyan -format Literal -itemcolor Cyan /Single_Elevator_Controller_tb/check_result/expected_stop
add wave -noupdate -format Literal /Single_Elevator_Controller_tb/DUT/is_empty
add wave -noupdate -color Pink -format Literal -itemcolor Pink /Single_Elevator_Controller_tb/is_empty_tb
add wave -noupdate -color Pink -format Literal -itemcolor Pink /Single_Elevator_Controller_tb/check_result/expected_is_empty
add wave -noupdate -format Literal /Single_Elevator_Controller_tb/DUT/moving_up
add wave -noupdate -color Gray65 -format Literal -itemcolor Gray65 /Single_Elevator_Controller_tb/moving_up_tb
add wave -noupdate -color Gray65 -format Literal -itemcolor Gray65 /Single_Elevator_Controller_tb/check_result/expected_moving_up
add wave -noupdate -format Literal /Single_Elevator_Controller_tb/DUT/moving_down
add wave -noupdate -color Blue -format Literal -itemcolor Blue /Single_Elevator_Controller_tb/moving_down_tb
add wave -noupdate -color Blue -format Literal -itemcolor Blue /Single_Elevator_Controller_tb/check_result/expected_moving_down
add wave -noupdate -radix unsigned /Single_Elevator_Controller_tb/wrong_tests
add wave -noupdate -radix unsigned /Single_Elevator_Controller_tb/correct_tests
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/assigned_up_calls
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/assigned_down_calls
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/requested_floors
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/Elevators_Location
add wave -noupdate -format Literal /Single_Elevator_Controller_tb/DUT/doors_status
add wave -noupdate -format Literal /Single_Elevator_Controller_tb/DUT/stop
add wave -noupdate /Single_Elevator_Controller_tb/DUT/current_state
add wave -noupdate /Single_Elevator_Controller_tb/DUT/next_state
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/pending_up
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/pending_down
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/pending_internal
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/all_internal
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/all_up
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/all_down
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/above_current
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/below_current
add wave -noupdate /Single_Elevator_Controller_tb/DUT/up_ahead
add wave -noupdate /Single_Elevator_Controller_tb/DUT/down_ahead
add wave -noupdate /Single_Elevator_Controller_tb/DUT/i
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/served_up
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/served_down
add wave -noupdate -radix binary /Single_Elevator_Controller_tb/DUT/served_internal
add wave -noupdate /Single_Elevator_Controller_tb/DUT/last_direction_flag
add wave -noupdate /Single_Elevator_Controller_tb/DUT/internal_here
add wave -noupdate /Single_Elevator_Controller_tb/DUT/up_here
add wave -noupdate /Single_Elevator_Controller_tb/DUT/down_here
add wave -noupdate /Single_Elevator_Controller_tb/DUT/service_here
add wave -noupdate /Single_Elevator_Controller_tb/DUT/any_request
add wave -noupdate /Single_Elevator_Controller_tb/DUT/next_direction_up
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {229903 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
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
WaveRestoreZoom {192992 ps} {263527 ps}
