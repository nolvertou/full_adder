// File: full_adder.sv
// Description: Combinational one-bit full adder.

module full_adder (
    input  logic a,
    input  logic b,
    input  logic carry_in,
    output logic sum,
    output logic carry_out
);
    assign {carry_out, sum} = {1'b0, a} + {1'b0, b} + {1'b0, carry_in};
endmodule
