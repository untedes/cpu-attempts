
`include "defines.vh"
module alu_subsystem(
    // MUX A
    input wire [31:0] rs1, pc,
    input wire [1:0] alu_mux_a,
    // MUX B
    input wire [31:0] rs2, imm,
    input wire alu_mux_b,
    // ALU
    input wire [7:0] alu_op,
    output reg [31:0] result
);

    // MUX A
    wire [31:0] a = alu_mux_a ? pc  : rs1;
    // MUX B
    wire [31:0] b = alu_mux_b ? imm : rs2;

    // ALU
    always @ (*) begin
        case (alu_op)
            // Empty case for indicating future operation style.
            `ALU_ADD: result = a + b;
            `ALU_OR: result = a | b;
            `ALU_AND: result = a & b;
            `ALU_SUB: result = a - b;
            `ALU_XOR: result = a ^ b;
            `ALU_SLT: result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
            `ALU_SLTU: result = (a < b) ? 32'd1 : 32'd0;
            `ALU_SLL: result = a << b[4:0];
            `ALU_SRL: result = a >> b[4:0];
            `ALU_SRA: result = $signed(a) >>> b[4:0];
            default: result = 32'd0;
        endcase
    end


endmodule