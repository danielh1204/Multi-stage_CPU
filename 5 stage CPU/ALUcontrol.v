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
		//R format
		6'b100000: ALUCO = 4'b0010; //add
		6'b101000: ALUCO = 4'b0110; //sub
		6'b100111: ALUCO = 4'b0000; //and
		6'b100110: ALUCO = 4'b0001; //or
		6'b100100: ALUCO = 4'b1111; //xor
		//I format
		6'b00x000: ALUCO = 4'b0010; //addi				
		default:   ALUCO = 4'b0000;
		endcase
	end
endmodule

	 /*
	always @(*) begin
		if (ALUOp == 2'b00) begin			 
			ALUCO = 4'b0010;			
		end
		
		else if (ALUOp[0] == 1) begin	
			ALUCO = 4'b0110;
		end
		
		else if (ALUOp[1] == 1) begin 	//R format
			if (instr[30] == 0 && instr[14:12] == 3'b000) begin	
			ALUCO = 4'b0010;
			end
			
			else if (instr[30] == 1 && instr[14:12] == 3'b000) begin
			ALUCO = 4'b0110;
			end
			
			else if (instr[30] == 0 && instr[14:12] == 3'b111) begin
			ALUCO = 4'b0000;
			end
			
			else if (instr[30] == 0 && instr[14:12] == 3'b110) begin //or
			ALUCO = 4'b0001;
			end
			
			else if (instr[30] == 0 && instr[14:12] == 3'b100) begin //xor
			ALUCO = 4'b1111;
			end
		end
	end
*/