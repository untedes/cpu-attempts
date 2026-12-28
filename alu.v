
`include "defines.vh"
module alu
(
    // MUX A
    input wire [31:0] rs1, pc,
    input wire [1:0] alu_mux_a,
    // MUX B
    input wire [31:0] rs2, imm,
    input wire alu_mux_b,
    // ALU
    input wire [3:0] alu_op,
    output reg [31:0] result
);

    reg [31:0] a;
    reg [31:0] b;
    always @ (*) begin
        case (alu_mux_a)
        // MUX A
            `ALU_A_RS1:  a = rs1;
            `ALU_A_PC:   a = pc;
            `ALU_A_ZERO: a = 32'd0;
            default:     a = 32'd0;
        endcase
        // MUX B
        case (alu_mux_b)
            `ALU_B_RS2: b = rs2;
            `ALU_B_IMM: b = imm;
        endcase
    end

    // ALU
    always @ (*) begin
        case (alu_op)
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