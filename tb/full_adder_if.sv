// File: full_adder_if.sv
// Description: Full-adder signals, clocking blocks, and modports.

interface full_adder_if (input logic clk);
    logic a;
    logic b;
    logic carry_in;
    logic sum;
    logic carry_out;
    logic valid;

    clocking driver_cb @(negedge clk);
        default output #0;
        output a, b, carry_in, valid;
    endclocking

    clocking monitor_cb @(posedge clk);
        default input #1step;
        input a, b, carry_in, sum, carry_out, valid;
    endclocking

    modport driver (clocking driver_cb, input clk, output valid);
    modport monitor (clocking monitor_cb);
endinterface
