`timescale 1ns/1ps                            //#include
module gates(input a,b, output ya,yo,yn);     //int main()
  assign ya = a & b;         // int ya = a * b;  //scanf() = input 
  assign yo = a | b;                            //printf() = output
  assign yn = ~a;
endmodule                           //return 0; 

module tb;
  reg a,b; 
  wire ya,yo,yn; 
  integer i;
  gates dut(a,b,ya,yo,yn);
  
  initial begin                      //main() { = begin
    $dumpfile("dump.vcd");           //file creation wave form
    $dumpvars(0,tb);

    for (i=0;i<4;i=i+1) begin
      {a,b}=i; #10;
      $display("%b%b -> %b%b%b",a,b,ya,yo,yn);
    end
    $finish;                         //return 0;
  end                                //} = end
endmodule
