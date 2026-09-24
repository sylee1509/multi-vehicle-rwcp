# Data and Parameter Files

This folder contains the parameter files and benchmark instances used by the Windows executable package. The files are stored in a flat structure because the solver expects all input files under a sibling `data/` directory.

## Required Files for One Run

For an instance prefix `<INSTANCE_PREFIX>`, the solver reads:

- `<INSTANCE_PREFIX>.txt`: road-network and task data.
- `<INSTANCE_PREFIX>-vehicle.txt`: vehicle data.
- one problem parameter file.
- one algorithm parameter file.

For example, running `R-A-a-ht` requires `R-A-a-ht.txt` and `R-A-a-ht-vehicle.txt`.

## Problem Parameter Files

Two problem parameter files are included:

- `problem_params.txt`: use this for instances solved with turn penalties. This is the default setting for heterogeneous-fleet real-world instances.
- `problem_params_wo_TP.txt`: use this for instances solved without turn penalties. This is provided for homogeneous-fleet real-world experiments that exclude turn penalties.

The problem parameter file has six tab-separated columns:

| Column | Meaning | Typical value |
|---|---|---|
| `edgefileName` | suffix of the network file | `.txt` |
| `outputfileName` | suffix inserted in output filenames | `_output` |
| `vehiclefileName` | suffix of the vehicle file | `vehicle.txt` |
| `computationtimefileName` | computation-time output filename | `computation_time.txt` |
| `drawQGIS` | whether edge-shape information is read/written | `1` |
| `problem_type` | problem variant | `3` with turn penalty, `1` without turn penalty |

Problem type codes:

- `0`: MCARP with depot equal to landfill.
- `1`: MCARP with intermediate disposal facilities.
- `2`: MCARP with turn penalties.
- `3`: MCARP with intermediate disposal facilities and turn penalties.

## Algorithm Parameter File

The default algorithm parameter file is:

- `algorithm_params_hgpm.txt`

It is configured for the proposed H-GPM algorithm with trip-level parallelization, CCI-first visual-attractiveness priority, and extended diagnostic VA metrics disabled by default.

The file has 42 tab-separated columns. The most important columns are:

| Column | Meaning | Default |
|---|---|---|
| `multi_vehicle_solution_method` | multi-vehicle solution framework | `1` = cluster-first route-second |
| `multi_vehicle_clustering_method` | vehicle-level clustering method | `0` = H-GPM balanced graph partitioning |
| `single_vehicle_solution_method` | trip-level solution framework | `1` = cluster-first route-second |
| `single_vehicle_clustering_method` | trip-level clustering method | `11` = graph-partitioning-based trip clustering |
| `route_parallel_mode` | route-stage parallelization | `2` = trip-level parallelization |
| `gurobi_threads_per_task` | Gurobi threads per trip-level MILP | `1` |
| `write_feature_breakdown` | write feature-breakdown CSV | `1` |
| `vehicle_level_va_priority` | vehicle-level VA priority after route-cost balance | `0` = CCI then NHO |
| `trip_level_va_priority` | trip-level VA priority after number of trips | `0` = CCI then NHO |
| `evaluate_extended_va_metrics` | compute additional diagnostic VA metrics such as ATD and DMT | `0` = disabled |

Route parallelization codes:

- `0`: sequential routing.
- `1`: vehicle-level parallelization.
- `2`: trip-level parallelization.

Visual-attractiveness priority codes:

- `0`: CCI first, then NHO.
- `1`: NHO first, then CCI.

`evaluate_extended_va_metrics` controls only additional diagnostic metrics that are not used by the proposed H-GPM decision rule. When it is `0`, ATD and DMT are skipped in the final reporting step to avoid unnecessary post-processing time. CCI, NHO, and AOI remain available in the output.

## Instance Naming

- Prefixes starting with `G-` are synthetic grid instances.
- Prefixes starting with `R-` are real-world instances.
- The suffix `-ht` denotes heterogeneous-fleet instances.

## Output Location

The batch files write results to:

```text
data/output/
```

This folder is created automatically when the solver is executed.
