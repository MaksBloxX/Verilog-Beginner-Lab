`timescale 1ns/1ps
module mux(input a, b, sel, output y);
  assign y = (~sel & a) | (sel & b);   //y = (~sel)a + (sel)b
endmodule

module tb;
  reg a, b, sel; 
  wire y;
  mux dut(a, b, sel, y);

  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars(0, tb);

    $monitor("%b %b %b -> %b", a, b, sel, y);
    
    a=0; b=0; sel=0; #10;  //0
    a=0; b=0; sel=1; #10;  //1
    a=0; b=1; sel=0; #10;  //2
    a=0; b=1; sel=1; #10;  //3
    a=1; b=0; sel=0; #10;  //4
    a=1; b=0; sel=1; #10;  //5
    a=1; b=1; sel=0; #10;  //6
    a=1; b=1; sel=1; #10;  //7

    $finish;
  end
endmodule
