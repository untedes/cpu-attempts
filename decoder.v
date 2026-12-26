
`include "defines.vh"
module decoder
(
    input wire [31:0] inst,
    // Register addresses
    output wire [4:0] rs1,
    output wire [4:0] rs2,
    output wire [4:0] rd,

    // Register data control
    output reg [1:0] wb_sel,

    // ALU control
    output reg [3:0] alu_op,
    output reg [1:0] alu_mux_a,
    output reg alu_mux_b,

    // Immediate control
    output reg [2:0] imm_type,

    // Register write
    output reg reg_write,

    // Memory control
    output wire [2:0] mem_type,
    output reg mem_read,
    output reg mem_write,
    
    // Branch comparator
    output wire [2:0] branch_type,
    output reg branch,

    // Control flow
    output reg jump,
    output reg ecall,
    output reg ebreak,

    // Illegal instructions
    output reg illegal
);

    // Field extraction
    wire [6:0] opcode = inst[6:0];
    wire [2:0] funct3 = inst[14:12];
    wire [6:0] funct7 = inst[31:25];
    wire normalf7 = (funct7 == `F7_NORMAL);
    wire alternatef7 = (funct7 == `F7_ALTERNATE);

    assign rs1 = inst[19:15];
    assign rs2 = inst[24:20];
    assign rd  = inst[11:7];
    assign mem_type = funct3;
    assign branch_type = funct3;

    // ALU operation decoder variables
    reg [2:0] alu_subop;

    // Instruction decoding
    always @ (*) begin
        // Default assignments
        alu_subop = `ALU_MODE_ADD;
        alu_mux_a = `ALU_A_RS1;
        alu_mux_b = `ALU_B_RS2;
        imm_type  = `IMM_I;
        reg_write = 1'b0;
        mem_read  = 1'b0;
        mem_write = 1'b0;
        branch    = 1'b0;
        jump      = 1'b0;
        ecall     = 1'b0;
        ebreak    = 1'b0;
        illegal   = 1'b0;
        wb_sel    = `WB_ALU;
        

        case (opcode)
            `OP_LUI: begin
                alu_mux_a = `ALU_A_ZERO;
                alu_mux_b = `ALU_B_IMM;
                imm_type  = `IMM_U;
                reg_write = 1'b1;
            end
            
            `OP_AUIPC: begin
                alu_mux_a = `ALU_A_PC;
                alu_mux_b = `ALU_B_IMM;
                imm_type  = `IMM_U;
                reg_write = 1'b1;
            end

            `OP_JAL: begin
                alu_mux_a = `ALU_A_PC;
                alu_mux_b = `ALU_B_IMM;
                imm_type  = `IMM_J;
                wb_sel    = `WB_PC4;
                reg_write = 1'b1;
                jump      = 1'b1;
            end

            `OP_JALR: begin
                alu_mux_b = `ALU_B_IMM;
                imm_type  = `IMM_I;
                wb_sel    = `WB_PC4;
                reg_write = 1'b1;
                jump      = 1'b1;
            end

            `OP_BRANCH: begin
                alu_mux_a = `ALU_A_PC;
                alu_mux_b = `ALU_B_IMM;
                imm_type  = `IMM_B;
                branch    = 1'b1;
            end

            `OP_LOAD: begin
                alu_mux_b = `ALU_B_IMM;
                imm_type  = `IMM_I;
                wb_sel    = `WB_MEM;
                reg_write = 1'b1;
                mem_read  = 1'b1;
            end

            `OP_STORE: begin
                alu_mux_b = `ALU_B_IMM;
                imm_type = `IMM_S;
                mem_write = 1'b1;
            end

            `OP_IMM: begin
                alu_mux_b = `ALU_B_IMM;
                imm_type  = `IMM_I;
                alu_subop = `ALU_MODE_IMM;
                reg_write = 1'b1;
            end

            `OP_REG: begin
                alu_subop = `ALU_MODE_REG;
                reg_write = 1'b1;
            end

            `OP_FENCE: begin
                if (funct3 != `F3_ADD_SUB) illegal = 1'b1;
            end

            `OP_SYSTEM: begin
                case (inst)
                    `INST_ECALL:  ecall  = 1'b1;
                    `INST_EBREAK: ebreak = 1'b1;
                    default:      illegal = 1'b1;
                endcase
            end
            
            default: begin
                illegal = 1;
            end
        endcase

        if (illegal) begin
            reg_write = 1'b0;
            mem_read  = 1'b0;
            mem_write = 1'b0;
        end
    end

    // ALU Decoder
    always @ (*) begin
        alu_op = `ALU_ADD;
        case (alu_subop)
            `ALU_MODE_ADD: alu_op = `ALU_ADD;
            `ALU_MODE_REG: begin
                case (funct3)
                    `F3_ADD_SUB: begin
                        if (normalf7) alu_op = `ALU_ADD;
                        if (alternatef7) alu_op = `ALU_SUB;
                    end
                    `F3_SLL:     alu_op = `ALU_SLL;
                    `F3_SLT:     alu_op = `ALU_SLT;
                    `F3_SLTU:    alu_op = `ALU_SLTU;
                    `F3_XOR:     alu_op = `ALU_XOR;
                    `F3_SRL_SRA: begin
                        if (normalf7) alu_op = `ALU_SRL;
                        if (alternatef7) alu_op = `ALU_SRA;
                    end
                    `F3_OR:      alu_op = `ALU_OR;
                    `F3_AND:     alu_op = `ALU_AND;
                    default: illegal = 1'b1;
                endcase
            end
            `ALU_MODE_IMM: begin
                case (funct3)
                    `F3_ADDI:     alu_op = `ALU_ADD;
                    `F3_SLLI:     alu_op = `ALU_SLL;
                    `F3_SLTI:     alu_op = `ALU_SLT;
                    `F3_SLTIU:    alu_op = `ALU_SLTU;
                    `F3_XORI:     alu_op = `ALU_XOR;
                    `F3_SRLI_SRAI: begin
                        if (normalf7) alu_op = `ALU_SRL;
                        if (alternatef7) alu_op = `ALU_SRA;
                    end
                    `F3_ORI:      alu_op = `ALU_OR;
                    `F3_ANDI:     alu_op = `ALU_AND;
                    default: illegal = 1'b1;
                endcase
            end
            default: illegal = 1'b1;
        endcase
    end
    
endmodule
