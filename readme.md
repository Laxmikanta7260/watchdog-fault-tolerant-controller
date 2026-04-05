# Verilog Watchdog-Based Fault-Tolerant Controller

## Overview
This project implements a simple fault-tolerant digital system in Verilog.
A watchdog timer continuously monitors a heartbeat signal. If the heartbeat
stops for a certain time, a fault is detected. A finite state machine (FSM)
then tries to recover the system by generating a reset pulse. If failures
keep happening repeatedly, the system enters a SAFE state.

## Core Idea
- Heartbeat present -> system is working normally
- Heartbeat missing -> watchdog detects fault
- Fault detected -> FSM triggers reset
- Repeated faults -> system enters SAFE state

## Features
- Heartbeat monitoring
- Configurable timeout
- Fault detection
- FSM-based recovery
- Fault counter (tracks number of failures)
- SAFE state after repeated faults
- Simulation using Icarus Verilog
- Waveform visualization using GTKWave

## Files in Project
watchdog_timer.v
    Detects missing heartbeat and generates timeout signal

recovery_fsm.v
    Controls recovery logic and SAFE state behavior

top_watchdog_system.v
    Connects watchdog and FSM together

tb_top_watchdog_system.v
    Testbench for simulation

## FSM States
IDLE     (000) -> waiting for start
RUN      (001) -> normal operation
FAULT    (010) -> fault detected
RECOVER  (011) -> reset pulse generated
SAFE     (100) -> system stopped after repeated faults

## How It Works
1. System starts in IDLE state
2. When start = 1, it moves to RUN state
3. Watchdog monitors heartbeat signal
4. If heartbeat stops, fault_out becomes 1
5. FSM detects fault and moves to FAULT state
6. FSM generates reset pulse in RECOVER state
7. Fault counter increases
8. If faults continue, system enters SAFE state

## Simulation Steps

Compile:
iverilog -o top_tb watchdog_timer.v recovery_fsm.v top_watchdog_system.v tb_top_watchdog_system.v

Run:
vvp top_tb

Open waveform:
gtkwave top_watchdog.vcd

## Expected Output
- Heartbeat pulses at first
- Heartbeat stops
- fault_out becomes 1
- reset_out pulses
- fault_count increases (1, 2, 3)
- safe_out becomes 1
- state_out becomes SAFE (100)



## Waveform Output
Below is the simulation waveform showing system behavior:
![Waveform](images/waveform.png)



## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave

