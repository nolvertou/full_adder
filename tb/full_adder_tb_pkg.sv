// File: full_adder_tb_pkg.sv
// Description: UVM testbench class declarations in dependency order.

package full_adder_tb_pkg;
    timeunit 1ns;
    timeprecision 1ps;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    `include "agent/full_adder_item.svh"
    `include "sequences/full_adder_truth_table_seq.svh"
    `include "agent/full_adder_driver.svh"
    `include "agent/full_adder_monitor.svh"
    `include "agent/full_adder_agent.svh"
    `include "env/full_adder_ref_model.svh"
    `include "env/full_adder_scoreboard.svh"
    `include "env/full_adder_coverage.svh"
    `include "env/full_adder_tracker.svh"
    `include "env/full_adder_env.svh"
    `include "tests/full_adder_base_test.svh"
    `include "tests/full_adder_test.svh"
endpackage
