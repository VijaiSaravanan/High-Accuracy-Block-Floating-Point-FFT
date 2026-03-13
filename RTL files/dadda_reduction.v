// dadda_reduction.v
// Behavioral Dadda reduction (functional reference)
module dadda_reduction #(parameter W = 16, parameter G = (W+1)/2+1)(
    input  wire signed [G*2*W-1:0] pp_flat,
    output reg  signed [2*W-1:0] prod
);
    localparam OUTW = 2*W;

    reg signed [OUTW-1:0] sum;
    integer i;

    always @(*) begin
        sum = {OUTW{1'b0}};
        for (i=0; i<G; i=i+1) begin
            sum = sum + pp_flat[(i+1)*OUTW-1 -: OUTW];
        end
        prod = sum;
    end
endmodule
