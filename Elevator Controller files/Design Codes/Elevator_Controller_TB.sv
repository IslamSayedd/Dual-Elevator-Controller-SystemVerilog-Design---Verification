import const_pck::*;
import cvg_pck::*;

module Elevator_Controller_TB (Elevator_interface.TEST intf);

Elevator_transaction tr = new() ;
Elevator_Coverage cov = new();


initial 
	begin

      	intf.rst_n              = 0;
        intf.up_call            = '0;
        intf.down_call          = '0;
        intf.requested_floors   = '0;
        intf.elevators_location = '0;
        intf.doors_status       = '0;

        @(negedge intf.clk);
        @(negedge intf.clk);

        intf.rst_n = 1;

        for (int i = 0; i < 100000; i++) 
        	begin
            	@(negedge intf.clk);

            	assert(tr.randomize()) else $fatal(1, "Transaction randomization failed!");

            	intf.rst_n              = tr.rst_n;
            	intf.up_call            = tr.up_call;
            	intf.down_call          = tr.down_call;
            	intf.requested_floors   = tr.requested_floors;
            	intf.elevators_location = tr.elevators_location;
            	intf.doors_status       = tr.doors_status;

             	@(posedge intf.clk);

            	tr.up   = intf.up;
            	tr.down = intf.down;
            	tr.stop = intf.stop;

            	cov.sample_data(tr);

       		end

        $display("======================================");
        $display("Elevator Controller Test Completed!");
        $display("======================================");

        $stop;
    end	

endmodule