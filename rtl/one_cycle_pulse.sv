module one_cycle_pulse(rst, clk, ce, i, o);
input rst;
input clk;
input ce;
input i;
output o;

reg i1;
always_ff @(posedge clk)
begin
	if (ce)
		i1 <= i;
end

assign o = i ^ i1;

endmodule
