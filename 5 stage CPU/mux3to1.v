`timescale 1ns / 1ps

module mux3to1(
	 input rst_i,
    input [31:0] in0,
    input [31:0] in1,
	 input [31:0] in2,
	 input [1:0] op,
	 output reg [31:0] out
    );
	always @(*) begin
		if (rst_i)begin
			case(op)
			2'b00: out = in0;
			2'b01: out = in1;
			2'b10: out = in2;
			endcase
		end
		else out = 32'b0; 			
	end
endmodule
