
`include "am_refmod.sv"

class scoreboard #(parameter ADDR_WIDTH = 2, DATA_WIDTH = 8);
  
  refmod refm;

  mailbox mon2scb= new(1);
  int num_transactions;
  bit [DATA_WIDTH-1:0] exp_data;

  
  function new(mailbox mon2scb);
    this.mon2scb = mon2scb;
    refm = new(); 
  endfunction
    
  task main();
    transaction trans;
    
    forever begin
      mon2scb.get(trans);
      
      if(trans.rd_wr) begin//read operation
        exp_data = refm.read(trans.addr);
      	if(exp_data != trans.rd_data)
          $error("READ MISMATCH: addr=%0d exp=%0d got=%0d",trans.addr, exp_data, trans.rd_data);
        else
          $display("READ PASS: addr=%0d data=%0d", trans.addr, trans.res_out);
      end 
      
      else begin// write operation 
        refm.write(.addr(trans.addr), .data(trans.wr_data));
        $display("WRITE: addr=%0d data=%0d", trans.addr, trans.wr_data);
      end
    
    // After each transaction, check if ALU should run
      refm.load_from_mem();
      refm.compute();
    
    // Compare ALU outputs
      if(refm.res_out != trans.res_out)
        $error("ALU MISMATCH: exp=%0d got=%0d", refm.res_out, trans.res_out);
      else
        $display("ALU PASS: result=%0d", refm.res_out);

      num_transactions++;
         
    end
  endtask
  
  
endclass