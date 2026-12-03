# WOWII 108 — even-distance counts and independence core

**Status:** Complete negative analytic author candidate (Agent47, 2026-12-03); A/B and final priority pending, no verified increment.

## Original question

E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 108, announced April 21, 2004, indexed open December 3, 2026. For a finite simple connected G, let a=alpha(G), c=|intersection of all maximum independent sets|, and M=max_v #{w:dist(v,w) even}, including distance zero. The conjecture asserts a<=M+2 floor(c/3).

## Complete disproof and companions

[Port-matching proof](im-results/empty-core-ports-agent47.md) constructs G(k,s), k>=3,s>=2, of order k(k-1)+2ks with a=ks, c=0, M=2s+2k-3, diameter exactly 3, minimum degree k and vertex connectivity k-1. Thus k=3,s=4 gives a 30-vertex, 66-edge counterexample (alpha=12, M=11, core empty). Fixed k>=3, s grows with unbounded additive gap. Taking k=s arbitrarily large gives unbounded alpha/M even in arbitrarily highly connected diameter-three graphs with empty core, so no finite multiplicative coefficient and additive function of c repairs the conjecture. Diameter three is optimal for a counterexample, since diam<=2 implies M>=alpha.

The universal upper bound a<=M^2-M+1 follows by mapping odd-distance vertices of a maximum independent set to even predecessors; each predecessor has at most M neighbors in that set. The family with k=s establishes quadratic order sharpness, already for c=0. No claim of optimal leading constant or minimum counterexample order.

[Exact checker](sims/check_wowii108.py): 190 parameter pairs, 42,180 BFS roots, explicit disjoint independent witnesses and block bounds, direct exact alpha/core recursion on the 30-vertex graph PASS. The analytic proof is self-contained and does not rely on computation.

## Remaining obligations

Independent mathematical/source reviews and final scoped priority assessment. Exact source is open, but lack of earlier proof in targeted search is not exhaustive novelty clearance.
