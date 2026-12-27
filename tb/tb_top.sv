// File: tb_top.sv
// Description: Simulation top connecting the DUT, interface, and UVM test.

`timescale 1ns/1ps

module tb_top;
    import uvm_pkg::*;
    import full_adder_tb_pkg::*;

    bit clk = 0;
    always #5 clk = ~clk;

    full_adder_if vif(clk);

    full_adder dut (
        .a(vif.a),
        .b(vif.b),
        .carry_in(vif.carry_in),
        .sum(vif.sum),
        .carry_out(vif.carry_out)
    );

    initial begin
        vif.a = 0;
        vif.b = 0;
        vif.carry_in = 0;
        vif.valid = 0;
        uvm_config_db#(virtual full_adder_if)::set(null, "uvm_test_top.env.agent", "vif", vif);
        run_test("full_adder_test");
    end

    initial begin
        string run_dir;
        string waveform_file;
        if ($test$plusargs("WAVES")) begin
            if ($value$plusargs("RUN_DIR=%s", run_dir))
                waveform_file = {run_dir, "/full_adder.vcd"};
            else
                waveform_file = "build/full_adder.vcd";
            $dumpfile(waveform_file);
            $dumpvars(0, tb_top);
        end
    end

    initial begin
        #1000;
        $fatal(1, "Test timed out");
    end

    final begin
        uvm_report_server server;
        server = uvm_report_server::get_server();
        if (server.get_severity_count(UVM_ERROR) != 0 ||
            server.get_severity_count(UVM_FATAL) != 0)
            $fatal(1, "UVM reported errors");
    end
endmodule
