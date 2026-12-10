vlib work
vlog *.sv
vsim -voptargs=+acc work.Elevator_Assign_tb
do wave_elevator_assign.do
run -all