
module Single_Elevator_Controller #(

 parameter floors_number = 'd6 

 )( 

input	logic									clk 				,
input	logic									rst_n 				,
input	logic	[floors_number-1:0]				assigned_up_calls 	,
input	logic	[floors_number-1:0]				assigned_down_calls ,
input	logic	[floors_number-1:0]				requested_floors	,
input	logic	[$clog2(floors_number)-1:0]		Elevators_Location	,
input	logic									doors_status		,

output 	logic 	is_empty	,
output 	logic 	moving_up	,
output 	logic 	moving_down	,
output	logic	up 			,
output	logic	down 		,
output	logic 	stop 	

 ) ;


 localparam  IDLE		=	'b00 	,
			MOVE_UP 	= 	'b01 	,
			MOVE_DOWN 	= 	'b10 	,
			DOOR_OPEN 	= 	'b11 	;

logic         [1:0]    current_state 	, 
                       next_state 	    ;			


logic	[floors_number-1:0] 	pending_up			;
logic	[floors_number-1:0]		pending_down		;
logic	[floors_number-1:0]		pending_internal	;


logic	[floors_number-1:0] 	all_internal	;
logic	[floors_number-1:0]		all_up 			; 
logic	[floors_number-1:0]		all_down		;

logic 	[floors_number-1:0] 	above_current	;
logic 	[floors_number-1:0] 	below_current	;

logic 	up_ahead	; //Checks whether any request exists above
logic 	down_ahead	; //Checks whether any request exists below

integer i ;


always_comb 
	begin

        all_internal 	= 	pending_internal | requested_floors	;  
        all_up       	= pending_up  | assigned_up_calls		;
        all_down     	= pending_down | assigned_down_calls	;

        above_current 	= 	'b0 	;
        below_current 	= 	'b0 	;

        	for (i = 0; i < floors_number ; i = i + 1) 
        		begin
            		if (i > Elevators_Location)
                		above_current[i] = 1'b1;      
            		else if (i < Elevators_Location)
                		below_current[i] = 1'b1;
                	else
                		begin
                			above_current[i] = 1'b0;
                			below_current[i] = 1'b0;
                		end
        		end


        up_ahead   = (|((all_internal | all_up | all_down) & above_current));
        down_ahead = (|((all_internal | all_up | all_down) & below_current));

    end
    
logic [floors_number-1:0] served_up;
logic [floors_number-1:0] served_down;
logic [floors_number-1:0] served_internal; 

logic last_direction_flag ; // 1--> up , 0 --> down

always_comb 
	begin

    served_up       = 'b0 	;
    served_down     = 'b0 	;
    served_internal = 'b0 	;

    if (doors_status) 
    	begin
			served_internal[Elevators_Location] =  pending_internal[Elevators_Location];

        	case (current_state)

           	 IDLE: 
           	 	begin
                	served_up[Elevators_Location] = pending_up[Elevators_Location];
                	served_down[Elevators_Location] = pending_down[Elevators_Location];
            	end

            MOVE_UP: begin
                served_up[Elevators_Location] = pending_up[Elevators_Location];
            end

            MOVE_DOWN: begin
                served_down[Elevators_Location] = pending_down[Elevators_Location];
            end

            default: begin
                served_up[Elevators_Location] = pending_up[Elevators_Location];
                served_down[Elevators_Location] = pending_down[Elevators_Location];
            end

        	endcase
    	end
	end

always_ff @(posedge clk or negedge rst_n) 
	begin
		if (!rst_n) 
			begin
				pending_up 			<= 	'b0 	;
				pending_down 		<= 	'b0 	;
				pending_internal 	<= 	'b0 	;
				last_direction_flag <= 1'b1 	;	
			end	
		else 
			begin
				pending_up 			<=	(pending_up & ~served_up) 				| assigned_up_calls		;
				pending_down 		<= 	(pending_down & ~served_down)			| assigned_down_calls	;
				pending_internal 	<= 	(pending_internal & ~served_internal) 	| requested_floors 		;

				
				if (current_state == MOVE_UP)	
					last_direction_flag <= 1'b1 ;
				else if (current_state == MOVE_DOWN)
					last_direction_flag <= 1'b0 ;
			end

		

	end			


assign is_empty = !(|pending_up || |pending_down || |pending_internal );

//////////////////////////////state transiton////////////////////////////////////////  
	                     		

always @(posedge clk or negedge rst_n) 
	begin
		if (!rst_n) 
			begin
				current_state 	<= 	IDLE 	;	
			end	
		else 
			begin
				current_state 	<= 	next_state ;
			end
	end			
	                     		

logic internal_here;
logic up_here;
logic down_here;
logic service_here;
logic next_direction_up;


