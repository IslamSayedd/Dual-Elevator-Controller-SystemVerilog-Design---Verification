vlib work
vlog -sv +define+SIM +cover=bcesft Elevator_interface.sv const_pck.sv cvg_pck.sv Single_Elevator_Controller.sv Elevator_Assign.sv Controller.sv Controller_top.sv
vsim -voptargs=+acc -coverage work.Controller_top
do wave_top.do
coverage save -onexit Elevator_top.ucdb
run -all
coverage report -details -cvg -directive -assert -codeAll -output Elevator_coverage_report.txt