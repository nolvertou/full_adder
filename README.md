# Full adder

The combinational RTL in `rtl/full_adder.sv` adds `a`, `b`, and `carry_in`;
`sum` is the least-significant result bit and `carry_out` is the
most-significant result bit.

The UVM test drives all eight input combinations through a sequencer and
driver in Gray-code order, starting from initialized `000`. The monitor
publishes observed inputs and outputs to a scoreboard, which compares them
against an independent arithmetic reference model and requires all eight
combinations to pass. A coverage subscriber samples only passing
transactions. A tracker records every observed transaction, including
mismatches. The testbench includes a timeout.

The interface's `valid` signal is testbench-only and is not a DUT port. The
driver asserts it for each sampled transaction and clears it after the
following rising-edge sample. The monitor samples inputs and outputs just
before each rising edge. Each UVM class is in its own file under `tb/` and is
included by `tb/full_adder_tb_pkg.sv` in dependency order:

- `tb/agent/`: transaction, driver, sequencer ownership, monitor, and agent.
- `tb/env/`: environment, scoreboard, reference model, coverage, and tracker.
- `tb/sequences/`: truth-table stimulus sequence.
- `tb/tests/`: base test and full-adder test.

## Setup

Install Verilator with SystemVerilog/UVM support, make, and Git. To install
the tested Accellera UVM release in your home directory, run once:

```sh
git clone --branch 2020.3.1 --depth 1 https://github.com/accellera-official/uvm-core.git "$HOME/uvm-core"
```

In each new terminal, set `UVM_HOME` to that directory:

```sh
export UVM_HOME="$HOME/uvm-core"
```

If UVM is already installed elsewhere, use its path instead. The directory
must contain `src/uvm_pkg.sv`.

## Build and run

From the project directory:

```sh
make build  # Compile
make run    # Build if necessary, then run
make test   # Same as make run
make waves  # Run and write a waveform
make functional-coverage  # Run with functional coverage
make code-coverage        # Run with RTL code coverage
make clean  # Remove build output
```

Each run creates a new numbered directory under `test_run/` (coverage runs
use `test_run/functional_coverage/` or `test_run/code_coverage/`). Results
include `simulation.log`, `full_adder_tracker.trk`, and `coverage.dat`. A VCD
waveform is included when `make waves` is used. Existing test results are
never overwritten; `make clean` removes build output, not saved test runs.

To run another UVM test, pass `SIM_ARGS`, for example:

```sh
make test SIM_ARGS="+UVM_VERBOSITY=UVM_HIGH"
make test SIM_ARGS="+UVM_TESTNAME=full_adder_test"
```

Use `verilator_coverage --report summary,hier` with a run's `coverage.dat`
to inspect coverage. The code-coverage build measures RTL line, toggle,
branch, expression, and FSM coverage, excluding the testbench and UVM library.
