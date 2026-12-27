// File: full_adder_env.svh
// Description: Environment connecting the agent, scoreboard, coverage, and tracker.

class full_adder_env extends uvm_env;
    `uvm_component_utils(full_adder_env)
    full_adder_agent agent;
    full_adder_scoreboard scoreboard;
`ifndef CODE_COVERAGE
    full_adder_coverage coverage;
`endif
    full_adder_tracker tracker;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent = full_adder_agent::type_id::create("agent", this);
        scoreboard = full_adder_scoreboard::type_id::create("scoreboard", this);
`ifndef CODE_COVERAGE
        coverage = full_adder_coverage::type_id::create("coverage", this);
`else
        `uvm_info("COVERAGE", "Functional coverage is not collected in a code-coverage run", UVM_LOW)
`endif
        tracker = full_adder_tracker::type_id::create("tracker", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agent.observed.connect(tracker.analysis_export);
        agent.observed.connect(scoreboard.input_port);
`ifndef CODE_COVERAGE
        scoreboard.validated.connect(coverage.analysis_export);
`endif
    endfunction
endclass
