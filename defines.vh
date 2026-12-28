// Defines so i can write everything readable
`ifndef DEFINES_VH
`define DEFINES_VH

// Opcodes
`define OP_LUI      7'b0110111
`define OP_AUIPC    7'b0010111
`define OP_JAL      7'b1101111
`define OP_JALR     7'b1100111
`define OP_BRANCH   7'b1100011
`define OP_LOAD     7'b0000011
`define OP_STORE    7'b0100011
`define OP_IMM      7'b0010011
`define OP_REG      7'b0110011
`define OP_FENCE    7'b0001111
`define OP_SYSTEM   7'b1110011

// Branches
`define F3_BEQ      3'b000
`define F3_BNE      3'b001
`define F3_BLT      3'b100
`define F3_BGE      3'b101
`define F3_BLTU     3'b110
`define F3_BGEU     3'b111

// Loads and stores
`define F3_BYTE     3'b000
`define F3_HALF     3'b001
`define F3_WORD     3'b010
`define F3_BYTE_U   3'b100
`define F3_HALF_U   3'b101

// ALU register type CAlculations
`define F3_ADD_SUB  3'b000
`define F3_SLL      3'b001
`define F3_SLT      3'b010
`define F3_SLTU     3'b011
`define F3_XOR      3'b100
`define F3_SRL_SRA  3'b101
`define F3_OR       3'b110
`define F3_AND      3'b111

// ALU immediate type calculations
`define F3_ADDI      3'b000
`define F3_SLLI      3'b001
`define F3_SLTI      3'b010
`define F3_SLTIU     3'b011
`define F3_XORI      3'b100
`define F3_SRLI_SRAI 3'b101
`define F3_ORI       3'b110
`define F3_ANDI      3'b111

// Funct7 Choice
`define F7_NORMAL    7'b0000000
`define F7_ALTERNATE 7'b0100000

// ALU Operation nicknames
`define ALU_ADD     4'd0
`define ALU_SUB     4'd1
`define ALU_SLL     4'd2
`define ALU_SLT     4'd3
`define ALU_SLTU    4'd4
`define ALU_XOR     4'd5
`define ALU_SRL     4'd6
`define ALU_SRA     4'd7
`define ALU_OR      4'd8
`define ALU_AND     4'd9

// ALU mux a and b inputs
`define ALU_A_RS1   2'd0
`define ALU_A_PC    2'd1
`define ALU_A_ZERO  2'd2
`define ALU_B_RS2   1'b0
`define ALU_B_IMM   1'b1

// Immediate types
`define IMM_I       3'd0
`define IMM_S       3'd1
`define IMM_B       3'd2
`define IMM_U       3'd3
`define IMM_J       3'd4

// ALU Operation mode selection
`define ALU_MODE_ADD  3'd0
`define ALU_MODE_REG  3'd1
`define ALU_MODE_IMM  3'd2

// System instructions
`define INST_ECALL   32'h00000073
`define INST_EBREAK  32'h00100073

// WriteBack MUX
`define WB_ALU      2'd0 
`define WB_MEM      2'd1
`define WB_PC4      2'd2

// CPU States
`define FETCH      3'd0
`define DECODE     3'd1
`define EXECUTE    3'd2
`define MEMORY     3'd3
`define WRITEBACK  3'd4
`define NEXT_PC    3'd5
`define HALT       3'd6

// HALT States
`define HALT_NONE            3'd0
`define HALT_ILLEGAL         3'd1
`define HALT_ECALL           3'd2
`define HALT_EBREAK          3'd3
`define HALT_LSU_MISALIGNED  3'd4

`endif