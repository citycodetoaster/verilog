Module Add_half(sum, c_out, a, b);
	input a,b;
	output sum, c_out;
	wire c_out_bar;
	xor xl(sum,a,b);
	nand nl(c_cout_bar, a, b);
	not(c_out, c_out_bar);
endmodule	