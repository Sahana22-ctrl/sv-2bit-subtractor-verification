module subtractor(
    input logic clk,
    input logic reset,
    input logic [1:0] in1,
    input logic [1:0] in2,
    output logic [1:0] out
);

    always_ff @(posedge clk or posedge reset) begin
        if (reset)
            out <= 2'b0;
        else
            out <= in1 - in2;
    end

endmodule
