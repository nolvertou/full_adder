// File: full_adder_base_test.svh
// Description: Base test creating the environment and reporting UVM errors.

class full_adder_base_test extends uvm_test;
    `uvm_component_utils(full_adder_base_test)
    full_adder_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = full_adder_env::type_id::create("env", this);
    endfunction

    function void report_phase(uvm_phase phase);
        uvm_report_server server;
        super.report_phase(phase);
        server = uvm_report_server::get_server();
        if (server.get_severity_count(UVM_ERROR) != 0 ||
            server.get_severity_count(UVM_FATAL) != 0)
            $fatal(1, "UVM reported errors");
    endfunction
endclass
