module FullAdd(input A, input B, input carry_in, output sum, output carry_out);

	assign sum= A^B^carry_in;
	assign carry_out= (A&B)|(A&carry_in)|(B&carry_in);
endmodule

module FourBitFullAdd(
    input [3:0] A,
    input [3:0] B,
    input carry_in,
    output [3:0] sum,
    output carry_out
);
    wire c1, c2, c3;

    FullAdd FA0(A[0], B[0], carry_in, sum[0], c1);
    FullAdd FA1(A[1], B[1], c1, sum[1], c2);
    FullAdd FA2(A[2], B[2], c2, sum[2], c3);
    FullAdd FA3(A[3], B[3], c3, sum[3], carry_out);
endmodule