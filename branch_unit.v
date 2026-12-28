
`include "defines.vh"
module branch_unit (
    // Control signals
    input wire branch,
    input wire [2:0] branch_type,

    input wire [31:0] rs1_data,
    input wire [31:0] rs2_data,

    output reg branch_taken
);

    // ------------------------------------------------------------------
    //  Branch Condition Logic (example: equal comparison)
    // ------------------------------------------------------------------
    always @(*) begin
        branch_taken = 0;
        if (branch) begin
            case (branch_type)
                `F3_BEQ: branch_taken = rs1_data == rs2_data;
                `F3_BNE: branch_taken = rs1_data != rs2_data;
                `F3_BLT: branch_taken = $signed(rs1_data) < $signed(rs2_data);
                `F3_BGE: branch_taken = $signed(rs1_data) >= $signed(rs2_data);
                `F3_BLTU: branch_taken = rs1_data < rs2_data;
                `F3_BGEU: branch_taken = rs1_data >= rs2_data;
                default: branch_taken = 0;
            endcase
        end
    end

endmodule