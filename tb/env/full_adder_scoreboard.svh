// File: full_adder_scoreboard.svh
// Description: Compares observed outputs with the reference model.

class full_adder_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(full_adder_scoreboard)
    uvm_analysis_imp #(full_adder_item, full_adder_scoreboard) input_port;
    uvm_analysis_port #(full_adder_item) validated;
    full_adder_ref_model ref_model;
    int unsigned checked;
    bit [7:0] seen;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        input_port = new("input_port", this);
        validated = new("validated", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        ref_model = full_adder_ref_model::type_id::create("ref_model");
    endfunction

    function void write(full_adder_item item);
        logic [1:0] expected;
        expected = ref_model.predict(item.a, item.b, item.carry_in);
        if ($isunknown({item.a, item.b, item.carry_in}) ||
            {item.carry_out, item.sum} !== expected)
            `uvm_error("MISMATCH", $sformatf(
                "a=%b b=%b carry_in=%b: got carry_out,sum=%b%b expected=%b",
                item.a, item.b, item.carry_in, item.carry_out, item.sum, expected))
        else begin
            seen[{item.a, item.b, item.carry_in}] = 1'b1;
            validated.write(item);
        end
        checked++;
    endfunction

    function void check_phase(uvm_phase phase);
        super.check_phase(phase);
        if (checked != 8 || seen != 8'hff)
            `uvm_error("INCOMPLETE", $sformatf(
                "Checked %0d vectors; correctly observed input combinations=%b",
                checked, seen))
    endfunction
endclass
