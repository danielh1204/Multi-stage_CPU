`timescale 1ns / 1ps

module shiftleft1(
	input		[31:0]	shl_i,
	output	[31:0]	shl_o
    );
	 
	wire [31:0] x;
	
	assign x = shl_i;
	assign shl_o = x << 1;

endmodule
