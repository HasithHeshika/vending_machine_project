# Vending Machine Controller - Verilog FSM Implementation

## Project Overview

This project implements a **Finite State Machine (FSM)** based Vending Machine Controller in Verilog HDL. The design follows synchronous design principles and is suitable for FPGA/ASIC implementation.

## Specifications

### Machine Parameters
- **Item Price**: 50 units
- **Accepted Coins**: 10, 20, 50 units
- **Features**:
  - Multiple coin insertion support
  - Balance accumulation
  - Automatic dispensing when balance ≥ price
  - Change calculation and return
  - Synchronous reset capability

### FSM States

```
┌─────────────┐
│    IDLE     │ ◄──────────────┐
└──────┬──────┘                │
       │ Coin inserted         │
       ▼                        │
┌─────────────┐                │
│ ACCEPT_COIN │                │
└──────┬──────┘                │
       │ Balance ≥ 50           │
       ▼                        │
┌─────────────┐                │
│  DISPENSE   │                │
└──────┬──────┘                │
       │                        │
       ├──────► If change > 0   │
       │        ┌─────────────┐ │
       │        │RETURN_CHANGE│─┘
       │        └─────────────┘
       └──────► If change = 0 ─┘
```

### Module Interface

#### Inputs
- `clk` - Clock signal (positive edge triggered)
- `reset` - Active-high synchronous reset
- `coin_10` - Signal indicating 10-unit coin insertion
- `coin_20` - Signal indicating 20-unit coin insertion
- `coin_50` - Signal indicating 50-unit coin insertion

#### Outputs
- `dispense` - Item dispense signal (high for 1 clock cycle)
- `change[7:0]` - Change amount to be returned (valid during RETURN_CHANGE state)

## File Structure

```
vending_machine_project/
├── vending_machine.v       # Main FSM controller module
├── vending_machine_tb.v    # Comprehensive testbench
└── README.md               # This file
```

## Design Features

### 1. **Synchronous Design**
- All state transitions occur on positive clock edge
- Active-high reset for initialization
- No combinational loops or latches

### 2. **Modular FSM Structure**
- Separate sequential and combinational always blocks
- Clear state encoding using localparam
- Well-defined next-state logic

### 3. **Robust Operation**
- Default assignments prevent latch inference
- Handles edge cases (exact payment, overpayment)
- Safe reset to IDLE state at any time

### 4. **Comprehensive Testing**
The testbench includes:
- ✓ Exact payment scenarios
- ✓ Overpayment with change return
- ✓ Multiple coin insertion sequences
- ✓ Reset during transaction
- ✓ Sequential transactions
- ✓ Signal monitoring and waveform generation

## Simulation Instructions

### Using Icarus Verilog

```bash
# Compile the design and testbench
iverilog -o vending_machine_sim vending_machine.v vending_machine_tb.v

# Run simulation
vvp vending_machine_sim

# View waveforms (if GTKWave is installed)
gtkwave vending_machine.vcd
```

### Using ModelSim/QuestaSim

```bash
# Compile
vlog vending_machine.v vending_machine_tb.v

# Simulate
vsim -c vending_machine_tb -do "run -all; quit"

# Or with GUI
vsim vending_machine_tb
```

### Using Xilinx Vivado

1. Create new project
2. Add `vending_machine.v` as design source
3. Add `vending_machine_tb.v` as simulation source
4. Run behavioral simulation

## Test Scenarios

### Test 1: Exact Payment
- Insert: 50 units
- Expected: Dispense = 1, Change = 0

### Test 2: Overpayment
- Insert: 10 + 50 = 60 units
- Expected: Dispense = 1, Change = 10

### Test 3: Multiple Coins (Exact)
- Insert: 20 + 20 + 10 = 50 units
- Expected: Dispense = 1, Change = 0

### Test 4: Multiple Coins (Overpayment)
- Insert: 20 + 50 = 70 units
- Expected: Dispense = 1, Change = 20

### Test 5: Reset During Transaction
- Insert: 20 + 10 = 30 units
- Action: Assert reset
- Expected: Return to IDLE, no dispense

### Test 6: Sequential Transactions
- Multiple back-to-back purchases
- Expected: Each transaction completes successfully

## Timing Diagram Example

```
Clock    : ___╱‾╲_╱‾╲_╱‾╲_╱‾╲_╱‾╲_╱‾╲_╱‾╲_
Reset    : ‾‾‾╲___╱‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
coin_50  : _____╱‾╲_______________________
State    : IDLE  ACCEPT  DISPENSE  IDLE
Dispense : _______________╱‾╲_____________
Balance  : 00    50      50      00
```

## Viva/Interview Questions & Answers

### Q1: Why use separate always blocks for sequential and combinational logic?
**A**: Separating sequential and combinational logic improves code readability, reduces errors, and follows RTL coding best practices. The sequential block handles state and register updates on clock edges, while the combinational block computes next-state logic and outputs.

### Q2: What happens if multiple coin signals are high simultaneously?
**A**: The current design assumes only one coin signal is high at a time (as specified). In a real implementation, you could add priority encoding or error detection logic.

### Q3: Why use localparam instead of parameter?
**A**: `localparam` prevents accidental override during module instantiation, ensuring state encoding remains consistent. It's preferred for internal constants.

### Q4: How is metastability handled?
**A**: In a real implementation, coin input signals should be synchronized using a 2-FF synchronizer chain to prevent metastability issues from asynchronous inputs.

### Q5: Can this design be synthesized?
**A**: Yes, this design follows synthesis-friendly coding practices: no latches, proper reset, synchronous design, and explicit state encoding.

## Synthesis Considerations

- **Clock Frequency**: Design can operate at typical FPGA frequencies (50-100 MHz)
- **Resource Usage**: Minimal - approximately:
  - 2 flip-flops for state register
  - 8 flip-flops for balance register
  - Combinational logic for FSM transitions
- **Timing**: Single-cycle operations, no critical paths

## Future Enhancements

1. **Multi-item Support**: Add item selection inputs
2. **Display Interface**: 7-segment display driver for balance/change
3. **Coin Return**: Physical mechanism control for returning exact change
4. **Inventory Management**: Track item availability
5. **Bill Acceptor**: Support paper currency (100, 500 units)
6. **Payment Methods**: Card reader, digital payment integration

## Author Notes

This design demonstrates fundamental FSM concepts suitable for:
- Digital design courses
- FPGA/ASIC interviews
- Educational purposes
- Viva examinations

The code is thoroughly commented to aid understanding and explanation during viva voce examinations.

---

**Version**: 1.0  
**Date**: December 22, 2025  
**License**: Educational/Open Source
