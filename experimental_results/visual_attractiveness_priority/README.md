# Visual Attractiveness Priority Results

This folder contains H-GPM result files used to compare different priority orders for visual-attractiveness metrics in the clustering stage.

## Directory Structure

- `CCI-NHO/`: Runs that prioritize the connected component index (CCI) before normalized hull overlap (NHO).
- `NHO-CCI/`: Runs that prioritize normalized hull overlap (NHO) before the connected component index (CCI).

## File Format

All files are CSV route solution outputs and follow the same format described in [Experimental Results Format](../README.md). Filenames follow this convention:

```text
<instance>_output_HGPM.csv
```

The main comparison fields are the summary-section visual-attractiveness metrics, including `VA(CCI)`, `VA(NHO)`, and `VA(AOI)`.
