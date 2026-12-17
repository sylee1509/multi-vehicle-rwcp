# Multi-Vehicle Residential Waste Collection Problem

## Introduction

The multi-vehicle residential waste collection problem (RWCP) is an arc routing problem in which multiple vehicles service required street segments while satisfying capacity and working-time constraints and allowing repeated visits to disposal facilities.

This repository contains the benchmark instances, curated computational results, and solver release files used in the study **"Equitable and Visually Attractive Arc Routing for Residential Waste Collection with Heterogeneous Fleets"**. The study considers workload balance, visual attractiveness, turn penalties, intermediate facilities, and heterogeneous fleets whose vehicles may differ in capacity and driver efficiency. The proposed method is a hierarchical graph-partitioning-based matheuristic (**H-GPM**) that assigns tasks to vehicles, partitions each vehicle workload into capacity-feasible trips, and routes each trip.

The file formats are described in the README files inside the corresponding directories.

---

## Paper and Citation

Lee, S., Han, S., & Kim, B.-I. (2026).
[Equitable and visually attractive arc routing for residential waste collection with heterogeneous fleets](https://doi.org/10.1016/j.tre.2026.105276).
*Transportation Research Part E: Logistics and Transportation Review*, **216**, Article 105276.

If you use the benchmark instances, experimental results, or solver in your research, please cite the paper.

```bibtex
@article{lee2026equitable,
  author  = {Lee, Seungyeop and Han, Sangil and Kim, Byung-In},
  title   = {Equitable and visually attractive arc routing for residential waste collection with heterogeneous fleets},
  journal = {Transportation Research Part E: Logistics and Transportation Review},
  year    = {2026},
  volume  = {216},
  pages   = {105276},
  doi     = {10.1016/j.tre.2026.105276}
}
```

---

## Repository Structure and Guide

This repository is organized into benchmark instance data, curated experimental results, and a solver release package.

### benchmark_instances/

This folder contains the network and vehicle files used for the experiments. It consists of four subfolders:

- **[grid_homo/](benchmark_instances/grid_homo/)**: Synthetic grid instances with homogeneous vehicles.
- **[grid_hetero/](benchmark_instances/grid_hetero/)**: Synthetic grid instances with heterogeneous vehicles.
- **[real_homo/](benchmark_instances/real_homo/)**: Real-world instances with homogeneous vehicles.
- **[real_hetero/](benchmark_instances/real_hetero/)**: Real-world instances with heterogeneous vehicles.

Each instance has a network file and a matching vehicle file. Please refer to **[Benchmark Instances Format](benchmark_instances/README.md)** for the detailed instance format.

---

### experimental_results/

This folder contains curated result files generated from the computational experiments. It consists of seven parts:

- **[grid_homo/](experimental_results/grid_homo/)**: Results for synthetic grid instances with homogeneous vehicles.
- **[grid_hetero/](experimental_results/grid_hetero/)**: Results for synthetic grid instances with heterogeneous vehicles.
- **[real_homo/](experimental_results/real_homo/)**: Results for real-world instances with homogeneous vehicles.
- **[real_hetero/](experimental_results/real_hetero/)**: Results for real-world instances with heterogeneous vehicles.
- **[parallelization/](experimental_results/parallelization/)**: H-GPM results used to compare sequential, vehicle-level parallel, and trip-level parallel execution.
- **[visual_attractiveness_priority/](experimental_results/visual_attractiveness_priority/)**: H-GPM results used to compare CCI-NHO and NHO-CCI prioritization of visual-attractiveness metrics.
- **[route_cost_estimation/](experimental_results/route_cost_estimation/)**: Vehicle-level route-cost estimation summaries for real-world instances.

The result folders are grouped by algorithm or experiment setting. Algorithm folders include `H-GPM`, `MILP`, `Lum17+GPM`, `Chen25`, and `WJ19`, where applicable. The parallelization and visual-attractiveness-priority folders contain additional subfolders for the corresponding experimental settings.

> The route-cost estimation files have a different format from the route solution output files.
> For details, please refer to:
>
> - **[Experimental Results Format](experimental_results/README.md)**
> - **[Parallelization Results](experimental_results/parallelization/README.md)**
> - **[Visual Attractiveness Priority Results](experimental_results/visual_attractiveness_priority/README.md)**
> - **[Route Cost Estimation Format](experimental_results/route_cost_estimation/README.md)**

---

### mvrwcp_solver_release/

This folder contains a release package for running the H-GPM solver on the provided benchmark instances. Please refer to **[Solver Release Guide](mvrwcp_solver_release/README.md)** for usage instructions and the required input-file organization.

---

## Quick Navigation

- [Benchmark Instances Format](benchmark_instances/README.md)
- [Experimental Results Format](experimental_results/README.md)
- [Parallelization Results](experimental_results/parallelization/README.md)
- [Visual Attractiveness Priority Results](experimental_results/visual_attractiveness_priority/README.md)
- [Route Cost Estimation Format](experimental_results/route_cost_estimation/README.md)
- [Solver Release Guide](mvrwcp_solver_release/README.md)
