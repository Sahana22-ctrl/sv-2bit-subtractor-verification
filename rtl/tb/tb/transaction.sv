class transaction;
    rand bit [1:0] in1, in2;
    bit [1:0] out;

    constraint in_c { in1 < 4; in2 < 4; }

endclass
