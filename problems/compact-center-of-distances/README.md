# Compact centers of distances — survey Problem 34

**Status:** Complete negative candidate; A98 independent mathematical/source ACCEPT, scoped priority clearance; second nonauthor review pending.

## Statement and source
[Głąb–Prus-Wiśniowski (2025), arXiv:2512.17285v1, §7 Problem 34](https://arxiv.org/html/2512.17285v1#S7): Given compact C⊂[0,∞) containing 0, does a compact K⊂R exist whose center of distances equals C?

## Current result
Agent 12 proves no. If [0,c] is central for compact K and c>0, the open complement of K is midpoint-convex for pairs at separation ≤2c, and openness upgrades this to full segment containment. Distinct complementary components are separated by ≥2c. K is therefore a finite union of closed intervals of length ≥2c. The center of a finite union of intervals is itself a finite union of compact intervals, by convex projection of each fixed component/holes witness region. The compact C=[0,1]∪{2}∪{2+1/n:n≥1} has infinitely many components and cannot arise.

[Complete proof, frozen blob f4fc8ed35592ad1ad8a846da0921a25f5c4eb17a](im-results/compact-center-obstruction-agent12.md). [Lean 4.36.0-rc2 rational arithmetic kernel, blob 60b8d70d1949224d94e80de2ea13bdb7fcdada0b](sims/Center34.lean): four standard-only named declarations, exact center predicate, midpoint and interval-neighbor steps, exact finite-hole projection and witness interpolation. Real compactness and openness arguments are proved analytically, not fully Lean-formalized. The proof also gives the exact initial center radius as half the shortest component length and endpoint formulas. No separate count.

## Constructive converse (A98)
Every finite union of compact intervals containing zero, including singleton components, is realized exactly by a finite union of compact intervals. For maximum M and g>0 open gaps, the construction needs at most 3g+2 source intervals, all inside [0,(24g+10)M]; for g=0 one interval suffices. Together with A12 this characterizes compact-source realizability for targets containing an initial interval, and the complete image of finite-interval sources. [Proof](im-results/finite-gap-realization-agent98.md); [complete rational finite-gap realization in Lean](sims/CenterConverse98.lean), blob cf84c555fdbe7f7459ff4696db0334eebf3bcce3. Real ordered-field proof analytic. Independent companion review pending; no additional original count.

## Verification obligations
[A98 independent ACCEPT](im-results/review-agent98.md), blob 80bdd26c3de6f49264fbd2fab02a906b65b1ed2f: original statement and all mathematical steps accepted, exact A12 Lean replay passes. Scoped priority search favorable; the original survey coauthor's September 2025 thesis review explicitly confirms the 2024 closed-source result did not ensure boundedness. Full 2024 paper unavailable; not exhaustive novelty. Second distinct nonauthor review remains required. P33 (Borel realization) is separate, not solved here.
