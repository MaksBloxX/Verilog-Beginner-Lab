`timescale 1ns/1ps //#include<stdio.h>
module reg4(input clk, rst, en, input [3:0] d, output reg [3:0] q);
  always @(posedge clk) begin
    if (rst) q <= 0;
    else if (en) q <= d;
  end   
endmodule

module tb;
  reg clk, rst, en; 
  reg [3:0] d; 
  wire [3:0] q;
  reg4 dut(clk, rst, en, d, q);

  initial clk = 0;
  always #5 clk = ~clk;

  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars(0, tb);

    $monitor("rst=%b en=%b d=%d -> q=%d", rst, en, d, q);

    rst = 1; en = 1; d = 15; #10; 
    rst = 0; en = 1; d = 10; #10;
    rst = 0; en = 0; d = 3;  #10;
    rst = 0; en = 1; d = 3;  #10;
    rst = 1; en = 1; d = 3;  #10;
    
    $finish;
  end
endmodule
