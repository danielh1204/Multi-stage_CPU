`timescale 1ns / 1ps

module mux_2to1(
    output reg [31:0] out,
    input [31:0] in0,
    input [31:0] in1,
	 input op
    );
	always @(*) begin
		case(op)
		1'b0: out = in0;
		1'b1: out = in1;
		endcase
	end
	
endmodule
