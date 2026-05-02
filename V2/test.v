module total(input a, input b, input enable,
	output [3:0] z1,
	output [3:0] z2,
	output [3:0] z3,
	output [3:0] z4);

	demux1 de1(.a(a),.b(b),.enable(enable),.z(z1));

	demux2 de2(.a(a),.b(b),.enable(enable),.z(z2));

	demux3 de3(.a(a),.b(b),.enable(enable),.z(z3));

	demux4 de4(.a(a),.b(b),.enable(enable),.z(z4));

endmodule

module test;

	reg a,b,enable;
	
	wire [3:0] z1, z2, z3, z4;

	total toa(	.a(a), .b(b), .enable(enable),
					.z1(z1), .z2(z2), .z3(z3), .z4(z4));
	
	initial begin

		$dumpfile("demux.vcd"); $dumpvars(0,test);

		enable = 0; a = 0; b = 0;

		#10 enable = 1;

		#10 a = 1;

		#10 b = 1;

		#10 a = 0;

		#10 enable = 0;

		$finish;

	end

endmodule