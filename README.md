# Dual-Elevator Controller – SystemVerilog FSM

## Project Overview

This project focuses on the design and verification of a **Dual-Elevator Control System** using SystemVerilog and Finite State Machines (FSM).

The system controls two elevators operating in a building consisting of six levels: one basement, one ground floor, and four upper floors.

The controller manages user requests, elevator movement, directional scheduling, internal floor selections, and door operations to ensure efficient elevator operation.

## System Specifications

The elevator control system is designed to meet the following requirements:

- Control two elevators serving six levels (Basement, Ground Floor, and Floors 1–4).
- Support separate UP and DOWN call requests from each floor.
- Respond to the first received request.
- Handle internal elevator floor selections.
- Prioritize requests in the current direction of travel.
- Stop at requested floors along the current direction.
- Handle pending requests after completing internal floor selections.
- Prevent elevator movement while its doors are open.

## Design Features

- **FSM-Based Architecture:** Implemented using SystemVerilog Finite State Machines.
- **Request Management:** Handles external floor calls and internal elevator requests.
- **Directional Scheduling:** Manages upward and downward movement based on pending requests.
- **Elevator Coordination:** Controls two elevators and their respective movement operations.
- **Door Management:** Ensures elevator movement is disabled while doors are open.

## Verification

A SystemVerilog testbench is developed to verify the functionality of the elevator controller and exercise different operating scenarios.

Verification scenarios include:

- UP and DOWN floor requests.
- Internal floor selections.
- Multiple simultaneous floor requests.
- Requests received while an elevator is moving.
- Direction-based request handling.
- Elevator arrival at requested floors.
- Door opening and closing operations.
- Prevention of movement while doors are open.
- Boundary conditions at the basement and top floor.

## Tools and Technologies

- **HDL:** SystemVerilog
- **Design Methodology:** Finite State Machine (FSM)
- **Simulation:** Siemens QuestaSim
- **Verification:** SystemVerilog Testbench

## Repository Structure

```text
Dual-Elevator-Controller-SystemVerilog-FSM/
│
├── rtl/
│   └── Elevator_Controller.sv
│
├── testbench/
│   └── Elevator_Controller_tb.sv
│
├── simulation/
│   └── run.do
│
├── docs/
│   ├── Project_Specification.pdf
│   ├── Testplan.pdf
│   └── Project_Presentation.pdf
│
├── results/
│   └── Simulation_Waveforms/
│
└── README.md
```

*Note: The folder and file names above are suggested. Adjust them to match the actual project files.*

## Simulation Instructions

The project can be compiled and simulated using Siemens QuestaSim.

1. Open QuestaSim.
2. Navigate to the project directory.
3. Compile the SystemVerilog design and testbench.
4. Start the simulation.
5. Run the simulation and inspect the waveforms.
6. Review the testbench results to evaluate the controller functionality.

A simulation script (`run.do`) can be provided to automate the compilation and simulation process.

## Project Objectives

The main objectives of this project are:

- Apply FSM design principles to a practical digital control system.
- Develop a multi-elevator request management mechanism.
- Implement directional scheduling and movement control.
- Verify functional correctness through comprehensive simulation.
- Gain practical experience in SystemVerilog RTL design and verification.

## Author

**Islam Mohamed Sayed**

Digital Electronics and Communication Systems  
Faculty of Engineering – Ain Shams University

