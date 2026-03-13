// mb_booth_dadda.v
// Top-level multiplier using Booth + Dadda
module mb_booth_dadda #(parameter W = 16)(
    input  wire signed [W-1:0] a,
    input  wire signed [W-1:0] b,
    output wire signed [2*W-1:0] prod
);
    localparam G = (W+1)/2 + 1;
    wire signed [G*2*W-1:0] pp_flat;

    // Booth generator
    booth_rad4 #(.W(W), .G(G)) booth_inst(
        .a(a),
        .b(b),
        .pp_flat(pp_flat)
    );

    // Dadda reduction
    dadda_reduction #(.W(W), .G(G)) dadda_inst(
        .pp_flat(pp_flat),
        .prod(prod)
    );
endmodule
