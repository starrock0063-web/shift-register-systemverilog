# Parameterized Clocked 8-Bit ALU (SystemVerilog)

A sequential 8-bit ALU with synchronous active-low reset (`rst_n`), enable (`en`), registered `result` and `valid_out`, and status flags (`carry`, `zero`, `negative`, `overflow`).

## Simulation (Icarus Verilog + GTKWave)
```bash
iverilog -g2012 -Wall -o clocked_alu.out clocked_alu.sv clocked_alu_tb.sv
vvp clocked_alu.out
gtkwave clocked_alu.vcd