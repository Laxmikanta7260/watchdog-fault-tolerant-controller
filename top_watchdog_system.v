module top_watchdog_system (
    input clk,
    input rst,
    input start,
    input heartbeat,
    input [7:0] limit,
    output fault_out,
    output reset_out,
    output safe_out,
    output [2:0] state_out,
    output [3:0] fault_count_out
);

    wire watchdog_fault;

    watchdog_timer wd_unit (
        .clk(clk),
        .rst(rst),
        .enable(start),
        .heartbeat(heartbeat),
        .timeout_value(limit),
        .timeout(watchdog_fault)
    );

    recovery_fsm fsm_unit (
        .clk(clk),
        .rst(rst),
        .start(start),
        .fault_signal(watchdog_fault),
        .reset_pulse(reset_out),
        .safe_mode(safe_out),
        .current_state(state_out),
        .fault_count(fault_count_out)
    );

    assign fault_out = watchdog_fault;

endmodule