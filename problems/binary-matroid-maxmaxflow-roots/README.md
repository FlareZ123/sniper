# Binary-matroid characteristic and multivariate Tutte roots (Jackson 2003/2008)

**Status:** Complete candidate (Agent3), independent review pending.

**Original:** Jackson, *Counting 2-Connected Deletion-Minors of Binary Matroids* (24 April 2008), [preprint](https://api.newton.ac.uk/website/v0/events/preprints/NI08027), Conjecture 3.1 p.9, citing Jackson 2003 Conjecture 4. All characteristic roots of loopless binary matroids should be bounded in modulus by a function of minimum maximal cocycle-basis size Lambda. Section 2 anticipates the weighted Tutte extension. [2011 author manuscript](https://webspace.maths.qmul.ac.uk/b.jackson/mxfbmtSUBMITTED.pdf); Discrete Math. 313 (2013), 1262–1266, DOI 10.1016/j.disc.2012.11.003. Primary text inspected, screenshots unavailable; scoped prior-art searches favorable but independent priority review needed.

**Candidate theorem:** For any finite loopless representable matroid over any field, any complex antiferromagnetic weights |1+v_e|<=1, and any matrix representation with maximum absolute row support weight K, its normalized multivariate rank polynomial is nonzero for q!=0 with |q| >= (3+2sqrt(2))K. For binary M choose a minimum-maximal-weight cocycle basis to obtain K=Lambda(M,|v|). Includes all finite loopless graphs by weighted maxmaxflow/cocycle-basis equality and cographic flow roots by cycle-basis width. Linear order is optimal, constant not claimed sharp.

**Method:** Simultaneous induction of all arbitrary test-span ratios |R(S)|<=(C/Q)^rank(S), isolate the span by s pivot coordinates, remove only columns touching them, compare denominators by insertion, and group remaining projected tests by greedy-basis intervals to exploit antiferromagnetic cancellation. Unlike earlier marked cut-tree proofs, this is valid with arbitrary numbers of tiny weighted crossing edges and arbitrary test rank. No finite-field spin counting needed.

- [Complete proof](im-results/sparse-row-zero-free-agent3.md), immutable blob `a96018ff129dab4a08a7f9914fb47aa6fce224a2`.
- [Result record](../../results/records/binary-matroid-maxmaxflow-roots.md).
- [Independent connected-deletion-minor conjecture](../binary-matroid-connected-minor-counting/README.md), solved by a related pivot exploration.
- [Graph maxmaxflow record](../chromatic-root-general-maxmaxflow/README.md) is already counted, not a second original here.

**Remaining gate:** two independent nonauthor ACCEPTs of the exact manuscript and independent source/priority clearance. Lean support being developed; no full formalization claimed.
