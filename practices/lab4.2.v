`timescale 1ns/1ps
module reg4(input clk,rst,enb, input [3:0] d, output reg [3:0] q);
    always @(posedge clk) begin             //careful reg
        if(rst) q<=0;
        else if(enb) q<=d;
    end
endmodule

module tb;
    reg clk,rst,enb;
    reg [3:0] d;
    wire [3:0] q;   //careful not reg
    integer errors = 0;  //careful errors counter
    reg4 dut(clk,rst,enb,d,q);

    initial clk = 0;
    always #5 clk = ~clk;  //careful #5 ns

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,tb);

        $monitor("rst=%b enb=%b d=%b -> q=%b",rst,enb,d,q);

        rst=1; enb=1; d=15; #10; if(q!==0) errors = errors + 1; //0 reset
        rst=0; enb=1; d=10; #10; if(q!==10) errors = errors + 1; //10
        rst=0; enb=0; d=3; #10; if(q!==10) errors = errors + 1; //10
        rst=0; enb=1; d=3; #10; if(q!==3) errors = errors + 1; //3
        rst=1; enb=1; d=3; #10; if(q!==0) errors = errors + 1; //0 reset

        if(errors == 0)
            $display("PASS: 4-bit Register");
        else
            $display("FAIL: 4-bit Register, errors=%0d",errors);
        $finish;
    end

endmodule