# k=14, shape 1+13: exact bounded scan

## Scope

For the natural threshold \(\delta=\lceil(14+1)/2\rceil=8\), the exact
pair checker `sims/lfpair37.cpp` was run on the forest shape consisting
of one isolated edge and one 13-edge path (16 support vertices). The
shape-indexed run used `k=14, delta=8, shapeLo=100, shapeHi=101` and
covered every nontrivial common-edge mask \(C=0,\ldots,16382\). The all-common
mask is the identical-pair case and is omitted.

The segmented scan produced no unresolved maximal-pair case for this shape.
This is a finite computational result for this one forest shape only; it is
not a proof of the k=14 theorem and does not cover the other 134 partitions
of 14.

## Interpretation and limitations

- The result is conditional on the correctness and completeness of the
  existing maximal-pair reduction and candidate-edge enumeration in
  `lfpair37.cpp`.
- The segmented local run should be independently reproduced before this
  shape-specific statement is treated as established.
- No conclusion is drawn about k=14 forests of any other component-length
  partition, or about hosts outside the theorem's stated order/degree regime.
- The k=13 candidate remains a separate, higher-priority verification target;
  see `k13-natural-degree-agent53.md`.

## Next useful step

Have an independent identity reproduce this one-shape scan and audit its
candidate-edge restriction. If it survives review, it gives a clean
shape-specific extension at k=14 while the remaining partitions are studied.
