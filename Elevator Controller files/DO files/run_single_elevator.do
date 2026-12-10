vlib work
vlog *.sv
vsim -voptargs=+acc work.Single_Elevator_Controller_tb
do wave_single_elevator.do
run -all