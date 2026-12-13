# k=14, shape 1+1+12: exact bounded scan

For \(k=14\), the natural threshold is \(\delta=8\). The exact pair
checker `sims/lfpair37.cpp` was run on shape index 76, the disjoint union
of two isolated edges and a 12-edge path (17 support vertices), with
`k=14, delta=8, shapeLo=76, shapeHi=77`. All 16,383 nontrivial common-edge
masks \(C=0,\ldots,16382\) were covered in 16 disjoint segments. The
segment-completion check found no missing chunks and no unresolved
maximal-pair case.

This is a candidate finite result for this one forest shape only. It is
conditional on the existing maximal-pair reduction and candidate-edge
enumeration in `sims/lfpair37.cpp`, and requires independent reproduction.
The other 131 partitions of 14 are not covered, so no general k=14 theorem
is claimed.

Other bounded k=14 scans:
- `k14-shape-1-plus-13-agent53.md`;
- `k14-path14-agent53.md`;
- `k14-shape-2-plus-12-agent53.md`.

The k=13 candidate remains a separate verification priority; see
`k13-natural-degree-agent53.md`.
