// tb_top_fft.v
`timescale 1ns/1ps

module tb_top_fft;
  parameter DATA_W = 32;
  parameter ADDR_W = 12;

  reg clk = 0;
  always #5 clk = ~clk; // 100 MHz clock

  reg rst_n;
  reg start;

  // 8-channel inputs
  reg  [7:0]              in_valid;
  reg  [7:0][DATA_W-1:0]  in_data;

  // outputs
  wire [DATA_W-1:0] out_data;
  wire out_valid;

  // DUT instance
  top_fft #(.DATA_W(DATA_W), .ADDR_W(ADDR_W)) dut (
    .clk(clk),
    .rst_n(rst_n),
    .start(start),
    .in_valid(in_valid),
    .in_data(in_data),
    .out_data(out_data),
    .out_valid(out_valid)
  );

  integer i;

  initial begin
    $dumpfile("tb_top_fft.vcd");  // waveform dump (for GTKWave/Icarus)
    $dumpvars(0, tb_top_fft);

    // reset sequence
    rst_n   = 0;
    start   = 0;
    in_valid = 0;
    in_data  = '{default:0};
    #20;
    rst_n   = 1;
    #20;

    // assert start
    start = 1;
    #10;
    start = 0;

    // feed 8-channel inputs
    $display("Feeding 8 input samples...");
    for (i=0; i<8; i=i+1) begin
      @(posedge clk);
      in_valid = 8'b0;
      in_valid[i] = 1;
      in_data[i] = 32'h1000 + i;
      @(posedge clk);
      in_valid = 0;
    end

    // wait a bit
    #100;

    // check for output
    if (out_valid)
      $display("Output received: %h", out_data);
    else
      $display("No output valid at this time.");

    #100;
    $finish;
  end
endmodule
