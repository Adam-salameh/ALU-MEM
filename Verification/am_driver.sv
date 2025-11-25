

//`include "am_transaction.sv"

class driver;
    virtual am_inf vinf;
    mailbox gen2drv = new(1);
    int num_transactions;

  function new(virtual am_inf vinf, mailbox gen2drv);
        this.vinf = vinf;
        this.gen2drv = gen2drv;
  endfunction      

    task reset;
      wait(vinf.rst);
        $display("[ --DRIVER--] ----- Reset Started -----");
        vinf.wr_data <= 'h0;
        vinf.rd_wr   <= 0;
        vinf.enable  <= 0;
        vinf.addr    <= 'h0;
        vinf.rd_data <= 'h0;
        vinf.res_out <= 'h0;

      wait(!vinf.rst);
        $display("[ --DRIVER--] ----- Reset Ended -----");
    endtask

    task main;
        forever begin
            transaction trans;
            gen2drv.get(trans);
            @(posedge vinf.clk);
            vinf.enable <= 1;
            vinf.wr_data <=trans.wr_data;
            vinf.rd_wr <=trans.rd_wr;
            vinf.addr <=trans.addr;
            
            @(posedge vinf.clk);
            vinf.enable <= 0;
            //vinf.res_out <=trans.res_out;
            @(posedge vinf.clk);
            trans.display("[ --Driver-- ]");
            num_transactions++;
        end
    endtask
endclass