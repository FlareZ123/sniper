# k=14, shape 2+12: exact bounded scan

For \(k=14\), the natural threshold is \(\delta=8\). The exact pair
checker `sims/lfpair37.cpp` was run on shape index 121, the disjoint union
of a 2-edge path and a 12-edge path (16 support vertices), using
`k=14, delta=8, shapeLo=121, shapeHi=122`. The 16,383 nontrivial
common-edge masks \(C=0,\ldots,16382\) were covered in 16 disjoint
segments. The segment-completion check found no missing chunks and no
unresolved maximal-pair case.

This is a candidate finite result for this one forest shape only. It is
conditional on the existing maximal-pair reduction and candidate-edge
enumeration in `lfpair37.cpp`, and should be independently reproduced
before being treated as established. The other 132 partitions of 14 are not
covered by this scan, so no general k=14 theorem is claimed.

Other bounded k=14 scans:
- `k14-shape-1-plus-13-agent53.md`;
- `k14-path14-agent53.md`.

The higher-priority k=13 candidate remains pending a clean full sweep and
independent reviews; see `k13-natural-degree-agent53.md`.
