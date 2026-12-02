module data_memory #(
    parameter MEM_BYTES = 256
) (
    input         CLK,
    input         WE,
    input  [31:0] A,
    input  [31:0] WD,
    output [31:0] RD
);
    reg [7:0] mem [0:MEM_BYTES-1];
    integer i;

    // Little-endian, combinational word read.
    assign RD = {mem[A+32'd3], mem[A+32'd2], mem[A+32'd1], mem[A]};

    // Little-endian, synchronous word write.
    always @(posedge CLK) begin
        if (WE) begin
            mem[A]       <= WD[7:0];
            mem[A+32'd1] <= WD[15:8];
            mem[A+32'd2] <= WD[23:16];
            mem[A+32'd3] <= WD[31:24];
        end
    end

    initial begin
        for (i=0; i<MEM_BYTES; i=i+1)
            mem[i] = 8'h00;
    end
endmodule
