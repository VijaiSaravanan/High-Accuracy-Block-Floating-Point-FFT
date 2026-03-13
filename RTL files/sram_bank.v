// sram_bank.v
module sram_bank #(parameter DATA_W=32, ADDR_W=12)(
    input  wire clk,
    input  wire a_we,
    input  wire [ADDR_W-1:0] a_addr,
    input  wire [DATA_W-1:0] a_wdata,
    input  wire [ADDR_W-1:0] b_addr,
    output reg  [DATA_W-1:0] b_rdata
);
    localparam DEPTH = (1<<ADDR_W);
    reg [DATA_W-1:0] mem [0:DEPTH-1];
    always @(posedge clk) begin
        if (a_we) mem[a_addr] <= a_wdata;
        b_rdata <= mem[b_addr];
    end
endmodule
