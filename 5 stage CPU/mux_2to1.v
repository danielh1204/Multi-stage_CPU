`timescale 1ns / 1ps

module mux_2to1(
	 input rst_i,
    input [31:0] in0,
    input [31:0] in1,
	 input op,
	 output reg [31:0] out
    );
	always @(*) begin
		if (rst_i)begin
			case(op)
				1'b0: out = in0;
				1'b1: out = in1;
			endcase
		end
		else
			out = 32'b0;
	end
endmodule
