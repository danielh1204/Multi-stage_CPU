`timescale 1ns / 1ps
module Decode(
	input [32-1:0] 	instr_i,	
	output wire [1:0]	Jump,
	output wire			Branch,
	output wire 		MemRead,
	output wire 		MemtoReg,
	output wire [1:0]	ALUOp,
	output wire 		MemWrite,
	output wire			ALUSrc,
	output wire			RegWrite
	);
	
	//Internal Signals
	wire	[7-1:0]		opcode;
	wire 	[3-1:0]		funct3;
	reg	[10-1:0]		Ctrl_o;
	wire	[10-1:0]		temp;

	assign opcode = instr_i[6:0];
	assign funct3 = instr_i[14:12];
	assign temp = {opcode, funct3};
	
	always @(*)begin
		casex(temp)
			10'b0010011000: Ctrl_o = 10'b1010000000; 
			10'b1101111xxx: Ctrl_o = 10'bxx10000001; 
			10'b1100011101: Ctrl_o = 10'b0x00010100; 
			10'b0100011010: Ctrl_o = 10'b1x00100000; 
			10'b1100011100: Ctrl_o = 10'b0x00010100; 
			10'b0000011010: Ctrl_o = 10'b1111000000; 
			10'b0010011100: Ctrl_o = 10'b1010000000; 
			10'b0110011000: Ctrl_o = 10'b0010001000;
			10'b1100111000: Ctrl_o = 10'bxx00000010; 
			default: 		 Ctrl_o = 10'b0;
		endcase
	end
	
	assign ALUSrc = Ctrl_o[9];
	assign MemtoReg = Ctrl_o[8];
	assign RegWrite = Ctrl_o[7];
	assign MemRead	= Ctrl_o[6];
	assign MemWrite = Ctrl_o[5];
	assign Branch = Ctrl_o[4];
	assign ALUOp = Ctrl_o[3:2];
	assign Jump = Ctrl_o[1:0];
	
endmodule
