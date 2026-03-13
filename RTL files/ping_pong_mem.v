// ping_pong_mem.v
module ping_pong_mem #(parameter DATA_W=32, ADDR_W=12)(
    input  wire clk, rst_n,
    input  wire select_group,
    input  wire [7:0] group_we,
    input  wire [7:0][ADDR_W-1:0] group_waddr,
    input  wire [7:0][DATA_W-1:0] group_wdata,
    input  wire [7:0][ADDR_W-1:0] bank_raddr,
    output wire [7:0][DATA_W-1:0] bank_rdata
);
    genvar i;
    generate
      for (i=0;i<8;i=i+1) begin: BANKS
        sram_bank #(.DATA_W(DATA_W), .ADDR_W(ADDR_W)) ramA (
            .clk(clk),
            .a_we(group_we[i] & ~select_group),
            .a_addr(group_waddr[i]),
            .a_wdata(group_wdata[i]),
            .b_addr(bank_raddr[i]),
            .b_rdata(bank_rdata[i])
        );
      end
    endgenerate
endmodule
