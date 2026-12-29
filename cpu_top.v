module cpu_top
(
    input wire clock,
    input wire reset
);

    wire [31:0] next_pc, current_pc, inst, rs1_data, rs2_data, rd_data, imm, alu_data, mem_data;
    wire pc_en, rf_write_en, alu_mux_b, valid_instrmem, ready_instrmem;
    wire rf_write, mem_read, mem_write, branch, jump, ecall, ebreak;
    wire illegal, lsu_done, lsu_misaligned, lsu_en, halted, completed;
    wire suppress_commit, inst_valid, branch_taken;
    wire [1:0] wb_sel, alu_mux_a;
    wire [2:0] imm_type, mem_type, branch_type, halt_reason;
    wire [3:0] alu_op;
    wire [4:0] rs1_addr, rs2_addr, rd_addr;

    pc pcdut (
        .clock(clock),
        .reset(reset),
        .enable(pc_en),
        .jump(jump),
        .branch_taken(branch_taken),
        .alu_data(alu_data),
        .current_pc(current_pc)
    );
    instrmem instrmem1 (
        .clock(clock),
        .reset(reset),
        .current_pc(current_pc),
        .valid(valid_instrmem),
        .inst(inst),
        .ready(ready_instrmem)
    );
    decoder decoder1 (
        // Instruction
        .inst(inst),
        // Register selection
        .rs1(rs1_addr),
        .rs2(rs2_addr),
        .rd(rd_addr),
        // writeback
        .wb_sel(wb_sel),
        // ALU operations
        .alu_op(alu_op),
        .alu_mux_a(alu_mux_a),
        .alu_mux_b(alu_mux_b),
        // Immediates
        .imm_type(imm_type),
        .rf_write(rf_write),
        // Memory control
        .mem_type(mem_type),
        .mem_read(mem_read),
        .mem_write(mem_write),
        // Branching
        .branch_type(branch_type),
        .branch(branch),
        // Jump
        .jump(jump),
        // System
        .ecall(ecall),
        .ebreak(ebreak),
        // Illegal
        .illegal(illegal)
    );
    regfile regfile1 (
        .clk(clock),
        .rf_write_en(rf_write_en),
        .addr1(rs1_addr),
        .addr2(rs2_addr),
        .addr3(rd_addr),
        .data1(rs1_data),
        .data2(rs2_data),
        // Writeback MUX
        .wb_sel(wb_sel),
        .alu_data(alu_data),
        .mem_data(mem_data),
        .current_pc(current_pc)
    );
    sign_extender sign_extender1 (
        .imm_type(imm_type),
        .inst(inst),
        .imm(imm)
    );
    alu alu1 (
        // ALU MUX A
        .rs1(rs1_data),
        .pc(current_pc),
        .alu_mux_a(alu_mux_a),
        // ALU MUX B
        .rs2(rs2_data),
        .imm(imm),
        .alu_mux_b(alu_mux_b),
        // ALU Control
        .alu_op(alu_op),
        .result(alu_data)
    );
    cpu_state cpu_state1 (
        .clock(clock),
        .reset(reset),
        
        .ready_instrmem(ready_instrmem),
        .valid_instrmem(valid_instrmem),

        .rf_write(rf_write),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .ecall(ecall),
        .ebreak(ebreak),
        .illegal(illegal),

        .lsu_done(lsu_done),
        .lsu_misaligned(lsu_misaligned),
        .lsu_en(lsu_en),

        .inst_valid(inst_valid),
        .completed(completed),

        .halted(halted)
    );
    committer comitter1 (
        .completed(completed),
        .suppress_commit(suppress_commit),
        .valid(inst_valid),
        .rf_write(rf_write),
        .pc_en(pc_en),
        .rf_write_en(rf_write_en)
    );
    branch_unit branch_unit1 (
        .branch_type(branch_type),
        .rs1_data(rs1_data),
        .rs2_data(rs2_data),
        .branch_taken(branch_taken)
    );
    halt_handler halt_handler1 (
        .halted(halted),
        .illegal(illegal),
        .ecall(ecall),
        .ebreak(ebreak),
        .lsu_misaligned(lsu_misaligned),
        .halt_reason(halt_reason),
        .suppress_commit(suppress_commit)
    );
endmodule
