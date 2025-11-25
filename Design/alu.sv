module alu #(parameter ADDR_WIDTH = 2, DATA_WIDTH = 8)
  (a, b, opr, exec, res_out);
  input logic [DATA_WIDTH-1:0] a,b,opr;
  input logic exec;
  output logic [(2*DATA_WIDTH) -1:0] res_out;
  
  localparam ADD = 3'b001,
             SUB = 3'b010,
             MUL = 3'b011,
             DIV = 3'b100;
  
  assign res_out = !exec               ? '0 :                    					
    (opr[2:0] == ADD) ? a + b ://ADD
    (opr[2:0] == SUB) ? a - b ://SUB
    (opr[2:0] == MUL) ? a * b ://MUL
    (opr[2:0] == DIV) ? ((b != 0) ? a / b : 16'hDEAD) ://DIV
                   'h00; //default 
  
endmodule