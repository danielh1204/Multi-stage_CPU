`timescale 1ns / 1ps

module IDEXreg(
	input clk_i,
	input rst_i,
	input [1:0] WB1,
	input [2:0] M1,
	input [2:0] EX,
	input [31:0] PCout2,
	input [31:0] ReadData1_1,
	input [31:0] ReadData2_1,
	input [31:0] shl_i1,
	input [31:0] instr,
	input [4:0] rd,
	input [4:0] rs1in,
	input [4:0] rs2in,
	output reg [1:0] WB2,
	output reg [2:0] M2,
	output reg ALUSrc,
	output reg [1:0] ALUOp,
	output reg [31:0] PCin3,
	output reg [31:0] ReadData1_2,
	output reg [31:0] ReadData2_2,
	output reg [31:0] shl_i2,
	output reg [31:0] aluopin,
	output reg [4:0] rd1,
	output reg [4:0] rs1,
	output reg [4:0] rs2
	);
	
	always@(posedge clk_i)begin
		if (~rst_i)begin
			WB2 <= 0;
			M2 <= 0;
			ALUSrc <= 0;
			ALUOp[1:0] <= 0;
			
			PCin3 <= 0;
			ReadData1_2 <= 0;
			ReadData2_2 <= 0;
			
			shl_i2 <= 0;
			aluopin <= 0;
			rd1 <= 0;
			rs1 <= 0;
			rs2 <= 0;
		end
		else begin
			WB2 <= WB1;
			M2 <= M1;
			ALUSrc <= EX[2];
			ALUOp[1:0] <= EX[1:0];
			
			PCin3 <= PCout2;
			ReadData1_2 <= ReadData1_1;
			ReadData2_2 <= ReadData2_1;
			
			shl_i2 <= shl_i1;
			aluopin <= instr;
			rd1 <= rd;
			rs1 <= rs1in;
			rs2 <= rs2in;			
		end
	end
endmodule
