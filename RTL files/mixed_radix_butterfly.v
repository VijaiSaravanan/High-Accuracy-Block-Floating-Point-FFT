// mixed_radix_butterfly.v
module mixed_radix_butterfly #(parameter DATA_W=32)(
    input  wire clk, rst_n,
    input  wire mode_radix8,
    input  wire [7:0][DATA_W-1:0] din_re, din_im,
    input  wire [15:0] twiddle_idx,
    output reg  [7:0][DATA_W-1:0] dout_re, dout_im
);
    integer i;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            for (i=0;i<8;i=i+1) begin dout_re[i] <= 0; dout_im[i] <= 0; end
        else if (!mode_radix8) begin
            for (i=0;i<4;i=i+1) begin
                dout_re[i]   <= din_re[i] + din_re[i+4];
                dout_im[i]   <= din_im[i] + din_im[i+4];
                dout_re[i+4] <= din_re[i] - din_re[i+4];
                dout_im[i+4] <= din_im[i] - din_im[i+4];
            end
        end else begin
            for (i=0;i<8;i=i+1) begin
                dout_re[i] <= din_re[i];
                dout_im[i] <= din_im[i];
            end
        end
    end
endmodule
