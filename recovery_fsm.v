module recovery_fsm (
    input clk,
    input rst,
    input start,
    input fault_signal,            // comes from watchdog
    output reg reset_pulse,        // recovery reset
    output reg safe_mode,          // becomes 1 if system enters safe state
    output reg [2:0] current_state,
    output reg [3:0] fault_count
);

    // state encoding
    parameter S_IDLE    = 3'b000;
    parameter S_RUN     = 3'b001;
    parameter S_FAULT   = 3'b010;
    parameter S_RECOVER = 3'b011;
    parameter S_SAFE    = 3'b100;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_state <= S_IDLE;
            reset_pulse   <= 0;
            safe_mode     <= 0;
            fault_count   <= 0;
        end
        else begin
            case (current_state)

                S_IDLE: begin
                    reset_pulse <= 0;
                    safe_mode   <= 0;

                    if (start)
                        current_state <= S_RUN;
                    else
                        current_state <= S_IDLE;
                end

                S_RUN: begin
                    reset_pulse <= 0;
                    safe_mode   <= 0;

                    if (fault_signal)
                        current_state <= S_FAULT;
                    else
                        current_state <= S_RUN;
                end

                S_FAULT: begin
                    reset_pulse <= 0;
                    safe_mode   <= 0;
                    fault_count <= fault_count + 1;

                    if (fault_count >= 2)
                        current_state <= S_SAFE;
                    else
                        current_state <= S_RECOVER;
                end

                S_RECOVER: begin
                    reset_pulse <= 1;
                    safe_mode   <= 0;
                    current_state <= S_RUN;
                end

                S_SAFE: begin
                    reset_pulse <= 0;
                    safe_mode   <= 1;
                    current_state <= S_SAFE;
                end

                default: begin
                    current_state <= S_IDLE;
                    reset_pulse   <= 0;
                    safe_mode     <= 0;
                    fault_count   <= 0;
                end

            endcase
        end
    end

endmodule