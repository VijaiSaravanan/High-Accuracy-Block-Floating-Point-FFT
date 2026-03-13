// commutator.v
module commutator #(parameter DATA_W=32)(
    input  wire clk, rst_n,
    input  wire [7:0] in_valid,
    input  wire [7:0][DATA_W-1:0] in_data,
    output reg  [7:0] out_we,
    output reg  [7:0][DATA_W-1:0] out_wdata,
    output reg  busy
);
    integer i;
    reg [2:0] rotate_ptr;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rotate_ptr <= 0; out_we <= 0; out_wdata <= '{default:0}; busy <= 0;
        end else begin
            out_we <= 0; busy <= 0;
            if (|in_valid) begin
                busy <= 1;
                for (i=0;i<8;i=i+1) begin
                    out_we[(i+rotate_ptr)&3'h7]   <= in_valid[i];
                    out_wdata[(i+rotate_ptr)&3'h7] <= in_data[i];
                end
                rotate_ptr <= rotate_ptr + 1;
            end
        end
    end
endmodule
