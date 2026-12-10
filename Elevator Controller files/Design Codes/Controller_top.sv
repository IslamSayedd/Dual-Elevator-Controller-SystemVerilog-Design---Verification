module Controller_top ();

import const_pck::*;
import cvg_pck::*;

bit clk;

initial begin
	clk=0;
forever 
#100 clk = ~clk;

end

Elevator_interface intf (clk);
Controller DUT (intf);
Elevator_Controller_TB tb (intf);
Elevator_Monitor monitor (intf);


endmodule	