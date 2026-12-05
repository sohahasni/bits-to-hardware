# LED Blinking using Verilog HDL

## Overview

This project implements a simple LED blinking circuit using Verilog Hardware Description Language (HDL).
The design uses an 18-bit counter to divide the incoming clock frequency and generate a slower signal. This signal is used to toggle an LED at regular intervals.
A 16-bit LED output is used, where only the least significant bit (`led[0]`) is connected to the blinking signal. The remaining LED outputs stay LOW.
The design is verified through simulation using a Verilog testbench.

## Hardware Description

### Input and Output Ports

| Signal | Direction | Width | Description |
|---|---|---|---|
| `clk` | Input | 1 bit | Clock signal |
| `led` | Output | 16 bits | LED output |

### Internal Registers

| Register | Width | Description |
|---|---|---|
| `count` | 18 bits | Counts incoming clock cycles |
| `blink` | 1 bit | Stores the LED blinking state |

## Working Principle

An FPGA operates using a high-frequency clock signal. If an LED is directly connected to this clock, it would toggle too quickly for the human eye to observe.
To overcome this, a counter is used to divide the incoming clock frequency.
Initially, the counter and blink signal are set to zero. At every positive edge of the clock, the counter increments by one.
When the counter reaches the predefined value of 199999:
1. The counter is reset to zero.
2. The blink signal is toggled using the NOT operator.
3. The process repeats continuously.
The blink signal is assigned to the least significant bit of the 16-bit LED output. All the remaining LED bits are assigned zero.
```verilog
assign led = {15'b0, blink};
```
Therefore, only the first LED blinks while the other LEDs remain OFF.


## Simulation and Verification

The design is verified using a Verilog testbench (`led_blink_tb.v`).

The testbench performs the following operations:

1. Initializes the clock signal.
2. Generates a continuous clock with a 10 ns period.
3. Instantiates the LED blinking module.
4. Monitors the LED output.
5. Runs the simulation long enough to observe multiple LED transitions.

The simulation can be performed using Xilinx Vivado Simulator (XSim).

simulation result:
<img width="1078" height="169" alt="image" src="https://github.com/user-attachments/assets/4686833d-69f0-4c8b-b714-ce69a971f3be" />


## Future Improvements

- Add a reset input to initialize the counter and LED state.
- Make the blinking frequency configurable.
- Control multiple LEDs with different blinking intervals.
- Implement switch-controlled LED blinking.
- Test the design on an FPGA development board.

---
