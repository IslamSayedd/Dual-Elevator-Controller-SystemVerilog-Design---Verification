package const_pck ;

class Elevator_transaction ;

	parameter floors_number = 6;

    rand logic rst_n;
    rand logic [floors_number-1:0] up_call;
    rand logic [floors_number-1:0] down_call;
    rand logic [1:0][floors_number-1:0] requested_floors;
    rand logic [1:0][$clog2(floors_number)-1:0] elevators_location;
    rand logic [1:0] doors_status;

    logic [1:0] up;
    logic [1:0] down;
    logic [1:0] stop;

    int RESET_ON_DIST;
    int UP_CALL_ON_DIST;
    int DOWN_CALL_ON_DIST;
    int REQUEST_ON_DIST;
    int DOOR_OPEN_ON_DIST;

    logic [floors_number-1:0] previous_call;

    function new ( int reset_default = 2 , int up_default = 30, int down_default = 30, int request_default = 40, int door_default = 10 );

        this.RESET_ON_DIST = reset_default;
        this.UP_CALL_ON_DIST = up_default;
        this.DOWN_CALL_ON_DIST = down_default;
        this.REQUEST_ON_DIST = request_default;
        this.DOOR_OPEN_ON_DIST = door_default;
        this.previous_call = '0;

    endfunction

        constraint c_reset {

       				 rst_n dist { 0 :/ RESET_ON_DIST,  1 :/ (100 - RESET_ON_DIST) };

       				 if (rst_n == 0) {
           							up_call == '0;
            						down_call == '0;
            						requested_floors == '0;
        							}
   							 }

   		constraint c_valid_calls {

        			up_call[floors_number-1] == 0;
        			down_call[0] == 0;
    						}					 

    	constraint c_valid_locations {

        			foreach (elevators_location[i]) { elevators_location[i] < floors_number; }
   							 }					

   		constraint c_calls {

        			foreach (up_call[i]) { 
        				up_call[i] dist {  1 :/ UP_CALL_ON_DIST, 0 :/ (100 - UP_CALL_ON_DIST) };
       									 }

       				foreach (down_call[i]) {
        			    down_call[i] dist { 1 :/ DOWN_CALL_ON_DIST, 0 :/ (100 - DOWN_CALL_ON_DIST) };
       									 }

   							}	
   		constraint c_requests {

       			 	foreach (requested_floors[i,j]) {
            			requested_floors[i][j] dist { 1 :/ REQUEST_ON_DIST, 0 :/ (100 - REQUEST_ON_DIST) };
     												 }
   							 }		

   		constraint c_doors_distribution {

        			foreach (doors_status[i]) {
            			doors_status[i] dist { 1 :/ DOOR_OPEN_ON_DIST, 0 :/ (100 - DOOR_OPEN_ON_DIST) };
       										 }
   										 }		

   		 // Constraint 7: Cannot press UP and DOWN at the same floor
    	constraint c_opposite_calls {

        			foreach (up_call[i]) { !(up_call[i] && down_call[i]); }

   									 }	

   		constraint c_no_consecutive_calls {

        			foreach (up_call[i]) {
            			
            			if (previous_call[i]) { 
            				up_call[i] == 0;
                			down_call[i] == 0;
           								 }
        							   }
   									}

   		function void post_randomize();

        previous_call = up_call | down_call;

    	endfunction
														 	

endclass
endpackage