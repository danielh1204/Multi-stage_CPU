`timescale 1ns / 1ps

module IFIDreg(
	input clk_i,
	input rst_i,
	input [31:0] PCout_i,
	input [31:0] isntr_i,
	output reg [31:0] PCout_o,
	output reg [31:0] instr_o
   );
	
	always@(posedge clk_i) begin
		if (~rst_i)begin
			PCout_o <= 0;
			instr_o <= 0;
		end
		else begin
			PCout_o <= PCout_i;
			instr_o <= isntr_i;
		end
	end
endmodule
