module ClockBy5(input clk,input reset,output reg clk_out);
	reg [2:0] pos_count;
   reg [2:0] neg_count;
	reg [3:0] count;
   always @(posedge clk) begin
		if (reset)
			pos_count <= 1;
      else if (pos_count == 5)
         pos_count <= 1;
      else
         pos_count <= pos_count + 1;
   end

   always @(negedge clk) begin
      if (reset)
         neg_count <= 1;
      else if (neg_count == 5)
         neg_count <= 1;
      else
         neg_count <= neg_count + 1;
   end

   always @(*) begin
		count=pos_count+neg_count;
		if(count<6)begin clk_out = 1'b1;end
		else if(count==6&&pos_count==5)begin clk_out = 1'b1;end
		else if(count <11)begin clk_out = 1'b0;end
   end
endmodule