`timescale 1ns / 1ps
module Decode(
	input rst_i,
	input [32-1:0] 	instr_i,	
	output [1:0] WB1,
	output [2:0] M1,
	output [2:0] EX
	);
	
	//Internal Signals
	wire	[7-1:0]		opcode;
	wire 	[3-1:0]		funct3;
	reg	[8-1:0]		Ctrl_o;
	wire	[10-1:0]		temp;
	wire ALUsrc, MemtoReg, RegWrite, memread, memwrite, Branch;
	wire [1:0] ALUOp;

	assign opcode = instr_i[6:0];
	assign funct3 = instr_i[14:12];
	assign temp = {opcode, funct3};
	
	always @(*)begin
		if (~rst_i)begin
			Ctrl_o = 10'b0;
		end
		else begin
			casex(temp)
				10'b0010011000: Ctrl_o = 10'b10100000; //addi			
				10'b0110011000: Ctrl_o = 10'b00100010; //add
				10'b0110011000: Ctrl_o = 10'b00100010; //sub
				10'b0110011110: Ctrl_o = 10'b00100010; //or
				10'b0110011100: Ctrl_o = 10'b00100010; //xor
				10'b0110011111: Ctrl_o = 10'b00100010; //and 
				default: 		 Ctrl_o = 10'b0;
			endcase
		end
	end
	
	assign ALUsrc = Ctrl_o[7];
	assign MemtoReg = Ctrl_o[6];
	assign RegWrite = Ctrl_o[5];
	assign memread	= Ctrl_o[4];
	assign memwrite = Ctrl_o[3];
	assign Branch = Ctrl_o[2];
	assign ALUOp = Ctrl_o[1:0];
	
	assign WB1 = {RegWrite, MemtoReg};
	assign M1 = {Branch, memread, memwrite};
	assign EX = {ALUsrc, ALUOp};
endmodule
