# Finch neurogenesis and Alzheimer's disease

An exploratory comparative neurogenomics project using publicly available songbird and human brain transcriptomics.

## Research question

Are genes associated with adult neurogenesis in zebra finches overrepresented among differentially expressed genes in immature hippocampal neurons from individuals with Alzheimer's disease (AD), compared with healthy agers?

**Hypothesis:** Some gene programs involved in neuronal maturation are conserved across birds and humans; genes marking immature finch neurons may be disproportionately altered in AD. This is a testable hypothesis, not a result.

## Study design

- Primary species: zebra finch (*Taeniopygia guttata*), GSE153665 (2021), single-nucleus RNA-seq from adult HVC and RA.
- Cross-species validation: Bengalese finch (*Lonchura striata domestica*), GSE150486 (2021), single-cell RNA-seq.
- Human comparison: GSE268609 (2026), hippocampal single-nucleus transcriptomics; target the published AD vs healthy ager contrast in immature neurons.
- Updated zebra finch genome: GCF_048771995.1, T2T reference; use for annotation/orthology validation, with raw-read realignment an optional extension.
- Use Galaxy for suitable processing, QC, Scanpy-based analysis and workflow provenance; R/Seurat for access to published annotations and Python/R for cross-species analysis.

The primary statistical comparison is within each species, followed by ortholog mapping and enrichment, not direct comparison of raw expression between species.

## Current checkpoint (2026-12-27)

| Component | Status |
|---|---|
| Bengalese finch descriptive pilot | Completed: 19,857 gene labels, 4,110 cells; 244 candidate immature HVC_Glut-2 cells versus 380 other HVC glutamatergic cells; 86 exploratory gene candidates |
| Zebra finch count matrices | Downloaded and inventoried: 17,430 unique gene labels per matrix, 35,534 nucleus rows across four libraries before QC (29,633 HVC) |
| Published zebra finch cluster labels | Located in the authors' merged Seurat resource; object not yet downloaded or validated |
| Human AD differential-expression data | Target study identified; Supplementary Table 9 and full tested-gene background not yet acquired |
| Human orthologs, enrichment tests, Galaxy workflow runs | Not yet completed |

The Bengalese candidates are **descriptive, not statistical marker calls**; no AD enrichment or cross-species conservation has been demonstrated. The authors describe HVC_Glut-2 as a candidate immature population, not experimentally birth-dated neurons.

## Reproduce the existing pilot

From the root of this repository:

```bash
python3 -m pip install -r requirements.txt
python3 scripts/python/pilot_markers.py
```

The script downloads two small processed GEO files if missing and generates the full marker audit and audit summary under `results/preliminary/bengalese/`. The committed short candidate list and summary are from our initial run; raw datasets and the full regenerable audit are excluded from Git.

## Repository guide

- [Data inventory and acquisition](data/README.md)
- [Planned statistical methodology](docs/methodology.md)
- [Research log](docs/research_log.md)
- [Galaxy workflow plan](workflows/galaxy/README.md)
- [R annotation extraction instructions](scripts/R/README.md)
- [Preliminary results](results/preliminary/README.md)

## Four-week scope

1. Obtain annotations and human DEG data; confirm sample/cluster identities and freeze analysis criteria.
2. Construct species-specific marker sets and one-to-one human ortholog maps.
3. Run enrichment, sensitivity checks, and generate figures.
4. Interpret results with limitations and prepare a conference poster or report.

No claim of novelty, causality, or clinical relevance is made at this stage.

## Primary sources

- Colquitt et al. (2021), *Science*: [Cellular transcriptomics reveals evolutionary identities of songbird vocal circuits](https://doi.org/10.1126/science.abd9704).
- [Human hippocampal neurogenesis in adulthood, ageing and Alzheimer's disease](https://doi.org/10.1038/s41586-026-10169-4) (2026), *Nature*.
- Formenti et al. (2026), *Cell*: [The complete genome of a songbird](https://www.sciencedirect.com/science/article/pii/S0092867426008160).
- [Galaxy Training Network: single-cell transcriptomics](https://training.galaxyproject.org/topics/single-cell/).
