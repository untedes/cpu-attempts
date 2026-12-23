module instruction_mem
(
    input wire clock,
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

    always @ (posedge clock) begin
        inst <= inst_mem[current_pc[13:2]];
        ff1 <= current_pc;
        if (current_pc != ff1) ready <= 0;
        else ready <= 1;
    end
endmodule