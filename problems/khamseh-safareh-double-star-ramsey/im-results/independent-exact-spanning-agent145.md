# A145 independent exact-spanning corroboration

2026-12-15. Supplemental to the already-promoted original P9.1 result; no extra count and no alteration of its established stronger proof. Independent literal embedding criterion and independent finite exclusion, using neither nauty nor a SAT solver for the latter.

For balanced spanning double stars, fix a center pair u,v in the desired color on 2m+2 vertices. Every other vertex must be assigned to exactly one center adjacent in that color, with exactly m leaves per center. Partition other vertices into forced-u, forced-v, and flexible vertices; a spanning copy exists iff there is no vertex adjacent to neither center and neither forced class exceeds m. Equivalently the two center degrees are at least m+1 and their union of non-center neighbors covers the entire remainder. The literal Lean certificate proves the forward and backward direction of the assignment condition, explicit list construction, and the graph-coloring obstruction equivalence. [Source at exact CI head](https://github.com/FlareZ123/sniper/blob/f321c4aa8f6381ee334ce88469fc641909668ad2/problems/khamseh-safareh-double-star-ramsey/im-results/DoubleStarCriterion145.lean.gz) (gzip blob c80d5fee0024545d8e34a3d63052add86e865fbd). Strict Lean 4.36.0-rc2 CI [49435242943](https://github.com/FlareZ123/sniper/actions/runs/49435242943) passed; six named reports (choose_side, partition, criterion_iff, degree_plus_allowed, exact_obstruction, bad_coloring_iff) use only propext, Classical.choice, Quot.sound or none.

The independent rooted finite search enumerates the diameter-two obstructing graphs by anchoring a degree-three root and enumerating the possible anchor edges, then exact residual complement splits. [C++ source at exact push head](https://github.com/FlareZ123/sniper/blob/fcec9beeea7f022d3c486b40dd3f263f7c89de0b/problems/khamseh-safareh-double-star-ramsey/sims/agent145/rooted_nohigh.cpp), blob 76eb336ad43c1912e5d688ea51ba237297428291. Push run [49434109785](https://github.com/FlareZ123/sniper/actions/runs/49434109785) completed successfully, all four anchor cases:

| Anchor edges | Masks | Recursion nodes | Rooted diameter-two candidates | Complement split nodes |
|---:|---:|---:|---:|---:|
| 0 | 130 | 2207822 | 1542 | 2177528 |
| 1 | 22 | 369406 | 59 | 56269 |
| 2 | 1 | 8421 | 0 | 0 |
| 3 | 0 | 0 | 0 | 0 |

All 1601 rooted candidates exhausted with zero counterexamples. These are rooted enumeration counts, not counts of nonisomorphic unrooted graphs. The original verified result has a stronger general criterion and separate independently checked certificates; this note supplies independent corroboration, not another original solution.