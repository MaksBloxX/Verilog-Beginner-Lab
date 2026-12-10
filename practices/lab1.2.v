`timescale 1ns/1ps
module gates(input a,b, output ya,yo,yn);
    assign ya = a & b;
    assign yo = a | b;
    assign yn = ~a;
endmodule

module tb;    //careful tb
    reg a,b;
    wire ya,yo,yn;
    integer i,errors = 0;  //errors counter
    gates dut(a,b,ya,yo,yn);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,tb);

        for(i=0; i<4; i=i+1) begin
            {a,b} = i;
            #10;    //careful semicolon
            $display("%b%b -> %b%b%b",a,b,ya,yo,yn);  //careful yn

            //pass or fail check
            if ({ya,yo,yn} !== {a&b, a|b, ~a})
                errors = errors + 1;
        end

        if (errors == 0)
            $display("PASS: logic gates");
        else
            $display("FAIL: logic gates, errors=%0d",errors);

        $finish;
    end
endmodule