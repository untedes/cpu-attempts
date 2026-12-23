
`include "defines.vh"
module cpu_state
(
    input wire clock,
    input wire ready_instrmem,
    input wire jump
);

    reg [2:0] state;
    
    always @ (posedge clock) begin
        case (state)
            `FETCH: begin
                if (ready_instrmem) begin
                    state <= `DECODE;
                end
            end
            `DECODE: begin
                state <= `EXECUTE;
            end
            `EXECUTE: begin
                if (!ready_instrmem) state <= `MEMORY;
                if 
            end
            `MEMORY: begin
                
            end
            `WRITEBACK: begin
                
            end
            `NEXT_PC: begin
                
            end
            `HALT: begin
                
            end
        endcase
    end
    
endmodule