module watchdog_timer (
    input clk,
    input rst,
    input enable,
    input heartbeat,
    input [7:0] timeout_value,
    output reg timeout
);

    // keeps track of how long heartbeat is missing
    reg [7:0] count;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 0;
            timeout <= 0;
        end
        else begin
            if (enable) begin
                if (heartbeat) begin
                    // heartbeat received, so system looks healthy
                    count <= 0;
                    timeout <= 0;
                end
                else begin
                    // no heartbeat, so keep waiting and counting
                    if (count == timeout_value - 1) begin
                        timeout <= 1;
                    end
                    else begin
                        count <= count + 1;
                        timeout <= 0;
                    end
                end
            end
            else begin
                // watchdog disabled
                count <= 0;
                timeout <= 0;
            end
        end
    end

endmodule