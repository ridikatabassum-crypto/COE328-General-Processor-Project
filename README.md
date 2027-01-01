# COE 328 General-Purpose Processor (VHDL)

Simple general-purpose processor designed in **VHDL** and simulated in **Altera Quartus II** for Digital Systems (COE 328, Spring 2026).

## Architecture
- **Storage:** 8-bit registers (`Latch1`, `Latch2`) stabilizing operands `A` and `B` on rising clock edges.
- **Control:** Finite State Machine (FSM) driving a 4:16 decoder (from two 3:8 decoders) to generate operation selects.
- **Execution:** Multi-function ALU supporting arithmetic, bitwise logic, two's complement, and custom problem sets (Problems 1–3).
- **Output:** Waveform verification (`.vwf`) and seven-segment display mapping.

## Repository Layout
- `vhdl/` — VHDL source modules
- `Simulation/` — Quartus waveform (`.vwf`) files
- `Report/COE328-Lab6-Report.pdf` — Full lab report, truth tables, and analysis

## Verification & Notes
- Individual modules and integrated flows were verified via Quartus waveform simulations; see `Report/COE328-Lab6-Report.pdf` for full tables and Problem 3 display-mapping notes.
- `.vhd` files can be read in any text editor; re-running simulations requires Quartus Prime.
