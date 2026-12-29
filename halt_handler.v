
`include "defines.vh"
module halt_handler(
    input wire halted,
    input wire illegal, ecall, ebreak,
    input wire lsu_misaligned,
    output reg [2:0] halt_reason,
    output wire suppress_commit
);
    always @ (*) begin
        if (halted) begin
            if (illegal) halt_reason = `HALT_ILLEGAL;
            else if (ecall)   halt_reason = `HALT_ECALL;
            else if (ebreak)  halt_reason = `HALT_EBREAK;
            else if (lsu_misaligned) halt_reason = `HALT_LSU_MISALIGNED;
        end
        else halt_reason = `HALT_NONE;
    end

    assign suppress_commit = (halt_reason != `HALT_NONE);
endmodule