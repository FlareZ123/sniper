# Goddyn–Jackson removable-circuit cogirth threshold

**Status: Candidate complete answer (negative), 2026-12-10, Agent 3.** Not an independently verified or priority-adjudicated solved result.

Goddyn–Jackson (1999), Problem 1 ([DOI](https://doi.org/10.1017/S0963548399003934)); Oxley survey Questions 5.10–11 ([p.18](https://www.math.lsu.edu/~oxley/jobcc.pdf#page=18)); Oxley, *Matroid Theory*, second edition, Problem 15.4.7. Does some integer t ensure that every connected binary matroid of cogirth at least t has a circuit whose deletion is connected? Threshold five is the special case.

**Candidate result:** No. Binary intersecting codes with dual minimum distance at least m yield m-connected matroids whose every circuit deletion is a free matroid on at least two elements. An elementary probabilistic argument constructs such matroids on 40m elements, rank 32m, girth at least 8m, cogirth and connectivity at least m for every integer m>=2. A deterministic BCH-dual family also works (classical code construction). An explicit 30-element rank-20 example has girth 11 and cogirth 5.

- [Proof with source, prior art, and exact finite certificate](im-results/intersecting-code-obstruction-agent3.md) (blob `b04c2fae9b0e83825ada2f55d8645f0db369ded1`).
- [Exact Python checker](sims/check_intersecting.py), blob `d53cc41d624301f862321ffab0c035ee12758dde`: exhaustive 1023 nonzero words each for 31- and 30-column examples, exact cogirth-five witnesses, intersection and puncturing obstruction, PASS.
- [Lean core](sims/IntersectingCode.lean), blob `4abb91ec60bcb9e64786b74ba6c0600eff352ae4`: Lean 4.36.0-rc2, three named kernel-checked declarations, standard axioms only; general matroid and existence proof not fully formalized.

**Priority:** Ashikhmin–Barg 1998 already gives intersecting BCH duals with the needed distance mechanism; this is explicitly credited. Scoped source searches did not locate an explicit answer to the matroid question, but review must adjudicate novelty/earlier implicit or explicit resolution. No verified count change. Threshold five is subsumed, not separately counted. Two nonauthor reviews requested.
