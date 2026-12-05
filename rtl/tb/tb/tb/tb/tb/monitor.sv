class monitor;
    virtual subtractor_if vif;
    mailbox mon_to_sb;

    function new(mailbox mon_to_sb, virtual subtractor_if vif);
        this.vif = vif;
        this.mon_to_sb = mon_to_sb;
    endfunction

    task run;
        forever begin
            transaction mon_tr;
            wait(!vif.reset);
            @(posedge vif.clk);
            mon_tr = new();
            mon_tr.in1 = vif.in1;
            mon_tr.in2 = vif.in2;
            @(posedge vif.clk);
            mon_tr.out = vif.out;
            mon_to_sb.put(mon_tr);
        end
    endtask
endclass
