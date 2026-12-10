onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -color Yellow /Controller_top/clk
add wave -noupdate -color {Spring Green} -format Literal /Controller_top/DUT/assign_inst/rst_n
add wave -noupdate -group INTERFACE -color Magenta -radix binary /Controller_top/tb/intf/up_call
add wave -noupdate -group INTERFACE -color Magenta -radix binary /Controller_top/tb/intf/down_call
add wave -noupdate -group INTERFACE -color Magenta -radix binary /Controller_top/tb/intf/requested_floors
add wave -noupdate -group INTERFACE -color Magenta /Controller_top/tb/intf/elevators_location
add wave -noupdate -group INTERFACE -color Magenta /Controller_top/tb/intf/doors_status
add wave -noupdate -group INTERFACE -color Magenta /Controller_top/tb/intf/up
add wave -noupdate -group INTERFACE -color Magenta /Controller_top/tb/intf/down
add wave -noupdate -group INTERFACE -color Magenta /Controller_top/tb/intf/stop
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/up_call
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/down_call
add wave -noupdate -group {ELEV ASSIGN} -color Orange /Controller_top/DUT/assign_inst/e1_location
add wave -noupdate -group {ELEV ASSIGN} -color Orange /Controller_top/DUT/assign_inst/e2_location
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e1_empty
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e2_empty
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e1_moving_up
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e1_moving_down
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e2_moving_up
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e2_moving_down
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/e1_up_assign
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/e1_down_assign
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/e2_up_assign
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/e2_down_assign
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/previous_up_call
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/previous_down_call
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/waiting_up_calls
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/waiting_down_calls
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/current_up_requests
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/current_down_requests
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/next_waiting_up_calls
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/next_waiting_down_calls
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/next_e1_up_assign
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/next_e1_down_assign
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/next_e2_up_assign
add wave -noupdate -group {ELEV ASSIGN} -color Orange -radix binary /Controller_top/DUT/assign_inst/next_e2_down_assign
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e1_is_free
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e2_is_free
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e1_received_call
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e2_received_call
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/current_call_exists
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e1_can_serve_call
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/e2_can_serve_call
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/call_assigned
add wave -noupdate -group {ELEV ASSIGN} -color Orange -format Literal /Controller_top/DUT/assign_inst/selected_elevator
add wave -noupdate -group {ELEV ASSIGN} -color Orange /Controller_top/DUT/assign_inst/e1_distance
add wave -noupdate -group {ELEV ASSIGN} -color Orange /Controller_top/DUT/assign_inst/e2_distance
add wave -noupdate -group {ELEV ASSIGN} -color Orange /Controller_top/DUT/assign_inst/elevator1_current_floor
add wave -noupdate -group {ELEV ASSIGN} -color Orange /Controller_top/DUT/assign_inst/elevator2_current_floor
add wave -noupdate -group {ELEV ASSIGN} -color Orange /Controller_top/DUT/assign_inst/direction
add wave -noupdate -group {ELEV ASSIGN} -color Orange /Controller_top/DUT/assign_inst/floor_index
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/assigned_up_calls
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/assigned_down_calls
add wave -noupdate -group ELEV_1 -color Cyan -radix binary -subitemconfig {{/Controller_top/DUT/Elevator_1/requested_floors[5]} {-color Cyan} {/Controller_top/DUT/Elevator_1/requested_floors[4]} {-color Cyan} {/Controller_top/DUT/Elevator_1/requested_floors[3]} {-color Cyan} {/Controller_top/DUT/Elevator_1/requested_floors[2]} {-color Cyan} {/Controller_top/DUT/Elevator_1/requested_floors[1]} {-color Cyan} {/Controller_top/DUT/Elevator_1/requested_floors[0]} {-color Cyan}} /Controller_top/DUT/Elevator_1/requested_floors
add wave -noupdate -group ELEV_1 -color Cyan -subitemconfig {{/Controller_top/DUT/Elevator_1/Elevators_Location[2]} {-color Cyan} {/Controller_top/DUT/Elevator_1/Elevators_Location[1]} {-color Cyan} {/Controller_top/DUT/Elevator_1/Elevators_Location[0]} {-color Cyan}} /Controller_top/DUT/Elevator_1/Elevators_Location
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/doors_status
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/is_empty
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/moving_up
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/moving_down
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/up
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/down
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/stop
add wave -noupdate -group ELEV_1 -color Cyan /Controller_top/DUT/Elevator_1/current_state
add wave -noupdate -group ELEV_1 -color Cyan /Controller_top/DUT/Elevator_1/next_state
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/pending_up
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/pending_down
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/pending_internal
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/all_internal
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/all_up
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/all_down
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/above_current
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/below_current
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/up_ahead
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/down_ahead
add wave -noupdate -group ELEV_1 -color Cyan /Controller_top/DUT/Elevator_1/i
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/served_up
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/served_down
add wave -noupdate -group ELEV_1 -color Cyan -radix binary /Controller_top/DUT/Elevator_1/served_internal
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/last_direction_flag
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/internal_here
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/up_here
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/down_here
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/service_here
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/any_request
add wave -noupdate -group ELEV_1 -color Cyan -format Literal /Controller_top/DUT/Elevator_1/next_direction_up
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/assigned_up_calls
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/assigned_down_calls
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/requested_floors
add wave -noupdate -group ELEV_2 -color {Medium Orchid} /Controller_top/DUT/Elevator_2/Elevators_Location
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/doors_status
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/is_empty
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/moving_up
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/moving_down
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/up
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/down
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/stop
add wave -noupdate -group ELEV_2 -color {Medium Orchid} /Controller_top/DUT/Elevator_2/current_state
add wave -noupdate -group ELEV_2 -color {Medium Orchid} /Controller_top/DUT/Elevator_2/next_state
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/pending_up
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/pending_down
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/pending_internal
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/all_internal
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/all_up
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/all_down
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/above_current
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/below_current
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/up_ahead
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/down_ahead
add wave -noupdate -group ELEV_2 -color {Medium Orchid} /Controller_top/DUT/Elevator_2/i
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/served_up
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/served_down
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -radix binary /Controller_top/DUT/Elevator_2/served_internal
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/last_direction_flag
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/internal_here
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/up_here
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/down_here
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/service_here
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/any_request
add wave -noupdate -group ELEV_2 -color {Medium Orchid} -format Literal /Controller_top/DUT/Elevator_2/next_direction_up
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1997234 ns} 0}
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
configure wave -timelineunits ns
update
WaveRestoreZoom {1996500 ns} {2000500 ns}
