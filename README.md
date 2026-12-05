# 2-Bit Subtractor Functional Verification (SystemVerilog)

A layered, Object-Oriented Programming (OOP) functional verification environment built in **SystemVerilog** to verify a synchronous 2-bit digital subtractor RTL design.

## Project Overview
* **Design Under Test (DUT):** Synchronous 2-bit subtractor (`rtl/subtractor.sv`) with active-high asynchronous reset.
* **Verification Methodology:** Constrained-random stimulus generation paired with a self-checking scoreboard and mailbox-based inter-process communication.

## Testbench Architecture
```text
+-----------+     Mailbox     +--------+     Virtual IF     +-----+

| Generator | --------------> | Driver | -----------------> | DUT |
+-----------+                 +--------+                    +-----+
                                                               |
+------------+    Mailbox     +---------+    Virtual IF        |

| Scoreboard | <------------- | Monitor | <--------------------+
+------------+                +---------+
```

### Key Components (`tb/`)
* **`transaction.sv`:** Defines randomized 2-bit operands (`in1`, `in2`) with constraints and output capture fields.
* **`generator.sv`:** Generates constrained-random transactions and sends them to the driver via a `mailbox`.
* **`driver.sv`:** Drives randomized stimulus onto the `subtractor_if` virtual interface synchronized to the positive clock edge.
* **`monitor.sv`:** Samples input operands on the active clock edge, accounts for the 1-cycle registered DUT latency, captures `out` on the subsequent cycle, and forwards transactions to the scoreboard.
* **`scoreboard.sv`:** Compares actual DUT output against expected subtraction results (`in1 - in2`) and logs pass/fail status.
* **`agent.sv` & `env.sv`:** Encapsulates verification components and coordinates concurrent execution using `fork...join_any`.

## How to Run Simulation
Using **ModelSim / QuestaSim**:
```bash
vlib work
vlog +incdir+tb rtl/subtractor.sv tb/subtractor_testbench.sv
vsim -c work.tb_top -do "run -all; quit -f"
```
