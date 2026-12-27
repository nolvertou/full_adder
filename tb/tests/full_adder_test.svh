// File: full_adder_test.svh
// Description: Functional test running the full-adder truth-table sequence.

class full_adder_test extends full_adder_base_test;
    `uvm_component_utils(full_adder_test)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    task run_phase(uvm_phase phase);
        full_adder_truth_table_seq seq;
        phase.raise_objection(this);
        seq = full_adder_truth_table_seq::type_id::create("seq");
        seq.start(env.agent.sequencer);
        wait (env.scoreboard.checked >= 8);
        @(negedge env.agent.vif.clk);
        #1ps;
        phase.drop_objection(this);
    endtask
endclass
