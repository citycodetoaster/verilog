`timescale 1ns/1ps
module ALU8bit_test;

	reg [3:0]Opcode=4'h0;
	reg [7:0]A,B;
	reg Cin, Bin;
	
	wire [7:0] Result;
	wire FC,FZ;
	
	ALU8bit test(.Opcode(Opcode), .A(A), .B(B), .Cin(Cin), .Bin(Bin), .Result(Result), .flagC(FC), .flagZ(FZ))	;
	
	always
		#10
		Opcode=Opcode+1;
	initial
	begin
		$dumpfile("demux.vcd"); $dumpvars(0,ALU8bit_test);
		A=8'h1A;B=8'h3A;Cin=1'b1;Bin=1'b1;#200;$finish;

	end
	
	
endmodule