# 🛗 Two-Floor Elevator Controller using Moore Finite State Machine (FSM)

## Overview

This project implements a **two-floor elevator controller** using a **Moore Finite State Machine (FSM)** in Verilog HDL.

The controller was designed following a specification-driven RTL design methodology rather than directly writing Verilog code. The design process included specification analysis, assumption definition, state identification, state transition table creation, RTL implementation, and functional verification using simulation.

This project is part of my RTL Design learning roadmap aimed at developing industry-oriented digital design skills.

---

## Features

* Two-floor elevator (Ground Floor and First Floor)
* Moore FSM implementation
* Four-state controller architecture
* Door opens immediately upon reaching the requested floor
* Door remains open for one clock cycle
* Door closes automatically on the next clock cycle
* One floor movement per clock cycle
* Asynchronous reset
* Functional simulation using a Verilog testbench

---

## Design Assumptions

To keep Version 1 focused on FSM design, the following assumptions were made:

* Elevator serves only two floors.
* Elevator starts at the Ground Floor after reset.
* One request button is available for each floor.
* Elevator moves one floor per clock cycle.
* Door opens immediately upon arrival.
* Door remains open for one clock cycle.
* Door closes automatically on the next clock cycle.
* New requests are ignored until the current request is completely serviced.
* Simultaneous button presses are considered invalid and are intentionally ignored in this version.

---

## Inputs

| Signal | Description          |
| ------ | -------------------- |
| clk    | System clock         |
| reset  | Asynchronous reset   |
| gf     | Ground floor request |
| ff     | First floor request  |

---

## Outputs

| Signal | Description                                       |
| ------ | ------------------------------------------------- |
| door   | Door status (1 = Open, 0 = Closed)                |
| floor  | Current floor (0 = Ground Floor, 1 = First Floor) |

---

## FSM States

| State | Description                |
| ----- | -------------------------- |
| GF_DC | Ground Floor - Door Closed |
| GF_DO | Ground Floor - Door Open   |
| FF_DC | First Floor - Door Closed  |
| FF_DO | First Floor - Door Open    |

---

## Project Structure

```
Elevator_Controller/
│
├── rtl/
│   └── elevator.v
│
├── tb/
│   └── elevator_tb.v
│
├── docs/
│   ├── specification.md
│   ├── assumptions.md
│   ├── state_transition_table.md
│   ├── state_diagram.png
│   └── waveform.png
│
└── README.md
```

---

## Verification

The controller was verified using a dedicated Verilog testbench.

The following scenarios were simulated:

* Reset operation
* Ground floor request
* First floor request
* Door opening
* Door closing
* State transitions between all valid states

---

## Hardware Inference (Synthesis Perspective)

From a synthesis point of view, this design infers:

* A 2-bit state register implemented using flip-flops
* Combinational next-state logic
* Moore output decoding logic for `door` and `floor`
* Asynchronous reset logic to initialize the controller to the Ground Floor with the door closed

---

## Future Improvements

Future versions may include:

* Multiple floor support
* Request queue handling
* Simultaneous request arbitration
* Door timer
* Emergency stop
* Overload detection
* Floor sensors
* Parameterized floor count

---

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave

---

## Learning Objectives

This project was completed to strengthen understanding of:

* Moore FSM Design
* Specification-driven RTL Design
* State Encoding
* State Transition Design
* Synthesizable Verilog
* Testbench Development
* RTL Verification
* Hardware Inference

---

## Author

**Harinandanan S**

B.Tech Electronics and Communication Engineering

Learning RTL Design through specification-driven digital system design.
