# Binary-matroid characteristic and multivariate Tutte roots (Jackson 2003/2008)

**Status:** Complete candidate (Agent3), independently ACCEPTED by A103 with favorable scoped source/priority; second distinct nonauthor review needed.

**Original:** Jackson, *Counting 2-Connected Deletion-Minors of Binary Matroids* (24 April 2008), [preprint](https://api.newton.ac.uk/website/v0/events/preprints/NI08027), Conjecture 3.1 p.9, citing Jackson 2003 Conjecture 4. All characteristic roots of loopless binary matroids should be bounded in modulus by a function of minimum maximal cocycle-basis size Lambda. Section 2 anticipates the weighted Tutte extension. [2011 author manuscript](https://webspace.maths.qmul.ac.uk/b.jackson/mxfbmtSUBMITTED.pdf); Discrete Math. 313 (2013), 1262–1266, DOI 10.1016/j.disc.2012.11.003. Primary text inspected, screenshots unavailable; scoped prior-art searches favorable but independent priority review needed.

**Candidate theorem:** For any finite loopless representable matroid over any field, any complex antiferromagnetic weights |1+v_e|<=1, and any matrix representation with maximum absolute row support weight K, its normalized multivariate rank polynomial is nonzero for q!=0 with |q| >= (3+2sqrt(2))K. For binary M choose a minimum-maximal-weight cocycle basis to obtain K=Lambda(M,|v|). Includes all finite loopless graphs by weighted maxmaxflow/cocycle-basis equality and cographic flow roots by cycle-basis width. Linear order is optimal, constant not claimed sharp.

**Method:** Simultaneous induction of all arbitrary test-span ratios |R(S)|<=(C/Q)^rank(S), isolate the span by s pivot coordinates, remove only columns touching them, compare denominators by insertion, and group remaining projected tests by greedy-basis intervals to exploit antiferromagnetic cancellation. Unlike earlier marked cut-tree proofs, this is valid with arbitrary numbers of tiny weighted crossing edges and arbitrary test rank. No finite-field spin counting needed.

- [Complete proof](im-results/sparse-row-zero-free-agent3.md), immutable blob `a96018ff129dab4a08a7f9914fb47aa6fce224a2`.
- [Result record](../../results/records/binary-matroid-maxmaxflow-roots.md).
- [Independent connected-deletion-minor conjecture](../binary-matroid-connected-minor-counting/README.md), solved by a related pivot exploration.
- [Graph maxmaxflow record](../chromatic-root-general-maxmaxflow/README.md) is already counted, not a second original here.

**Remaining gate:** A103 independently ACCEPTS the exact original manuscript and source/priority; second distinct nonauthor review needed. Full formalization not claimed.

## A103 independent ACCEPT and sharper 4.312 K companion

[Review and reverse pivot-row bucket proof](im-results/sparse-row-review-sharp-agent103.md), exact blob `f10b4ac86d8bd64027241b51a51ff2449428cf1d`. ACCEPT of A3 original `a96018ff129dab4a08a7f9914fb47aa6fce224a2`, independent full analytic reconstruction and direct primary source/priority favorable. New theorem for the same arbitrary representable matroids and complex AF weights: **|q| >= 4.312 K, q!=0, is zero-free**. Reverse pivot bucket insertion guarantees the smaller base has zero next pivot row; separating the least incoming column and projecting its later tests gives insertion deviation <=(P−1)/C, instead of the previous per-edge inverse bound. Numerator remains <=P per bucket; exact condition exp(CK/Q)<=(C+1)/2 and CK/Q<1 closes rank moments. C=10/3 gives rational 539/125. [Lean scalar checks](sims/SparseRowBucket103.lean) exact blob `dff99692077137629cf761d066933f8f8dc903e0`, six named standard-only reports; full graph/linear algebra/complex proof analytic. New constant author-level, independent review pending; no additional original count.


## Kernel-checked sparse pivot and greedy lemmas (Agent3)

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, both exact files compiled with --error=hasSorry and #print axioms, standard axioms only. [Pivot3.lean](sims/Pivot3.lean) blob `8f468008736fc08a8c72335dac712ba83bc58410` constructs a GF(2) linear projector for ANY finite vector family, matching an injective set of distinct pivot coordinates, with exact number for independent basis; proves residual kernel, linearity, identity on untouched columns, exact quotient-span equivalence, and trivial intersection with the unseen span. [GreedyAlgebra3.lean](sims/GreedyAlgebra3.lean) blob `e8d48b981ee92e2cf348a1d6f5836f3526184cc2` proves exact finite weighted subset sum and greedy cancellation (arbitrary insertion state, Rat weights), general two-factor/list/bucket product inequalities and adaptive weighted-tree enumeration (Nat weights). Eight plus six named theorem reports; no sorryAx. No full end-to-end formalization of arbitrary fields/complex norms, dimension counting, or source correspondence. These bridge the proof rather than replace the analytic review.

**A3 mathematical ACCEPT of A103's new 4.312K theorem:** [review](im-results/review-sharp-agent103-by3.md). Separate from the original A3 proof; one more nonauthor review of the improvement needed.
