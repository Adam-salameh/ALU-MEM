// Code your testbench here
// or browse Examples

//`include "am_inf.sv"
`include "am_test.sv"

module top_tb;
    bit clk;
    bit rst;

    always #5 clk = ~clk;
    initial begin
        rst = 1;
        #15 rst = 0;
    end
    am_inf i_inf(clk,rst);
    am_test t1(i_inf);
    top am1(i_inf);
    
endmodule