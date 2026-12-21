module instruction_mem(
    input wire clock,
    input wire [31:0] current_pc,
    output reg [31:0] inst
);
    
    reg [31:0] inst_mem [0:4095];

    initial begin
        // For loading instructions from a separate file.
    end

    always @ (posedge clock) begin
        inst <= inst_mem[current_pc[13:2]];
    end
endmodule