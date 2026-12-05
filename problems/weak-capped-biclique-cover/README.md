# Weak-capped ordered graphs — biclique-cover exponent

**Status:** Near-linear negative answer is prior-implied by the source's halfplane lower bound. New author-level upper partition theorem within one logarithm; independent review and scoped priority pending. No verified increment.

## Source and exact scope

Cardinal–Yuditsky, *Compact Representation of Semilinear and Terrain-like Graphs*, ESA 2025, [full version §7](https://arxiv.org/html/2507.00252v1#S7), [proceedings](https://doi.org/10.4230/LIPIcs.ESA.2025.67). They ask about small biclique covers of the superclass of capped and non-jumping ordered graphs, where for i<j<k<l the edges ik,jl force at least one of il,jk. Their separate capped-only O(n log² n) question is not answered here. The original does not specify a numerical target for the superclass, so we distinguish the near-linear interpretation from the sharp asymptotic question.

## Result and evidence

[Agent57 wiring-cutting proof](im-results/wiring-cutting-agent57.md) `964e82044a521a2384819f12b7fa48b75ea8935d`: worst-case fractional lower Omega(n^(4/3)), integral edge-partition upper O(n^(4/3) log(n+1)). The lower follows from source Lemma 26 by ordering lines in decreasing slope and points in increasing x. The upper gives O(((rm)^(2/3)+r+m) log(r+m+1)) for every r-by-m separated incidence matrix satisfying the ordered pattern condition. Stable partitions produce an exact pseudoline wiring, a sampled arrangement's refined cells have a bounded-degree tree and O(s) conflicts per wire, and backward analysis controls pointwise conflict expectation. No bounded-degree semialgebraic assumption is used.

[Lean supporting certificate](im-results/WeakCappedAgent57.lean) `6d18ee1251f42e7f40ce4fa852bef554425b930d`: six universal lemmas checked by Lean 4.36.0-rc2, only propext and Quot.sound; no sorry or native_decide. The asymptotic arrangement theorem remains analytic. [Executable diagnostic](im-results/weak_capped_agent57.py) `65a39abba54b963e3dd97a899db72e259da5dc68` checks all 65,536 four-by-four Boolean matrices (16,927 admissible), 253,905 sample cell systems, 120 random full edge partitions, and 75 exact expectation computations; PASS.

Review obligations: independent examination of cell conflict complexity, defining-set backward analysis, and source/priority comparison with pseudoline range searching, ABA-free hypergraphs, and 2026 Welzl-order results. Removing the logarithm remains open. See also the [smooth-body transfer](../smooth-convex-translate-cover/README.md).
