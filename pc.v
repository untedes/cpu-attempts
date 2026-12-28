module pc(
    input wire clock, reset,
    input wire enable,
    input wire jump,          // JAL / JALR
    input wire branch_taken,  // If branch is taken
    input wire [31:0] alu_data,
    output reg [31:0] current_pc
);

    wire [31:0] pc_4 = current_pc + 32'd4;

    // Next PC mux
    wire [31:0] next_pc = (jump || branch_taken) ? {alu_data[31:1], 1'b0} : pc_4;

    // Program counter
    always @ (posedge clock or posedge reset) begin
        if (reset)       current_pc <= 32'd0;
        else if (enable) current_pc <= next_pc;
    end
endmodule