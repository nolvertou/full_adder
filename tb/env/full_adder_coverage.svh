// File: full_adder_coverage.svh
// Description: Functional coverage of correctly validated input triples.

class full_adder_coverage extends uvm_subscriber #(full_adder_item);
    `uvm_component_utils(full_adder_coverage)
    int unsigned validated_count[8];

    covergroup input_coverage with function sample(bit [2:0] inputs);
        option.per_instance = 1;
        input_triple: coverpoint inputs {
            bins a0_b0_c0 = {3'b000};
            bins a0_b0_c1 = {3'b001};
            bins a0_b1_c0 = {3'b010};
            bins a0_b1_c1 = {3'b011};
            bins a1_b0_c0 = {3'b100};
            bins a1_b0_c1 = {3'b101};
            bins a1_b1_c0 = {3'b110};
            bins a1_b1_c1 = {3'b111};
        }
    endgroup

    function new(string name, uvm_component parent);
        super.new(name, parent);
        input_coverage = new;
    endfunction

    function void write(full_adder_item item);
        bit [2:0] inputs;
        inputs = {item.a, item.b, item.carry_in};
        validated_count[inputs]++;
        input_coverage.sample(inputs);
    endfunction

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("COVERAGE", $sformatf(
            "Validated input coverage: %0.2f%%", input_coverage.get_inst_coverage()), UVM_LOW)
        foreach (validated_count[i])
            `uvm_info("COVERAGE", $sformatf(
                "a=%b b=%b carry_in=%b: %0d validated",
                i[2], i[1], i[0], validated_count[i]), UVM_LOW)
    endfunction
endclass
