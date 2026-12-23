
`include "defines.vh"
module registers
(
    // Registers inputs
    input wire clk, reg_write,
    input wire [4:0] addr1, addr2, addr3,

    // Registers outputs
    output wire [31:0] data1, data2,

    // Writeback MUX inputs
    input wire [1:0] wb_sel,
    input wire [31:0] alu_data, mem_data, current_pc

);

    // Register file
    reg [31:0] regs [1:31];
    wire isntzero3 = addr3 != 5'd0;

    //Writebakc MUX
    reg [31:0] rd_data;

    always @ (posedge clk) begin
        if (reg_write && isntzero3) regs[addr3] <= rd_data;
    end
    
    assign data1 = (addr1 == 0) ? 32'd0 : regs[addr1];
    assign data2 = (addr2 == 0) ? 32'd0 : regs[addr2];

    // Writeback MUX
    always @ (*) begin
        case (wb_sel)
            `WB_ALU: rd_data = alu_data;
            `WB_MEM: rd_data = mem_data;
            `WB_PC4: rd_data = current_pc + 32'd4;
            default: rd_data = 32'd0;
        endcase
    end
    
endmodule