module Elevator_Assign #(

    parameter floors_number = 6
)(
    input logic                             clk         ,
    input logic                             rst_n       ,

    input logic [floors_number-1:0]         up_call     ,
    input logic [floors_number-1:0]         down_call   ,

    input logic [$clog2(floors_number)-1:0] e1_location ,
    input logic [$clog2(floors_number)-1:0] e2_location ,

    input logic                             e1_empty    ,
    input logic                             e2_empty    ,

    input logic                             e1_moving_up    ,
    input logic                             e1_moving_down  ,

    input logic                             e2_moving_up    ,
    input logic                             e2_moving_down  ,

    output logic [floors_number-1:0]    e1_up_assign    ,
    output logic [floors_number-1:0]    e1_down_assign  ,

    output logic [floors_number-1:0]    e2_up_assign    ,
    output logic [floors_number-1:0]    e2_down_assign
);

/////////floor 4 mynf3sh ydoos up w basement mynf3sh ydoos down
localparam logic [floors_number-1:0] UP_MASK = {1'b0, {(floors_number-1){1'b1}}};

localparam logic [floors_number-1:0] DOWN_MASK = {{(floors_number-1){1'b1}}, 1'b0};

logic [floors_number-1:0] previous_up_call;
logic [floors_number-1:0] previous_down_call;

logic [floors_number-1:0] waiting_up_calls;
logic [floors_number-1:0] waiting_down_calls;

logic [floors_number-1:0] current_up_requests;
logic [floors_number-1:0] current_down_requests;

logic [floors_number-1:0] next_waiting_up_calls;
logic [floors_number-1:0] next_waiting_down_calls;

logic [floors_number-1:0] next_e1_up_assign;
logic [floors_number-1:0] next_e1_down_assign;

logic [floors_number-1:0] next_e2_up_assign;
logic [floors_number-1:0] next_e2_down_assign;

logic e1_is_free;
logic e2_is_free;

logic e1_received_call;
logic e2_received_call;

logic current_call_exists;
logic e1_can_serve_call;
logic e2_can_serve_call;

logic call_assigned;
logic selected_elevator;

integer e1_distance;
integer e2_distance;

integer elevator1_current_floor;
integer elevator2_current_floor;

integer direction  ;
integer floor_index ;


always_comb 
    begin
        current_up_requests     = waiting_up_calls | (up_call & ~previous_up_call & UP_MASK);
        current_down_requests   = waiting_down_calls | (down_call & ~previous_down_call & DOWN_MASK);
    end



assign e1_is_free = e1_empty && !(|e1_up_assign) && !(|e1_down_assign);
assign e2_is_free = e2_empty && !(|e2_up_assign) && !(|e2_down_assign);


always_ff @(posedge clk or negedge rst_n) 
    begin
        if (!rst_n) 
            begin
                previous_up_call <= '0;
                previous_down_call <= '0;

                waiting_up_calls <= '0;
                waiting_down_calls <= '0;

                e1_up_assign <= '0;
                e1_down_assign <= '0;

                e2_up_assign <= '0;
                e2_down_assign <= '0;
            end

        else 
            begin
                previous_up_call <= up_call;
                previous_down_call <= down_call;

                waiting_up_calls <= next_waiting_up_calls;
                waiting_down_calls <= next_waiting_down_calls;

                e1_up_assign <= next_e1_up_assign;
                e1_down_assign <= next_e1_down_assign;

                e2_up_assign <= next_e2_up_assign;
                e2_down_assign <= next_e2_down_assign;
            end
    end     


always_comb 
    begin
        
        next_e1_up_assign = '0;
        next_e1_down_assign = '0;

        next_e2_up_assign = '0;
        next_e2_down_assign = '0;

        e1_received_call = 1'b0;
        e2_received_call = 1'b0;

        elevator1_current_floor = e1_location;
        elevator2_current_floor = e2_location;

        e1_distance = 0;
        e2_distance = 0;

        current_call_exists = 1'b0;
        e1_can_serve_call = 1'b0;
        e2_can_serve_call = 1'b0;

        call_assigned = 1'b0;
        selected_elevator = 1'b0;

        next_waiting_up_calls = current_up_requests;
        next_waiting_down_calls = current_down_requests;


        for ( direction = 0; direction < 2; direction = direction + 1) 
            begin
                for ( floor_index = 0; floor_index < floors_number;floor_index = floor_index + 1) 
                    begin
                        if (direction == 0) 
                            begin
                                current_call_exists = current_up_requests[floor_index]; // Check whether a call exists at this floor
                            end
                        else 
                            begin
                                current_call_exists = current_down_requests[floor_index];
                            end

                        if (current_call_exists) 
                            begin

                                if (elevator1_current_floor >= floor_index) 
                                    begin
                                        e1_distance = elevator1_current_floor - floor_index; // Calculate distance from each elevator
                                    end
                                else 
                                    begin
                                        e1_distance = floor_index - elevator1_current_floor;
                                    end


                                if (elevator2_current_floor >= floor_index) 
                                    begin
                                        e2_distance = elevator2_current_floor - floor_index;
                                    end
                                else 
                                    begin
                                        e2_distance = floor_index - elevator2_current_floor;
                                    end 

                                    // Check whether each busy elevator can serve
                                    // this call based on its current direction
                                e1_can_serve_call = 1'b0;
                                e2_can_serve_call = 1'b0;

                                if (!e1_is_free && !e1_received_call) 
                                    begin

                                        if (direction == 0) 
                                            begin
                                                if (e1_moving_up && (floor_index >= elevator1_current_floor)) 
                                                    begin
                                                        e1_can_serve_call = 1'b1;
                                                    end
                                            end
                                        else 
                                            begin
                                                if (e1_moving_down && (floor_index <= elevator1_current_floor)) 
                                                    begin
                                                        e1_can_serve_call = 1'b1;
                                                    end
                                            end
                                    end


                                if (!e2_is_free && !e2_received_call) 
                                    begin

                                        if (direction == 0) 
                                            begin
                                                if (e2_moving_up && (floor_index >= elevator2_current_floor)) 
                                                    begin
                                                        e2_can_serve_call = 1'b1;
                                                    end
                                            end
                                        else 
                                            begin
                                                if (e2_moving_down && (floor_index <= elevator2_current_floor)) 
                                                    begin
                                                        e2_can_serve_call = 1'b1;
                                                    end
                                            end
                                    end 


                                call_assigned = 1'b0;
                                selected_elevator = 1'b0; // 0 --> elevator 1  1 --> elevator 2


                                // Case 1: Elevator 1 is free and Elevator 2 is busy

                                if (e1_is_free && !e2_is_free && !e1_received_call) 
                                    begin
                                        call_assigned = 1'b1;
                                        selected_elevator = 1'b0;
                                    end

                                // Case 2: Elevator 2 is free and Elevator 1 is busy

                                else if (!e1_is_free && e2_is_free && !e2_received_call) 
                                    begin
                                        call_assigned = 1'b1;
                                        selected_elevator = 1'b1;
                                    end

                                // Case 3: Both elevators are free Select the nearest elevator

                                else if (e1_is_free && e2_is_free) 
                                    begin
                                        if (!e1_received_call && !e2_received_call) 
                                            begin
                                                call_assigned = 1'b1;

                                                if (e1_distance <= e2_distance) 
                                                    begin
                                                        selected_elevator = 1'b0;
                                                    end
                                                else 
                                                    begin
                                                        selected_elevator = 1'b1;
                                                    end
                                            end

                                        else if (!e1_received_call) 
                                            begin
                                                call_assigned = 1'b1;
                                                selected_elevator = 1'b0;
                                            end

                                        else if (!e2_received_call) 
                                            begin
                                                call_assigned = 1'b1;
                                                selected_elevator = 1'b1;
                                            end
                                    end     

                                    // Case 4: Both elevators are busy Select an elevator that can serve the call

                                else 
                                    begin
                                        if (e1_can_serve_call && e2_can_serve_call) 
                                            begin
                                                call_assigned = 1'b1;

                                                if (e1_distance <= e2_distance) 
                                                    begin
                                                        selected_elevator = 1'b0;
                                                    end
                                                else 
                                                    begin
                                                        selected_elevator = 1'b1;
                                                    end
                                             end

                                        else if (e1_can_serve_call) 
                                            begin
                                                call_assigned = 1'b1;
                                                selected_elevator = 1'b0;
                                            end

                                        else if (e2_can_serve_call) 
                                            begin
                                                call_assigned = 1'b1;
                                                selected_elevator = 1'b1;
                                            end
                                    end

                                // Send the call to the selected elevator

                                if (call_assigned) 
                                    begin
                                        if (direction == 0) 
                                            begin
                                                next_waiting_up_calls[floor_index] = 1'b0;

                                                if (selected_elevator == 1'b0) 
                                                    begin
                                                        next_e1_up_assign[floor_index] = 1'b1;
                                                        e1_received_call = 1'b1;
                                                    end
                                                else 
                                                    begin
                                                        next_e2_up_assign[floor_index] = 1'b1;
                                                        e2_received_call = 1'b1;
                                                    end
                                            end
                                        else 
                                            begin
                                                next_waiting_down_calls[floor_index] = 1'b0;

                                                if (selected_elevator == 1'b0) 
                                                    begin
                                                        next_e1_down_assign[floor_index] = 1'b1;
                                                        e1_received_call = 1'b1;
                                                    end
                                                else 
                                                    begin
                                                        next_e2_down_assign[floor_index] = 1'b1;
                                                        e2_received_call = 1'b1;
                                                    end
                                            end
                                    end
                            end
                    end
            end 
    end 

`ifdef SIM

// No duplicate UP assignment
property no_duplicate_up_assignment;
    @(posedge clk) !(|(e1_up_assign & e2_up_assign));
endproperty

no_duplicate_up_assignment_assert: assert property (no_duplicate_up_assignment);
no_duplicate_up_assignment_cover : cover property (no_duplicate_up_assignment);


// No duplicate DOWN assignment
property no_duplicate_down_assignment;
    @(posedge clk) !(|(e1_down_assign & e2_down_assign));
endproperty

no_duplicate_down_assignment_assert: assert property (no_duplicate_down_assignment);
no_duplicate_down_assignment_cover : cover property (no_duplicate_down_assignment);


//Elevator 1 must not receive an invalid UP call
property e1_no_invalid_up;
    @(posedge clk) !e1_up_assign[floors_number-1];
endproperty

e1_no_invalid_up_assert: assert property (e1_no_invalid_up);
e1_no_invalid_up_cover: cover property (e1_no_invalid_up);


//Elevator 2 must not receive an invalid UP call
property e2_no_invalid_up;
    @(posedge clk) !e2_up_assign[floors_number-1];
endproperty

e2_no_invalid_up_assert: assert property (e2_no_invalid_up);
e2_no_invalid_up_cover: cover property (e2_no_invalid_up);


// Elevator 1 must not receive an invalid DOWN call
property e1_no_invalid_down;
    @(posedge clk) !e1_down_assign[0];
endproperty

e1_no_invalid_down_assert:  assert property (e1_no_invalid_down);
e1_no_invalid_down_cover:  cover property (e1_no_invalid_down);


//Elevator 2 must not receive an invalid DOWN call
property e2_no_invalid_down;
    @(posedge clk) !e2_down_assign[0];
endproperty

e2_no_invalid_down_assert: assert property (e2_no_invalid_down);
e2_no_invalid_down_cover: cover property (e2_no_invalid_down);


//Only E1 is empty, gets the call
property only_e1_free_gets_call;
    disable iff (!rst_n)
    @(posedge clk)  (e1_is_free && !e2_is_free && current_call_exists) |=> (|(e1_up_assign | e1_down_assign));
endproperty

only_e1_free_gets_call_assert: assert property (only_e1_free_gets_call); 
only_e1_free_gets_call_cover: cover property (only_e1_free_gets_call);


//Both elevators are busy, but E1 can serve the call
property busy_e1_can_serve_call;
    disable iff (!rst_n)
    @(posedge clk) (!e1_is_free && !e2_is_free && e1_can_serve_call && !e2_can_serve_call) |=> (|(e1_up_assign | e1_down_assign));
endproperty

busy_e1_can_serve_call_assert: assert property (busy_e1_can_serve_call);
busy_e1_can_serve_call_cover : cover property (busy_e1_can_serve_call);

//Both elevators are busy, but E2 can serve the call
property busy_e2_can_serve_call;
    disable iff (!rst_n)
    @(posedge clk) (!e1_is_free && !e2_is_free && e2_can_serve_call && !e1_can_serve_call) |=> (|(e2_up_assign | e2_down_assign));
endproperty

busy_e2_can_serve_call_assert:assert property (busy_e2_can_serve_call);
busy_e2_can_serve_call_cover: cover property (busy_e2_can_serve_call);


//Equal distance – E1 wins the tie
property equal_distance_e1_priority;
    disable iff (!rst_n)
    @(posedge clk)   (e1_is_free && e2_is_free && (e1_distance == e2_distance) && current_call_exists) |=> (|(e1_up_assign | e1_down_assign));
endproperty

equal_distance_e1_priority_assert: assert property (equal_distance_e1_priority);
equal_distance_e1_priority_cover: cover property (equal_distance_e1_priority);


`endif

endmodule   