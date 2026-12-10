`timescale 1ns/1ps
module mux(input sel,a,b, output y);
    assign y = ((~sel)&a) | (sel&b);
endmodule

module tb;
    reg sel,a,b;
    wire y;
    integer errors = 0;  //careful errors counter
    mux dut(sel,a,b,y);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,tb);

        $monitor("%b%b%b -> %b",a,b,sel,y);

        a=0; b=0; sel=0; #10; if(y!==a) errors = errors + 1; //0
        a=0; b=0; sel=1; #10; if(y!==b) errors = errors + 1; //1
        a=0; b=1; sel=0; #10; if(y!==a) errors = errors + 1; //2
        a=0; b=1; sel=1; #10; if(y!==b) errors = errors + 1; //3
        a=1; b=0; sel=0; #10; if(y!==a) errors = errors + 1; //4
        a=1; b=0; sel=1; #10; if(y!==b) errors = errors + 1; //5
        a=1; b=1; sel=0; #10; if(y!==a) errors = errors + 1; //6
        a=1; b=1; sel=1; #10; if(y!==b) errors = errors + 1; //7

        if(errors == 0)
            $display("PASS: MUX");
        else
            $display("FAIL: MUX, errors=%0d",errors); //careful %0d

        $finish;
    end
endmodule