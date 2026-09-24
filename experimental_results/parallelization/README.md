# Parallelization Results

This folder contains H-GPM result files used to evaluate the computational effect of parallel execution. The same real-world instances are organized by execution mode so that runtimes can be compared directly.

## Directory Structure

- `sequential_single_thread/`: Sequential H-GPM runs using a single thread.
- `parallel_vehicle_level/`: H-GPM runs with vehicle-level parallelization.
- `parallel_trip_level/`: H-GPM runs with trip-level parallelization.

## File Format

All files are CSV route solution outputs and follow the same format described in [Experimental Results Format](../README.md). Filenames follow this convention:

```text
<instance>_output_HGPM.csv
```

The primary field used for the parallelization comparison is `Computational Time(Sec)` in the summary section.
