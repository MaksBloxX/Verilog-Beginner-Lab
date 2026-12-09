`timescale 1ns/1ps
module adder(input a, b, cin, output sum, cout);
  assign sum  = a ^ b ^ cin;                       // sum = a + b + cin
  assign cout = (a & b) | (a & cin) | (b & cin);   //carry = ab + ac + bc
endmodule

module tb;
  reg a, b, cin;
  wire sum, cout;
  integer i;
  adder dut(a, b, cin, sum, cout);

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);
    
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, cin} = i; 
      #10;
      $display("%b%b%b -> %b%b", a, b, cin, cout, sum);
    end
    $finish;
  end
endmodule
