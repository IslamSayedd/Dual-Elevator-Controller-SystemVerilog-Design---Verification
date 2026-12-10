package cvg_pck ;
import const_pck ::*;

class Elevator_Coverage ;

	Elevator_transaction f = new ;

	covergroup Elevator_cvg ;

		rst_cp : coverpoint f.rst_n {
            bins reset_active = {0};
            bins reset_inactive = {1};
       				}

       	e1_door_cp : coverpoint f.doors_status[0] {
            bins door1_closed = {0};
            bins door1_open = {1};
        			}

        e2_door_cp : coverpoint f.doors_status[1] {
            bins door2_closed = {0};
            bins door2_open = {1};
        			}			 

        up_call_cp : coverpoint f.up_call {
            bins no_up_call = {6'b000000};
            bins one_or_more_up_calls = default;
        			}

        down_call_cp : coverpoint f.down_call {
            bins no_down_call = {6'b000000};
            bins one_or_more_down_calls = default;
        			}

        e1_request_cp : coverpoint f.requested_floors[0] {
            bins no_request_elev1 = {6'b000000};
            bins one_or_more_requests_elev1 = default;
        			}


        e2_request_cp : coverpoint f.requested_floors[1] {
            bins no_request = {6'b000000};
            bins one_or_more_requests = default;
        			}

        e1_location_cp : coverpoint f.elevators_location[0] {
            bins elev1_basement = {0};
            bins elev1_ground = {1};
            bins elev1_floor_1 = {2};
            bins elev1_floor_2 = {3};
            bins elev1_floor_3 = {4};
            bins elev1_floor_4 = {5};
        			}

        e2_location_cp : coverpoint f.elevators_location[1] {
            bins elev2_basement = {0};
            bins elev2_ground = {1};
            bins elev2_floor_1 = {2};
            bins elev2_floor_2 = {3};
            bins elev2_floor_3 = {4};
            bins elev2_floor_4 = {5};
        		}						

        e1_up_cp : coverpoint f.up[0] {
            bins low_up1 = {0};
            bins high_up1 = {1};
        		}

        e1_down_cp : coverpoint f.down[0] {
            bins low_down1 = {0};
            bins high_down1 = {1};
        		}

        e1_stop_cp : coverpoint f.stop[0] {
            bins low_stop1 = {0};
            bins high_stop1 = {1};
        		}

        e2_up_cp : coverpoint f.up[1] {
            bins low_up2 = {0};
            bins high_up2 = {1};
        		}

        e2_down_cp : coverpoint f.down[1] {
            bins low_down2 = {0};
            bins high_down2 = {1};
        		}

        e2_stop_cp : coverpoint f.stop[1] {
            bins low_stop2 = {0};
            bins high_stop2 = {1};
        		}		
	


		
	endgroup  





    function new();
        Elevator_cvg = new();
    endfunction


    function void sample_data(Elevator_transaction E_txn);
        this.f = E_txn;
        Elevator_cvg.sample();
    endfunction

endclass

endpackage