
`include "defines.vh"
module inst_decode(
    input wire [31:0] inst,
    // Register addresses
    output wire [4:0] rs1,
    output wire [4:0] rs2,
    output wire [4:0] rd,

    // ALU control
    output reg [7:0] alu_op,
    output reg [1:0] alu_a_sel,
    output reg alu_b_sel,

    // Immediate control
    output reg [2:0] imm_type,

    // Writeback control
    output reg [1:0] wb_select,
    output reg reg_write,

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
        // Default assignments here
        alu_op    = 8'd0;
        alu_a_sel = 2'd0;
        alu_b_sel = 1'b0;
        imm_type  = 3'd0;
        wb_select = 2'd0;
        reg_write = 1'b0;
        mem_read  = 1'b0;
        mem_write = 1'b0;
        branch    = 1'b0;
        jump      = 1'b0;
        illegal   = 1'b0;

        case (opcode)
            `OP_REG: begin
                alu_a_sel = 0;
                alu_b_sel = 0;
            end

            `OP_IMM: begin
                alu_a_sel = 0;
                alu_b_sel = 1;
            end

            `OP_LOAD: begin
                alu_a_sel = 0;
                alu_b_sel = 1;
            end
            default: begin
                illegal = 1;
            end
        endcase
    end
    
endmodule