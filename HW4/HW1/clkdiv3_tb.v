`timescale 1ns/100ps
module clkdiv3_tb;
	reg clk,reset;
	wire clk_out;
	
	ClockBy3 INST (clk,reset,clk_out);
	
	initial
		clk=1'b0;
	always
		#5 clk=~clk;
	initial
		begin
			#5 reset=1'b1;
			#10 reset=1'b0;
			#500 $finish;
		end
	initial
		begin
			$dumpfile("clkdiv3_tb.vcd");
			$dumpvars(0,clkdiv3_tb);
		end
endmodule