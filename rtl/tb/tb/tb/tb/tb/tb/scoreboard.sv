class scoreboard;
    int compare_cnt;
    mailbox mon_to_sb;

    function new(mailbox mon_to_sb);
        this.mon_to_sb = mon_to_sb;
    endfunction

    task run;
        forever begin
            transaction tr;
            tr = new();
            mon_to_sb.get(tr);
            if (tr.in1 - tr.in2 == tr.out) begin
                $display("Matched: in1 = %0d, in2 = %0d, out = %0d", tr.in1, tr.in2, tr.out);
            end else begin
                $display("NOT Matched: in1 = %0d, in2 = %0d, out = %0d", tr.in1, tr.in2, tr.out);
            end
            compare_cnt++;
        end
    endtask
endclass
