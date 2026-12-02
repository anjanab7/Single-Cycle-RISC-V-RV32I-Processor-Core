module main_decoder (
    input [6:0] op,
    output reg       RegWrite,
    output reg [1:0] ImmSrc,
    output reg       ALUSrc,
    output reg       MemWrite,
    output reg       ResultSrc,
    output reg       Branch,
    output reg [1:0] ALUOp
);
    always @(*) begin
        RegWrite  = 1'b0;
        ImmSrc    = 2'b00;
        ALUSrc    = 1'b0;
        MemWrite  = 1'b0;
        ResultSrc = 1'b0;
        Branch    = 1'b0;
        ALUOp     = 2'b00;

        case (op)
            7'b0000011: begin // LW
                RegWrite=1'b1; ImmSrc=2'b00; ALUSrc=1'b1;
                ResultSrc=1'b1; ALUOp=2'b00;
            end
            7'b0100011: begin // SW
                ImmSrc=2'b01; ALUSrc=1'b1;
                MemWrite=1'b1; ALUOp=2'b00;
            end
            7'b0110011: begin // R type
                RegWrite=1'b1; ALUSrc=1'b0; ALUOp=2'b10;
            end
            7'b1100011: begin // BEQ
                ImmSrc=2'b10; ALUSrc=1'b0;
                Branch=1'b1; ALUOp=2'b01;
            end
            default: begin
                RegWrite=1'b0; MemWrite=1'b0; Branch=1'b0;
            end
        endcase
    end
endmodule
