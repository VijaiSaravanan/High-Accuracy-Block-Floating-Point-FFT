// approx_booth_encoder.v
module approx_booth_encoder #(parameter W_IN=16)(
    input  wire [W_IN-1:0] a, b,
    output reg  signed [2*W_IN-1:0] pp
);
    wire signed [2*W_IN-1:0] exact = $signed(a) * $signed(b);
    always @(*) begin
        pp = exact;
        pp[3:0] = 0; // approximate
    end
endmodule
