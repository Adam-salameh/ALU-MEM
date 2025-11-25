

`include "am_transaction.sv"
`include "am_generator.sv"
`include "am_driver.sv"
`include "am_monitor.sv"
`include "am_scoreboard.sv"

class environment;
    generator gen;
    driver drv;
  	monitor mon;
    scoreboard scb;
  
    mailbox gen2drv= new(1);
    mailbox mon2scb= new(1);

    virtual am_inf vinf;

  function new(virtual am_inf vinf);
    this.vinf = vinf;
    gen2drv = new();
    mon2scb = new();

    gen = new(gen2drv);
    drv = new(vinf,gen2drv);
    mon = new(vinf, mon2scb);
    scb = new (mon2scb);
  endfunction

  task pre_test();
        drv.reset();
  endtask

  task test();
        fork 
            gen.main();
            drv.main();
            mon.main();
            scb.main();
        join_any
  endtask

  task post_test();
    wait(gen.ended.triggered);
    wait(gen.repeat_count == drv.num_transactions);
    wait(gen.repeat_count == scb.num_transactions);
  endtask

  task run();
    pre_test();
    test();
    post_test();
    $finish;
  endtask

endclass