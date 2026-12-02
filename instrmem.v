module instruction_memory (
    input  [31:0] A,
    output reg [31:0] RD
);
    // Word-addressed ROM. PC is byte-addressed; bits [9:2] select a word.
    // Program is the exact four-instruction sample in Experiment 6.
    always @(*) begin
       case (A[9:2])  //type your instructions here
            8'd0: RD = 32'hFFC4A303; // lw  x6, -4(x9)
            8'd1: RD = 32'hFFC6A203; // lw  x4, -4(x13)
            8'd2: RD = 32'hFFC8A283; // lw  x5, -4(x17)
            8'd3: RD = 32'h00620333; // add x6,x4,x6
            8'd4: RD = 32'h006283B3; // add x7,x5,x6
            8'd5: RD = 32'hFE78AE23; // sw  x7, -4(x17)
            default: RD = 32'h00000013; // NOP (addi x0,x0,0)
        endcase
    end
endmodule
