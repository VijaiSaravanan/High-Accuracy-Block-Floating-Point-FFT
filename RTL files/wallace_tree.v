// wallace_tree.v
module wallace_tree #(parameter IN_N=8, W=32)(
    input  wire [IN_N*W-1:0] in_vec,
    output wire [W+8:0] out
);
    integer i;
    reg signed [W+8:0] acc;
    always @(*) begin
        acc = 0;
        for (i=0;i<IN_N;i=i+1) acc = acc + $signed(in_vec[i*W +: W]);
    end
    assign out = acc;
endmodule
