`timescale 1ns/1ps
module adder(input a,b,c,  output sum,carry);
    assign sum = a^b^c;
    assign carry = (a&b)|(b&c)|(c&a);
endmodule

module tb;
    reg a,b,c;
    wire sum,carry;
    integer i;
    adder dut(a,b,c,sum,carry);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,tb);

        for(i=0; i<8; i=i+1) begin
            {a,b,c} = i;
            #10;
            $display("%b%b%b -> %b%b",a,b,c,sum,carry);
        end
        $finish;
    end 
endmodule