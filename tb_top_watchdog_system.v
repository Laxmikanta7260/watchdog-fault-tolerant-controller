`timescale 1ns/1ps

module tb_top_watchdog_system;

    reg clk;
    reg rst;
    reg start;
    reg heartbeat;
    reg [7:0] limit;

    wire fault_out;
    wire reset_out;
    wire safe_out;
    wire [2:0] state_out;
    wire [3:0] fault_count_out;

    top_watchdog_system uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .heartbeat(heartbeat),
        .limit(limit),
        .fault_out(fault_out),
        .reset_out(reset_out),
        .safe_out(safe_out),
        .state_out(state_out),
        .fault_count_out(fault_count_out)
    );

    // clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        start = 0;
        heartbeat = 0;
        limit = 5;

        // initial reset
        #10 rst = 0;
        start = 1;

        // send heartbeat for some time
        #10 heartbeat = 1;
        #10 heartbeat = 0;

        #10 heartbeat = 1;
        #10 heartbeat = 0;

        // stop heartbeat completely so repeated faults happen
        #200;

        $finish;
    end

    initial begin
        $dumpfile("top_watchdog.vcd");
        $dumpvars(0, tb_top_watchdog_system);
    end

endmodule