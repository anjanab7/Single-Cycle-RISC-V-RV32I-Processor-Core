module register_file (
    input clk,
    input we3,
    input [4:0] a1,
    input [4:0] a2,
    input [4:0] a3,
    input [31:0] wd3,
    output [31:0] rd1,
    output [31:0] rd2
);
    reg [31:0] registers [0:31];
    integer i;

    initial begin
        for (i=0; i<32; i=i+1)
            registers[i] = 32'b0;
    end

    assign rd1 = (a1 == 5'd0) ? 32'b0 : registers[a1];
    assign rd2 = (a2 == 5'd0) ? 32'b0 : registers[a2];

    always @(posedge clk) begin
        if (we3 && (a3 != 5'd0))
            registers[a3] <= wd3;
        registers[0] <= 32'b0;
    end
endmodule

