module FourBitFullAdd_tb;
    reg [3:0] A, B;
    reg carry_in;
    wire [3:0] sum;
    wire carry_out;

    FourBitFullAdd test(.A(A), .B(B), .carry_in(carry_in), .sum(sum), .carry_out(carry_out));

    initial begin
			$dumpfile("FourBitFullAdd_tb.vcd");
			$dumpvars(0, FourBitFullAdd_tb);
			A = 4'b1010; B = 4'b0101; carry_in = 0; #10;
			A = 4'b0101; B = 4'b0011; carry_in = 0; #10;
			A = 4'b1111; B = 4'b0001; carry_in = 0; #10;
			
			A = 4'b1010; B = 4'b0101; carry_in = 1; #10;
			A = 4'b0101; B = 4'b0011; carry_in = 1; #10;
			A = 4'b1111; B = 4'b0001; carry_in = 1; #10;
			
			$finish;
    end
endmodule