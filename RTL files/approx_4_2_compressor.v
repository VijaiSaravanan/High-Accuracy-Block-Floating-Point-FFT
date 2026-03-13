// approx_4_2_compressor.v
module approx_4_2_compressor #(parameter W=1)(
    input  wire [W-1:0] x0, x1, x2, x3,
    input  wire cin,
    output reg  [W-1:0] sum,
    output reg  [W-1:0] cout
);
    integer i;
    reg [W+1:0] tmp;
    always @(*) begin
        for (i=0;i<W;i=i+1) begin
            tmp = x0[i] + x1[i] + x2[i] + x3[i] + cin;
            if (i<2) tmp = tmp - 1; // approximation
            sum[i] = tmp[0];
            cout[i] = tmp[1];
        end
    end
endmodule
