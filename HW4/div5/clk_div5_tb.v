module clk_div5_tb;

	reg 	clk_in;
	reg	reset;
	wire 	clk_out;

	ClockBy5 INST1(.clk(clk), .reset(reset), .clk_out(clk_out));

	initial
		clk_in= 1'b0; // Set clk_in to 0
	always
		#1 clk_in= ~clk_in; // Toggle clk_in every 2 time units
	initial
	begin
		reset = 1'b1;
			#2 reset = 1'b0;
		#180 reset = 1'b1;
		#2 reset = 1'b0;
	end
endmodule