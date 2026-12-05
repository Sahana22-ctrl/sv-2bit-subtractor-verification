`include "package.sv"

program base_test(subtractor_if vif);
    env env_o;

    initial begin
        env_o = new(vif);
        env_o.agt.gen.count = 5;
        env_o.run();
    end

endprogram