always_comb
	begin
    	next_direction_up = 1'b0;

    	if (up_ahead && !down_ahead)
        	next_direction_up = 1'b1;

    	else if (!up_ahead && down_ahead)
        	next_direction_up = 1'b0;

    	else if (up_ahead && down_ahead)
        	next_direction_up = last_direction_flag;
	end


always @(*)
	begin
		internal_here = all_internal[Elevators_Location];
    	up_here       = all_up[Elevators_Location];
    	down_here     = all_down[Elevators_Location];

		case(current_state) 

			IDLE	:
						begin
							service_here = internal_here || up_here || down_here;
						end

			MOVE_UP : 
						begin
							service_here = internal_here || up_here;
						end

			MOVE_DOWN : 
						begin
							service_here = internal_here || down_here;
						end

			DOOR_OPEN: 
						begin
							service_here = 'b0;
						end
			default	:  	service_here = 'b0;		
			
		endcase		
	end								

/////////////////////////////////// next state logic//////////////////////////////////

always_comb
	begin
	case (current_state)
		IDLE : 
			begin
				if (doors_status)
					next_state = DOOR_OPEN;

				else if (service_here)
        			next_state = IDLE;

				else if((|all_internal) || (|all_up) || (|all_down)) // any request
					begin
						if (next_direction_up) 
							begin
								next_state = MOVE_UP;
							end
						else
							next_state = MOVE_DOWN;
					end
				else 
					next_state = IDLE;
			end

		MOVE_UP :
			begin
				if (doors_status)
					next_state = DOOR_OPEN;

				else if (service_here) 
					begin
						next_state = MOVE_UP;
					end
				else if (up_ahead) 
					begin
						next_state = MOVE_UP;
					end
				else if(down_ahead) 
					next_state = MOVE_DOWN;

				else 
					next_state = IDLE;
			end

		MOVE_DOWN :
			begin
				if (doors_status)
					next_state = DOOR_OPEN;

				else if (service_here) 
					begin
						next_state = MOVE_DOWN;
					end
				else if(down_ahead) 
					next_state = MOVE_DOWN;

				else if (up_ahead) 
					begin
						next_state = MOVE_UP;
					end
				else 
					next_state = IDLE;
			end
		DOOR_OPEN : 
			begin
				if (doors_status)
                next_state = DOOR_OPEN;

            	else if ((|all_internal) || (|all_up) || (|all_down)) // any request
            	begin
                	if (up_ahead && !down_ahead)
                    	next_state = MOVE_UP;

                	else if (!up_ahead && down_ahead)
                    	next_state = MOVE_DOWN;

                	else if (up_ahead && down_ahead)
                	begin
                    	if (last_direction_flag)
                        	next_state = MOVE_UP;
                    	else
                        	next_state = MOVE_DOWN;
                	end
                	else
                    	next_state = IDLE;
            	end

            	else
                	next_state = IDLE;
			end

		default : next_state = IDLE;
	endcase

	end

////////////////////////////////////////////////output logic/////////////////////////////////////////////

always @(*)
	begin

		case(current_state)

			IDLE		:

					begin
						up  	=	'b0 	;
						down	=	'b0 	;
						stop 	= 	'b1 	;
						moving_up   = 1'b0 	;
						moving_down = 1'b0 	;
					end

			MOVE_UP		:

					begin
						moving_down = 1'b0 	;
						if (!doors_status && !service_here) begin
							moving_up   = 1'b1 ;
							up = 'b1;
							stop = 'b0;
							down = 'b0;
						end
						else begin
							moving_up   = 1'b0 	;
							up 	 	=	'b0 	;
							down	=	'b0 	;
							stop 	= 	'b1 	;
						end
					end		

			MOVE_DOWN	:
						
					begin
						moving_up   = 1'b0 	;
						if (!doors_status && !service_here) begin
							up  	=	'b0 	;
							down	=	'b1 	;
							stop 	= 	'b0 	;
							moving_down = 1'b1 	;
						end
						else begin
							moving_down = 1'b0 	;
							up 	 	=	'b0 	;
							down	=	'b0 	;
							stop 	= 	'b1 	;	
						end
						
					end

			DOOR_OPEN	:

					begin
						moving_up   = 1'b0 	;
						moving_down = 1'b0 	;
						up  	=	'b0 	;
						down	=	'b0 	;
						stop	= 	'b1 	;
					end	

			default		:

					begin
						moving_up   = 1'b0 	;
						moving_down = 1'b0 	;
						up 	 	=	'b0 	;
						down	=	'b0 	;
						stop 	= 	'b1 	;
					end															
		endcase														
	end



