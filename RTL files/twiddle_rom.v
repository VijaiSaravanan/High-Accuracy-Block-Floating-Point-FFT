// twiddle_rom.v
module twiddle_rom #(parameter ADDR_WIDTH=9, DATA_WIDTH=16)(
    input  wire clk,
    input  wire [ADDR_WIDTH-1:0] addr,
    output reg  signed [DATA_WIDTH-1:0] cos_q,
    output reg  signed [DATA_WIDTH-1:0] sin_q
);
    localparam DEPTH = (1<<ADDR_WIDTH);
    reg signed [DATA_WIDTH-1:0] rom_cos [0:DEPTH-1];
    reg signed [DATA_WIDTH-1:0] rom_sin [0:DEPTH-1];

    initial begin
        integer i;
        for (i=0;i<DEPTH;i=i+1) begin
            rom_cos[i] = 0;
            rom_sin[i] = 0;
        end
    end

    always @(posedge clk) begin
        cos_q <= rom_cos[addr];
        sin_q <= rom_sin[addr];
    end
endmodule
