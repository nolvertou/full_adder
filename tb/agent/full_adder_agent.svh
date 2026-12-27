// File: full_adder_agent.svh
// Description: Agent configuring and connecting driver, sequencer, and monitor.

class full_adder_agent extends uvm_agent;
    `uvm_component_utils(full_adder_agent)
    virtual full_adder_if vif;
    uvm_sequencer #(full_adder_item) sequencer;
    full_adder_driver driver;
    full_adder_monitor monitor;
    uvm_analysis_port #(full_adder_item) observed;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        observed = new("observed", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual full_adder_if)::get(this, "", "vif", vif) || vif == null)
            $fatal(1, "Agent did not receive the interface");
        uvm_config_db#(virtual full_adder_if.monitor)::set(this, "monitor", "vif", vif);
        monitor = full_adder_monitor::type_id::create("monitor", this);
        if (get_is_active() == UVM_ACTIVE) begin
            uvm_config_db#(virtual full_adder_if.driver)::set(this, "driver", "vif", vif);
            sequencer = uvm_sequencer#(full_adder_item)::type_id::create("sequencer", this);
            driver = full_adder_driver::type_id::create("driver", this);
        end
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        if (get_is_active() == UVM_ACTIVE)
            driver.seq_item_port.connect(sequencer.seq_item_export);
        monitor.observed.connect(observed);
    endfunction
endclass
