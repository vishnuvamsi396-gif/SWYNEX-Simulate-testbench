# SWYNEX Task 3: Simulate testbench

## Design and assumptions
This simulated digital controller is combinational: y = (~reset) & enable & input_a & input_b. All ports are one bit; reset is active high and dominant. There is no clock or stored state. The Task 2 controller and testbench were reused for this task.

## Inputs and workflow
`inputs/task3-practice-data.csv` is the supplied Task 3 data, renamed for clarity. It contains 16 binary vectors.
`tb.v` applies each row to `controller.v`, waits 1 ns, then compares y with the expected output.

## Reproduce
From the project root with Icarus Verilog installed (the run below used WSL):
```sh
iverilog -g2012 -o /tmp/swynex_task3_tb controller.v tb.v
vvp /tmp/swynex_task3_tb > simulation.log
```
Keep the input CSV at the path above and run from the project root. `simulation.log` is the captured output of the run.

## Validation
The run passed all 16 supplied vectors and three additional synthetic checks. Examples from `simulation.log`:
| Case | reset | enable | input_a | input_b | Expected y | Observed y |
| --- | --- | --- | --- | --- | --- | --- |
| T01 | 0 | 0 | 0 | 0 | 0 | 0 |
| T08 | 0 | 1 | 1 | 1 | 1 | 1 |
| T16 | 1 | 1 | 1 | 1 | 0 | 0 |

Synthetic checks also matched: missing b (X) produced X; high-impedance b (Z) produced X; reset=1 with b=X produced 0.

## Limitations
The testbench reads the first 16 rows in the supplied order and rejects malformed or nonbinary values; it does not check for extra rows.
X and Z checks are simulation diagnostics, not hardware validation. This is functional simulation only, not timing or physical verification.
