# 64-bit Hierarchical Carry Look Ahead Adder (CLA) using 4-bit CLA Blocks

## 📌 Project Overview
This project implements a **64-bit Hierarchical Carry Look Ahead Adder (CLA)** using a **4-bit Carry Look Ahead (CLA) module** as the main building block. The design follows a multi-level hierarchical structure to generate carry signals efficiently, reducing propagation delay compared to Ripple Carry Adders.

The project includes:
- RTL design of all modules
- Hierarchical CLA carry network (4-bit → 16-bit → 64-bit)
- 64-bit adder integration
- Full testbench verification
- Simulation waveforms and logs
- Synthesis and implementation results

## 🎯 Project Specifications

### Step 1: 4-bit CLA Carry Network
Design a 4-bit carry look ahead carry network using Generate (G) and Propagate (P) signals.

**Inputs:**
- cin
- g0, p0
- g1, p1
- g2, p2
- g3, p3

**Outputs:**
- c1, c2, c3, c4
- Group Generate (G0_3)
- Group Propagate (P0_3)

### Step 2: 64-bit Hierarchical CLA Adder
Build a full **64-bit CLA adder** using hierarchical structure:
- 4-bit CLA blocks to form 16-bit CLA
- 16-bit CLA blocks to form 64-bit CLA
- Carry signals are used to generate the final 64-bit sum

**Inputs:**
- A[63:0]
- B[63:0]
- Cin

**Outputs:**
- Sum[63:0]
- Cout

## 🧠 CLA Logic Explanation

### Generate and Propagate
For each bit:
- G = A & B
- P = A ^ B

### Carry Equations (4-bit CLA)
The carry signals are computed as:

C1 = G0 + (P0 * Cin)  
C2 = G1 + (P1 * G0) + (P1 * P0 * Cin)  
C3 = G2 + (P2 * G1) + (P2 * P1 * G0) + (P2 * P1 * P0 * Cin)  
C4 = G3 + (P3 * G2) + (P3 * P2 * G1) + (P3 * P2 * P1 * G0) + (P3 * P2 * P1 * P0 * Cin)  

Hierarchical levels use group generate/propagate signals to avoid large fan-in gates.

## 🏗️ Project Structure

📂 64-bit-Hierarchical-CLA-Adder  
│── gp_generation.v  
│── sum_logic.v  
│── cla_4bit.v  
│── cla_16bit.v  
│── cla_64bit.v  
│── adder_64bit.v  
│── tb_adder_64bit.v  
│── README.md  
│── Project_Report.pdf  

## 📌 Modules Description

### ✅ G,P Generation Module
Generates propagate and generate signals for each bit:
- G = A & B
- P = A ^ B

### ✅ SUM Module
Computes sum bits using:
- Sum = P ^ Carry

### ✅ 4-bit CLA Carry Network
Computes C1 to C4 from Cin and G/P inputs, also generates group signals.

### ✅ 16-bit Hierarchical CLA
Built using four 4-bit CLA blocks.

### ✅ 64-bit Hierarchical CLA
Built using four 16-bit CLA blocks and multiple 4-bit CLA blocks.

### ✅ 64-bit Adder (Top Module)
Integrates:
- G/P generation
- Carry look ahead network
- Sum generation

Produces final Sum[63:0] and Cout.

## 🧪 Verification & Testing
A full testbench was created to validate the functionality of the 64-bit adder using random and edge-case test vectors.

### ✔️ Testbench Features
- Random input generation
- Comparison against correct software result
- Console logging for verification
- Waveform generation

### Example Output Log
A = 13873724035538695460 , B = 12821843124548851209 , Cin = 1  
Actual Result = 26695567160087546670  
Correct result = 26695567160087546670  

Test pass

## 📊 Simulation Results
Simulation waveforms confirm correct carry generation and sum calculation. The design was verified using multiple random test cases and edge cases such as:
- A = 0, B = 0
- A = max value, B = max value

## ⚙️ Synthesis & Implementation
The design was synthesized and implemented successfully. Outputs include:
- RTL schematic
- Synthesis schematic
- Floorplan and implementation schematic
- Timing report

## 🛠️ Tools Used
- Verilog HDL
- Xilinx Vivado / Quartus (or equivalent FPGA synthesis tool)
- Simulation tool (Vivado Simulator / ModelSim)

## 🚀 How to Run the Project

### 1️⃣ Compile the design
vlog *.v

### 2️⃣ Run Simulation
vsim tb_adder_64bit  
run -all  

### 3️⃣ View Waveform
add wave *  
run 1000ns  

## 📌 Features
✅ Hierarchical CLA design (4-bit → 16-bit → 64-bit)  
✅ Faster carry computation compared to Ripple Carry Adder  
✅ Modular and scalable design  
✅ Fully verified with testbench  
✅ Includes synthesis and implementation results  

## 👨‍💻 Author
**George Jan George Shaffik**  
Faculty of Engineering – Ain Shams University  

## 📄 License
This project is for educational purposes and academic use.
