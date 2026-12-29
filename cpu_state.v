
`include "defines.vh"
module cpu_state
(
    input wire clock, reset,

    // Instruction memory signals
    input wire ready_instrmem,
    output wire valid_instrmem,

    // Decoder signals
    input wire rf_write,
    input wire mem_read,
    input wire mem_write,
    input wire ecall,
    input wire ebreak,
    input wire illegal,

    // Load store unit signals
    input wire lsu_done,
    input wire lsu_misaligned,
    output wire lsu_en,

    // Commit signals, high for one cycle per instruction
    output reg inst_valid,
    output wire completed,

    // Status
    output wire halted
);

    reg [2:0] state;

    // State transitions
    always @ (posedge clock) begin
        if (reset) state <= `FETCH;
        else begin
            case (state)
                `FETCH: begin
                    if (ready_instrmem) state <= `DECODE;
                    inst_valid <= 0;
                end
                `DECODE: begin
                    if (illegal || ecall || ebreak) state <= `HALT;
                    else state <= `EXECUTE;
                end
                `EXECUTE: begin
                    if (mem_read || mem_write) state <= `MEMORY;
                    else state <= `WRITEBACK;
                    inst_valid <= 1;
                end
                `MEMORY: begin
                    if (lsu_misaligned) state <= `HALT;
                    else if (lsu_done) state <= `WRITEBACK;
                end
                `WRITEBACK: state <= `FETCH;
                `HALT:      state <= `HALT;
                default:    state <= `HALT;
            endcase
        end
    end

    // Outputs depend on the current state
    assign valid_instrmem   = (state == `FETCH);
    assign lsu_en           = (state == `MEMORY);
    assign completed        = (!halted && (state == `WRITEBACK));
    assign halted           = (state == `HALT);

endmodule
