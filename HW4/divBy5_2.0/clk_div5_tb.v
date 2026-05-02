`timescale 1ns/100ps
module clk_div5_tb;

	reg 	clk_in;
	reg	reset;
	wire 	clk_out;

	ClockBy5 INST1(.clk(clk_in), .reset(reset), .clk_out(clk_out));

	initial begin
			clk_in= 1'b0; // Set clk_in to 0
		end
	always
		#5 clk_in= ~clk_in; // Toggle clk_in every 2 time units
	initial begin
		reset = 1'b1;
		#10 reset = 1'b0;
		end
		
	initial
		begin
			$dumpfile("clk_div5_tb.vcd");
			$dumpvars(0,clk_div5_tb);
		end
endmodule