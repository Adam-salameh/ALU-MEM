module mem #(parameter ADDR_WIDTH = 2, DATA_WIDTH = 8) 
  (
    input  logic clk, rst, enable, rd_wr,
    input  logic [ADDR_WIDTH-1:0] addr,
    input  logic [DATA_WIDTH-1:0] wr_data,
    output logic [DATA_WIDTH-1:0] rd_data,
    // ALU outputs
    output logic [DATA_WIDTH-1:0] a_out,
    output logic [DATA_WIDTH-1:0] b_out,
    output logic [DATA_WIDTH-1:0] opr_out,
    output logic                  exec_out
  );

  logic [DATA_WIDTH-1:0] mem [0:(1<<ADDR_WIDTH)-1];

  // Memory read/write
  always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
      for (int i=0; i<(1<<ADDR_WIDTH); i++)
        mem[i] <= '0;
    end else if (enable) begin
      if (rd_wr)
        rd_data <= mem[addr];
      else
        mem[addr] <= wr_data;
    end
  end

  // Expose memory contents
  assign a_out    = mem[0];      // Operand A
  assign b_out    = mem[1];      // Operand B
  assign opr_out  = mem[2];      // Opcode
  assign exec_out = mem[3][0];   // Exec flag (bit 0)

endmodule