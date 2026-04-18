`timescale 1ns / 1ps

module Simple_Single_CPU(
	input clk_i, 
	input rst_i
	);
	wire  Branch, MemRead, MemtoReg, MemWrite, ALUSrc, RegWrite; 
	wire	zero,PCSrc;
	wire 	[1:0] Jump;	
	wire 	[1:0] ALUOp;	
	wire 	[31:0] instr; 
	wire 	[31:0] PCin;
	wire 	[31:0] PCout;	
	wire 	[31:0] Add4out;	
	wire 	[31:0] alumuxout;	
	wire	[31:0] branchmuxout;
	wire	[31:0] shl_o;
	wire 	[31:0] AddBout;
	wire 	[31:0] ReadData1; 
	wire 	[31:0] readdata;
	wire 	[31:0] RegWData; 
	wire 	[31:0] shl_i;
	wire 	[31:0] ReadData2;
	wire 	[3:0]	ALUcontrol_o;
	wire 	[31:0]memmuxout;
	wire 	[31:0]aluresult;
	
	//assign PCSrc = Branch & zero;
	and andb (PCSrc, Branch, zero);
	ProgramCounter PC	(
							.clk_i(clk_i),
							.rst_i(rst_i),
							.pc_i(PCin[31:0]),
							.pc_o(PCout[31:0])
							);
	Instr_Memory InstrMem	(
									.addr_i(PCout[31:0]),
									.instr_o(instr[31:0])
									);
	Reg_File RF (	
					.clk_i(clk_i), 
					.rst_i(rst_i), 
					.RSaddr_i(instr[19:15]), 
					.RTaddr_i(instr[24:20]), 
					.RDaddr_i(instr[11:7]), 
					.RDdata_i(RegWData[31:0]), 
					.RegWrite_i(RegWrite), 
					.RSdata_o(ReadData1[31:0]), 
					.RTdata_o(ReadData2[31:0])	
					);
	Imm_Gen 	immgen	(
							.instr_i(instr[31:0]),
							.Imm_Gen_o(shl_i[31:0])
							);
	mux_2to1 alumux 	(
							.out(alumuxout[31:0]),
							.in0(ReadData2[31:0]),
							.in1(shl_i[31:0]),
							.op(ALUSrc)
							);
	mux_2to1 branchmux	(
								.out(branchmuxout[31:0]),
								.in0(Add4out[31:0]),
								.in1(AddBout[31:0]),
								.op(PCSrc)
								);
	mux_2to1 memmux	(
							.out(memmuxout),
							.in0(aluresult),
							.in1(readdata),
							.op(MemtoReg)
							);
	ALU ALU1(
				.rst_n(rst_i),
				.src1(ReadData1[31:0]),
				.src2(alumuxout[31:0]),
				.ALU_control(ALUcontrol_o[3:0]),
				.result(aluresult[31:0]),
				.zero(zero)
				);
	ALUcontrol	ALUc	(
							.instr(instr[31:0]),
							.ALUOp(ALUOp[1:0]),
							.ALUCO(ALUcontrol_o[3:0])
							);
	Adder Add4	(
					.src1_i(PCout[31:0]),
					.src2_i(32'b100),
					.sum_o(Add4out[31:0])
					);
	Adder	AddB	(
					.src1_i(PCout[31:0]),
					.src2_i(shl_o[31:0]),
					.sum_o(AddBout[31:0])
					);
	shiftleft1 shifer	(
							.shl_i(shl_i[31:0]),
							.shl_o(shl_o[31:0])
							);
	Decode Dec	(
					instr,
					Jump,
					Branch,
					MemRead,
					MemtoReg,
					ALUOp[1:0],
					MemWrite,
					ALUSrc,
					RegWrite
					);
	Data_Memory Data_Memory	(
									clk_i,
									aluresult,
									ReadData2,
									MemRead,
									MemWrite,
									readdata
									);
	jumpmux jm0	(
					branchmuxout,
					shl_o,
					ReadData1,
					Jump,
					PCin
					);
	jumpmux jm1	(
					memmuxout,
					Add4out,
					32'b0,
					Jump,
					RegWData
					);
endmodule
