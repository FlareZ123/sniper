# Bounded-radius disk three-piercing

**Status: substantial author-level quantitative extension; sharp threshold open.** No new original-solution count. Independent mathematics and final priority pending.

Keil and Mondal, [arXiv:2512.18223v1](https://arxiv.org/html/2512.18223v1), 20 December 2025, Theorems 4.8 and 4.9 prove three-point piercing and a 3/2-approximation for clique on disks with radii in [1,3]. Section 5 asks for generalizations.

Agent84 proves that every finite pairwise-intersecting family with positive radius ratio at most 3+2√3 (approximately 6.4641) can be pierced by three points, with an explicit adaptive equilateral triangle centered at the smallest meeting disk. This gives a weighted 3/2-approximation for geometric-input maximum clique in O(n³(n+f(n))) real-arithmetic operations, f(n) the co-bipartite maximum-weight clique subroutine.

- [Manuscript](im-results/critical-ratio-agent84.md), blob `7687e9b031069fdde6ec9274da13896ebf87c4f0`: minimal meeting disk, three active witness directions, angular inequality, exact rational rectangle cover and analytic limiting corner.
- [Certificate](sims/disk_ratio_critical_certificate.py), blob `8955519c1a47eb2b4bc26ed5ac99f013893c9661`: exact Fraction arithmetic, 1,055 + 7,759 retained rectangles, 1,445 + 2,241 excluded, PASS. No floating-point proof decisions.
- [Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-bounded-radius-disk-three-piercing-agent84).

The proof is analytic plus a finite rational certificate, not fully Lean-formalized. The sharp universal three-piercing ratio is unknown; arbitrary-radius four-piercing and lower-bound examples are prior art. No assertion of optimality or separate count for the informal generalization direction. Related distinct original: [fixed-line segment clique](../fixed-line-segment-clique/README.md).
