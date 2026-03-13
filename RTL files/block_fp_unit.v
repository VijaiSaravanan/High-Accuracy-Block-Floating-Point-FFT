// block_fp_unit.v
module block_fp_unit #(parameter DATA_W=16, GROUP=16)(
    input  wire clk, rst_n,
    input  wire [GROUP*DATA_W-1:0] in_vec,
    input  wire start,
    output reg  [GROUP*DATA_W-1:0] out_vec,
    output reg  done,
    output reg  [7:0] common_exp
);
    integer i,b;
    reg [DATA_W-1:0] data_arr [0:GROUP-1];
    reg [DATA_W-1:0] absv;
    reg [7:0] leadpos;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            done <= 0; out_vec <= 0; common_exp <= 0;
        end else if (start) begin
            leadpos = 0;
            for (i=0;i<GROUP;i=i+1) begin
                data_arr[i] = in_vec[i*DATA_W +: DATA_W];
                absv = data_arr[i][DATA_W-1] ? ~data_arr[i]+1 : data_arr[i];
                if (absv != 0)
                  for (b=DATA_W-1;b>=0;b=b-1)
                    if (absv[b]) begin
                        if (b > leadpos) leadpos = b;
                        disable for;
                    end
            end
            common_exp <= leadpos;
            for (i=0;i<GROUP;i=i+1)
                out_vec[i*DATA_W +: DATA_W] <= data_arr[i] >>> leadpos;
            done <= 1;
        end else done <= 0;
    end
endmodule
