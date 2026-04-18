`timescale 1ns/1ps

module ALU(
	input                   rst_n,         // negative reset            (input)
	input	     [32-1:0]	src1,          // 32 bits source 1          (input)
	input	     [32-1:0]	src2,          // 32 bits source 2          (input)
	input 	  [4-1:0] 	ALU_control,   // 4 bits ALU control input  (input)
	output             zero,          // 1 bit when the output is 0, zero must be set (output)
	output reg signed  [32-1:0]	result        // 32 bits result            (output)
	);

	assign zero =	(
						((ALU_control == 4'b0110) && (result == 0)) || 
						((ALU_control == 4'b1110) && (result != 0)) || 
						((ALU_control == 4'b1010) && (result >= 0)) ||
						((ALU_control == 4'b0101) && (result < 0))
						);
	
	always @(*) begin
		case(ALU_control)
			4'b0000: result = src1 & src2;
			4'b0001: result = src1 | src2;
			4'b0010: result = src1 + src2;
			4'b0110: result = src1 - src2;
			4'b1111: result = src1 ^ src2;
			default: result = 0;
		endcase
	end

endmodule
