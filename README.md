# Single-Cycle-RISC-V-RV32I-Processor-Core

Designed, implemented, and synthesized a 32-bit Single-Cycle RISC-V (RV32I) processor from scratch in Verilog using Cadence.

### Key Technical Contributions

* **RTL Design:** Developed modular hardware blocks including the Program Counter (PC), Instruction & Data Memories, 32x32 Register File, ALU, Immediate Generator, and Main/ALU Control Units.
* **ISA Support:** Implemented full support for RV32I base integer instructions across R, I, S, B, U, and J formats, including byte/half-word/word memory access (`LB`, `LH`, `LW`, `SB`, `SH`, `SW`).
* **Functional Verification:** Built self-checking testbenches in Verilog and verified execution against RISC-V assembly test programs.
* **Logic Synthesis:** Synthesized the RTL design into a gate-level netlist using **Cadence Genus** to analyze timing, area, and power metrics.
