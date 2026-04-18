`timescale 1ns / 1ps

module jumpmux(
	input [31:0]	jm_i0,
	input [31:0]	jm_i1,
	input [31:0]	jm_i2,
	input [1:0]	op,
	output reg	[31:0]	jm_o
	);
	always @(*)begin
		case(op)
			2'b00: jm_o = jm_i0;
			2'b01: jm_o = jm_i1;
			2'b10: jm_o = jm_i2;
		endcase
	end

endmodule
