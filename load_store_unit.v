module load_store_unit
(
    // CPU control
    input wire enable,
    input wire mem_read,
    input wire mem_write,
    input wire [2:0] mem_type,

    // CPU datapath
    input wire [31:0] address,
    input wire [31:0] rs2_data,
    output reg [31:0] load_data,

    // CPU status
    output wire done,
    output reg misaligned,

    // Memory interface
    output wire mem_valid,
    output wire [31:0] mem_addr,
    output reg [31:0] mem_wdata,
    output reg [3:0] mem_wstrb,

    input wire [31:0] mem_rdata,
    input wire mem_ready
);


endmodule