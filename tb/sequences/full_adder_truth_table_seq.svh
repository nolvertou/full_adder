// File: full_adder_truth_table_seq.svh
// Description: Sequence covering every full-adder input combination.

class full_adder_truth_table_seq extends uvm_sequence #(full_adder_item);
    `uvm_object_utils(full_adder_truth_table_seq)

    function new(string name = "full_adder_truth_table_seq");
        super.new(name);
    endfunction

    task body();
        full_adder_item item;
        bit [2:0] input_vectors[8] = '{
            3'b001, 3'b011, 3'b010, 3'b110,
            3'b111, 3'b101, 3'b100, 3'b000
        };
        foreach (input_vectors[i]) begin
            item = full_adder_item::type_id::create("item");
            start_item(item);
            item.a = input_vectors[i][2];
            item.b = input_vectors[i][1];
            item.carry_in = input_vectors[i][0];
            finish_item(item);
        end
    endtask
endclass
