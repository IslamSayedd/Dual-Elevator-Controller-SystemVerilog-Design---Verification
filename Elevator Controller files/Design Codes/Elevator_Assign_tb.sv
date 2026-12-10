
`timescale 1ns/1ps

module Elevator_Assign_tb ();

    parameter floors_number = 6;
    parameter Test_Cases = 9;
    parameter Clock_PERIOD = 10;

    // Inputs
    reg clk_tb;
    reg rst_n_tb;

    reg [floors_number-1:0] up_call_tb;
    reg [floors_number-1:0] down_call_tb;

    reg [$clog2(floors_number)-1:0] e1_location_tb;
    reg [$clog2(floors_number)-1:0] e2_location_tb;

    reg e1_empty_tb;
    reg e2_empty_tb;

    reg e1_moving_up_tb;
    reg e1_moving_down_tb;

    reg e2_moving_up_tb;
    reg e2_moving_down_tb;

    // Outputs
    wire [floors_number-1:0] e1_up_assign_tb;
    wire [floors_number-1:0] e1_down_assign_tb;

    wire [floors_number-1:0] e2_up_assign_tb;
    wire [floors_number-1:0] e2_down_assign_tb;


    integer wrong_tests = 0;
    integer correct_tests = 0;


    //==================================================
    // CLOCK GENERATION
    //==================================================

    always #(Clock_PERIOD/2) clk_tb = ~clk_tb;


    //==================================================
    // DUT INSTANTIATION
    //==================================================

    Elevator_Assign DUT (

        .clk(clk_tb),
        .rst_n(rst_n_tb),

        .up_call(up_call_tb),
        .down_call(down_call_tb),

        .e1_location(e1_location_tb),
        .e2_location(e2_location_tb),

        .e1_empty(e1_empty_tb),
        .e2_empty(e2_empty_tb),

        .e1_moving_up(e1_moving_up_tb),
        .e1_moving_down(e1_moving_down_tb),

        .e2_moving_up(e2_moving_up_tb),
        .e2_moving_down(e2_moving_down_tb),

        .e1_up_assign(e1_up_assign_tb),
        .e1_down_assign(e1_down_assign_tb),

        .e2_up_assign(e2_up_assign_tb),
        .e2_down_assign(e2_down_assign_tb)

    );


    //==================================================
    // MAIN TEST SEQUENCE
    //==================================================

    initial begin

        // System Functions
        $dumpfile("Elevator_Assign_DUMP.vcd");
        $dumpvars(0, Elevator_Assign_tb);


        // Initialization
        initialize();


        // Reset
        reset();


        //==================================================
        // TEST 1: BOTH ELEVATORS ARE FREE
        // UP call at floor 2
        // Both elevators have equal distance.
        // Tie-breaking should select Elevator 1.
        //==================================================

        reset_between_tests();

        @(negedge clk_tb);

        e1_location_tb = 3'd1;
        e2_location_tb = 3'd3;

        e1_empty_tb = 1'b1;
        e2_empty_tb = 1'b1;

        up_call_tb = 6'b000100;

        check_result(
            6'b000100, 6'b000000,
            6'b000000, 6'b000000
        );


        //==================================================
        // TEST 2: BOTH ELEVATORS ARE FREE
        // Elevator 2 is closer to the UP call.
        //==================================================

        //reset_between_tests();

        @(negedge clk_tb);

        e1_location_tb = 3'd1;
        e2_location_tb = 3'd5;

        e1_empty_tb = 1'b1;
        e2_empty_tb = 1'b1;

        up_call_tb = 6'b010000;

        check_result(
            6'b000000, 6'b000000,
            6'b010000, 6'b000000
        );


        //==================================================
        // TEST 3: ELEVATOR 1 IS FREE
        // ELEVATOR 2 IS BUSY
        // The call should be assigned to Elevator 1.
        //==================================================

        //reset_between_tests();

        @(negedge clk_tb);

        e1_location_tb = 3'd1;
        e2_location_tb = 3'd4;

        e1_empty_tb = 1'b1;
        e2_empty_tb = 1'b0;

        e2_moving_up_tb = 1'b1;

        up_call_tb = 6'b001000;

        check_result(
            6'b001000, 6'b000000,
            6'b000000, 6'b000000
        );


        //==================================================
        // TEST 4: BOTH ELEVATORS ARE BUSY
        // Both are moving UP.
        // Elevator 2 is closer to the UP call.
        //==================================================

        //reset_between_tests();

        @(negedge clk_tb);

        e1_location_tb = 3'd1;
        e2_location_tb = 3'd3;

        e1_empty_tb = 1'b0;
        e2_empty_tb = 1'b0;

        e1_moving_up_tb = 1'b1;
        e2_moving_up_tb = 1'b1;

        up_call_tb = 6'b010000;

        check_result(
            6'b000000, 6'b000000,
            6'b010000, 6'b000000
        );


        //==================================================
        // TEST 5: BOTH ELEVATORS ARE BUSY
        // Neither elevator can serve the UP call.
        // The call should remain waiting.
        // Then Elevator 1 becomes free.
        // The waiting call should be assigned to it.
        //==================================================

        //reset_between_tests();
        @(negedge clk_tb);
        up_call_tb = 6'b000000;
        e1_moving_up_tb = 1'b0;
        e2_moving_up_tb = 1'b0;
        @(negedge clk_tb);

        e1_location_tb = 3'd1;
        e2_location_tb = 3'd2;

        e1_empty_tb = 1'b0;
        e2_empty_tb = 1'b0;

        e1_moving_down_tb = 1'b1;
        e2_moving_down_tb = 1'b1;

        up_call_tb = 6'b010000;

        check_result(
            6'b000000, 6'b000000,
            6'b000000, 6'b000000
        );

        // Release the button and make Elevator 1 free
        @(negedge clk_tb);

        up_call_tb = 6'b000000;

        e1_empty_tb = 1'b1;
        e1_moving_down_tb = 1'b0;

        check_result(
            6'b010000, 6'b000000,
            6'b000000, 6'b000000
        );


        //==================================================
        // TEST 6: DOWN HALL CALL
        // Both elevators are free.
        // Elevator 2 is closer to the DOWN call.
        //==================================================

        //reset_between_tests();

        @(negedge clk_tb);

        e1_location_tb = 3'd4;
        e2_location_tb = 3'd1;

        e1_empty_tb = 1'b1;
        e2_empty_tb = 1'b1;

        down_call_tb = 6'b000100;

        check_result(
            6'b000000, 6'b000000,
            6'b000000, 6'b000100
        );


        //==================================================
        // TEST 7: INVALID UP CALL AT TOP FLOOR
        // No UP button should exist at floor 5.
        //==================================================

        //reset_between_tests();

        @(negedge clk_tb);

        e1_location_tb = 3'd1;
        e2_location_tb = 3'd4;

        e1_empty_tb = 1'b1;
        e2_empty_tb = 1'b1;

        up_call_tb = 6'b100000;

        check_result(
            6'b000000, 6'b000000,
            6'b000000, 6'b000000
        );


        //==================================================
        // TEST 8: INVALID DOWN CALL AT BASEMENT
        // No DOWN button should exist at floor 0.
        //==================================================

        //reset_between_tests();

        @(negedge clk_tb);

        e1_location_tb = 3'd1;
        e2_location_tb = 3'd4;

        e1_empty_tb = 1'b1;
        e2_empty_tb = 1'b1;

        down_call_tb = 6'b000001;

        check_result(
            6'b000000, 6'b000000,
            6'b000000, 6'b000000
        );


        //==================================================
        // TEST 9: UP AND DOWN CALLS AT THE SAME TIME
        // Elevator 1 receives the UP call.
        // Elevator 2 receives the DOWN call.
        //==================================================

        //reset_between_tests();

        @(negedge clk_tb);

        e1_location_tb = 3'd1;
        e2_location_tb = 3'd5;

        e1_empty_tb = 1'b1;
        e2_empty_tb = 1'b1;

        up_call_tb   = 6'b000100;
        down_call_tb = 6'b010000;

        check_result(
            6'b000100, 6'b000000,
            6'b000000, 6'b010000
        );


        //==================================================
        // FINAL SIMULATION SUMMARY
        //==================================================

        $display("========================================");
        $display("        ELEVATOR ASSIGN SUMMARY         ");
        $display("========================================");

        $display("Correct Checks = %0d", correct_tests);
        $display("Wrong Checks   = %0d", wrong_tests);

        $display("Total Checks   = %0d",
                 correct_tests + wrong_tests);

        $display("========================================");

        if (wrong_tests == 0)
            $display("ALL CHECKS PASSED!");
        else
            $display("SOME CHECKS FAILED!");

        $stop;

    end


    //==================================================
    // TASKS
    //==================================================


    // INITIALIZATION TASK

    task initialize;
    begin

        clk_tb = 1'b0;
        rst_n_tb = 1'b1;

        up_call_tb = '0;
        down_call_tb = '0;

        e1_location_tb = 3'd1;
        e2_location_tb = 3'd1;

        e1_empty_tb = 1'b1;
        e2_empty_tb = 1'b1;

        e1_moving_up_tb = 1'b0;
        e1_moving_down_tb = 1'b0;

        e2_moving_up_tb = 1'b0;
        e2_moving_down_tb = 1'b0;

    end
    endtask


    // RESET TASK

    task reset;
    begin

        rst_n_tb = 1'b0;

        repeat(2) @(negedge clk_tb);

        rst_n_tb = 1'b1;

        @(negedge clk_tb);

        check_result(
            6'b000000, 6'b000000,
            6'b000000, 6'b000000
        );

    end
    endtask


    // RESET BETWEEN TESTS

    task reset_between_tests;
    begin

        @(negedge clk_tb);

        rst_n_tb = 1'b0;

        up_call_tb = '0;
        down_call_tb = '0;

        e1_location_tb = 3'd1;
        e2_location_tb = 3'd1;

        e1_empty_tb = 1'b1;
        e2_empty_tb = 1'b1;

        e1_moving_up_tb = 1'b0;
        e1_moving_down_tb = 1'b0;

        e2_moving_up_tb = 1'b0;
        e2_moving_down_tb = 1'b0;

        repeat(2) @(negedge clk_tb);

        rst_n_tb = 1'b1;

        @(negedge clk_tb);

    end
    endtask


    // CHECK RESULT TASK

    task check_result;

        input [floors_number-1:0] expected_e1_up;
        input [floors_number-1:0] expected_e1_down;

        input [floors_number-1:0] expected_e2_up;
        input [floors_number-1:0] expected_e2_down;

    begin

        // Wait for the next rising edge
        @(posedge clk_tb);

        // Allow registered outputs to update
        #1;

        if ((e1_up_assign_tb   === expected_e1_up)   &&
            (e1_down_assign_tb === expected_e1_down) &&
            (e2_up_assign_tb   === expected_e2_up)   &&
            (e2_down_assign_tb === expected_e2_down)) begin

            correct_tests = correct_tests + 1;

            $display("TEST PASSED");

        end

        else begin

            wrong_tests = wrong_tests + 1;

            $display("TEST FAILED");

            $display("Expected:");
            $display("E1 UP   = %b", expected_e1_up);
            $display("E1 DOWN = %b", expected_e1_down);
            $display("E2 UP   = %b", expected_e2_up);
            $display("E2 DOWN = %b", expected_e2_down);

            $display("Actual:");
            $display("E1 UP   = %b", e1_up_assign_tb);
            $display("E1 DOWN = %b", e1_down_assign_tb);
            $display("E2 UP   = %b", e2_up_assign_tb);
            $display("E2 DOWN = %b", e2_down_assign_tb);

        end

    end
    endtask


endmodule