`ifdef SIM

//check elevator cannot move up and down at same time
property no_simultaneous_movement;
    @(posedge clk)  !(up && down);
endproperty

no_simultaneous_movement_assert: assert property (no_simultaneous_movement);
no_simultaneous_movement_cover: cover property (no_simultaneous_movement);

//checking moving up flag
property moving_up_case;
    @(posedge clk) up |-> moving_up;
endproperty

up_consistency_assert: assert property (moving_up_case);
up_consistency_cover: cover property (moving_up_case);

//checking moving down flag
property move_down_case;
    @(posedge clk) down |-> moving_down;
endproperty

down_consistency_assert:  assert property (move_down_case);
down_consistency_cover:  cover property (move_down_case);

//If elevator is moving, stop is = 0
property moving_no_stop_case;
    @(posedge clk) (up || down) |-> !stop;
endproperty

moving_not_stopped_assert: assert property (moving_no_stop_case);
moving_not_stopped_cover: cover property (moving_no_stop_case);

//If elevator is stopped, it must not move
property stopped_no_movement;
    @(posedge clk) stop |-> (!up && !down);
endproperty

stopped_no_movement_assert:assert property (stopped_no_movement);
stopped_no_movement_cover: cover property (stopped_no_movement);


//check when Open doors elevator is stopped
property doors_open_stops_elevator;
    @(posedge clk) doors_status |-> stop ;
endproperty

doors_open_stops_assert: assert property (doors_open_stops_elevator);
doors_open_stops_cover: cover property (doors_open_stops_elevator);


// check when Open doors no UP movement
property doors_open_no_up;
    @(posedge clk) doors_status |-> !up;
endproperty

doors_open_no_up_assert: assert property (doors_open_no_up);
doors_open_no_up_cover: cover property (doors_open_no_up);


//check when Open doors no DOWN movement
property doors_open_no_down;
    @(posedge clk) doors_status |-> !down;
endproperty

doors_open_no_down_assert: assert property (doors_open_no_down);
doors_open_no_down_cover: cover property (doors_open_no_down);


// IDLE or doors open states must stop the elevator
property elevator_stop;
    @(posedge clk)
    (current_state == IDLE || current_state == DOOR_OPEN ) |-> stop;
endproperty

stop_assert: assert property (elevator_stop);
stop_cover: cover property (elevator_stop);


// Pending UP requests update correctly
property pending_up_update;
    disable iff (!rst_n)
     @(posedge clk) pending_up == (($past(pending_up) & ~$past(served_up)) | $past(assigned_up_calls));
endproperty

pending_up_update_assert: assert property (pending_up_update);
pending_up_update_cover: cover property (pending_up_update);


// Pending DOWN requests update correctly
property pending_down_update;
    disable iff (!rst_n)
    @(posedge clk) pending_down == (($past(pending_down) & ~$past(served_down)) | $past(assigned_down_calls));
endproperty

pending_down_update_assert: assert property (pending_down_update);
pending_down_update_cover: cover property (pending_down_update);


//Pending internal requests update correctly
property pending_internal_update;
    disable iff (!rst_n)
    @(posedge clk)  pending_internal == (($past(pending_internal) & ~$past(served_internal)) | $past(requested_floors));
endproperty

pending_internal_update_assert:  assert property (pending_internal_update);
pending_internal_update_cover:  cover property (pending_internal_update);


//is_empty must match all pending request registers
property empty_correct;
    @(posedge clk) is_empty == (!(|pending_up) && !(|pending_down) &&  !(|pending_internal));
endproperty

empty_correct_assert: assert property (empty_correct);
empty_correct_cover: cover property (empty_correct);

//IDLE must transition to DOOR_OPEN when doors_status is high
property idle_to_door_open;
    @(posedge clk) (current_state == IDLE && doors_status) |-> (next_state == DOOR_OPEN);
endproperty

idle_to_door_open_assert: assert property (idle_to_door_open);
idle_to_door_open_cover: cover property (idle_to_door_open);


//MOVE UP must transition to DOOR_OPEN when doors_status is high
property MOVE_UP_to_door_open;
    @(posedge clk) (current_state == MOVE_UP && doors_status) |-> (next_state == DOOR_OPEN);
endproperty

MOVE_UP_to_door_open_assert: assert property (MOVE_UP_to_door_open);
MOVE_UP_to_door_open_cover: cover property (MOVE_UP_to_door_open);

//MOVE DOWN must transition to DOOR_OPEN when doors_status is high
property MOVE_DOWN_to_door_open;
    @(posedge clk) (current_state == MOVE_DOWN && doors_status) |-> (next_state == DOOR_OPEN);
endproperty

MOVE_DOWN_to_door_open_assert: assert property (MOVE_DOWN_to_door_open);
MOVE_DOWN_to_door_open_cover: cover property (MOVE_DOWN_to_door_open);


`endif


endmodule	