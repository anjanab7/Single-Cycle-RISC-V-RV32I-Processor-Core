module control_unit (
    input [6:0] op,
    input [2:0] funct3,
    input       funct7_5,
    output       RegWrite,
    output [1:0] ImmSrc,
    output       ALUSrc,
    output       MemWrite,
    output       ResultSrc,
    output       Branch,
    output [2:0] ALUControl
);
    wire [1:0] ALUOp;

    main_decoder md (
        .op(op), .RegWrite(RegWrite), .ImmSrc(ImmSrc),
        .ALUSrc(ALUSrc), .MemWrite(MemWrite),
        .ResultSrc(ResultSrc), .Branch(Branch), .ALUOp(ALUOp)
    );

    alu_decoder ad (
        .ALUOp(ALUOp), .funct3(funct3),
        .funct7_5(funct7_5), .ALUControl(ALUControl)
    );
endmodule
