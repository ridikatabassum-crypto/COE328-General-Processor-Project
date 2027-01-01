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
