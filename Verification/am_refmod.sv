
class refmod;

  parameter int ADDR_WIDTH = 2;
  parameter int DATA_WIDTH = 8;

  // memory storage (behavioral, no timing)
  logic [DATA_WIDTH-1:0] mem [0:(1<<ADDR_WIDTH)-1];

  // registers for ALU
  logic [DATA_WIDTH-1:0] a_reg, b_reg, opr_reg;
  logic                  exec_reg;
  logic [(2*DATA_WIDTH)-1:0] res_out;

  // constructor
  function new();
    foreach (mem[i]) mem[i] = '0;
    a_reg   = '0;
    b_reg   = '0;
    opr_reg = '0;
    exec_reg= '0;
    res_out = '0;
  endfunction

  // memory write
  function void write(input logic [ADDR_WIDTH-1:0] addr, input logic [DATA_WIDTH-1:0] data);
    mem[addr] = data;
  endfunction

  // memory read
  function logic [DATA_WIDTH-1:0] read(input logic [ADDR_WIDTH-1:0] addr);
    return mem[addr];
  endfunction

  // load operands/opcode/exec from memory (same scheme you used in RTL)
  function void load_from_mem();
    a_reg    = mem[0];          // Operand A
    b_reg    = mem[1];          // Operand B
    opr_reg  = mem[2];          // Opcode
    exec_reg = mem[3][0];       // Exec flag (bit[0])
  endfunction

  // ALU compute
  function void compute();
    if (!exec_reg) begin
      res_out = '0;
    end
    else begin
      case (opr_reg[2:0])
        3'b001: res_out = a_reg + b_reg;               // ADD
        3'b010: res_out = a_reg - b_reg;               // SUB
        3'b011: res_out = a_reg * b_reg;               // MUL
        3'b100: res_out = (b_reg != 0) ? a_reg / b_reg : 16'hDEAD; // DIV
        default: res_out = '0;
      endcase
    end
  endfunction

endclass