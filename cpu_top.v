module cpu_top(
    input wire clock,
    input wire reset
);

    wire [31:0] next_pc, current_pc, inst;
    wire enable;
    wire [31:0] rs1, rs2, pc, imm, result;
    wire [1:0] alu_mux_a;
    wire alu_mux_b;

    program_counter pcdut (
        .clock(clock),
        .reset(reset),
        .enable(enable),
        .next_pc(next_pc),
        .current_pc(current_pc)
    );
    instruction_mem instmemdut (
        .clock(clock),
        .current_pc(current_pc),
        .inst(inst)
    );
    alu_subsystem aludut (
        .clock(clock),
        .alu_mux_a(alu_mux_a),
        .alu_mux_b(alu_mux_b),
        .rs1(rs1),
        .pc(pc),
        .rs2(rs2),
        .imm(imm),
        .result(result)
    );
endmodule
