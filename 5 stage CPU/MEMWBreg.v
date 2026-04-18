`timescale 1ns / 1ps

module MEMWBreg(
	input clk_i,
	input rst_i,
	input [1:0] WB3,
	input [31:0] memreaddata_i, aluresult_i,
	input [4:0] regrd_i,
   output reg regwrite_o, memtoreg_o,
	output reg [31:0] memreaddata_o, aluresult_o,
	output reg [4:0] regrd_o
	);
	
	always@ (posedge clk_i)begin
		if (~rst_i)begin
			regwrite_o <= 0;
			memtoreg_o <= 0;
			memreaddata_o <= 0;
			aluresult_o <= 0;
			regrd_o <= 0;
		end
		else begin
			regwrite_o <= WB3[1];
			memtoreg_o <= WB3[0];
			memreaddata_o <= memreaddata_i;
			aluresult_o <= aluresult_i;
			regrd_o <= regrd_i;
		end
	end
endmodule
