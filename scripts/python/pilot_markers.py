#!/usr/bin/env python3
"""A descriptive Bengalese finch pilot; no inference or AD data used.

Usage: python3 scripts/python/pilot_markers.py
Requires numpy. Outputs marker_audit.tsv and audit_summary.json.
"""
import csv
import gzip
import hashlib
import json
import math
import urllib.request
from collections import Counter
from pathlib import Path
import numpy as np

ROOT = Path(__file__).resolve().parents[2]
RAW = ROOT / "data" / "raw"
OUT = ROOT / "results" / "preliminary" / "bengalese"
RAW.mkdir(parents=True, exist_ok=True)
OUT.mkdir(parents=True, exist_ok=True)
BASE = "https://ftp.ncbi.nlm.nih.gov/geo/series/GSE150nnn/GSE150486/suppl/"
NAMES = ["GSE150486_metadata.txt.gz", "GSE150486_umi_counts.txt.gz"]
for name in NAMES:
    dst = RAW / name
    if not dst.exists():
        tmp = dst.with_suffix(dst.suffix + ".partial")
        urllib.request.urlretrieve(BASE + name, tmp)
        tmp.rename(dst)
with gzip.open(RAW / NAMES[0], "rt") as f:
    metadata = list(csv.DictReader(f, delimiter="\t"))
by_cell = {r["cell"]: r for r in metadata}
assert len(by_cell) == len(metadata), "Duplicate metadata cell IDs"

# Published HVC_Glut-2 corresponds to immature glutamatergic neurons.
# Other HVC_Glut clusters give a more specific reference than all cells.
target = {"HVC_Glut-2"}
reference = {"HVC_Glut-1", "HVC_Glut-3", "HVC_Glut-4", "HVC_Glut-5"}
records = []
with gzip.open(RAW / NAMES[1], "rt") as f:
    cells = f.readline().rstrip("\r\n").split("\t")
    assert len(cells) == len(set(cells)), "Duplicate count-matrix cell IDs"
    assert set(cells) == set(by_cell), "Count and metadata cells mismatch"
    target_idx = np.array([i for i,c in enumerate(cells)
                            if by_cell[c]["region"] == "hvc" and by_cell[c]["cluster"] in target])
    ref_idx = np.array([i for i,c in enumerate(cells)
                         if by_cell[c]["region"] == "hvc" and by_cell[c]["cluster"] in reference])
    assert len(target_idx) and len(ref_idx)
    library_totals = np.array([float(by_cell[c]["nCount_RNA"]) for c in cells])
    assert np.all(library_totals > 0)
    denominator = 10000 / library_totals
    for line in f:
        gene, vals = line.rstrip("\r\n").split("\t", 1)
        counts = np.fromstring(vals, sep="\t")
        assert len(counts) == len(cells) and np.all(counts >= 0)
        t, r = counts[target_idx], counts[ref_idx]
        tm = float(np.mean(t * denominator[target_idx]))
        rm = float(np.mean(r * denominator[ref_idx]))
        tp, rp = float(np.mean(t > 0)), float(np.mean(r > 0))
        fc = math.log2((tm+0.1)/(rm+0.1))
        eligible = tp >= .25 and tp-rp >= .10 and fc >= .5
        records.append((gene, tm, rm, tp, rp, fc, int(eligible)))
assert len(set(r[0] for r in records)) == len(records), "Duplicate gene labels"
records.sort(key=lambda x:(-x[6], -x[5], x[0]))
with (OUT/"marker_audit.tsv").open("w", newline="") as f:
    w = csv.writer(f,delimiter="\t")
    w.writerow(["bird_gene_label","immature_mean_cp10k","reference_mean_cp10k",
                "immature_detected_fraction","reference_detected_fraction",
                "descriptive_log2_ratio","passes_exploratory_filters"])
    for row in records:
        w.writerow([row[0],*(format(v,".7g") for v in row[1:6]),row[6]])
summary = {"dataset":"GSE150486","species":"Bengalese finch (Lonchura striata domestica)",
           "genes":len(records),"cells":len(cells),
           "regions":dict(Counter(r["region"] for r in metadata)),
           "hvc_clusters":dict(Counter(r["cluster"] for r in metadata if r["region"]=="hvc")),
           "target_cells":len(target_idx),"reference_cells":len(ref_idx),
           "exploratory_marker_count":sum(r[6] for r in records),
           "files":{n:{"bytes":(RAW/n).stat().st_size,"sha256":hashlib.sha256((RAW/n).read_bytes()).hexdigest()} for n in NAMES},
           "caveat":"Descriptive cluster comparison only; pooled cells are not independent biological replicates. No human ortholog validation or disease enrichment has been performed."}
(OUT/"audit_summary.json").write_text(json.dumps(summary,indent=2)+"\n")
print(json.dumps(summary,indent=2))
print("First 15 filtered descriptive candidates:", [r[0] for r in records if r[6]][:15])
