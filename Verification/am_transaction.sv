class transaction #(parameter ADDR_WIDTH = 2, DATA_WIDTH = 8); 

    //declare the transaction fields
  rand bit [DATA_WIDTH-1:0] wr_data;
  rand bit rd_wr;
  rand bit [ADDR_WIDTH-1:0] addr;
  	bit [(2*DATA_WIDTH) -1:0] res_out;
  	bit [DATA_WIDTH-1:0] rd_data;
  
    
  constraint readwrite{
    rd_wr dist{0:=80, 1:=20};
  }
  constraint exec{
    if (addr==3)
      wr_data[0] dist{1:=99, 0:=1};
  }
  constraint oper{
    if (addr==2 && !rd_wr)
      wr_data inside{ [0:159] };
  }
  

  function void display(string name);
    $display("---------------------------------");
    $display("- %s" ,name);
    $display("---------------------------------");
    $display("- rd_wr = %d, addr = %d, wr_data = %d ", rd_wr, addr, wr_data);
    $display("- res_out = %d, rd_data = %d " ,res_out, rd_data);
    $display("---------------------------------");
  endfunction

endclass
