// File: full_adder_item.svh
// Description: Input and output fields for a full-adder transaction.

class full_adder_item extends uvm_sequence_item;
    logic a;
    logic b;
    logic carry_in;
    logic sum;
    logic carry_out;

    `uvm_object_utils(full_adder_item)

    function new(string name = "full_adder_item");
        super.new(name);
    endfunction
endclass
