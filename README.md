# COE 328 — General-Purpose Processor (VHDL)

A modular general-purpose processor designed in **VHDL** and simulated in **Altera Quartus II** for Digital Systems (COE 328, Spring 2026) at Toronto Metropolitan University. The design integrates clocked storage, finite-state control logic, an arithmetic logic unit (ALU), and seven-segment display output.

> **Full Technical Report:** [`Report/COE328-Lab6-Report.pdf`](Report/COE328-Lab6-Report.pdf) — includes complete truth tables, block diagrams, schematics, and waveform analysis.

---

## Key Highlights
- **End-to-End Hardware Design:** Designed, simulated, and integrated four core processor subsystems in VHDL rather than testing isolated circuits.
- **Hierarchical Logic:** Built a 4:16 operation decoder structurally from two 3:8 decoders to translate FSM states into ALU control signals.
- **Verified Through Simulation:** Validated every subsystem independently with Quartus waveform (`.vwf`) tests and truth tables before full system integration.

---

## System Architecture & Breakdown

The processor operates across four synchronized stages on each clock cycle:

| Subsystem | Module(s) | Role in the Processor |
| :--- | :--- | :--- |
| **Storage** | `Latch1`, `Latch2` | Two 8-bit registers that capture operands `A` and `B` on the rising clock edge, keeping inputs stable for the ALU. |
| **Control** | FSM + `4:16 Decoder` | The Finite State Machine cycles through states `S0–S8` on each clock pulse. The 4:16 decoder (built from two 3:8 decoders) converts the 4-bit state into a 16-bit one-hot operation select (`OP`). |
| **Execution** | ALU (Problems 1 & 2) | Executes arithmetic and bitwise operations selected by `OP`, outputting upper/lower 4-bit results (`R1`, `R2`) and a `sign` flag for negative values. |
| **Output** | 7-Segment & Waveforms | Displays computed hex results and state-driven `'y'` / `'n'` indicators (Problem 3) verified via timing waveforms. |

### Implemented Problem Sets
- **Problem 1 (Integrated FSM + ALU Core):** Automated sequential execution stepping through 9 baseline arithmetic/logic operations (`76`, `50`, `EC`, `FC`, `8C`, `03`, `70`, `73`, `8F`).
- **Problem 2 (Custom ALU Operations):** Specialized 4-function ALU subset:
  1. Replace odd bits of `A` with odd bits of `B` (`33`)
  2. Bitwise NAND of `A` and `B` (`71`)
  3. Summation of `A` and `B`, decremented by 5 (`FC`)
  4. Two's complement of `B` (`9D`)
- **Problem 3 (Modified Control & Display Rule):** Uses the FSM student-ID sequence (`5, 0, 1, 3, 1, 1, 3, 6, 3`) with custom control logic to output `'y'` / `'n'` indicators (`1111` / `0000` in ALU code 3 simulation).
