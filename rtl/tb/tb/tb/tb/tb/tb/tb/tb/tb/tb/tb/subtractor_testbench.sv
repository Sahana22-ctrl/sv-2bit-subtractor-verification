`include "interface.sv"
`include "base_test.sv"

module tb_top;

    bit clk = 0;
    bit reset = 0;

    always #2 clk = ~clk;

    subtractor_if vif(clk, reset);
    subtractor DUT(.clk(vif.clk), .reset(vif.reset), .in1(vif.in1), .in2(vif.in2), .out(vif.out));
    base_test t1(vif);

    initial begin
        reset = 1;
        #5;
        reset = 0;
    end

    initial begin
        // Dump waves
        $dumpfile("dump.vcd");
        $dumpvars(0);
    end

endmodule
