`timescale 1ns / 1ps
 
module ALUcontrol(
	input 		[31:0]	instr,
	input 		[1:0]		ALUOp,
	output reg 	[3:0]		ALUCO 
    );

	wire [5:0] ALUin;
	assign ALUin = {ALUOp, instr[30], instr[14:12]};

	always @(*) begin
		casex(ALUin)
		//B format
		6'b01x000: ALUCO = 4'b0110; //beq
		6'b01x001: ALUCO = 4'b1110; //bne
		6'b01x100: ALUCO = 4'b0101; //blt
		6'b01x101: ALUCO = 4'b1010; //bge
		
		//R format
		6'b100000: ALUCO = 4'b0010; //add
		6'b101000: ALUCO = 4'b0110; //sub
		6'b100111: ALUCO = 4'b0000; //and
		6'b100110: ALUCO = 4'b0001; //or
		6'b100100: ALUCO = 4'b1111; //xor
		//6'b10x010: ALUCO = 4'b0111;
		//6'b100001: ALUCO = 4'b1101; 
		//6'b10x101: ALUCO = 4'b1001; 
		
		//I format
		6'b00x010: ALUCO = 4'b0010; //load, store
		6'b00x000: ALUCO = 4'b0010; //addi
		6'b00x100: ALUCO = 4'b1111; //xori
				
		default:   ALUCO = 4'b0000;
		endcase
	end
	
endmodule

	