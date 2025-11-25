// Code your design here
`include "mem.sv"
`include "alu.sv"
`include "am_inf.sv"

module top #(parameter ADDR_WIDTH = 2, DATA_WIDTH = 8)
  (am_inf.DUT mod_inf);
  
  // Internal signals for decoded operands/control
  logic [DATA_WIDTH-1:0] a_reg, b_reg, opr_reg;
  logic                  exec_reg;
  
  // Instantiate memory
  mem #(.ADDR_WIDTH(ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH)) m1 (
    .clk    (mod_inf.clk),
    .rst    (mod_inf.rst),
    .enable (mod_inf.enable),
    .rd_wr  (mod_inf.rd_wr),
    .addr   (mod_inf.addr),
    .wr_data(mod_inf.wr_data),
    .rd_data(mod_inf.rd_data),
      // Connect ALU outputs
    .a_out    (a_reg),
    .b_out    (b_reg),
    .opr_out  (opr_reg),
    .exec_out (exec_reg)
  );
  
  // Instantiate ALU
  alu #(.ADDR_WIDTH(ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH)) a1 (
    .a       (a_reg),
    .b       (b_reg),
    .opr     (opr_reg),
    .exec    (exec_reg),
    .res_out (mod_inf.res_out)
  );
  
endmodule
