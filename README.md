# In-Memory Compute

Comparing three ways of doing the same tiny binary-neural-network calculation on the open SKY130 process:

1. **Design 1:** in-memory computing array (SRAM-based, transistor level, ngspice)
2. **Design 2:** digital, narrow memory access (Verilog)
3. **Design 3:** digital, parallel memory banks (Verilog)

The question: when does in-memory computing actually beat a normal digital design, and when do noise and readout (ADC) costs cancel the gains?

## Layout

- `digital/` Verilog for the digital designs and testbenches
- `python/` neural network training and noise model (coming soon)
- `analog/` transistor-level in-memory array (coming soon)
- `results/` tables and charts (coming soon)

## Run the first test

```
cd digital
iverilog -o sim.out xnor_count.v tb.v
vvp sim.out
```

Expected counts: 2, 4, 0, 3.

## Status

Week 1: first XNOR-and-count block simulated and verified.
