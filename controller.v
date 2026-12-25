// SWYNEX Task 2: combinational logic from the supplied truth table.
// Reset is active high and dominates the output; there is no clock or state.
module controller (
input wire reset,
input wire enable,
input wire input_a,
input wire input_b,
output wire output_y
);
assign output_y = (~reset) & enable & input_a & input_b;
endmodule
