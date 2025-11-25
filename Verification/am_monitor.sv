
//`include "am_transaction.sv"

class monitor;
  virtual am_inf vinf;
  mailbox mon2scb= new(1);
  
  function new(virtual am_inf vinf,  mailbox mon2scb);
    
    this.vinf = vinf;
    this.mon2scb = mon2scb;
    
  endfunction
  
  task main();
    
    forever begin
      transaction trans;
      trans = new();
      @(posedge vinf.clk);
      wait(vinf.enable);
      trans.wr_data  = vinf.wr_data;
      trans.rd_wr    = vinf.rd_wr;
      trans.addr     = vinf.addr;
      @(posedge vinf.clk);
      trans.res_out = vinf.res_out;
      trans.rd_data = vinf.rd_data;
      @(posedge vinf.clk);
      mon2scb.put(trans);
      trans.display("[ --Monitor-- ]"); 
    end
    
  endtask
  
endclass