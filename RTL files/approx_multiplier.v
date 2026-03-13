// approx_multiplier.v
module approx_multiplier #(parameter WDATA=16, OUT_W=32)(
    input  wire clk,
    input  wire signed [WDATA-1:0] a_re, a_im, b_re, b_im,
    output reg  signed [OUT_W-1:0] out_re, out_im
);
    wire signed [2*WDATA-1:0] p0,p1,p2,p3;
    approx_booth_encoder #(.W_IN(WDATA)) m0(.a(a_re),.b(b_re),.pp(p0));
    approx_booth_encoder #(.W_IN(WDATA)) m1(.a(a_im),.b(b_im),.pp(p1));
    approx_booth_encoder #(.W_IN(WDATA)) m2(.a(a_re),.b(b_im),.pp(p2));
    approx_booth_encoder #(.W_IN(WDATA)) m3(.a(a_im),.b(b_re),.pp(p3));

    always @(posedge clk) begin
        out_re <= $signed(p0 - p1) >>> (WDATA/2);
        out_im <= $signed(p2 + p3) >>> (WDATA/2);
    end
endmodule
