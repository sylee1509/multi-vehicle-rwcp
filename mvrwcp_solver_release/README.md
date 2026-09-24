# Multi-vehicle RWCP Solver Executable Package

This folder contains a precompiled Windows executable for the multi-vehicle residential waste collection problem (RWCP) solver. The executable runs the hierarchical graph-partitioning-based matheuristic (H-GPM) used in the study **"Equitable and Visually Attractive Arc Routing for Residential Waste Collection with Heterogeneous Fleets"**.

The package is intended for running the solver on the provided benchmark instances. Source code is not included in this release package.

---

## Folder Contents

- `solver.exe`: Precompiled Windows x64 executable for H-GPM.
- `run_instance.bat`: Batch file for running one instance.
- `run_all_real_homo.bat`: Batch file for running all real-world homogeneous-fleet instances without turn penalties.
- `run_all_real_hetero.bat`: Batch file for running all real-world heterogeneous-fleet instances with turn penalties.
- `data/`: Problem parameter files, algorithm parameter file, benchmark instance files, and `data/README.md`.
- `_run_workdir/`: Temporary working directory created and used by the batch files.
- `gurobi/`: Directory used for Gurobi log files during execution.

The instance files are stored directly under `data/` because the executable expects the following file locations:

```text
data/<INSTANCE_PREFIX>.txt
data/<INSTANCE_PREFIX>-vehicle.txt
```

---

## Requirements

The executable package was prepared for Windows x64.

Required runtime components:

- Windows x64.
- Gurobi 11.0 runtime and a valid Gurobi license.
- `gurobi110.dll` must be available either through the system `PATH` or in the executable directory.
- Microsoft Visual C++ Redistributable for Visual Studio 2015-2022, x64.

If Windows reports that `gurobi110.dll`, `VCRUNTIME140.dll`, or `VCRUNTIME140_1.dll` is missing, install or configure the corresponding runtime component above.

---

## Quick Start

Open Command Prompt in this folder and run one of the commands below.

Run one heterogeneous real-world instance with turn penalties:

```bat
run_instance.bat R-A-a-ht tp print_off
```

Run one homogeneous real-world instance without turn penalties:

```bat
run_instance.bat R-A-a wo_tp print_off
```

Run all real-world heterogeneous-fleet instances with turn penalties:

```bat
run_all_real_hetero.bat print_off
```

Run all real-world homogeneous-fleet instances without turn penalties:

```bat
run_all_real_homo.bat print_off
```

The third argument controls route-log printing:

- `print_off`: recommended for ordinary runs.
- `print_on`: writes detailed route logs and may increase output size.

---

## Output Files

Output files are written to:

```text
data/output/
```

For instances with turn penalties, the output file name follows:

```text
data/output/<INSTANCE_PREFIX>_output_TP_HGPM.csv
```

For instances without turn penalties, the output file name follows:

```text
data/output/<INSTANCE_PREFIX>_output_HGPM.csv
```

Gurobi log files, when generated, are written to:

```text
gurobi/
```

---

## Batch File Interface

The recommended way to run the solver is through `run_instance.bat`:

```bat
run_instance.bat INSTANCE_PREFIX [tp|wo_tp] [print_on|print_off]
```

Arguments:

- `INSTANCE_PREFIX`: instance name without file suffix, such as `R-A-a`, `R-A-a-ht`, `G-10x10-1`, or `G-10x10-1-ht`.
- `tp`: use `problem_params.txt` and solve the instance with turn penalties.
- `wo_tp`: use `problem_params_wo_TP.txt` and solve the instance without turn penalties.
- `print_on` or `print_off`: controls detailed route-log printing.

If the second argument is omitted, `tp` is used by default. If the third argument is omitted, `print_off` is used by default.

---

## Direct Executable Interface

Advanced users may call the executable directly using:

```bat
solver.exe <problem_parameter_file> <algorithm_parameter_file> <instance_prefix> <print_option>
```

Arguments:

- `<problem_parameter_file>`: `problem_params.txt` for turn-penalty runs, or `problem_params_wo_TP.txt` for no-turn-penalty runs.
- `<algorithm_parameter_file>`: `algorithm_params_hgpm.txt` by default.
- `<instance_prefix>`: instance name without file suffix.
- `<print_option>`: `print_on` or `print_off`.

The batch files run the executable from `_run_workdir/` so that the solver can locate the sibling `data/` and `gurobi/` directories correctly. For ordinary use, the batch files are recommended.

---

## Data and Parameter Files

Each instance requires two files in `data/`:

- `<INSTANCE_PREFIX>.txt`: road network, service tasks, demands, service costs, landfill information, and turn-penalty information when available.
- `<INSTANCE_PREFIX>-vehicle.txt`: vehicle capacity, maximum working time, driver efficiency, and depot information.

The suffix `-ht` denotes a heterogeneous-fleet instance.

The default algorithm configuration is stored in:

```text
data/algorithm_params_hgpm.txt
```

The default problem parameter files are:

```text
data/problem_params.txt
data/problem_params_wo_TP.txt
```

For detailed descriptions of the problem and algorithm parameter files, see `data/README.md`.

