# General-Purpose Processor Design (COE 328 - Lab 6)

A digital systems engineering project implementing a simple general-purpose processor in VHDL using Quartus Prime, structured around four core subsystems: storage, combinational logic, control, and output.

---

## Key Features & Architecture

* **Storage Subsystem:** Utilizes two 8-bit registers (`Latch1` and `Latch2`) to capture input operands $A$ and $B$ on the rising edge of the clock, providing stable inputs to the ALU.
* **Control Unit (FSM & Decoder):** 
  * A **Finite State Machine (FSM)** acting as a control counter that cycles through states based on clock pulses.
  * A **4:16 Decoder** built from dual 3:8 decoders to convert the FSM's 4-bit state output into a 16-bit operation-select signal for the ALU.
* **Arithmetic Logic Unit (ALU):** Executes diverse arithmetic and logic operations based on microcode control signals, featuring custom instruction sets (such as bitwise manipulations, two's complement, and conditional operations).
* **Visualization & Display:** Integrated 7-segment display logic and simulation waveform analysis to verify output states and operational timing.

---

## Technical Stack & Tools
* **Hardware Description Language:** VHDL
* **Design Environment:** Altera / Intel Quartus Prime
* **Simulation:** Simulation Waveform Editor (`.vwf`)
* **Target Hardware:** FPGA components

---

## Problem Set Implementations
* **Problem 1:** Automated sequential data processing combining an FSM control unit with an ALU core to cycle through standard arithmetic and logic operations.
* **Problem 2:** Customized ALU instruction set implementation, featuring bit modifications, bitwise NANDing, offset summations, and two's complement calculations.
* **Problem 3:** Modified control rules utilizing the FSM's student ID output to drive 7-segment display logic.

---

## Repository Structure
* **`VHDL/`** – Source files for the registers, decoders, FSM, and customized ALU modules.
* **`Simulation/`** – Waveform configuration files (`.vwf`) demonstrating timing and functional verification.
* **`Report/`** – Comprehensive lab report documenting schematic diagrams, truth tables, and waveform results.
