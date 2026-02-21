FPGA-Based Electronic Voting Machine (EVM) 🗳️
📌 Project Overview
This project is a hardware-implemented Electronic Voting Machine (EVM) designed using Verilog HDL. The system is optimized for deployment on an FPGA board (Xilinx/Vivado) and features a robust security layer including a locking mechanism and duplicate voting prevention.

🚀 Key Features
Modular Design: 7 core sub-modules working in synchronization for high reliability.

Security Protocol:

Duplicate Voting Prevention: Intelligent logic ensures that a single user cannot cast multiple votes.

System Locking: A secure locking mechanism to prevent unauthorized access or tampering during the voting phase.

Hardware Stability: Integrated Button Debouncing to eliminate mechanical signal noise from physical switches.

Real-time Display: Uses a 7-Segment Controller with Binary-to-BCD conversion to show live vote counts.

🛠️ Module Breakdown
The system architecture follows a modular hierarchy:

Clock Generator: Scales the high-speed FPGA on-board clock to a 1Hz reference.

Button Debounce: Ensures clean signal transitions from physical switches.

FSM (Finite State Machine): The central controller managing states like IDLE, VOTE, LOCKED, and RESULT.

Binary to BCD: Converts binary vote totals for user-friendly decimal display.

LED Driver: Provides visual status indicators for system states.

7-Seg Controller: Drives the physical 4-digit or 2-digit 7-segment display.

Security Module: Implements the duplicate prevention and locking logic.

📂 Repository Structure
/rtl: All Verilog source code (.v files).

/constraints: FPGA pin mapping files (.xdc).

/simulation: Proteus circuit simulation files (.pdsprj).

/docs: Block diagrams and project documentation.

💻 How to Run
Simulation: Open the /simulation folder and run the Proteus project to see the circuit logic in action.

Vivado Setup:

Create a new project in Xilinx Vivado.

Import all files from the /rtl folder.

Add the constraints file from /constraints.

Run synthesis, implementation, and generate the bitstream to program your FPGA.
