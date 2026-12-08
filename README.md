# FPGA-Based Electronic Voting Machine (EVM)

## Project Overview

An FPGA-based Electronic Voting Machine designed using **Verilog HDL** for implementation on Xilinx FPGA platforms. The design follows a modular architecture and incorporates duplicate-voting prevention, system locking, button debouncing and real-time vote-count display.

The project combines digital logic design, finite state machine (FSM) implementation and FPGA development concepts.

## Key Features

- **Duplicate Voting Prevention:** Prevents a voter from casting multiple votes within the voting process.
- **System Locking:** Implements a locking mechanism to restrict further voting and control access to the result state.
- **Button Debouncing:** Eliminates unwanted signal transitions caused by mechanical switch noise.
- **Real-Time Vote Display:** Displays vote counts using binary-to-BCD conversion and a seven-segment display controller.
- **Modular Architecture:** Divides the design into independent Verilog modules for easier development and integration.

## Design Architecture

The design consists of a top-level EVM module and seven supporting modules:

| Module | Function |
|---|---|
| Clock Generator | Generates 1 Hz and 2 Hz clock signals from the FPGA clock |
| Button Debounce | Filters mechanical switch noise |
| FSM (State Machine) | Controls voting states, locking and result display |
| Binary-to-BCD | Converts binary vote counts into decimal representation |
| LED Driver | Provides visual status indications |
| Seven-Segment Controller | Controls the seven-segment display |
| Supporting Logic | Integrates timing and display-related functionality |

## Repository Structure

```text
EVM-FPGA-Implementation/
│
├── constraints/       # FPGA constraint files (.xdc)
├── docs/              # Project documentation and demo video
├── rtl/               # Verilog HDL source files
├── sim/               # Proteus simulation project
│
└── README.md
```

## Tools & Technologies

- **HDL:** Verilog
- **FPGA Design Tool:** Xilinx Vivado
- **Circuit Simulation:** Proteus
- **Implementation Platform:** Xilinx FPGA

## How to Run

### FPGA Implementation (Vivado)

1. Create a new project in Xilinx Vivado.
2. Add the Verilog source files from the `rtl/` directory.
3. Set `evm.v` as the top-level module.
4. Add the FPGA constraint file from the `constraints/` directory.
5. Run synthesis and implementation.
6. Generate the bitstream for FPGA programming.

### Circuit Simulation (Proteus)

1. Open the `EVM.pdsprj` file inside the `sim/` directory using Proteus.
2. Inspect the circuit configuration and run the simulation.

## Project Demonstration

[View EVM Demonstration Video](docs/EVM.mp4)

---

**Developed as an academic project using Verilog HDL and FPGA design concepts.**
