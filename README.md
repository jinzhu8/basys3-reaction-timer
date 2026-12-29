# Basys 3 Reaction-Time Tester

A reaction-time game in SystemVerilog on the Digilent Basys 3 FPGA, built for IEEE at UCLA's Digital Audio Visualizer (DAV) team, Lab 010: "Just In Time."

Press the start button, wait through a random delay, and when the GO LED lights, press again as fast as you can. The FPGA measures your reaction time in milliseconds and shows it on the seven-segment display.

> **Status: in progress.** The modules below are written and code-reviewed, including must-fix corrections to the RNG port connection and reset handling in divided-clock domains. Board bring-up, check-off, and demo media are still to come.

<!-- TODO: Add a photo/video of the board running, and the state + block diagrams. -->

## How it works

A four-state FSM in `stopwatch_top` controls the game:

| State | What happens |
| --- | --- |
| `RESET` | Display reads 0000. The LFSR random number generator free-runs so the delay depends on when you press. Waits for the start button. |
| `SET` | Waits out a random delay: a counter counts 100 MHz cycles until it reaches `random_num << 20`, about 10.5 ms per RNG unit (roughly 0–2.7 s). |
| `GO` | GO LED on, stopwatch counts milliseconds. Waits for the reaction press. |
| `SCORE` | Stopwatch frozen, final reaction time displayed. Holds until reset. |

```mermaid
stateDiagram-v2
    RESET --> SET: start button
    SET --> GO: random delay elapsed
    GO --> SCORE: start button
    SCORE --> RESET: rst
```

## Modules

| Module | Description |
| --- | --- |
| `clock_divider` | Parameterized divider; default 100 MHz → 1 kHz with 50% duty cycle, counter width from `$clog2`. |
| `stopwatch` | Counts milliseconds on the 1 kHz clock while `start_watch` is high, 0–9999 ms. |
| `seven_segment_digit` | One decimal digit → active-low seven-segment pattern. |
| `binary_to_ssd` | Splits the binary millisecond count into four decimal digits and encodes each. |
| `basys_ssd` | Multiplexes the four digits onto the display, one per millisecond (250 Hz full refresh). |
| `random_number_generator` | 8-bit Fibonacci LFSR, feedback = bits 7⊕5⊕4⊕3, non-zero seed. |
| `stopwatch_top` | FSM and integration: delay counter, module wiring, board I/O. |

## Repository layout

```
src/            SystemVerilog sources
constraints/    Basys 3 pin constraints (basys3.xdc)
docs/images/    Board photo/video, state and block diagrams
```

## Running it

1. Create a Vivado project targeting the Basys 3 (Artix-7 XC7A35T).
2. Add the sources in `src/` and the constraints in `constraints/`.
3. Set `stopwatch_top` as the top module.
4. Synthesize, implement, generate the bitstream, and program the board.
5. Press the center button to start, wait for the GO LED, and press again. The display shows your reaction time in milliseconds. Press the up button to reset.

Pin choices in the constraints: center button (U18) = start/stop, up button (T18) = reset, LD0 (U16) = GO LED.

## What I learned

- Sequential logic and FSM design in SystemVerilog: state register, next-state logic, and Moore output logic with defaults to avoid inferred latches.
- Why hardware cannot "wait": delays are counters compared against a target, and `#` timing delays exist only in simulation, not in synthesizable RTL.
- Clock division for millisecond timing and display multiplexing, and why reset needs care in divided-clock domains.
- Pseudo-random delay generation with an LFSR, including why the seed must be non-zero.

## Verification

So far: all seven modules reviewed together for interface consistency (port names/widths), FSM behavior against the lab spec, LFSR feedback taps, display multiplexing rate (250 Hz), and reset behavior. The constraints file uses proposed Basys 3 pin choices and has not yet been confirmed on hardware.

Still to do: synthesize and program the board, record a demo, add state/block diagrams, and complete lab check-off.
