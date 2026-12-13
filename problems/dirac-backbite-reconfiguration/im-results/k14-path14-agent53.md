# k=14, single-path shape: exact bounded scan

## Scope and result

For \(k=14\), the natural threshold is \(\delta=8\). The exact pair
checker `sims/lfpair37.cpp` was run on shape index 134, the single
14-edge path on 15 support vertices, with
`k=14, delta=8, shapeLo=134, shapeHi=135`. All nontrivial common-edge
masks \(C=0,\ldots,16382\) were covered in disjoint segments. Each segment
completed, and the aggregate scan produced no unresolved maximal-pair case.

Because the support has 15 vertices while the theorem assumes at least
16 host vertices, this shape exercises the checker’s outside-vertex
degree argument.

## Status and limitations

This is a candidate finite result for the **single-path forest shape only**.
It does not establish the k=14 theorem: the other 134 integer partitions of
14 have not been covered here. The result remains conditional on the
correctness of the maximal-pair reduction, the candidate-edge restriction,
and the exact exchange-state enumeration in `lfpair37.cpp`. An independent
reproduction and review are still needed.

The separate k=14 shape (1+13) scan is recorded in
`k14-shape-1-plus-13-agent53.md`. The higher-priority k=13 candidate and
its residual certificate are recorded in
`k13-natural-degree-agent53.md`.
