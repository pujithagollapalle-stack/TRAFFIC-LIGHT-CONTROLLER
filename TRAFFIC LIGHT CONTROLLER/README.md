# Traffic Light Controller using Verilog

## Overview

This project implements a simple Traffic Light Controller using Verilog HDL. The controller uses a Finite State Machine (FSM) to cycle through Green, Yellow, and Red traffic light states.

## Features

- Finite State Machine (FSM) implementation
- Green → Yellow → Red sequence
- Functional testbench
- Simulation waveform generation
- Beginner-friendly digital design project

## Project Structure

```
Traffic-Light-Controller/
├── src/
├── testbench/
├── simulation/
├── docs/
└── README.md
```

## State Sequence

Green → Yellow → Red → Green

## How to Run

Compile:

```bash
iverilog -o traffic_light src/traffic_light_controller.v testbench/traffic_light_controller_tb.v
```

Run:

```bash
vvp traffic_light
```

Generate waveform:

```bash
gtkwave traffic_light_controller.vcd
```

## Simulation Result

The testbench verifies the correct transition of traffic light states through Green, Yellow, and Red in a repeating cycle.

## Applications

- Smart Traffic Systems
- FPGA-Based Controllers
- Embedded Systems
- FSM Learning Projects

## Author

Your Name