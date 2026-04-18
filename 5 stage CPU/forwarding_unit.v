`timescale 1ns / 1ps

module forwarding_unit(
	input [4:0] exmem_regrd,
	input	[4:0] memwb_regrd,
	input exmem_regwrite, memwb_regwrite,
	input	[4:0] rs1, rs2,
	output reg [1:0] forwardA,
	output reg [1:0] forwardB
    );
	
	always@(*)begin
		if((exmem_regwrite) && (exmem_regrd!=0) && (exmem_regrd == rs1))begin
			forwardA = 2'b10;
		end
		else if ((memwb_regwrite) && (memwb_regrd != 0) && 
				  !((exmem_regwrite) && (exmem_regrd!=0) && (exmem_regrd == rs1)) && 
				  (memwb_regrd == rs1))begin
			forwardA = 2'b01;
		end
		else begin 
			forwardA = 2'b00;
		end
	end
	
	always @(*)begin
		if ((exmem_regwrite) && (exmem_regrd!=0) && (exmem_regrd == rs2))begin
			forwardB = 2'b10;
		end
		else if ((memwb_regwrite) && (memwb_regrd != 0) && 
				  !((exmem_regwrite) && (exmem_regrd!=0) && (exmem_regrd == rs2)) && 
				  (memwb_regrd == rs2))begin
			forwardB = 2'b01;	
		end
		else begin
			forwardB = 2'b00;
		end
	end
endmodule
