module program_counter(
    input wire clock, reset, enable,
    input wire [31:0] next_pc,
    output reg [31:0] current_pc
);
    
    // Program counter with reset and enable.
    always @ (posedge clock or posedge reset) begin
        if (reset) current_pc <= 32'd0;
        else if (enable) current_pc <= next_pc;
    end
endmodule