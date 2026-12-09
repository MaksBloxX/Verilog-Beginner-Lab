`timescale 1ns/1ps
module reg4(input clk,rst,enb, input [3:0] d, output reg [3:0] q);
    always @(posedge clk) begin
        if(rst) q<=0;
        else if(enb) q<=d;
    end
endmodule

module tb;
    reg clk,rst,enb;
    reg [3:0] d;
    wire [3:0] q;
    reg4 dut(clk,rst,enb,d,q);

    initial clk = 0;
    always #5 clk = ~clk; //each per 5 ns

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,tb);

        $monitor("rst=%b enb=%b d=%b -> q=%b",rst,enb,d,q);

        rst=1; enb=1; d=15; #10;
        rst=0; enb=1; d=10; #10;
        rst=0; enb=0; d=3; #10;
        rst=0; enb=1; d=3; #10;
        rst=1; enb=1; d=3; #10;

        $finish;
    end
endmodule