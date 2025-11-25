
interface am_inf #(parameter ADDR_WIDTH = 2, DATA_WIDTH = 8) (input logic clk,rst);

    //declare the signals
  logic [ADDR_WIDTH -1:0] addr;
  logic rd_wr, enable;
  logic [DATA_WIDTH -1:0] wr_data;
  logic [DATA_WIDTH -1:0] rd_data;
  logic [(2*DATA_WIDTH) -1:0] res_out;
    
  modport DUT (input clk, rst, addr, enable, rd_wr, wr_data, output rd_data, res_out);
    
endinterface