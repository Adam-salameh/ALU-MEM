📘 README.md for Memory Design & Verification Project

🧩 Project Overview

This project implements and verifies a fully parameterized synchronous memory module in SystemVerilog.
The memory supports:

Parameterized address width and data width

Synchronous read and write operations

Asynchronous reset with configurable reset value (0xFF)

Full functional verification environment written in Verilog

The project includes a complete testbench with:

Stimulus generation

Reference model

Automatic checking

Randomized tests

Corner-case testing

Reset testing

Error counting & simulation termination conditions

This repository is an end-to-end example of RTL coding, verification planning, and methodology suitable for junior and intermediate digital design / verification engineers.

🔧 Memory Module Features
📌 Parameterized RTL

The module allows you to configure:

data_width

addr_length

📌 Supported Operations

Write	rd_wr = 0	Stores wr_data into mem[addr]

Read	rd_wr = 1	Sends mem[addr] to rd_data

Enable	enable	Memory active only when high

Reset	rst	Sets all memory locations to 8'hFF

The memory uses registered read (1-cycle latency) for clean timing.

🧪 Verification Environment

A fully-functional SystemVerilog testbench verifies:

* Read/write correctness

* Address decoding

* Data retention

* Reset behavior

* Randomized sequences

* Corner cases

* Automatic checking with reference model

✔ Reference Model

The testbench mirrors the memory using a behavioral array and compares expected values against the DUT.

✔ Automatic Checker

Compares DUT output (rd_data) vs. reference (mem_compare) with 1-cycle delay handling.

✔ Randomized Stress Testing

Random values for:

* rd_wr

* enable

* addr

* wr_data

