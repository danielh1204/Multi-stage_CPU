`timescale 1ns/1ps

module Imm_Gen(
	input 		[31:0] instr_i,
	output reg	[31:0] Imm_Gen_o
	);
	wire [6:0] opcode;
	
	assign opcode = instr_i[6:0];
	always @(*)begin
		case(opcode)
		7'b0010011: Imm_Gen_o = {{20{instr_i[31]}}, instr_i[31:20]}; // I format (addi)
		default:		Imm_Gen_o = 0;
		endcase		
	end
endmodule

