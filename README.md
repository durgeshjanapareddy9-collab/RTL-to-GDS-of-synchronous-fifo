# RTL-to-GDS-of-synchronous-fifo
# sync_fifo_rtl2gds

RTL-to-GDSII implementation of a synchronous FIFO using Synopsys tools (VCS, Design Compiler, ICC2) on SAED32nm libraries.

## 1) Project Overview

This project implements and takes a parameterized synchronous FIFO through:

- RTL design and simulation
- Logic synthesis
- Place and route (PnR)
- Final physical and timing/power/area report generation

Top module details:

- Module: `sync_fifo`
- Parameters: `W=8` (data width), `D=8` (depth)
- Interface: `clk`, `rst_n` (active-low synchronous reset), `wr_en`, `rd_en`, `wr_data`, `rd_data`, `full`, `empty`

## 2) Repository Structure

- `rtl/` - RTL source
  - `sync_fifo.v`
- `sim/` - testbench and simulation outputs
  - `tb_sync_fifo.v`
  - generated artifacts: `simv`, `simv.daidir/`, `fifo.vcd`, FSDB/Verdi logs
- `synth/` - Design Compiler synthesis script and logs
  - `synth.tcl`
- `pnr/` - ICC2 PnR scripts, debug scripts, and ICC2 logs
  - `pnr.tcl`, `debug_pnr.tcl`, `screenshot_gen.tcl`
- `reports/` - generated reports and layout screenshots
  - synthesis: `area.rpt`, `timing.rpt`, `power.rpt`
  - pnr: `pnr_timing.rpt`, `pnr_qor.rpt`, `pnr_power.rpt`, `pnr_area.rpt`, `pnr_utilization.rpt`
- `results/` - output design database/artifacts
  - `sync_fifo_netlist.v`, `sync_fifo.sdc`, `sync_fifo.def`, `sync_fifo.gds`, `sync_fifo.routed.v`

## 3) Tools and Technology

- Synopsys VCS (simulation)
- Synopsys Design Compiler (`dc_shell`) for synthesis
- Synopsys IC Compiler II (`icc2_shell`) for PnR
- Technology: SAED32nm (RVT)

Important: current TCL scripts use absolute paths tied to one machine/user environment (example: `/home/24bec016/...`). Update those paths before running in another setup.

## 4) How to Run

Run commands from project root (`sync_fifo_rtl2gds/`) unless noted.

### 4.1 RTL Simulation

```bash
cd sim
vcs -full64 ../rtl/sync_fifo.v tb_sync_fifo.v -o simv
./simv
```

Outputs:

- `sim/fifo.vcd`
- `sim/simv`, `sim/simv.daidir/`

### 4.2 Logic Synthesis (Design Compiler)

```bash
cd synth
dc_shell -f synth.tcl
```

Main outputs:

- `reports/timing.rpt`
- `reports/area.rpt`
- `reports/power.rpt`
- `results/sync_fifo_netlist.v`
- `results/sync_fifo.sdc`

### 4.3 Place and Route (ICC2)

```bash
cd pnr
icc2_shell -f pnr.tcl
```

Main outputs:

- `results/sync_fifo.def`
- `results/sync_fifo.gds`
- `results/sync_fifo.routed.v`
- `reports/pnr_timing.rpt`
- `reports/pnr_qor.rpt`
- `reports/pnr_power.rpt`
- `reports/pnr_area.rpt`
- `reports/pnr_utilization.rpt`

Optional diagnostics:

```bash
cd pnr
icc2_shell -f debug_pnr.tcl
```

## 5) Key Results Snapshot

Values below are taken from generated reports currently present in this folder.

### Synthesis (`reports/*.rpt`)

- Total area: 1153.0476
- Cell area: 947.1947
- Cells: 233
- Worst setup slack (max path): 7.02 ns (MET)
- Dynamic power: 31.9211 uW
- Leakage power: 2.1542 uW

### Post-Route (`reports/pnr_*.rpt`)

- Worst setup slack: 7.66 ns (MET)
- Total negative slack: 0.00
- Leaf cell count: 255
- Cell area (netlist): 984.05
- Utilization ratio: 0.7273
- Total area (utilization report): 1353.0627

## 6) Notes and Known Issues

- Environment-specific absolute library paths are hardcoded in:
  - `synth/synth.tcl`
  - `pnr/pnr.tcl`
  - `pnr/screenshot_gen.tcl`
- `pnr_qor.rpt` indicates one max capacitance violation even though timing is closed.
- `pnr_power.rpt` includes multiple `POW-046` extrapolation warnings; interpret power numbers carefully.
- The repository currently contains many generated logs (including crash traces and license/debug logs). For a cleaner Git repo, consider adding a `.gitignore` and excluding bulky/generated artifacts.

## 7) Suggested Minimal Commit Set

If uploading this project to GitHub for review/portfolio, a clean set is:

- Keep source and flow scripts:
  - `rtl/`, `sim/tb_sync_fifo.v`, `synth/synth.tcl`, `pnr/*.tcl`
- Keep essential reports and signoff artifacts:
  - selected files from `reports/` and `results/`
- Exclude transient artifacts:
  - `sim/simv*`, `sim/csrc/`, `*.log`, `flex*.log`, `*_stack_trace_*.txt`, `crte_*.txt`

## 8) Authoring Context

Generated and verified using:

- Synopsys VCS X-2025.06-SP1
- Synopsys Design Compiler X-2025.06-SP2
- Synopsys ICC2 X-2025.06-SP1

---

