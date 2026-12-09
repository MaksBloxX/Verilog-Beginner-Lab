`timescale 1ns/1ps
module gates(input a,b,  output ya,yo,yn);
    assign ya = a & b;
    assign yo = a | b;
    assign yn = ~a;
endmodule

module tb;
    reg a,b;
    wire ya,yo,yn;
    integer i;
    gates dut(a,b,ya,yo,yn);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,tb);

        for(i=0; i<4; i=i+1) begin
            {a,b} = i;
            #10;
            $display("%b%b -> %b%b%b",a,b,ya,yo,yn);
        end
        $finish;
    end
endmodule