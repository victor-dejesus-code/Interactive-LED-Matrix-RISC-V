# Interactive-LED-Matrix-RISC-V

An interactive pixel painting application developed entirely in RISC-V Assembly using the Ripes processor simulator.

This project demonstrates low-level programming, computer architecture, and hardware-software interaction through Memory-Mapped I/O (MMIO).

## Project Demonstration

The following five-minute video presents the application and its technical implementation as part of a collaborative academic project.

[![Watch Project Demonstration](https://img.youtube.com/vi/_GYsb545nuU/0.jpg)](https://www.youtube.com/watch?v=_GYsb545nuU)

**Click the image above to watch the full demonstration.**

## Features

- Interactive 35 × 25 pixel canvas.
- Cursor navigation using a directional pad (D-Pad).
- RGB color selection and combination.
- Seven available drawing colors.
- Pixel erasing functionality.
- Canvas boundary checking.
- Button-state tracking to prevent unintended repeated movement.
- Preservation of previously painted pixels.

## Technical Concepts

- RISC-V Assembly (RV32)
- Memory-Mapped I/O (MMIO)
- Stack and register management
- Bitwise operations and masking
- Pointer arithmetic
- Subroutine calls
- Hardware polling
- Input state management

## Hardware Configuration

| Peripheral | Configuration |
|---|---|
| Processor | RISC-V 32-bit |
| LED Matrix | 35 columns × 25 rows |
| D-Pad | Directional navigation |
| Switches | Color selection and erasing |

## Controls

| Input | Function |
|---|---|
| D-Pad Up | Move up |
| D-Pad Down | Move down |
| D-Pad Left | Move left |
| D-Pad Right | Move right |
| Switch 0 | Eraser |
| Switch 1 | Red |
| Switch 2 | Green |
| Switch 3 | Blue |
| All switches off | Navigate without painting |

Multiple RGB switches can be activated simultaneously to generate different colors using bitwise OR operations.

## Implementation

The application interacts with simulated hardware peripherals through memory-mapped addresses.

Cursor movement is implemented using address arithmetic, with horizontal movements of 4 bytes and vertical movements of 140 bytes.

The program continuously polls the hardware inputs, tracks button states, and updates the LED matrix according to the selected color and cursor position.

The stack is used to preserve return addresses during nested subroutine calls.

## Getting Started

1. Download and install [Ripes](https://github.com/mortbopet/Ripes).
2. Select a 32-bit RISC-V processor.
3. Configure the LED Matrix, D-Pad, and Switches in the I/O tab.
4. Set the LED Matrix dimensions to 35 × 25.
5. Open `src/RISCV_paint.s`.
6. Run the simulation and start drawing.

## Repository Structure

    Interactive-LED-Matrix-RISC-V/
    ├── src/
    │   └── RISCV_paint.s
    └── README.md

## Contributors

Developed collaboratively as an academic project at the University of Puerto Rico at Mayagüez (UPRM).

- [ernestosoto3](https://github.com/ernestosoto3)
- [victor-dejesus-code](https://github.com/victor-dejesus-code)

