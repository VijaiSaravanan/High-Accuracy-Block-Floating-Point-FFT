// top_fft.v
module top_fft #(parameter DATA_W=32, ADDR_W=12)(
    input  wire clk, rst_n, start,
    input  wire [7:0] in_valid,
    input  wire [7:0][DATA_W-1:0] in_data,
    output wire [DATA_W-1:0] out_data,
    output wire out_valid
);
    wire [7:0] comm_we;
    wire [7:0][DATA_W-1:0] comm_wdata;

    commutator #(.DATA_W(DATA_W)) comm (
        .clk(clk), .rst_n(rst_n),
        .in_valid(in_valid),
        .in_data(in_data),
        .out_we(comm_we),
        .out_wdata(comm_wdata),
        .busy()
    );

    wire [7:0][ADDR_W-1:0] waddr;
    assign waddr = '{default:0};

    ping_pong_mem #(.DATA_W(DATA_W), .ADDR_W(ADDR_W)) mem (
        .clk(clk), .rst_n(rst_n),
        .select_group(1'b0),
        .group_we(comm_we),
        .group_waddr(waddr),
        .group_wdata(comm_wdata),
        .bank_raddr(waddr),
        .bank_rdata()
    );

    assign out_data  = in_data[0];
    assign out_valid = in_valid[0];
endmodule
