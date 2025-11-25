
`include "am_environment.sv"

program am_test (am_inf i_inf);
    environment env;
    initial begin
        env = new(i_inf);
        env.gen.repeat_count = 50;
        env.run();
    end
endprogram