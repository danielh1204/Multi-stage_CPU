`timescale 1ns / 1ps

module EXMEMreg(
   input clk_i,
	input rst_i,
	input [1:0] WB2,
	input [2:0] M2,
	input [31:0] AddBout1,
	input zero1,
	input [31:0] ALUresult1,
	input [31:0] ALUin1,
	input [4:0] rd1,
	output reg [1:0] WB3,
	output reg branch,
	output reg memread,
	output reg memwrite,
	output reg [31:0] AddBout2,
	output reg zero2,
	output reg [31:0] ALUresult2,
	output reg [31:0] ALUin2,
	output reg [4:0] rd2
	);
	
	always@(posedge clk_i)begin
		if (~rst_i)begin
			WB3 <= 0;
			branch <= 0;
			memread <= 0;
			memwrite <= 0;
			AddBout2 <= 0;
			zero2 <= 0;
			ALUresult2 <= 0;
			ALUin2 <= 0;
			rd2 <= 0;
		end
		else begin
			WB3 <= WB2;
			branch <= M2[2];
			memread <= M2[1];
			memwrite <= M2[0];
			AddBout2 <= AddBout1;
			zero2 <= zero1;
			ALUresult2 <= ALUresult1;
			ALUin2 <= ALUin1;
			rd2 <= rd1;
		end
	end
endmodule
