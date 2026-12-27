VERILATOR ?= verilator
UVM_HOME ?=
SIM_ARGS ?=

.PHONY: build build-code-coverage run test waves functional-coverage code-coverage clean

build:
	@test -f "$(UVM_HOME)/src/uvm_pkg.sv" || \
		{ echo "Set UVM_HOME to an Accellera UVM installation containing src/uvm_pkg.sv"; exit 1; }
	mkdir -p build/obj_dir
	$(VERILATOR) --binary --timing --trace --coverage-user --timescale 1ns/1ps -j 4 -Wno-fatal --top-module tb_top \
		--Mdir build/obj_dir +define+UVM_NO_DPI \
		"+incdir+$(UVM_HOME)/src" +incdir+tb "$(UVM_HOME)/src/uvm_pkg.sv" \
		rtl/full_adder.sv tb/full_adder_if.sv tb/full_adder_tb_pkg.sv tb/tb_top.sv

build-code-coverage:
	@test -f "$(UVM_HOME)/src/uvm_pkg.sv" || \
		{ echo "Set UVM_HOME to an Accellera UVM installation containing src/uvm_pkg.sv"; exit 1; }
	mkdir -p build/code_coverage
	printf '%s\n' '`verilator_config' > build/code_coverage/uvm_coverage.vlt
	printf 'coverage_off -file "%s/src/*"\n' "$(UVM_HOME)" >> build/code_coverage/uvm_coverage.vlt
	$(VERILATOR) --binary --timing --trace --coverage-line --coverage-toggle --coverage-branch --coverage-expr --coverage-fsm \
		--timescale 1ns/1ps -j 4 -Wno-fatal --top-module tb_top \
		--Mdir build/code_coverage +define+UVM_NO_DPI +define+CODE_COVERAGE \
		"+incdir+$(UVM_HOME)/src" +incdir+tb scripts/rtl_coverage.vlt build/code_coverage/uvm_coverage.vlt "$(UVM_HOME)/src/uvm_pkg.sv" \
		rtl/full_adder.sv tb/full_adder_if.sv tb/full_adder_tb_pkg.sv tb/tb_top.sv

run: build
	bash scripts/run_test.sh $(SIM_ARGS)

test: run

waves: build
	bash scripts/run_test.sh +WAVES $(SIM_ARGS)

functional-coverage: build
	bash scripts/run_test.sh --functional-coverage $(SIM_ARGS)

code-coverage: build-code-coverage
	bash scripts/run_test.sh --code-coverage $(SIM_ARGS)

clean:
	rm -rf build
