module ALU8bit (
	input [3:0]Opcode, 
	input [7:0]A, B,
	input Cin, Bin,
	output wire [7:0] Result,
	output wire flagC,flagZ
	);
	parameter [3:0]	ADD=4'h0,ADDL=4'h1,
							SUB=4'h2,SUBL=4'h3,
							
							DEC=4'h4,INC=4'h5,
							TRN=4'h6,
							
							AND=4'h8,OR=4'h9,
							XOR=4'hA,NOT=4'hB,
							
							LS=4'hC,RS=4'hD;
	reg [8:0] REGS;
	assign {flagC, Result} = REGS;
	assign flagZ=(Result==8'b0);
	always @(Opcode or A or B or Cin or Bin)
	begin
		if(Opcode==ADD)begin
			REGS = A + B;
		end
		else if(Opcode==SUB)begin
			REGS = A - B;
		end
		
		else if(Opcode==ADDL)begin
			REGS = A + B + Cin;
		end
		else if(Opcode==SUBL)begin
			REGS = A - B - Bin;
		end
		
		else if(Opcode==INC)begin
			REGS = A + 1;
		end
		else if(Opcode==DEC)begin
			REGS = A - 1;
		end
		
		else if(Opcode==TRN)begin
			REGS = {1'b0,A} ;
		end
		
		else if(Opcode==AND)begin
			REGS={1'b0,A&B};
		end
		else if(Opcode==OR)begin
			REGS={1'b0,A|B};
		end
		else if(Opcode==XOR)begin
			REGS={1'b0,A^B};
		end
		else if(Opcode==NOT)begin
			REGS={1'b0,~A};
		end
		
		else if(Opcode==LS)begin
			REGS={A,1'b0};
		end
		else if(Opcode==RS)begin
			REGS={1'b0,A>>1};
		end
		else begin
			REGS=9'h0;
		end
		
	end
endmodule