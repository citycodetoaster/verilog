module demux1(
	input a,
	input b,
	input enable,
	output wire [3:0]z);
	
	wire abar,bbar;
	not v0(abar,a),v1(bbar,b);
	and n0(z[0],enable,abar,bbar);
	and n1(z[1],enable,a,bbar);
	and n2(z[2],enable,abar,b);
	and n3(z[3],enable,a,b);
endmodule


module demux2(
	input a,
	input b,
	input enable,
	output wire [3:0]z);
	
	assign z[0] =	enable &	~a & ~b;
	assign z[1] = 	enable &  a	& ~b;
	assign z[2] =	enable & ~a &	b;
	assign z[3] =	enable &	 a	&	b;

endmodule

module demux3(
	input a,
	input b,
	input enable,
	output reg [3:0]z);
	
	always @(a or b or enable)

		case ({enable,b,a})

			default: z = 4'b0000;
			3'b100: z=4'b0001;
			3'b101: z=4'b0010;
			3'b110: z=4'b0100;
			3'b111: z=4'b1000;

		endcase

endmodule

module demux4(
	input a,
	input b,
	input enable,
	output reg [3:0]z);
	
	always @(*)
		z=4'b0001 << {b,a} << (enable?0:4);
endmodule