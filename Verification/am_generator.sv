
//`include "am_transaction.sv"

class generator;

    rand transaction trans;
    int repeat_count;
    mailbox gen2drv= new(1);
    event ended;

    function new(mailbox gen2drv);
        this.gen2drv = gen2drv;
    endfunction

    task main();
      	// SET EXEC=1
        trans=new();
      	trans.addr = 'b11;
      	trans.rd_wr = 0;
        trans.wr_data[0] = 1;
        gen2drv.put(trans);
      
    	//set DIV/0
      	// SET A 
        trans = new();
      	trans.addr = 'b0;
      	trans.rd_wr = 0;
        trans.wr_data = 15;
        gen2drv.put(trans);
      
        // SET B 
        trans = new();
      	trans.addr = 'b1;
      	trans.rd_wr = 0;
        trans.wr_data = 0;
        gen2drv.put(trans);
        
        // SET opr=DIV
        trans = new();
      	trans.addr = 2;
      	trans.rd_wr = 0;
        trans.wr_data = 4;
        gen2drv.put(trans);
      
      repeat(repeat_count)begin
            trans=new();
            if(!trans.randomize())
                $fatal("Gen:: trans randomization failed");
            gen2drv.put(trans);
        	trans.display("[--Generator--]");
        end
        -> ended;
    endtask
endclass