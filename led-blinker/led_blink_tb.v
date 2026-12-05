`timescale 1ns / 1ps

module led_blink_tb;

    reg clk;
    wire [15:0] led;

    // Instantiate the LED Blink module
    led_blink uut (
        .clk(clk),
        .led(led)
    );

    // Generate clock with 10 ns period
    always #5 clk = ~clk;

    initial begin

        // Initialize clock
        clk = 0;

        // Monitor LED output
        $monitor("Time = %0t | LED = %b", $time, led);

        // Run simulation
        #4000010;

        $finish;
    end

endmodule
