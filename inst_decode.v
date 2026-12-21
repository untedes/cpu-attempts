
`include "defines.vh"
module inst_decode(
    input wire [31:0] inst,
    // Register addresses
    output wire [4:0] rs1,
    output wire [4:0] rs2,
    output wire [4:0] rd,

    // ALU control
    output reg [3:0] alu_op,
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

    // ALU operation decoder variables
    reg [2:0] alu_subop;

    // Instruction decoding
    always @(*) begin
        // Default assignments
        
        alu_mux_a = `ALU_A_RS1;
        alu_mux_b = `ALU_B_RS2;
        imm_type  = `IMM_NONE;
        mem_read  = 1'b0;
        mem_write = 1'b0;
        branch    = 1'b0;
        jump      = 1'b0;
        illegal   = 1'b0;

        case (opcode)
            `OP_REG: begin
                alu_mux_a = `ALU_A_RS1;
                alu_mux_b = `ALU_B_RS2;
                alu_subop = `ALU_MODE_REG;
            end

            `OP_IMM: begin
                alu_mux_a = `ALU_A_RS1;
                alu_mux_b = `ALU_B_IMM;
                imm_type  = `IMM_I;
                alu_subop = `ALU_MODE_IMM;
            end

            `OP_LOAD: begin
                alu_mux_a = `ALU_A_RS1;
                alu_mux_b = `ALU_B_IMM;
            end
            default: begin
                alu_subop = `ALU_MODE_ADD;
                illegal = 1;
            end
        endcase
    end

    always @ (*) begin
        alu_op = `ALU_ADD;
        case (alu_subop)
            `ALU_MODE_ADD: alu_op = `ALU_ADD;
            `ALU_MODE_REG: begin
                case (funct3)
                    `F3_ADD_SUB: alu_op = (funct7 == `F7_ALTERNATE) ? `ALU_SUB : `ALU_ADD;
                    `F3_SLL:     alu_op = `ALU_SLL;
                    `F3_SLT:     alu_op = `ALU_SLT;
                    `F3_SLTU:    alu_op = `ALU_SLTU;
                    `F3_XOR:     alu_op = `ALU_XOR;
                    `F3_SRL_SRA: alu_op = (funct7 == `F7_ALTERNATE) ? `ALU_SRA : `ALU_SRL;
                    `F3_OR:      alu_op = `ALU_OR;
                    `F3_AND:     alu_op = `ALU_AND;
                    default:     alu_op = `ALU_ADD;
                endcase
            end
            `ALU_MODE_IMM: begin
                case (funct3)
                    `F3_ADDI: alu_op = `ALU_ADD;
                    `F3_SLLI:     alu_op = `ALU_SLL;
                    `F3_SLTI:     alu_op = `ALU_SLT;
                    `F3_SLTIU:    alu_op = `ALU_SLTU;
                    `F3_XORI:     alu_op = `ALU_XOR;
                    `F3_SRLI_SRAI: alu_op = (funct7 == `F7_ALTERNATE) ? `ALU_SRA : `ALU_SRL;
                    `F3_ORI:      alu_op = `ALU_OR;
                    `F3_ANDI:     alu_op = `ALU_AND;
                    default:     alu_op = `ALU_ADD;
                endcase
            end
            default: alu_op = `ALU_ADD;
        endcase
    end
    
endmodule