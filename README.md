OE328 Lab 3  4-Bit Adder/Subtractor Unit
This project demonstrates the implementation of a 4-bit Adder/Subtractor Unit (ASU) and a custom combinational logic circuit using VHDL and Quartus II targeting an Altera CPLD. It reflects strong foundations in digital systems design, VHDL coding, and hardware simulation/testings, skills highly relevant in embedded systems and FPGA development.

Project Objectives
- Design a 4-bit Adder/Subtractor Unit (ASU) using VHDL
- Implement multiplexing logic to support both addition and subtraction with a common Cin input
- Develop a binary-to-7-segment display decoder
- Create a combinational circuit that decodes a student-specific ID using minimized logic expressions
- Simulate and test all logic using Quartus IIs functional simulator

Project Structure
- ASU.vhd:  Implements the 4-bit Adder/Subtractor logic
- sseg.vhd:  Converts binary values to 7-segment display outputs (including negative sign support)
- C.vhd:  Custom combinational circuit that encodes a 4-bit version of the student ID
- CombineASU1.bdf:  Block diagram file for Part A (ASU + display)
- CombineASU2.bdf:  Block diagram file for Part B (ASU + combinational ID logic + display)
