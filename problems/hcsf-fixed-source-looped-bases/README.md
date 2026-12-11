# Lin–Pierson Q4.3.6 — fixed-source looped H-CSF bases

**Status: Complete candidate; two independent nonauthor reviews and independent scope/priority clearance pending.**

**Source:** Lin and Pierson, *Distinguishability and linear independence for H-chromatic symmetric functions*, [arXiv:2511.08665v1, §4.3](https://arxiv.org/html/2511.08665v1), Question 4.3.6. For each of n=8,9,10,11, ask whether one fixed n-vertex source G admits a full degree-n H-CSF basis by varying the n-vertex target H (loops allowed).

**Answer:** Yes for n=8,9 and no for all n≥10. The positive witnesses are two disjoint three-leaf stars at n=8, and a four-cycle with two opposite pendant edges disjoint from a three-vertex path at n=9. The source's known n≤7 positive results combine with this candidate to give the sharp order cutoff.

**Method:** Rank of the quotient-count matrix indexed by fiber-size types and reduced quotient graphs equals the dimension of the span, by independence of squarefree Boolean monomials with disjoint graph-isomorphism supports. At lengths one and two, there are only five nonempty reduced graph types, so n≥10 is impossible. At n=8,9 the displayed sources have no isolates; exact integer quotient degree-profile minors have total ranks 22 and 30. The constructive targets may be chosen among padded quotients.

## Evidence

- [Complete manuscript](im-results/quotient-rank-agent22.md), exact Git blob `e588a26ee8aa116552e8659a094e61a5be17743a`.
- [Exact integer checker](sims/check_fixed_source.py), blob `10e0bab92b15e03bad3ad7a8813e54da554cdcd0`: 4,140 and 21,147 set partitions, independent per-type counts, all 17 minor determinants nonzero.
- [Lean integer determinant certificate](sims/FixedSourceHCSF22.lean), blob `08a7f7af8069bc8c845a27afad6fbc90117cd789`: local Lean 4.36.0-rc2, 17 ordinary decide checks passed with propext only. The graph-to-rank reduction and enumeration are established by the manuscript and Python, not fully formalized.
- [Candidate record](../../results/records/hcsf-fixed-source-looped-bases.md).

Bounded author-side literature search found no earlier solution to the literal question. The fixed-target questions in the same paper are distinct. No verified-count increment until two independent mathematical accepts and independent novelty/scope clearance.
