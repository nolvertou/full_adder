// File: full_adder_driver.svh
// Description: Drives sequence items through the full-adder interface.

class full_adder_driver extends uvm_driver #(full_adder_item);
    `uvm_component_utils(full_adder_driver)
    virtual full_adder_if.driver vif;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual full_adder_if.driver)::get(this, "", "vif", vif))
            $fatal(1, "Driver did not receive the interface");
    endfunction

    task run_phase(uvm_phase phase);
        full_adder_item item;
        forever begin
            `uvm_info("DRIVER", "Waiting for the next sequence item", UVM_HIGH)
            seq_item_port.get_next_item(item);
            @(vif.driver_cb);
            `uvm_info("DRIVER", $sformatf("Driving a=%0b b=%0b carry_in=%0b",
                                         item.a, item.b, item.carry_in), UVM_HIGH)
            vif.driver_cb.a <= item.a;
            vif.driver_cb.b <= item.b;
            vif.driver_cb.carry_in <= item.carry_in;
            vif.driver_cb.valid <= 1'b1;
            @(posedge vif.clk);
            vif.valid <= 1'b0;
            seq_item_port.item_done();
        end
    endtask
endclass
