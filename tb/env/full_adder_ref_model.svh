// File: full_adder_ref_model.svh
// Description: Arithmetic reference model for the full-adder outputs.

class full_adder_ref_model extends uvm_object;
    `uvm_object_utils(full_adder_ref_model)

    function new(string name = "full_adder_ref_model");
        super.new(name);
    endfunction

    virtual function logic [1:0] predict(logic a, logic b, logic carry_in);
        return {1'b0, a} + {1'b0, b} + {1'b0, carry_in};
    endfunction
endclass
