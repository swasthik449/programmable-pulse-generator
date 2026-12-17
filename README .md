# Pulse Generator with Programmable Duration

This is a Verilog pulse generator. You can set how long the pulse stays HIGH and how long the whole pulse cycle lasts.

## Parameters

- `PULSE_DURATION`: number of clock cycles the output stays HIGH
- `PULSE_PERIOD`: total clock cycles in one pulse (HIGH + LOW)

Rules: `PULSE_PERIOD` must be at least 2, and `PULSE_DURATION` can't be more than `PULSE_PERIOD`.

## Ports

- `clk`: clock input
- `rst`: reset input (synchronous, active high)
- `pulse`: pulse output

## How it works

A counter counts from 0 up to `PULSE_PERIOD - 1`, then starts over. The output is HIGH while the count is less than `PULSE_DURATION`, and LOW the rest of the time. The first pulse starts on the first clock edge after reset goes LOW.

## Files

- `pulse_generator.v`: the design
- `tb_pulse_generator.v`: testbench that checks the outputs by itself
- `outputwaveform.png`: simulation waveform
- `synthesisschematic.png`: synthesis schematic

## Test cases

I tested five pulses with different settings:

| Signal | Duration | Period | HIGH / LOW cycles |
|---|---|---|---|
| p1 | 3 | 10 | 3 / 7 |
| p2 | 1 | 4 | 1 / 3 |
| p3 | 5 | 8 | 5 / 3 |
| p4 | 1 | 2 | 1 / 1 |
| p5 | 5 | 5 | 5 / 0 (always HIGH) |

The testbench runs for 20 clock cycles (10 ns each) and prints `TEST PASSED` if all outputs are correct.

## How to run

**On EDA Playground:**
1. Paste the design into `design.sv` and the testbench into `testbench.sv`.
2. Choose **Icarus Verilog**.
3. Tick **Open EPWave after run** and click **Run**.

**On your computer with Icarus Verilog:**
```
iverilog -o sim pulse_generator.v tb_pulse_generator.v
vvp sim
```

## Synthesis

I used **Yosys** on EDA Playground with only the design file (no testbench). With the default settings (duration 3, period 10), the design uses 5 flip-flops: 4 for the counter and 1 for the output.

![Synthesis schematic](synthesisschematic.png)

## Output waveform

![Simulation waveform](outputwaveform.png)

The red part before 5 ns is the unknown (`x`) state. It stays unknown until the first clock edge applies the reset.
