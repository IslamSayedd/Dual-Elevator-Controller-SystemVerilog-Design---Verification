import const_pck::*;
import cvg_pck::*;

module Elevator_Monitor (Elevator_interface.MONITOR intf);

Elevator_transaction tr = new() ;
Elevator_Coverage cvg = new();

    initial 
        begin

        forever 
            begin

            @(negedge intf.clk);

            tr.rst_n = intf.rst_n;
            tr.up_call = intf.up_call;
            tr.down_call = intf.down_call;
            tr.requested_floors = intf.requested_floors;
            tr.elevators_location = intf.elevators_location;
            tr.doors_status = intf.doors_status;

            @(posedge intf.clk);
            #1;

            tr.up = intf.up;
            tr.down = intf.down;
            tr.stop = intf.stop;

            cvg.sample_data(tr);
      
            end
        end

endmodule	