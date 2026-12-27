// File: full_adder_tracker.svh
// Description: Writes observed full-adder transactions to a tab-separated tracker.

class full_adder_tracker extends uvm_subscriber #(full_adder_item);
    `uvm_component_utils(full_adder_tracker)
    string tracker_file;
    int file_handle;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        string run_dir;
        super.build_phase(phase);
        if ($value$plusargs("RUN_DIR=%s", run_dir))
            tracker_file = {run_dir, "/full_adder_tracker.trk"};
        else
            tracker_file = "build/full_adder_tracker.trk";
        file_handle = $fopen(tracker_file, "w");
        if (file_handle == 0)
            $fatal(1, "Cannot open tracker file: %s", tracker_file);
        $fdisplay(file_handle, "time_ns\ta\tb\tcarry_in\tcarry_out\tsum");
        $fdisplay(file_handle, "-------\t-\t-\t--------\t---------\t---");
        $fflush(file_handle);
        check_file_error();
    endfunction

    function void write(full_adder_item item);
        $fdisplay(file_handle, "%0.3f\t%b\t%b\t%b\t%b\t%b",
                  $realtime, item.a, item.b, item.carry_in, item.carry_out, item.sum);
        $fflush(file_handle);
        check_file_error();
    endfunction

    function void check_file_error();
        string message;
        if ($ferror(file_handle, message) != 0)
            $fatal(1, "Cannot write tracker file %s: %s", tracker_file, message);
    endfunction

    function void final_phase(uvm_phase phase);
        super.final_phase(phase);
        $fclose(file_handle);
    endfunction
endclass
