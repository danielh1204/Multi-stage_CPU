`timescale 1ns/1ps

module Imm_Gen(
	input 		[31:0] instr_i,
	output reg	[31:0] Imm_Gen_o
	);
	wire [6:0] opcode;
	
	assign opcode = instr_i[6:0];
	always @(*)begin
		case(opcode)
		7'b1100011: Imm_Gen_o = {{21{instr_i[31]}}, instr_i[7], instr_i[30:25], instr_i[11:8]}; //B fromat
		7'b0010011: Imm_Gen_o = {{20{instr_i[31]}}, instr_i[31:20]}; // I format (addi)
		7'b0000011: Imm_Gen_o = {{20{instr_i[31]}}, instr_i[31:20]}; //load
		7'b0100011: Imm_Gen_o = {{20{instr_i[31]}}, instr_i[31:25], instr_i[11:7]}; //S format
		7'b1101111: Imm_Gen_o = {{13{instr_i[31]}}, instr_i[19:12], instr_i[20], instr_i[30:21]};//jal (J format)
		7'b1100111: Imm_Gen_o = {{20{instr_i[31]}}, instr_i[31:20]}; //jalr (I format)
		default:		Imm_Gen_o = 0;
		endcase		
	end
endmodule

/*if (opcode == 7'b1100011) begin
		Imm_Gen_o = {{21{instr_i[31]}}, instr_i[7], instr_i[30:25], instr_i[11:8]};
		end 
		
		else if (opcode == 7'b0010011) begin
		Imm_Gen_o = {{20{instr_i[31]}}, instr_i[31:20]};
		end
		
		else if (opcode == 7'b0000011)begin
		Imm_Gen_o = {{20{instr_i[31]}}, instr_i[31:20]};
		end
		
		else if (opcode == 7'b0100011)begin
		Imm_Gen_o = {{20{instr_i[31]}},instr_i[31:25], instr_i[11:7]};
		end
				
		else 
		Imm_Gen_o = 32'b0;*/
