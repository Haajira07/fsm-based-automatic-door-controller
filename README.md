# fsm-based-automatic-door-controller


# Automatic Door Controller using FSM

## Overview
This project implements an Automatic Door Controller using a Finite State Machine (FSM) approach in Verilog HDL.

The controller is designed to manage the opening and closing of an automatic door based on input conditions. FSM logic is used to represent and control the different operating states of the door.

## Working Principle
The automatic door controller operates through different states based on the input signals.

- **Closed State:** The door remains closed while no opening condition is detected.
- **Opening State:** When the opening condition is triggered, the controller transitions to the opening state.
- **Open State:** The door remains open according to the defined control logic.
- **Closing State:** The controller transitions towards closing the door based on the input conditions.

The FSM manages transitions between these states to control the door's operation.

## FSM Design
The project uses a Finite State Machine to define the states and transitions of the automatic door controller.

The FSM flowchart represents the control logic and transition sequence.

## HDL Implementation
The design is implemented using Verilog HDL and simulated using EDA Playground.

**EDA Playground:** https://edaplayground.com/x/qByi

## Tools & Technologies
- Verilog HDL
- EDA Playground
- Finite State Machine (FSM)
- RTL Design

## Project Category
Digital Design | RTL Design | Verilog HDL
