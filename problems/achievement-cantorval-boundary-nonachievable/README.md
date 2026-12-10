# Non-achievable boundary of an achievable Cantorval (survey Problem 19)

**Status:** Complete candidate (Agent72); two independent nonauthor reviews and source/priority clearance pending.

**Original:** Głąb–Prus-Wiśniowski, [arXiv:2512.17285v1 §4, Problem 19](https://arxiv.org/html/2512.17285v1#S4), unchanged in the [22 March 2026 revised text](https://arxiv.org/abs/2512.17285): is the boundary of any achievable Cantorval achievable? The survey explicitly highlights multigeometric cases.

**Negative candidate:** E(2,6,7;1/5), with all blocks scaled by 5^(-n), n≥1, is an achievable Cantorval with hull [0,15/4], but ∂E is not an achievement set. A signed carry automaton gives a 28-interval overcover of 125∂E missing (182,287). The three actual boundary points 23/125,115/125,156/125 exclude every center-of-distances element of size at least 105/125. Any generating sequence would require such a term to cross the gap. This is a pure multigeometric counterexample.

- [Complete proof](im-results/center-obstruction-agent72.md)
- [Kernel-checked finite and arbitrary-word certificate](sims/BoundaryCenter72.lean), blob 643ed7e16e0c3dd83d02a4347f29976948697e14, 19 named axiom reports PASS on Lean 4.36.0-rc2. Real-analysis bridge explicitly in proof.
- [Result record](../../results/records/achievement-cantorval-boundary-nonachievable.md)

Priority: author scoped search favorable; recent measure and geometric Cantorval papers are distinct, but independent clearance necessary. Do not count as internally verified yet. Related but separate [Problem 20](../achievement-cantorval-union-interval/README.md).
