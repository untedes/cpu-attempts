module instruction_mem(
    input wire clk,
    input wire [31:0] addr,
    output reg [31:0] data
);
    
    reg [31:0] inst_mem [0:4095];

    initial begin
        // For loading instructions from a separate file.
    end

    always @ (posedge clk) begin
        data <= inst_mem[addr[13:2]];
    end
endmodule