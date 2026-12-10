`timescale 1ns/1ps

module  Single_Elevator_Controller_tb ();
    parameter floors_number = 6 ;
    parameter Test_Cases = 12 ;
    parameter Clock_PERIOD = 10;

  reg                                  clk_tb;
  reg                                  rst_n_tb;
  reg       [floors_number-1:0]        assigned_up_calls_tb;
  reg       [floors_number-1:0]        assigned_down_calls_tb;
  reg       [floors_number-1:0]        requested_floors_tb; 
  reg  [$clog2(floors_number)-1:0]     Elevators_Location_tb;
  reg                                  doors_status_tb;
  wire                                 up_tb;
  wire                                 down_tb;
  wire                                 stop_tb;
  wire                                 is_empty_tb;
  wire                                 moving_up_tb;
  wire                                 moving_down_tb;



reg [5:0] wrong_tests = 'b0;
reg [5:0] correct_tests = 'b0;



//clock

always #(Clock_PERIOD/2)  clk_tb = ~clk_tb ;


//instantiation
Single_Elevator_Controller DUT (
        .clk(clk_tb),
        .rst_n(rst_n_tb),
        .assigned_up_calls(assigned_up_calls_tb),
        .assigned_down_calls(assigned_down_calls_tb),
        .requested_floors(requested_floors_tb),
        .Elevators_Location(Elevators_Location_tb),
        .doors_status(doors_status_tb),
        .up(up_tb),
        .down(down_tb),
        .stop(stop_tb),
        .is_empty(is_empty_tb),
        .moving_up(moving_up_tb),
        .moving_down(moving_down_tb)
);


initial 
 begin
 
 // System Functions
 $dumpfile("elevator_DUMP.vcd") ;       
 $dumpvars; 


 // initialization task
 initialize() ;

  //reset to put seed
 reset();

    // Assume Test 1 (RESET) has already been performed.

    //==================================================
    // TEST 2: INTERNAL REQUEST ABOVE
    // Start at floor 1, request floor 4
    //==================================================

    reset_between_tests();


    @(negedge clk_tb);
    requested_floors_tb   = 6'b010000;
    Elevators_Location_tb  = 3'b001;
    doors_status_tb       = 1'b0;

    @(negedge clk_tb);
    requested_floors_tb = 6'b000000;

    // Moving UP
    check_result(1, 0, 0, 0, 1, 0);

    // Arrive at floor 4
    @(negedge clk_tb);
    Elevators_Location_tb = 3'b100;

    @(negedge clk_tb);
    // Stopped, waiting for door
    check_result(0, 0, 1, 0, 0, 0);

    // Open door
    @(negedge clk_tb);
    doors_status_tb = 1'b1;

    @(negedge clk_tb);
    check_result(0, 0, 1, 1, 0, 0);


 //==================================================
    // TEST 3: INTERNAL REQUEST BELOW
    // Start at floor 5, request floor 1
    //==================================================

    @(negedge clk_tb);

    @(negedge clk_tb);
    requested_floors_tb   = 6'b000100;
    Elevators_Location_tb = 3'b101;
    doors_status_tb       = 1'b0;

    @(negedge clk_tb);
    requested_floors_tb = 6'b000000;

    // Moving DOWN
    check_result(0, 1, 0, 0, 0, 1);

    
    @(negedge clk_tb);
    Elevators_Location_tb = 3'b100;

    @(negedge clk_tb);
    Elevators_Location_tb = 3'b010;
    check_result(0, 1, 0, 0, 0, 1);

    @(negedge clk_tb);
    check_result(0, 0, 1, 0, 0, 0);
   
    // Open door
    @(negedge clk_tb);
    doors_status_tb = 1'b1;

    @(negedge clk_tb);
    check_result(0, 0, 1, 1, 0, 0);


   //==================================================
    // TEST 4: UP HALL CALL
    // Start at floor 1, UP call at floor 3
    //==================================================

    

    @(negedge clk_tb);
    assigned_up_calls_tb  = 6'b001000;
    Elevators_Location_tb = 3'b001;
    doors_status_tb      = 1'b0;

    @(negedge clk_tb);
    assigned_up_calls_tb = 6'b010000;

    // Moving UP
    check_result(1, 0, 0, 0, 1, 0);

    // Arrive at floor 3
    @(negedge clk_tb);
    Elevators_Location_tb = 3'b010;
    assigned_up_calls_tb = 6'b000000;
    @(negedge clk_tb);
    check_result(1, 0, 0, 0, 1, 0);

    @(negedge clk_tb);
    Elevators_Location_tb = 3'b011;

    @(negedge clk_tb);
    check_result(0, 0, 1, 0, 0, 0);

    @(negedge clk_tb);
    doors_status_tb = 1'b1;
    @(negedge clk_tb);
    check_result(0, 0, 1, 0, 0, 0);

    @(negedge clk_tb);
    doors_status_tb='b0;
    @(negedge clk_tb);
    check_result(1, 0, 0, 0, 1, 0);

    Elevators_Location_tb = 3'b100;

    @(negedge clk_tb);
    check_result(0, 0, 1, 0, 0, 0);
    // Open door
    @(negedge clk_tb);
    doors_status_tb = 1'b1;

    @(negedge clk_tb);
    doors_status_tb = 1'b0;
    check_result(0, 0, 1, 1, 0, 0);


    @(negedge clk_tb);
 /*   Elevators_Location_tb = 3'b101;
    @(negedge clk_tb);
    check_result(1, 0, 1, 0, 1, 0);
    // Open door
    @(negedge clk_tb);
    doors_status_tb = 1'b1;

    @(negedge clk_tb);
    check_result(0, 0, 1, 1, 0, 0);
*/
    # Clock_PERIOD
 /*   //==================================================
    // TEST 5: DOWN HALL CALL
    // Start at floor 5, DOWN call at floor 3
    //==================================================

    reset_between_tests();

    @(negedge clk_tb);
    assigned_down_calls_tb = 6'b001000;
    Elevators_Location_tb  = 3'b101;
    doors_status_tb        = 1'b0;

    @(negedge clk_tb);
    assigned_down_calls_tb = 6'b000000;

    // Moving DOWN
    check_result(0, 0, 1, 0, 1, 0);

    // Arrive at floor 3
    @(negedge clk_tb);
    Elevators_Location_tb = 3'b011;

    @(negedge clk_tb);
    check_result(0, 0, 0, 0, 0, 1);

    // Open door
    @(negedge clk_tb);
    doors_status_tb = 1'b1;

    @(negedge clk_tb);
    check_result(1, 0, 0, 0, 0, 1);


    //==================================================
    // TEST 6: NO ASSIGNED REQUEST
    // No request should be accepted
    //==================================================

    reset_between_tests();

    @(negedge clk_tb);
    assigned_up_calls_tb   = 6'b000000;
    assigned_down_calls_tb = 6'b000000;
    requested_floors_tb    = 6'b000000;
    Elevators_Location_tb  = 3'b001;
    doors_status_tb        = 1'b0;

    @(negedge clk_tb);
    check_result(1, 0, 0, 0, 0, 1);


    //==================================================
    // TEST 7: TWO REQUESTS ABOVE
    // UP at floor 3, DOWN at floor 4
    // Start at floor 1
    //==================================================

    reset_between_tests();

    @(negedge clk_tb);
    assigned_up_calls_tb   = 6'b001000;
    assigned_down_calls_tb = 6'b010000;
    Elevators_Location_tb  = 3'b001;
    doors_status_tb        = 1'b0;

    @(negedge clk_tb);
    assigned_up_calls_tb   = 6'b000000;
    assigned_down_calls_tb = 6'b000000;

    // First direction is UP
    check_result(0, 1, 0, 1, 0, 0);

    // Arrive at floor 3: serve UP call
    @(negedge clk_tb);
    Elevators_Location_tb = 3'b011;

    @(negedge clk_tb);
    check_result(0, 0, 0, 0, 0, 1);

    // Open door at floor 3
    @(negedge clk_tb);
    doors_status_tb = 1'b1;

    @(negedge clk_tb);
    check_result(0, 0, 0, 0, 0, 1);

    // Close door; continue towards floor 4
    @(negedge clk_tb);
    doors_status_tb = 1'b0;

    @(negedge clk_tb);
    check_result(0, 1, 0, 1, 0, 0);

    // Arrive at floor 4
    @(negedge clk_tb);
    Elevators_Location_tb = 3'b100;

    // FSM first changes to IDLE because DOWN call
    // is not served while moving UP.
    @(negedge clk_tb);
    check_result(0, 0, 0, 0, 0, 1);

    // Open door while IDLE; the DOWN call is served
    @(negedge clk_tb);
    doors_status_tb = 1'b1;

    @(negedge clk_tb);
    check_result(1, 0, 0, 0, 0, 1);


    //==================================================
    // TEST 8: REQUESTS ABOVE AND BELOW
    // Start at floor 3
    // Internal requests at floors 0 and 5
    // last_direction_flag = 1 after reset
    //==================================================

    reset_between_tests();

    @(negedge clk_tb);
    requested_floors_tb   = 6'b100001;
    Elevators_Location_tb = 3'b011;
    doors_status_tb       = 1'b0;

    @(negedge clk_tb);
    requested_floors_tb = 6'b000000;

    // Tie-break selects UP
    check_result(0, 1, 0, 1, 0, 0);


    //==================================================
    // TEST 9: REQUEST AT CURRENT FLOOR
    // Start at floor 1, request floor 1
    //==================================================

    reset_between_tests();

    @(negedge clk_tb);
    requested_floors_tb   = 6'b000010;
    Elevators_Location_tb = 3'b001;
    doors_status_tb       = 1'b0;

    @(negedge clk_tb);
    requested_floors_tb = 6'b000000;

    // Stays in IDLE and waits for door opening
    check_result(0, 0, 0, 0, 0, 1);

    // Open door and serve request
    @(negedge clk_tb);
    doors_status_tb = 1'b1;

    @(negedge clk_tb);
    check_result(1, 0, 0, 0, 0, 1);


    //==================================================
    // TEST 10: NEW INTERNAL REQUEST DURING MOVEMENT
    // First request floor 5, then request floor 4
    //==================================================

    reset_between_tests();

    @(negedge clk_tb);
    requested_floors_tb   = 6'b100000;
    Elevators_Location_tb = 3'b001;
    doors_status_tb       = 1'b0;

    @(negedge clk_tb);
    requested_floors_tb = 6'b000000;

    // Moving UP towards floor 5
    check_result(0, 1, 0, 1, 0, 0);

    // Add another request: floor 4
    @(negedge clk_tb);
    requested_floors_tb = 6'b010000;

    @(negedge clk_tb);
    requested_floors_tb = 6'b000000;

    // Still moving UP
    check_result(0, 1, 0, 1, 0, 0);

    // Arrive at floor 4
    @(negedge clk_tb);
    Elevators_Location_tb = 3'b100;

    @(negedge clk_tb);
    check_result(0, 0, 0, 0, 0, 1);

    // Open door at floor 4
    @(negedge clk_tb);
    doors_status_tb = 1'b1;

    @(negedge clk_tb);
    check_result(0, 0, 0, 0, 0, 1);

    // Close door; continue to floor 5
    @(negedge clk_tb);
    doors_status_tb = 1'b0;

    @(negedge clk_tb);
    check_result(0, 1, 0, 1, 0, 0);

    // Arrive at floor 5
    @(negedge clk_tb);
    Elevators_Location_tb = 3'b101;

    @(negedge clk_tb);
    check_result(0, 0, 0, 0, 0, 1);

    // Open door at floor 5
    @(negedge clk_tb);
    doors_status_tb = 1'b1;

    @(negedge clk_tb);
    check_result(1, 0, 0, 0, 0, 1);

*/
    //==================================================
    // FINAL SIMULATION SUMMARY
    //==================================================

    $display("================================");
    $display("       SIMULATION SUMMARY       ");
    $display("================================");
    $display("Correct Checks = %0d", correct_tests);
    $display("Wrong Checks   = %0d", wrong_tests);
    $display("Total Checks   = %0d",
             correct_tests + wrong_tests);
    $display("================================");

    if (wrong_tests == 0)
        $display("ALL CHECKS PASSED!");
    else
        $display("SOME CHECKS FAILED!");

    $stop;





 end


//tasks

//initialize
task initialize ;
 begin
    clk_tb = 'b0;
    assigned_up_calls_tb = 'b0;
    assigned_down_calls_tb = 'b0;
    requested_floors_tb = 'b0;
    Elevators_Location_tb ='d1;
    doors_status_tb ='b0;
    
 
 end
endtask

//reset task

task reset ;
 begin
  rst_n_tb =  'b1;
  #(Clock_PERIOD)
  rst_n_tb  = 'b0;
  @(posedge clk_tb); 
  @(negedge clk_tb);
    check_result(0,0,1,1,0,0);
  #(Clock_PERIOD)
  rst_n_tb  = 'b1;
 end
endtask

task reset_between_tests;
begin
    @(negedge clk_tb);

    rst_n_tb               = 1'b0;
    assigned_up_calls_tb   = 6'b000000;
    assigned_down_calls_tb = 6'b000000;
    requested_floors_tb    = 6'b000000;
    Elevators_Location_tb  = 3'b001;
    doors_status_tb        = 1'b0;

    repeat(2) @(negedge clk_tb);

    rst_n_tb = 1'b1;

    @(negedge clk_tb);
end
endtask

task check_result;
    input expected_up;
    input expected_down;
    input expected_stop;
    input expected_is_empty;
    input expected_moving_up;
    input expected_moving_down;

    begin
        if ((up_tb   === expected_up)   &&
            (down_tb === expected_down) &&
            (stop_tb === expected_stop) && 
            (is_empty_tb == expected_is_empty) &&
            (moving_up_tb == expected_moving_up) &&
            (moving_down_tb == expected_moving_down)) begin

            correct_tests = correct_tests + 1;
            $display("TEST PASSED");

        end
        else begin
            wrong_tests = wrong_tests + 1;
            $display("TEST FAILED");
            $display("Expected: up=%b down=%b stop=%b is_empty=%b moving_up=%b moving_down=%b",
                     expected_up, expected_down, expected_stop, expected_is_empty , expected_moving_up , expected_moving_down);
            $display("Actual:   up=%b down=%b stop=%b is_empty=%b moving_up=%b moving_down=%b",
                     up_tb, down_tb, stop_tb , is_empty_tb , moving_up_tb , moving_down_tb);
        end
    end
endtask

endmodule
