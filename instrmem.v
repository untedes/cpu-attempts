module instrmem
(
    input wire clock, reset,
    input wire [31:0] current_pc,
    input wire valid,
    output reg [31:0] inst,
    output reg ready
);
    
    reg [31:0] inst_mem [0:4095];
    reg [31:0] ff1;

    initial begin
        // For loading instructions from a separate file.
    end

    always @(posedge clock) begin
        if (reset) begin
            ready <= 1'b0;
        end
        else begin
            ready <= 1'b0;

            if (valid && !ready) begin
                inst <= inst_mem[current_pc[13:2]];
                ready <= 1'b1;
            end
        end
    end
endmodule