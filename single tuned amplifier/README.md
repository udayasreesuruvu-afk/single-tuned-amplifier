# Single Tuned Amplifier Using Verilog

## Overview

This project implements a digital equivalent of a **single-tuned amplifier** using Verilog HDL.

A conventional single-tuned amplifier is an analog amplifier that uses an LC resonant circuit as its load. The LC network provides maximum response around a particular resonant frequency.

Because Verilog RTL describes digital hardware, this project models the tuning behavior using a **fixed-point second-order resonator**.

The design demonstrates:

* Resonant amplification
* Fixed-point arithmetic
* Digital signal processing
* Verilog RTL design
* Testbench development
* Waveform simulation

---

## Block Diagram

```text
                 Input Signal
                      |
                      v
              +---------------+
              | Input Gain    |
              +-------+-------+
                      |
                      v
              +---------------+
              | Tuned          |
              | Resonator      |
              |                |
              | a1*y[n-1]      |
              | - a2*y[n-2]    |
              +-------+--------+
                      |
                      v
                 Output Signal
```

---

## Mathematical Model

The digital tuned amplifier uses the recurrence:

```text
y[n] = a1*y[n-1] - a2*y[n-2] + G*x[n]
```

where:

* `x[n]` = input signal
* `y[n]` = output signal
* `a1` = first resonator coefficient
* `a2` = second resonator coefficient
* `G` = input gain

The feedback terms create a resonant response around a selected normalized frequency.

---

## Fixed-Point Representation

The coefficients are represented using Q15 fixed-point arithmetic.

The approximate coefficients used are:

```text
a1 ≈ 1.585
a2 ≈ 0.9604
```

The Verilog implementation stores these coefficients as scaled integers.

For Q15:

```text
coefficient_integer = coefficient × 2^15
```

After multiplication, the result is shifted right by 15 bits to restore the fixed-point scale.

---

## Why Use a Digital Model?

A real single-tuned amplifier contains analog components such as:

* Transistor
* Resistor
* Inductor
* Capacitor
* Biasing network

Its resonant frequency is approximately determined by the LC network.

Verilog RTL cannot directly model the continuous analog behavior of an LC circuit in ordinary synthesizable digital logic.

Therefore, this project models the **functional behavior** of the tuned amplifier as a digital resonator.

For transistor-level or true analog simulation, Verilog-A, SPICE, or an analog simulator would be more appropriate.

---

## Project Structure

```text
single-tuned-amplifier-verilog/
│
├── README.md
│
├── single_tuned_amplifier.v
│
├── tb_single_tuned_amplifier.v
│
└── output/
    └── simulation_output.txt
```

---

## Design Parameters

The main parameters are:

```verilog
INPUT_WIDTH  = 16
OUTPUT_WIDTH = 32

A1 = 51938
A2 = 31470

GAIN = 2
```

The 32-bit output is used to provide additional headroom for the accumulated resonator output.

---

## Testbench

The testbench performs two basic tests.

### Test 1 — Impulse

An input impulse is applied:

```text
1000, 0, 0, 0, 0, 0, ...
```

The resonator responds with a decaying oscillation.

Expected qualitative behavior:

```text
Input:

     |
     |
-----|----------------------------

Output:

       /\       /\       /\
      /  \     /  \     /  \
-----/----\---/----\---/----\------
```

This demonstrates the resonant response of the tuned system.

---

### Test 2 — Multiple Input Samples

The testbench then applies:

```text
500
1000
500
0
0
0
...
```

The resonator continues to respond according to its feedback coefficients.

---

## Simulation Using Icarus Verilog

Install Icarus Verilog.

Compile:

```bash
iverilog -o tuned_amp_sim \
    single_tuned_amplifier.v \
    tb_single_tuned_amplifier.v
```

Run:

```bash
vvp tuned_amp_sim
```

---

## Expected Terminal Output

The terminal displays:

```text
==============================================
       SINGLE TUNED AMPLIFIER TEST
==============================================
Time    Input       Output
----------------------------------------------
26000   1000        2000
36000   0           ...
46000   0           ...
56000   0           ...
66000   0           ...
76000   0           ...
...
----------------------------------------------
Simulation completed.
==============================================
```

The output should exhibit a decaying oscillatory response after the impulse.

---

## Waveform Simulation

The testbench creates:

```text
single_tuned_amplifier.vcd
```

Open the waveform:

```bash
gtkwave single_tuned_amplifier.vcd
```

Add these signals:

```text
clk
rst
input_signal
output_signal
```

The output waveform should show the resonant response.

---

## Testbench Verification

The testbench verifies:

1. Reset operation
2. Input signal application
3. Resonator feedback
4. Output generation
5. Response after an impulse
6. Output decay
7. VCD waveform generation

---

## Hardware Implementation

The design can potentially be synthesized on an FPGA.

Possible FPGA platforms include:

* Xilinx FPGA
* Intel/Altera FPGA
* Lattice FPGA
* Artix-7
* Spartan-7

A DAC or PWM output stage would be required to convert the digital output into an analog signal if the goal is to drive an analog amplifier.

Possible architecture:

```text
Analog Input
     |
     v
    ADC
     |
     v
+-------------+
| FPGA        |
|             |
| Tuned       |
| Amplifier   |
|             |
| Resonator   |
+------+------+
       |
       v
      DAC
       |
       v
Analog Output
```

---

## Applications

The concept can be used for:

* Digital signal processing
* FPGA-based filtering
* Audio frequency selection
* Communication systems
* Narrow-band signal detection
* Digital resonators
* Educational DSP projects

---

## Important Difference From an Analog Single-Tuned Amplifier

This project is a **digital functional model**, not a transistor-level analog implementation.

A conventional analog single-tuned amplifier typically consists of:

```text
              VCC
               |
              LC
               |
               +------ Output
               |
              BJT
               |
              GND
```

Its frequency response is determined by the physical LC resonant network.

This Verilog project instead creates an equivalent narrow-band resonant response using digital feedback.

---

## Future Improvements

Possible improvements include:

* Parameterized center frequency
* Parameterized quality factor
* Runtime tuning
* ADC interface
* DAC interface
* AXI-Stream interface
* FPGA implementation
* Frequency sweep testbench
* Automatic bandwidth measurement
* Gain measurement
* MATLAB/Python comparison
* Real-time spectrum analyzer

---

## License

This project is intended for educational and academic use.

You may modify and extend the source code for your own FPGA, DSP, and Verilog projects.

---

## Author

**Your Name**

Single Tuned Amplifier Using Verilog HDL

Verilog | FPGA | DSP | Digital Resonator | Signal Processing
