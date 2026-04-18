`timescale 1ns / 1ps

module Pipeline_CPU(
	input clk_i, 
	input rst_i
	);
	//stage 1
	wire [31:0] PCin, PCout1, Add4out, instmem, AddBout2;
	wire PCsrc;
	//stage 2
	wire [31:0] PCout2, instr, ReadData1_1, ReadData2_1, shl_i1, RegWData, regmux1out, regmux2out;
	wire [4:0] rd3;
	wire [1:0] WB1;
	wire [2:0] M1, EX;
	wire regmux1op, regmux2op;
	//stage 3
	wire [1:0] WB2, ALUOp, forwardA, forwardB;	
	wire [2:0] M2;
	wire ALUSrc, zero1;
	wire [31:0] PCin3, AddBout1, shl_o, shl_i2, ReadData1_2, ReadData2_2, ALUin, ALUresult1;
	wire [31:0] alumuxout, aluopin, ALUin1;
	wire [3:0] ALUcontrol_o;
	wire [4:0] rd1, rs1, rs2;
	//stage 4
	wire [1:0] WB3;
	wire Branch, zero2, memwrite, memread;
	wire [31:0] readdata1, ALUresult2, ALUin2;
	wire [4:0] rd2;
	//stage 5
	wire [31:0] readdata2, ALUresult3;
	wire memtoreg, Regwrite;
	
	//stage 1
	mux_2to1 branchmux	(
								rst_i,
								Add4out,
								AddBout2,
								PCsrc,
								PCin
								);
	ProgramCounter PC	(
							.clk_i(clk_i),
							.rst_i(rst_i),
							.pc_i(PCin[31:0]),
							.pc_o(PCout1[31:0])
							);
	Adder Add4	(
					.src1_i(PCout1[31:0]),
					.src2_i(32'b100),
					.sum_o(Add4out[31:0])
					);
	Instr_Memory InstrMem	(
									.addr_i(PCout1[31:0]),
									.instr_o(instmem[31:0])
									);
	IFIDreg	IFID	(
						clk_i,	rst_i,
						PCout1,
						instmem,	PCout2,
						instr
						);
	//stage 2
	Decode Dec	(
					rst_i,
					instr,	WB1,
					M1,		EX
					);
	Reg_File RF (	
					.clk_i(clk_i),					.rst_i(rst_i), 
					.RSaddr_i(instr[19:15]),	.RTaddr_i(instr[24:20]), 
					.RDaddr_i(rd3),				.RDdata_i(RegWData[31:0]), 
					.RegWrite_i(Regwrite),		.RSdata_o(ReadData1_1[31:0]), 
					.RTdata_o(ReadData2_1[31:0])	
					);
	mux_2to1 regmux1 (
							rst_i,
							ReadData1_1,
							RegWData,
							regmux1op,
							regmux1out
							);
	mux_2to1 regmux2 (
							rst_i,
							ReadData2_1,
							RegWData,
							regmux2op,
							regmux2out
							);
	Imm_Gen 	immgen	(
							.instr_i(instr[31:0]),
							.Imm_Gen_o(shl_i1[31:0])
							);
	regforwardingunit regFU (
									instr[19:15],
									instr[24:20],
									rd3,
									regmux1op,
									regmux2op
									);
	IDEXreg IDEX	(
						clk_i,			rst_i,
						WB1, 
						M1, 				EX,
						PCout2,			regmux1out, 
						regmux2out,		shl_i1,
						instr, 			instr[11:7],
						instr[19:15],	instr[24:20],
						WB2,				M2,
						ALUSrc, 			ALUOp,
						PCin3,			ReadData1_2,
						ReadData2_2,	shl_i2,
						aluopin,			rd1,
						rs1,				rs2
						);
	//stage 3
	shiftleft1 shifer	(
							.shl_i(shl_i2[31:0]),
							.shl_o(shl_o[31:0])
							);
	Adder	AddB	(
					.src1_i(PCin3[31:0]),
					.src2_i(shl_o[31:0]),
					.sum_o(AddBout1[31:0])
					);
	mux3to1	mux3_1	(
							rst_i,
							ReadData1_2,	RegWData,
							ALUresult2,		forwardA,
							ALUin
							);
	mux3to1	mux3_2	(
							rst_i,
							alumuxout,	RegWData,
							ALUresult2,	forwardB,
							ALUin1
							);
	ALU ALU1(
				rst_i,			ALUin[31:0],
				ALUin1[31:0],	ALUcontrol_o[3:0],
				zero1,			ALUresult1[31:0]
				);
	mux_2to1 alumux 	(
							rst_i,
							ReadData2_2[31:0],
							shl_i2[31:0],
							ALUSrc,
							alumuxout[31:0]
							);
	ALUcontrol	ALUc	(
							.instr(aluopin[31:0]),
							.ALUOp(ALUOp[1:0]),
							.ALUCO(ALUcontrol_o[3:0])
							);
	forwarding_unit FU(
							rd2,			rd3,
							WB3[1],		Regwrite,
							rs1,			rs2,
							forwardA,	forwardB
							);
	EXMEMreg EXMEM(
						clk_i,		rst_i,
						WB2,			M2,
						AddBout1,	zero1,		
						ALUresult1,	ALUin1,
						rd1,			WB3,
						Branch,		memread,
						memwrite,	AddBout2,
						zero2,		ALUresult2,
						ALUin2,		rd2
						);
	//stage 4
	assign PCsrc = Branch & zero2;
	Data_Memory Data_Memory	(
									clk_i,
									ALUresult2,
									ALUin2,
									memread,
									memwrite,
									readdata1
									);									
	MEMWBreg MEMWB (
						clk_i,		rst_i,
						WB3,
						readdata1,	ALUresult2,
						rd2,			Regwrite,
						memtoreg,	readdata2,
						ALUresult3,	rd3
						);
	//stage 5
	mux_2to1 memmux	(
							rst_i,
							ALUresult3,
							readdata2,
							memtoreg,
							RegWData
							);
endmodule
