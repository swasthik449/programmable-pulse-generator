# Pulse Generator with Programmable Duration

A Verilog pulse generator with configurable HIGH time and period.

## Specification

| Parameter | Meaning |
|---|---|
| `PULSE_DURATION` | Clock cycles the output stays HIGH |
| `PULSE_PERIOD` | Total clock cycles per pulse (HIGH + LOW) |

| Port | Direction | Meaning |
|---|---|---|
| `clk` | input | Clock |
| `rst` | input | Synchronous, active-high reset |
| `pulse` | output | Pulse output |

Limits: `PULSE_PERIOD` >= 2 and `PULSE_DURATION` <= `PULSE_PERIOD`.

## How it works

A counter counts from 0 to `PULSE_PERIOD - 1` and starts again. The output is HIGH while the count is less than `PULSE_DURATION`. The counter width is set with `$clog2`.

The first pulse starts on the first rising clock edge after `rst` goes LOW.

## Files

| File | Contents |
|---|---|
| `pulse_generator.v` | Design |
| `tb_pulse_generator.v` | Self-checking testbench |
| `outputwaveform.png` | Simulation waveform from EDA Playground |
| `synthesisschematic.png` | Synthesis schematic |

## Test cases

| Signal | Duration | Period | HIGH / LOW cycles |
|---|---|---|---|
| `p1` | 3 | 10 | 3 / 7 |
| `p2` | 1 | 4 | 1 / 3 |
| `p3` | 5 | 8 | 5 / 3 |
| `p4` | 1 | 2 | 1 / 1 |
| `p5` | 5 | 5 | 5 / 0 (always HIGH) |

The testbench checks all five outputs for 20 clock cycles (10 ns each).

## How to run

### EDA Playground
1. Paste the design into `design.sv` and the testbench into `testbench.sv`.
2. Select **Icarus Verilog**.
3. Tick **Open EPWave after run** and click **Run**.

### Icarus Verilog on your computer
```
iverilog -o sim pulse_generator.v tb_pulse_generator.v
vvp sim
```
The testbench prints `TEST PASSED` when every output matches.

## Synthesis

Synthesis uses **Yosys** on EDA Playground, with only the design file (no testbench).

1. Paste `pulse_generator.v` into `design.sv` and leave `testbench.sv` empty.
2. Select **Yosys** under Tools & Simulators.
3. Enable the diagram option and click **Run**.

With the default parameters (duration 3, period 10), the design needs 5 flip-flops: 4 for `count` and 1 for `pulse`.

### Schematic

![Synthesis schematic](synthesisschematic.png)

## Output

![Simulation waveform](outputwaveform.png)

The red section before 5 ns is the unknown (`x`) state before the first rising clock edge applies the synchronous reset.
