interface Elevator_interface (input logic clk);

    parameter floors_number = 6;                    

    logic                                       rst_n;
    logic [floors_number-1:0]                   up_call;             
    logic [floors_number-1:0]                   down_call;           
    logic [1:0][floors_number-1:0]              requested_floors;    
    logic [1:0][$clog2(floors_number)-1:0]      elevators_location;  
    logic [1:0]                                 doors_status;        

    logic [1:0]       up;
    logic [1:0]       down;
    logic [1:0]       stop;

    modport DUT ( input  clk, rst_n, up_call, down_call, requested_floors, elevators_location, doors_status, output up, down, stop );

    modport TEST ( input  clk, up, down, stop, output rst_n, up_call, down_call, requested_floors, elevators_location, doors_status );

    modport MONITOR ( input  clk, rst_n, up_call, down_call, requested_floors, elevators_location, doors_status, up, down, stop );


endinterface