module processor (
    input clk,
    input rst,
    output [31:0] pc_out,
    output [31:0] instr_out,
    output [31:0] alu_result_out
);
    reg [31:0] PC;
    wire [31:0] Instr;
    wire [31:0] PCPlus4;
    wire [31:0] PCTarget;
    wire [31:0] RD1, RD2;
    wire [31:0] ImmExt;
    wire [31:0] SrcB;
    wire [31:0] ALUResult;
    wire [31:0] ReadData;
    wire [31:0] Result;
    wire Zero;

    wire RegWrite, ALUSrc, MemWrite, ResultSrc, Branch;
    wire [1:0] ImmSrc;
    wire [2:0] ALUControl;

    assign PCPlus4 = PC + 32'd4;
    assign PCTarget = PC + ImmExt;
    assign SrcB = ALUSrc ? ImmExt : RD2;
    assign Result = ResultSrc ? ReadData : ALUResult;

    instruction_memory imem (.A(PC), .RD(Instr));

    control_unit cu (
        .op(Instr[6:0]),
        .funct3(Instr[14:12]),
        .funct7_5(Instr[30]),
        .RegWrite(RegWrite),
        .ImmSrc(ImmSrc),
        .ALUSrc(ALUSrc),
        .MemWrite(MemWrite),
        .ResultSrc(ResultSrc),
        .Branch(Branch),
        .ALUControl(ALUControl)
    );

    register_file regfile (
        .clk(clk),
        .we3(RegWrite),
        .a1(Instr[19:15]),
        .a2(Instr[24:20]),
        .a3(Instr[11:7]),
        .wd3(Result),
        .rd1(RD1),
        .rd2(RD2)
    );

    imm_ext extend_unit (
        .Instr(Instr), .ImmSrc(ImmSrc), .ImmExt(ImmExt)
    );

    alu alu_unit (
        .A(RD1), .B(SrcB), .ALUControl(ALUControl),
        .Result(ALUResult), .Zero(Zero), .Cout()
    );

    data_memory #(.MEM_BYTES(256)) dmem (
        .CLK(clk), .WE(MemWrite), .A(ALUResult),
        .WD(RD2), .RD(ReadData)
    );

    always @(posedge clk) begin
        if (rst)
            PC <= 32'b0;
        else if (Branch && Zero)
            PC <= PCTarget;
        else
            PC <= PCPlus4;
    end

    assign pc_out = PC;
    assign instr_out = Instr;
    assign alu_result_out = ALUResult;
endmodule


