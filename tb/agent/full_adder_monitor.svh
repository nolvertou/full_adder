// File: full_adder_monitor.svh
// Description: Samples valid transactions and publishes observed results.

class full_adder_monitor extends uvm_monitor;
    `uvm_component_utils(full_adder_monitor)
    virtual full_adder_if.monitor vif;
    uvm_analysis_port #(full_adder_item) observed;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        observed = new("observed", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual full_adder_if.monitor)::get(this, "", "vif", vif))
            $fatal(1, "Monitor did not receive the interface");
    endfunction

    task run_phase(uvm_phase phase);
        full_adder_item item;
        forever begin
            @(vif.monitor_cb);
            if (vif.monitor_cb.valid) begin
                item = full_adder_item::type_id::create("item");
                item.a = vif.monitor_cb.a;
                item.b = vif.monitor_cb.b;
                item.carry_in = vif.monitor_cb.carry_in;
                item.sum = vif.monitor_cb.sum;
                item.carry_out = vif.monitor_cb.carry_out;
                observed.write(item);
            end
        end
    endtask
endclass
