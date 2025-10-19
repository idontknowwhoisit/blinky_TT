<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

# Blinky LED

A minimal LED blinker built for TinyTapeout using Verilog.  
The design toggles a single output (`uo_out[0]`) at every clock edge, creating a square wave signal.  
It is a simple demonstration of sequential logic using a flip-flop implemented in the SkyWater 130 nm process.

---

## How it works

This project implements a T-type flip-flop using a single D flip-flop whose input is connected to the inverted output.  
At each rising edge of the clock (`clk`), the output toggles between `0` and `1`.

The main logic is:

```verilog
always @(posedge clk)
    led <= ~led;

