# COE 328 — General-Purpose Processor (VHDL)

A modular general-purpose processor designed in **VHDL** and simulated in **Altera Quartus II** for Digital Systems (COE 328, Spring 2026) at Toronto Metropolitan University. The design integrates clocked storage, finite-state control logic, an arithmetic logic unit (ALU), and seven-segment display output.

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
# Simple General-Purpose Processor

An 8-bit processor datapath built from registers, a finite state machine, a 4:16 decoder and an ALU, with results shown on seven-segment displays.

**VHDL · Digital logic design · FSM control · Waveform simulation**

## Highlights

- Integrated storage, control, combinational logic and output into one working design
- Built an FSM-driven control path that sequences nine ALU operations automatically
- Designed a 4:16 decoder from two 3:8 decoders
- Implemented three ALU variants: standard operations, custom instructions and a bit-parity check
- Tested each subsystem with truth tables and waveforms before integration

## Architecture

```mermaid
flowchart LR
    A[Input A] --> L1[Latch 1]
    B[Input B] --> L2[Latch 2]
    CLK[Clock / Reset] --> FSM[FSM<br>states 0 to 8]
    FSM -->|4-bit state| DEC[4:16 Decoder]
    L1 --> ALU[ALU]
    L2 --> ALU
    DEC -->|operation select| ALU
    ALU --> OUT[Seven-segment display]
    FSM -->|student ID digit| OUT
```

| Component | Role |
|---|---|
| **Latch 1 and Latch 2** | 8-bit registers that capture operands A and B on the rising clock edge |
| **FSM** | Steps through states 0 to 8, one per clock cycle |
| **4:16 decoder** | Converts the 4-bit state into a one-hot operation select |
| **ALU** | Executes the selected operation and flags negative results |

## Results

Test inputs: `A = 0x13` (`00010011`), `B = 0x63` (`01100011`)

### Problem 1: Arithmetic and logic operations

| State | Operation | Result |
|:---:|---|:---:|
| 0 | A + B | `0x76` |
| 1 | A − B | `-0x50` |
| 2 | NOT A | `0xEC` |
| 3 | A NAND B | `0xFC` |
| 4 | A NOR B | `0x8C` |
| 5 | A AND B | `0x03` |
| 6 | A XOR B | `0x70` |
| 7 | A OR B | `0x73` |
| 8 | A XNOR B | `0x8F` |

### Problem 2: Custom instruction set

| Function | Operation | Result |
|:---:|---|:---:|
| 1 | Replace the odd bits of A with those of B | `0x33` |
| 2 | A NAND B | `0xFC` |
| 3 | (A + B) − 5 | `0x71` |
| 4 | Two's complement of B | `0x9D` |

### Problem 3: Parity check

The FSM outputs one digit per state. The ALU reports `y` if the digit's binary form has an even number of 1s and `n` if it has an odd number. In this implementation, `y` is output as `1111` and `n` as `0000`.

| State | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| **Digit** | 5 | 0 | 1 | 3 | 1 | 1 | 3 | 6 | 3 |
| **Result** | y | y | n | y | n | n | y | y | y |

## Running the simulation

1. Open the project in a VHDL design tool and compile it.
2. Set `A = 00010011` and `B = 01100011`.
3. Reset the circuit, then run the clock for at least nine cycles.
4. Compare the waveforms with the results above.

## Author

**Ridika Tabassum**
Developed for COE 328, Digital Systems (Spring 2026)
