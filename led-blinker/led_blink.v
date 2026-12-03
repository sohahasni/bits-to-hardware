module led_blink(
    input wire clk,
    output wire [15:0] led
);

    reg [17:0] count = 0;
    reg blink = 0;

    always @(posedge clk)
    begin
        if (count == 199999)
        begin
            count <= 0;
            blink <= ~blink;
        end
        else
        begin
            count <= count + 1;
        end
    end

    assign led = {15'b0, blink};

endmodule
