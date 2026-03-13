// reverse_commutator.v
module reverse_commutator #(parameter DATA_W=32)(
    input  wire clk, rst_n,
    input  wire [7:0] bank_rvalid,
    input  wire [7:0][DATA_W-1:0] bank_rdata,
    output reg  [DATA_W-1:0] out_data,
    output reg  out_valid
);
    reg [2:0] rotate_ptr;
    integer i;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rotate_ptr <= 0; out_valid <= 0; out_data <= 0;
        end else begin
            out_valid <= 0;
            for (i=0;i<8;i=i+1) begin
                if (bank_rvalid[i]) begin
                    out_data <= bank_rdata[(i-rotate_ptr)&3'h7];
                    out_valid <= 1;
                end
            end
            if (out_valid) rotate_ptr <= rotate_ptr + 1;
        end
    end
endmodule
