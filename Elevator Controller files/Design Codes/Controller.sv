module Controller #( parameter floors_number = 6)(Elevator_interface.DUT intf);


    logic                                         clk;
    logic                                         rst_n;
    logic [floors_number-1:0]                     up_call;
    logic [floors_number-1:0]                     down_call;
    logic [1:0][floors_number-1:0]                requested_floors;
    logic [1:0][$clog2(floors_number)-1:0]        Elevators_location;
    logic [1:0]                                   doors_status;

    logic [1:0]                                   up;
    logic [1:0]                                   down;
    logic [1:0]                                   stop;

    assign clk                = intf.clk;
    assign rst_n              = intf.rst_n;
    assign up_call            = intf.up_call;
    assign down_call          = intf.down_call;
    assign requested_floors   = intf.requested_floors;
    assign Elevators_location = intf.elevators_location;
    assign doors_status       = intf.doors_status;

    assign intf.up   = up;
    assign intf.down = down;
    assign intf.stop = stop;


    //////////////////////////// Internal signals/////////////////////////////////////

    logic [floors_number-1:0] e1_up_assign;
    logic [floors_number-1:0] e1_down_assign;

    logic [floors_number-1:0] e2_up_assign;
    logic [floors_number-1:0] e2_down_assign;

    logic e1_empty;
    logic e1_moving_up;
    logic e1_moving_down;

    logic e2_empty;
    logic e2_moving_up;
    logic e2_moving_down;


    ////////////////////////////////// Elevator Assignment Module////////////////////////////////

    Elevator_Assign #(
        .floors_number(floors_number)
    ) assign_inst (

        .clk(clk),
        .rst_n(rst_n),

        .up_call(up_call),
        .down_call(down_call),

        .e1_location(Elevators_location[0]),
        .e2_location(Elevators_location[1]),

        .e1_empty(e1_empty),
        .e2_empty(e2_empty),

        .e1_moving_up(e1_moving_up),
        .e1_moving_down(e1_moving_down),

        .e2_moving_up(e2_moving_up),
        .e2_moving_down(e2_moving_down),

        .e1_up_assign(e1_up_assign),
        .e1_down_assign(e1_down_assign),

        .e2_up_assign(e2_up_assign),
        .e2_down_assign(e2_down_assign)
    );


    /////////////////////////////Elevator 1 Controller////////////////////////////

    Single_Elevator_Controller #(
        .floors_number(floors_number)
    ) Elevator_1 (

        .clk(clk),
        .rst_n(rst_n),

        .assigned_up_calls(e1_up_assign),
        .assigned_down_calls(e1_down_assign),

        .requested_floors(requested_floors[0]),
        .Elevators_Location(Elevators_location[0]),
        .doors_status(doors_status[0]),

        .up(up[0]),
        .down(down[0]),
        .stop(stop[0]),

        .is_empty(e1_empty),
        .moving_up(e1_moving_up),
        .moving_down(e1_moving_down)
    );


    /////////////////////////////////////////Elevator 2 Controller//////////////////////////////

    Single_Elevator_Controller #(
        .floors_number(floors_number)
    ) Elevator_2 (

        .clk(clk),
        .rst_n(rst_n),

        .assigned_up_calls(e2_up_assign),
        .assigned_down_calls(e2_down_assign),
        .requested_floors(requested_floors[1]),
        .Elevators_Location(Elevators_location[1]),
        .doors_status(doors_status[1]),

        .up(up[1]),
        .down(down[1]),
        .stop(stop[1]),

        .is_empty(e2_empty),
        .moving_up(e2_moving_up),
        .moving_down(e2_moving_down)
    );



endmodule
