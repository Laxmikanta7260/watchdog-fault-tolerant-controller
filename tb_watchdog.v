`timescale 1ns/1ps

module tb_watchdog;

    reg clk;
    reg rst;
    reg enable;
    reg heartbeat;
    reg [7:0] timeout_value;

    wire timeout;

    watchdog_timer uut (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .heartbeat(heartbeat),
        .timeout_value(timeout_value),
        .timeout(timeout)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        enable = 0;
        heartbeat = 0;
        timeout_value = 5;

        #10 rst = 0;
        enable = 1;

        #10 heartbeat = 1;
        #10 heartbeat = 0;

        #10 heartbeat = 1;
        #10 heartbeat = 0;

        #60;

        $finish;
    end
	initial begin
        $dumpfile("watchdog.vcd");
        $dumpvars(0, tb_watchdog);
    end

endmodule