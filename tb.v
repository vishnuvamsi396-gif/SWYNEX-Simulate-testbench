`timescale 1ns/1ps
module tb;
reg reset, enable, input_a, input_b;
wire y;
integer fd, n, id, r, e, a, b, expected, i, failures;
reg [1023:0] header;
controller dut(reset, enable, input_a, input_b, y);
initial begin
fd = $fopen("inputs/task3-practice-data.csv", "r");
if (fd == 0) $fatal(1, "Cannot open practice data");
n = $fgets(header, fd);
failures = 0;
for (i = 1; i <= 16; i = i + 1) begin
n = $fscanf(fd, "T%d,%d,%d,%d,%d,%d\n", id, r, e, a, b, expected);
if (n != 6 || id != i || r < 0 || r > 1 || e < 0 || e > 1 || a < 0 || a > 1 || b < 0 || b > 1 || expected < 0 || expected > 1)
$fatal(1, "Malformed or non-binary input at row %0d", i);
reset = r; enable = e; input_a = a; input_b = b;
#1;
$display("T%02d r=%0d en=%0d a=%0d b=%0d expected=%0d observed=%b", id, r, e, a, b, expected, y);
if (y !== expected[0]) failures = failures + 1;
end
$fclose(fd);
// Synthetic missing input: unknown must not silently become zero.
reset=0; enable=1; input_a=1; input_b=1'bx; #1;
$display("S01 missing b: expected=x observed=%b", y);
if (y !== 1'bx) failures = failures + 1;
// Synthetic high-impedance input violates the binary constraint.
input_b=1'bz; #1;
$display("S02 non-binary b: expected=x observed=%b", y);
if (y !== 1'bx) failures = failures + 1;
// Reset dominates even when an input is unknown.
reset=1; input_b=1'bx; #1;
$display("S03 reset with missing b: expected=0 observed=%b", y);
if (y !== 1'b0) failures = failures + 1;
if (failures != 0) $fatal(1, "%0d mismatches", failures);
$display("PASS: 16 supplied vectors and 3 synthetic checks");
$finish;
end
endmodule
