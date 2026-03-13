// booth_rad4.v
// Radix-4 Booth partial product generator (flattened output for ISE)
module booth_rad4 #(parameter W = 16, parameter G = (W+1)/2+1)(
    input  wire signed [W-1:0] a,
    input  wire signed [W-1:0] b,
    output wire signed [G*2*W-1:0] pp_flat
);

    wire [W+1:0] b_ext;
    assign b_ext = { b[W-1], b, 1'b0 };

    genvar i;
    generate
        for (i = 0; i < G; i = i+1) begin : booth_gen
            wire [2:0] group;
            assign group[0] = (2*i   <= W+1) ? b_ext[2*i]   : b_ext[W+1];
            assign group[1] = (2*i+1 <= W+1) ? b_ext[2*i+1] : b_ext[W+1];
            assign group[2] = (2*i+2 <= W+1) ? b_ext[2*i+2] : b_ext[W+1];

            wire signed [2*W-1:0] a_ext;
            assign a_ext = {{W{a[W-1]}}, a};

            wire signed [2*W-1:0] pp_i;
            assign pp_i = (group == 3'b000 || group == 3'b111) ? {2*W{1'b0}} :
                          (group == 3'b001 || group == 3'b010) ? (a_ext <<< (2*i)) :
                          (group == 3'b011)                     ? (a_ext <<< (2*i+1)) :
                          (group == 3'b100)                     ? -(a_ext <<< (2*i+1)) :
                          (group == 3'b101 || group == 3'b110) ? -(a_ext <<< (2*i)) :
                          {2*W{1'b0}};

            assign pp_flat[(i+1)*2*W-1 -: 2*W] = pp_i;
        end
    endgenerate
endmodule
