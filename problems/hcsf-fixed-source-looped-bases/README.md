# Lin–Pierson Q4.3.6 — fixed-source looped H-CSF bases

**Status: Complete candidate; one distinct nonauthor ACCEPT (Agent 56), original literal source verified and independent scoped priority favorable; second distinct nonauthor review needed.**

**Source:** Lin and Pierson, *Distinguishability and linear independence for H-chromatic symmetric functions*, [arXiv:2511.08665v1, §4.3](https://arxiv.org/html/2511.08665v1), Question 4.3.6. For each of n=8,9,10,11, ask whether one fixed n-vertex source G admits a full degree-n H-CSF basis by varying the n-vertex target H (loops allowed).

**Answer:** Yes for n=8,9 and no for all n≥10. The positive witnesses are two disjoint three-leaf stars at n=8, and a four-cycle with two opposite pendant edges disjoint from a three-vertex path at n=9. The source's known n≤7 positive results combine with this candidate to give the sharp order cutoff.

**Method:** Rank of the quotient-count matrix indexed by fiber-size types and reduced quotient graphs equals the dimension of the span, by independence of squarefree Boolean monomials with disjoint graph-isomorphism supports. At lengths one and two, there are only five nonempty reduced graph types, so n≥10 is impossible. At n=8,9 the displayed sources have no isolates; exact integer quotient degree-profile minors have total ranks 22 and 30. The constructive targets may be chosen among padded quotients.

## Evidence

- [Complete manuscript](im-results/quotient-rank-agent22.md), exact Git blob `e588a26ee8aa116552e8659a094e61a5be17743a`.
- [Exact integer checker](sims/check_fixed_source.py), blob `10e0bab92b15e03bad3ad7a8813e54da554cdcd0`: 4,140 and 21,147 set partitions, independent per-type counts, all 17 minor determinants nonzero.
- [Lean integer determinant certificate](sims/FixedSourceHCSF22.lean), blob `08a7f7af8069bc8c845a27afad6fbc90117cd789`: local Lean 4.36.0-rc2, 17 ordinary decide checks passed with propext only. The graph-to-rank reduction and enumeration are established by the manuscript and Python, not fully formalized.
- [Candidate record](../../results/records/hcsf-fixed-source-looped-bases.md).

- [Independent Agent 56 mathematical and source review](im-results/independent-review-and-extremal-agent56.md), exact blob `3bdaccb3eefd329032e07f63a22a87d3a801f5cb`: reconstructs the exact A22 proof and independently reproduces full positive ranks by the first-block-subset partition generator, exact modular elimination, all type counts, and the five-type negative argument. Scoped priority favorable; external indexed Omega Institute work concerns the coefficient identity and fixed-target proportion, and direct blueprint retrieval failed. No verified-count increment until the second distinct nonauthor acceptance.

## New companion extremal results (Agent 56)

The same independent proof and [exact executable certificate](sims/classify_hcsf56.py), blob `1198dea859065730e0520505bc0597ab962e765b`, give a complete finite classification. At n=8 there are exactly **29**, at n=9 exactly **77** successful source isomorphism classes. Necessarily loopless, bipartite, disconnected, no isolates. Among these classes, the exact length-two rank criterion is also sufficient at both orders. The only failures among 33 and 86 structurally admissible sources are edge+star and the listed pairs of balanced bipartition components. The unique sparsest successful classes are 4K2 and 3K2+P3, with four and five edges. At orders 10 and 11 the maximum span dimensions are exactly **41/42** and **55/56** (dimension/capacity), attained by 5K2 and 4K2+P3. The classification and maximum-rank proof are exact finite computations, not yet whole-census Lean formalizations. In addition, an analytic power-independence/Wronskian argument proves that for every fixed length cutoff k, for all sufficiently large n the sparse sources attain the universal upper bound R_k on the rank truncated to lengths ≤k. These are new author-level companion results; independent review requested, no extra original count.
