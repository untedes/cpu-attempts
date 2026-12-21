
`include "defines.vh"
module inst_decode(
    input wire [31:0] inst,
    // Register addresses
    output wire [4:0] rs1,
    output wire [4:0] rs2,
    output wire [4:0] rd,

    // ALU control
    output reg [7:0] alu_op,
    output reg [1:0] alu_mux_a,
    output reg alu_mux_b,

    // Immediate control
    output reg [2:0] imm_type,

    // Memory control
    output reg mem_read,
    output reg mem_write,

    // Control flow
    output reg branch,
    output reg jump,

    output reg illegal
);

    // Field extraction
    wire [6:0] opcode = inst[6:0];
    wire [2:0] funct3 = inst[14:12];
    wire [6:0] funct7 = inst[31:25];

    assign rs1 = inst[19:15];
    assign rs2 = inst[24:20];
    assign rd  = inst[11:7];

    // Instruction decoding
    always @(*) begin
        // Default assignments
        
        alu_mux_a = `register1;
        alu_mux_b = `register2;
        imm_type  = `IMM_NONE;
        mem_read  = 1'b0;
        mem_write = 1'b0;
        branch    = 1'b0;
        jump      = 1'b0;
        illegal   = 1'b0;

        case (opcode)
            `OP_REG: begin
                alu_mux_a = `register1;
                alu_mux_b = `register2;
            end

            `OP_IMM: begin
                alu_mux_a = `register1;
                alu_mux_b = `immediate;
            end

            `OP_LOAD: begin
                alu_mux_a = `register1;
                alu_mux_b = `immediate;
            end
            default: begin
                illegal = 1;
            end
        endcase
    end

    always @ (*) begin
        alu_op    = `ALU_ADD;
    end
    
endmodule