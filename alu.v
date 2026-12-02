module alu (
    input  [31:0] A,
    input  [31:0] B,
    input  [2:0]  ALUControl,
    output reg [31:0] Result,
    output Zero,
    output reg Cout
);
    always @(*) begin
        Result = 32'b0;
        Cout   = 1'b0;
        case (ALUControl)
            3'b000: {Cout, Result} = {1'b0, A} + {1'b0, B};
            3'b001: Result = A - B;
            3'b010: Result = A & B;
            3'b011: Result = A | B;
            3'b101: Result = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;
            default: begin Result = 32'b0; Cout = 1'b0; end
        endcase
    end
    assign Zero = (Result == 32'b0);
endmodule
