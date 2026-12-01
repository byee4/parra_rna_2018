# An important class of intron retention events in human erythroblasts is regulated by cryptic exons proposed to function as splicing decoys

Scripts for the U2AF eCLIP splicing maps (Figure 6) in:

> Parra M, Booth BW, Weiszmann R, Yee BA, Yeo GW, Brown JB, Celniker SE, Conboy JG. *RNA* 2018;24(9):1255-1265. https://doi.org/10.1261/rna.066951.118

## Contents

| Script | Description |
|---|---|
| `scripts/run_242_01_U2AF2_maps.sh` | U2AF2 K562 eCLIP, replicate 1 |
| `scripts/run_242_02_U2AF2_maps.sh` | U2AF2 K562 eCLIP, replicate 2 |
| `scripts/run_244_01_U2AF1_maps.sh` | U2AF1 K562 eCLIP, replicate 1 |
| `scripts/run_244_02_U2AF1_maps.sh` | U2AF1 K562 eCLIP, replicate 2 |

Each script runs `plot_density` from [rbp-maps](https://github.com/YeoLab/rbp-maps) (`--event se --normalization_level 1`) on the eCLIP IP BAM and its size-matched input BAM. The annotation sets (hg19) are:

- candidate decoy exons from day 9 and day 16 erythroblasts, each split into novel and annotated sets;
- `K562_native_cassette_exons`: 2244 control cassette exons from GENCODE v19;
- a shuffled "fake exon" set placed in D16 retained introns that lack cassettes. It is plotted for reference only and is not shown in the paper.

Significance is a z-score test of the novel D9 and D16 decoy sets (`--testnums 0 1`) against the native cassette exons (`--bgnum 3`).

eCLIP data: ENCODE U2AF1 (ENCSR862QCH) and U2AF2 (ENCSR893RAV) in K562. The RNA-seq alignment (TopHat 2.1.1, GRCh38.p8), cassette reannotation (https://github.com/bdgp/cassette_reannotation) and SplAdder analyses were done by co-authors and are not included here.

## Notes

- Input paths (`inputs/`, `outputs/`) are relative to the original working directory on the UCSD TSCC cluster. The input BAMs and annotation files are not included.

## License

See `LICENSE` (UC Regents, non-commercial academic use).
