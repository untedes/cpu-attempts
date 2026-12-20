module inst_decode(
    input wire [31:0] inst,
    // Register addresses
    output wire [4:0] rs1,
    output wire [4:0] rs2,
    output wire [4:0] rd,

    // ALU control
    output reg [7:0] alu_op,
    output reg alu_mux_a,
    output reg alu_mux_b,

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
    output reg jump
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

        case (opcode)
            7'b0110011: begin
                // R-type instructions
                alu_mux_a = 0;
                alu_mux_b = 0;
            end

            7'b0010011: begin
                // I-type arithmetic
                alu_mux_a = 0;
                alu_mux_b = 1;
            end

            7'b0000011: begin
                // Load instructions
                alu_mux_a = 0;
                alu_mux_b = 1;
            end
        endcase
    end
    
endmodule