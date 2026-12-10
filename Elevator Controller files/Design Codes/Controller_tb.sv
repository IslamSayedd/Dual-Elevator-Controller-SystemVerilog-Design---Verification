
`timescale 1ns/1ps

module Controller_tb;

    parameter floors_number = 6;
    parameter Clock_PERIOD = 10;

    //==================================================
    // INPUTS
    //==================================================

    reg clk_tb;
    reg rst_n_tb;

    reg [floors_number-1:0] up_call_tb;
    reg [floors_number-1:0] down_call_tb;

    reg [1:0][floors_number-1:0] requested_floors_tb;

    reg [1:0][$clog2(floors_number)-1:0] elevators_location_tb;

    reg [1:0] doors_status_tb;


    //==================================================
    // OUTPUTS
    //==================================================

    wire [1:0] up_tb;
    wire [1:0] down_tb;
    wire [1:0] stop_tb;


    //==================================================
    // COUNTERS AND VARIABLES
    //==================================================

    integer correct_tests = 0;
    integer wrong_tests = 0;

    integer correct_cycles = 0;
    integer wrong_cycles = 0;

    integer test_pass;

    // Assignment pulse flags

    integer e1_up2_seen;
    integer e2_down3_seen;

    integer e2_down4_seen;
    integer e2_up3_seen;

    integer e1_up0_seen;
    integer e2_up0_seen;

    integer e1_up3_seen;
    integer e2_up3_test10_seen;


    //==================================================
    // CLOCK GENERATION
    //==================================================

    always #(Clock_PERIOD/2) clk_tb = ~clk_tb;


    //==================================================
    // DUT INSTANTIATION
    //==================================================

    Controller #(
        .floors_number(floors_number)
    ) DUT (
        .clk(clk_tb),
        .rst_n(rst_n_tb),

        .up_call(up_call_tb),
        .down_call(down_call_tb),

        .requested_floors(requested_floors_tb),

        .elevators_location(elevators_location_tb),

        .doors_status(doors_status_tb),

        .up(up_tb),
        .down(down_tb),
        .stop(stop_tb)
    );


    //==================================================
    // CYCLE-BY-CYCLE DIRECTION MONITOR
    //==================================================

    always @(posedge clk_tb) begin

        if (rst_n_tb === 1'b1) begin

            // Elevator 1

            if ((up_tb[0] === 1'b0 || up_tb[0] === 1'b1) &&
                (down_tb[0] === 1'b0 || down_tb[0] === 1'b1)) begin

                if ((up_tb[0] === 1'b1) &&
                    (down_tb[0] === 1'b1)) begin

                    wrong_cycles = wrong_cycles + 1;

                    $display("FAIL: E1 UP and DOWN are HIGH at %0t", $time);

                end
                else begin
                    correct_cycles = correct_cycles + 1;
                end

            end
            else begin

                wrong_cycles = wrong_cycles + 1;

                $display("FAIL: E1 has unknown direction at %0t", $time);

            end


            // Elevator 2

            if ((up_tb[1] === 1'b0 || up_tb[1] === 1'b1) &&
                (down_tb[1] === 1'b0 || down_tb[1] === 1'b1)) begin

                if ((up_tb[1] === 1'b1) &&
                    (down_tb[1] === 1'b1)) begin

                    wrong_cycles = wrong_cycles + 1;

                    $display("FAIL: E2 UP and DOWN are HIGH at %0t", $time);

                end
                else begin
                    correct_cycles = correct_cycles + 1;
                end

            end
            else begin

                wrong_cycles = wrong_cycles + 1;

                $display("FAIL: E2 has unknown direction at %0t", $time);

            end

        end

    end


    //==================================================
    // ASSIGNMENT PULSE MONITOR
    //==================================================

    always @(posedge clk_tb) begin

        #1;

        if (rst_n_tb === 1'b1) begin

            // TEST 4: E1 UP call at floor 2
            if (DUT.e1_up_assign[2] === 1'b1)
                e1_up2_seen = 1;

            // TEST 5: E2 DOWN call at floor 3
            if (DUT.e2_down_assign[3] === 1'b1)
                e2_down3_seen = 1;

            // TEST 7: E2 DOWN call at floor 4
            if (DUT.e2_down_assign[4] === 1'b1)
                e2_down4_seen = 1;

            // TEST 8: E2 UP call at floor 3
            if (DUT.e2_up_assign[3] === 1'b1)
                e2_up3_seen = 1;

            // TEST 9: Waiting UP call at floor 0
            if (DUT.e1_up_assign[0] === 1'b1)
                e1_up0_seen = 1;

            if (DUT.e2_up_assign[0] === 1'b1)
                e2_up0_seen = 1;

            // TEST 10: UP call at floor 3
            if (DUT.e1_up_assign[3] === 1'b1)
                e1_up3_seen = 1;

            if (DUT.e2_up_assign[3] === 1'b1)
                e2_up3_test10_seen = 1;

        end

    end


    //==================================================
    // MAIN TEST SEQUENCE
    //==================================================

    initial begin

        $dumpfile("Controller_DUMP.vcd");
        $dumpvars(0, Controller_tb);


        //==================================================
        // INITIALIZATION
        //==================================================

        clk_tb = 0;
        rst_n_tb = 0;

        up_call_tb = 0;
        down_call_tb = 0;
        requested_floors_tb = 0;

        elevators_location_tb[0] = 1;
        elevators_location_tb[1] = 1;

        doors_status_tb = 0;

        correct_tests = 0;
        wrong_tests = 0;

        correct_cycles = 0;
        wrong_cycles = 0;

        test_pass = 1;

        e1_up2_seen = 0;
        e2_down3_seen = 0;

        e2_down4_seen = 0;
        e2_up3_seen = 0;

        e1_up0_seen = 0;
        e2_up0_seen = 0;

        e1_up3_seen = 0;
        e2_up3_test10_seen = 0;


        // Initial reset
        #20;
        rst_n_tb = 1;
        #20;


        //==================================================
        // TEST 1: RESET
        //==================================================

        $display("\n========== TEST 1: RESET ==========");

        test_pass = 1;

        rst_n_tb = 0;

        up_call_tb = 0;
        down_call_tb = 0;
        requested_floors_tb = 0;
        doors_status_tb = 0;

        elevators_location_tb[0] = 1;
        elevators_location_tb[1] = 1;

        #20;

        if ((up_tb == 2'b00) &&
            (down_tb == 2'b00) &&
            (stop_tb == 2'b11)) begin

            $display("PASS: Both elevators are stopped after reset");

        end
        else begin

            $display("FAIL: Incorrect outputs after reset");
            test_pass = 0;

        end

        rst_n_tb = 1;
        #20;

        if (test_pass == 1)
            correct_tests = correct_tests + 1;
        else
            wrong_tests = wrong_tests + 1;


        //==================================================
        // TEST 2: E1 INTERNAL REQUEST FLOOR 1 TO FLOOR 4
        //==================================================

        $display("\n========== TEST 2: E1 INTERNAL REQUEST ==========");

        test_pass = 1;

        rst_n_tb = 0;
        up_call_tb = 0;
        down_call_tb = 0;
        requested_floors_tb = 0;
        doors_status_tb = 0;

        #20;

        rst_n_tb = 1;

        elevators_location_tb[0] = 1;
        elevators_location_tb[1] = 1;

        #20;

        requested_floors_tb[0][4] = 1;

        #10;

        requested_floors_tb = 0;

        #20;

        if ((up_tb[0] == 1) && (down_tb[0] == 0)) begin
            $display("PASS: E1 is moving UP");
        end
        else begin
            $display("FAIL: E1 did not move UP");
            test_pass = 0;
        end

        elevators_location_tb[0] = 2;
        #10;

        elevators_location_tb[0] = 3;
        #10;

        elevators_location_tb[0] = 4;
        #10;

        doors_status_tb[0] = 1;
        #20;

        if (stop_tb[0] == 1) begin
            $display("PASS: E1 stopped at floor 4");
        end
        else begin
            $display("FAIL: E1 did not stop at floor 4");
            test_pass = 0;
        end

        doors_status_tb[0] = 0;
        #20;

        if (test_pass == 1)
            correct_tests = correct_tests + 1;
        else
            wrong_tests = wrong_tests + 1;


        //==================================================
        // TEST 3: E2 INTERNAL REQUEST FLOOR 4 TO FLOOR 1
        //==================================================

        $display("\n========== TEST 3: E2 INTERNAL REQUEST ==========");

        test_pass = 1;

        rst_n_tb = 0;
        up_call_tb = 0;
        down_call_tb = 0;
        requested_floors_tb = 0;
        doors_status_tb = 0;

        #20;

        rst_n_tb = 1;

        elevators_location_tb[0] = 1;
        elevators_location_tb[1] = 4;

        #20;

        requested_floors_tb[1][1] = 1;

        #10;

        requested_floors_tb = 0;

        #20;

        if ((up_tb[1] == 0) && (down_tb[1] == 1)) begin
            $display("PASS: E2 is moving DOWN");
        end
        else begin
            $display("FAIL: E2 did not move DOWN");
            test_pass = 0;
        end

        elevators_location_tb[1] = 3;
        #10;

        elevators_location_tb[1] = 2;
        #10;

        elevators_location_tb[1] = 1;
        #10;

        doors_status_tb[1] = 1;
        #20;

        if (stop_tb[1] == 1) begin
            $display("PASS: E2 stopped at floor 1");
        end
        else begin
            $display("FAIL: E2 did not stop at floor 1");
            test_pass = 0;
        end

        doors_status_tb[1] = 0;
        #20;

        if (test_pass == 1)
            correct_tests = correct_tests + 1;
        else
            wrong_tests = wrong_tests + 1;


        //==================================================
        // TEST 4: UP HALL CALL - NEAREST ELEVATOR
        //==================================================

        $display("\n========== TEST 4: UP HALL CALL ==========");

        test_pass = 1;

        rst_n_tb = 0;
        up_call_tb = 0;
        down_call_tb = 0;
        requested_floors_tb = 0;
        doors_status_tb = 0;

        #20;

        rst_n_tb = 1;

        elevators_location_tb[0] = 1;
        elevators_location_tb[1] = 5;

        #20;

        e1_up2_seen = 0;

        up_call_tb[2] = 1;

        #10;

        up_call_tb[2] = 0;

        #20;

        if (e1_up2_seen == 1) begin
            $display("PASS: E1 received UP call at floor 2");
        end
        else begin
            $display("FAIL: E1 did not receive UP call at floor 2");
            test_pass = 0;
        end

        elevators_location_tb[0] = 2;
        #10;

        doors_status_tb[0] = 1;
        #20;

        if (stop_tb[0] == 1) begin
            $display("PASS: E1 stopped at floor 2");
        end
        else begin
            $display("FAIL: E1 did not stop at floor 2");
            test_pass = 0;
        end

        doors_status_tb[0] = 0;
        #20;

        if (test_pass == 1)
            correct_tests = correct_tests + 1;
        else
            wrong_tests = wrong_tests + 1;


        //==================================================
        // TEST 5: DOWN HALL CALL - NEAREST ELEVATOR
        //==================================================

        $display("\n========== TEST 5: DOWN HALL CALL ==========");

        test_pass = 1;

        rst_n_tb = 0;
        up_call_tb = 0;
        down_call_tb = 0;
        requested_floors_tb = 0;
        doors_status_tb = 0;

        #20;

        rst_n_tb = 1;

        elevators_location_tb[0] = 0;
        elevators_location_tb[1] = 4;

        #20;

        e2_down3_seen = 0;

        down_call_tb[3] = 1;

        #10;

        down_call_tb[3] = 0;

        #20;

        if (e2_down3_seen == 1) begin
            $display("PASS: E2 received DOWN call at floor 3");
        end
        else begin
            $display("FAIL: E2 did not receive DOWN call at floor 3");
            test_pass = 0;
        end

        elevators_location_tb[1] = 3;
        #10;

        doors_status_tb[1] = 1;
        #20;

        if (stop_tb[1] == 1) begin
            $display("PASS: E2 stopped at floor 3");
        end
        else begin
            $display("FAIL: E2 did not stop at floor 3");
            test_pass = 0;
        end

        doors_status_tb[1] = 0;
        #20;

        if (test_pass == 1)
            correct_tests = correct_tests + 1;
        else
            wrong_tests = wrong_tests + 1;


        //==================================================
        // TEST 6: SIMULTANEOUS INTERNAL REQUESTS
        //==================================================

        $display("\n========== TEST 6: SIMULTANEOUS INTERNAL REQUESTS ==========");

        test_pass = 1;

        rst_n_tb = 0;
        up_call_tb = 0;
        down_call_tb = 0;
        requested_floors_tb = 0;
        doors_status_tb = 0;

        #20;

        rst_n_tb = 1;

        elevators_location_tb[0] = 1;
        elevators_location_tb[1] = 4;

        #20;

        requested_floors_tb[0][4] = 1;
        requested_floors_tb[1][0] = 1;

        #10;

        requested_floors_tb = 0;

        #20;

        if ((up_tb[0] == 1) && (down_tb[0] == 0)) begin
            $display("PASS: E1 is moving UP");
        end
        else begin
            $display("FAIL: E1 did not move UP");
            test_pass = 0;
        end

        if ((up_tb[1] == 0) && (down_tb[1] == 1)) begin
            $display("PASS: E2 is moving DOWN");
        end
        else begin
            $display("FAIL: E2 did not move DOWN");
            test_pass = 0;
        end

        elevators_location_tb[0] = 2;
        #10;

        elevators_location_tb[0] = 3;
        #10;

        elevators_location_tb[0] = 4;
        #10;

        elevators_location_tb[1] = 3;
        #10;

        elevators_location_tb[1] = 2;
        #10;

        elevators_location_tb[1] = 1;
        #10;

        elevators_location_tb[1] = 0;
        #10;

        doors_status_tb = 2'b11;

        #20;

        if ((stop_tb[0] == 1) && (stop_tb[1] == 1)) begin
            $display("PASS: Both elevators stopped at their destinations");
        end
        else begin
            $display("FAIL: Both elevators did not stop at their destinations");
            test_pass = 0;
        end

        doors_status_tb = 0;
        #20;

        if (test_pass == 1)
            correct_tests = correct_tests + 1;
        else
            wrong_tests = wrong_tests + 1;


        //==================================================
        // TEST 7: SIMULTANEOUS HALL CALLS
        //==================================================

        $display("\n========== TEST 7 ==========");

        test_pass = 1;

        elevators_location_tb[0] = 3;
        elevators_location_tb[1] = 5;

        e2_down4_seen = 0;

        #10;

        up_call_tb[2] = 1;
        down_call_tb[4] = 1;

        #10;

        up_call_tb[2] = 0;
        down_call_tb[4] = 0;

        #20;

        if (e2_down4_seen == 1) begin
            $display("PASS: E2 received DOWN call at floor 4");
        end
        else begin
            $display("FAIL: E2 did not receive DOWN call at floor 4");
            test_pass = 0;
        end

        if (test_pass == 1)
            correct_tests = correct_tests + 1;
        else
            wrong_tests = wrong_tests + 1;


        //==================================================
        // TEST 8: NEAREST ELEVATOR ASSIGNMENT
        //==================================================

        $display("\n========== TEST 8 ==========");

        test_pass = 1;

        rst_n_tb = 0;

        up_call_tb = 0;
        down_call_tb = 0;
        requested_floors_tb = 0;
        doors_status_tb = 0;

        #20;

        e2_up3_seen = 0;

        rst_n_tb = 1;

        elevators_location_tb[0] = 0;
        elevators_location_tb[1] = 5;

        #20;

        up_call_tb[3] = 1;

        #10;

        up_call_tb[3] = 0;

        #20;

        if (e2_up3_seen == 1) begin
            $display("PASS: E2 received the nearest UP call");
        end
        else begin
            $display("FAIL: E2 did not receive the UP call");
            test_pass = 0;
        end

        if (test_pass == 1)
            correct_tests = correct_tests + 1;
        else
            wrong_tests = wrong_tests + 1;


        //==================================================
        // TEST 9: BOTH ELEVATORS BUSY - WAITING REQUEST
        //==================================================

        $display("\n========== TEST 9 ==========");

        test_pass = 1;

        rst_n_tb = 0;

        up_call_tb = 0;
        down_call_tb = 0;
        requested_floors_tb = 0;
        doors_status_tb = 0;

        #20;

        rst_n_tb = 1;

        elevators_location_tb[0] = 1;
        elevators_location_tb[1] = 5;

        #20;

        requested_floors_tb[0][4] = 1;
        requested_floors_tb[1][2] = 1;

        #10;

        requested_floors_tb = 0;

        #20;

        if ((up_tb[0] == 1) && (down_tb[1] == 1)) begin
            $display("PASS: Both elevators are busy");
        end
        else begin
            $display("FAIL: Both elevators are not busy");
            test_pass = 0;
        end

        e1_up0_seen = 0;
        e2_up0_seen = 0;

        up_call_tb[0] = 1;

        #10;

        up_call_tb[0] = 0;

        #20;

        if ((e1_up0_seen == 0) && (e2_up0_seen == 0)) begin
            $display("PASS: Request is waiting");
        end
        else begin
            $display("FAIL: Request was assigned while both elevators were busy");
            test_pass = 0;
        end

        // MANUAL MOVEMENT: E1 from floor 1 to floor 4

        elevators_location_tb[0] = 2;
        #10;

        elevators_location_tb[0] = 3;
        #10;

        elevators_location_tb[0] = 4;
        #10;

        doors_status_tb[0] = 1;
        #20;

        if (stop_tb[0] == 1) begin
            $display("PASS: E1 stopped at floor 4");
        end
        else begin
            $display("FAIL: E1 did not stop at floor 4");
            test_pass = 0;
        end

        doors_status_tb[0] = 0;
        #20;

        if ((e1_up0_seen == 1) || (e2_up0_seen == 1)) begin
            $display("PASS: Waiting request was assigned");
        end
        else begin
            $display("FAIL: Waiting request was not assigned after E1 became free");
            test_pass = 0;
        end

        // MANUAL MOVEMENT: E1 from floor 4 to floor 0

        elevators_location_tb[0] = 3;
        #10;

        elevators_location_tb[0] = 2;
        #10;

        elevators_location_tb[0] = 1;
        #10;

        elevators_location_tb[0] = 0;
        #10;

        doors_status_tb[0] = 1;
        #20;

        if (stop_tb[0] == 1) begin
            $display("PASS: E1 stopped at floor 0");
        end
        else begin
            $display("FAIL: E1 did not stop at floor 0");
            test_pass = 0;
        end

        doors_status_tb[0] = 0;
        #10;

        // MANUAL MOVEMENT: E2 from floor 5 to floor 2

        elevators_location_tb[1] = 4;
        #10;

        elevators_location_tb[1] = 3;
        #10;

        elevators_location_tb[1] = 2;
        #10;

        doors_status_tb[1] = 1;
        #20;

        if (stop_tb[1] == 1) begin
            $display("PASS: E2 stopped at floor 2");
        end
        else begin
            $display("FAIL: E2 did not stop at floor 2");
            test_pass = 0;
        end

        doors_status_tb[1] = 0;
        #10;

        if (test_pass == 1)
            correct_tests = correct_tests + 1;
        else
            wrong_tests = wrong_tests + 1;


        //==================================================
        // TEST 10: BUSY ELEVATOR ACCEPTS INTERMEDIATE CALL
        //==================================================

        $display("\n========== TEST 10 ==========");

        test_pass = 1;

        rst_n_tb = 0;

        up_call_tb = 0;
        down_call_tb = 0;
        requested_floors_tb = 0;
        doors_status_tb = 0;

        #20;

        rst_n_tb = 1;

        elevators_location_tb[0] = 1;
        elevators_location_tb[1] = 5;

        #20;

        requested_floors_tb[0][5] = 1;
        requested_floors_tb[1][1] = 1;

        #10;

        requested_floors_tb = 0;

        #20;

        e1_up3_seen = 0;
        e2_up3_test10_seen = 0;

        up_call_tb[3] = 1;

        #10;

        up_call_tb[3] = 0;

        #20;

        if (e1_up3_seen == 1) begin
            $display("PASS: E1 received floor 3 UP call");
        end
        else begin
            $display("FAIL: E1 did not receive floor 3 UP call");
            test_pass = 0;
        end

        if (e2_up3_test10_seen == 0) begin
            $display("PASS: E2 did not receive floor 3 UP call");
        end
        else begin
            $display("FAIL: E2 received floor 3 UP call");
            test_pass = 0;
        end

        // MANUAL MOVEMENT: E1 from floor 1 to floor 3

        elevators_location_tb[0] = 2;
        #10;

        elevators_location_tb[0] = 3;
        #10;

        doors_status_tb[0] = 1;
        #20;

        if (stop_tb[0] == 1) begin
            $display("PASS: E1 stopped at intermediate floor 3");
        end
        else begin
            $display("FAIL: E1 did not stop at floor 3");
            test_pass = 0;
        end

        doors_status_tb[0] = 0;
        #20;

        // MANUAL MOVEMENT: E1 continues to floor 5

        elevators_location_tb[0] = 4;
        #10;

        elevators_location_tb[0] = 5;
        #10;

        doors_status_tb[0] = 1;
        #20;

        if (stop_tb[0] == 1) begin
            $display("PASS: E1 reached original destination floor 5");
        end
        else begin
            $display("FAIL: E1 did not stop at floor 5");
            test_pass = 0;
        end

        doors_status_tb[0] = 0;
        #10;

        // MANUAL MOVEMENT: E2 from floor 5 to floor 1

        elevators_location_tb[1] = 4;
        #10;

        elevators_location_tb[1] = 3;
        #10;

        elevators_location_tb[1] = 2;
        #10;

        elevators_location_tb[1] = 1;
        #10;

        doors_status_tb[1] = 1;
        #20;

        if (stop_tb[1] == 1) begin
            $display("PASS: E2 reached floor 1");
        end
        else begin
            $display("FAIL: E2 did not stop at floor 1");
            test_pass = 0;
        end

        doors_status_tb[1] = 0;
        #10;

        if (test_pass == 1)
            correct_tests = correct_tests + 1;
        else
            wrong_tests = wrong_tests + 1;


        //==================================================
        // FINAL SUMMARY
        //==================================================

        $display("\n========================================");
        $display("          CONTROLLER SUMMARY");
        $display("========================================");

        $display("Correct Tests = %0d", correct_tests);
        $display("Wrong Tests   = %0d", wrong_tests);
        $display("Total Tests   = %0d", correct_tests + wrong_tests);

        $display("Correct Cycles = %0d", correct_cycles);
        $display("Wrong Cycles   = %0d", wrong_cycles);

        $display("========================================");

        $stop;

    end

endmodule
