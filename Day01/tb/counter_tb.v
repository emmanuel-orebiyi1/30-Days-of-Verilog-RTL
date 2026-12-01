
`timescale 1ns/1ps

module counter_tb;

    reg clk;
    reg rst;
    wire [3:0] count;

    counter uut (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    initial begin
        $dumpfile("sim/counter.vcd");
        $dumpvars(0, counter_tb);

        clk = 0;
        rst = 1;

        #20;
        rst = 0;

        #200;

        $display("Final counter value: %d", count);
        $finish;
    end

    always #5 clk = ~clk;

endmodule
