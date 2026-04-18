`timescale 1ns / 1ps

module regforwardingunit(
	input [4:0] rs1, 
	input [4:0] rs2,
	input [4:0] rd,
	output reg regmux1op,
	output reg regmux2op
   );
	
	always @(*)begin
		if (rs1 == rd)begin
			regmux1op = 1'b1;
			regmux2op = 1'b0;
		end
		else if (rs2 == rd)begin
			regmux1op = 1'b0;
			regmux2op = 1'b1;
		end
		else begin
			regmux1op = 1'b0;
			regmux2op = 1'b0;
		end
	end
endmodule
