module alu_subsystem(
    // MUX A
    input wire [31:0] rs1, pc,
    input wire  alu_mux_a,
    // MUX B
    input wire [31:0] rs2, imm,
    input wire alu_mux_b,
    // ALU
    input wire [7:0] alu_op,
    output reg [31:0] result
);

    // MUX A
    wire [31:0] a = alu_mux_a ? pc  : rs1;
    // MUX B
    wire [31:0] b = alu_mux_b ? imm : rs2;

    // ALU
    always @ (*) begin
        case (alu_op)
            // Empty case for indicating future operation style.
            8'd0: result = a + b;
            default: result = 32'd0;
        endcase
    end


endmodule