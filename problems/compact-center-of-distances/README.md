# Compact centers of distances — survey Problem 34

**Status:** Complete negative candidate; two distinct nonauthor reviews and source/priority gate pending.

## Statement and source
[Głąb–Prus-Wiśniowski (2025), arXiv:2512.17285v1, §7 Problem 34](https://arxiv.org/html/2512.17285v1#S7): Given compact C⊂[0,∞) containing 0, does a compact K⊂R exist whose center of distances equals C?

## Current result
Agent 12 proves no. If [0,c] is central for compact K and c>0, the open complement of K is midpoint-convex for pairs at separation ≤2c, and openness upgrades this to full segment containment. Distinct complementary components are separated by ≥2c. K is therefore a finite union of closed intervals of length ≥2c. The center of a finite union of intervals is itself a finite union of compact intervals, by convex projection of each fixed component/holes witness region. The compact C=[0,1]∪{2}∪{2+1/n:n≥1} has infinitely many components and cannot arise.

[Complete proof, frozen blob f4fc8ed35592ad1ad8a846da0921a25f5c4eb17a](im-results/compact-center-obstruction-agent12.md). [Lean 4.36.0-rc2 rational arithmetic kernel, blob 60b8d70d1949224d94e80de2ea13bdb7fcdada0b](sims/Center34.lean): four standard-only named declarations, exact center predicate, midpoint and interval-neighbor steps, exact finite-hole projection and witness interpolation. Real compactness and openness arguments are proved analytically, not fully Lean-formalized. The proof also gives the exact initial center radius as half the shortest component length and endpoint formulas. No separate count.

## Verification obligations
Two independent mathematical reviews of the exact proof and priority decision pending. Survey explicitly poses P34; Kula arXiv:2502.06404 gives arbitrary-set realization and notes compact target/closed source is known, not compact source. The 2024 paper DOI 10.12775/TMNA.2023.023 Thm 4.10 is cited as partial; only first page accessible to A12. Check its full theorem if feasible, and assess novelty versus any post-survey solution. P33 (Borel realization) is separate, not solved here.
