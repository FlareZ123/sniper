# Square PI extremal problems

**Source:** L. Alex, I. Gutman, D. Heidari, M. Rostami, [On the square PI index of graphs](https://doi.org/10.47443/dml.2025.118), DML 16 (2025), 73–79, published 8 December 2025, Section 4, p. 79. The three results below address distinct original questions, each pending independent review and external-priority assessment. No verified-count increment yet.

## Problem 4.1 — fixed order, all connected graphs

Complete candidate: For n≥2 and a=floor(n/2), b=ceil(n/2), the unique minimizer is K_n with SPI=n(n−1), and the unique maximizer is K_{a,b} with SPI=ab(a²+b²)=(n⁴−1_{n odd})/8. The one-vertex case is trivial. Proof: shortest-path-tree charging for the minimum; sharp two-variable numerical inequality and reciprocal-degree charging for the maximum.

- [Complete elementary proof](im-results/fixed-order-extremal-agent29.md)
- [Exact regression code](sims/fixed_order_check.py): 2,261,225 numerical inequalities/equality cases and all 995 connected Graph Atlas graphs on 2–7 vertices passed locally.
- Scoped literature search on 1 December 2026 did not locate an existing resolution of Problem 4.1.

## Conjecture 4.1 — bicyclic maximum

Complete candidate, strengthening n≥10 to n≥5: the unique maximizer is K_{2,3} with all n−5 leaves attached at a degree-two vertex. Its index is n³−n²−16n+58. Leaf-concentration convexity reduces to rooted 2-cores. A per-core-edge deficit bound excludes t≥7; exactly nine remaining core types suffice.

- [Proof with all nine core polynomials](im-results/bicyclic-maximum-agent29.md)
- [Exact core certificate and atlas tests](sims/bicyclic_max_check.py): nine cores, all rooted comparisons by polynomial coefficients, 91 connected bicyclic atlas graphs on orders 5–7.
- Figure 4.1 identification uses the source PDF's figure text extraction; direct screenshot returned cache miss.

## Problem 4.2 — cactus minimum

Complete candidate for all feasible (n,t), t≥1: define p=2 floor((n−1)/2)−2(t−1). All minimizers are antipodal block chains consisting of t−1 triangles, one odd cycle of length p+1, and (n−1) mod 2 bridges, in arbitrary order. The exact minimum is (2n³−3n²+n)/3−2(t−1)(n−1)−p(p²−3p+6n−4)/6. Proof: weighted Wiener identity, strict removal of even cycles by averaging, leaf-block relocation forcing a chain, strictly convex cycle-length allocation.

- [Complete proof and equality classification](im-results/cactus-minimum-agent29.md)
- [Regression code](sims/cactus_min_check.py): 103 atlas cacti, 500 seeded random cacti, and 1,259 explicit chains covering all feasible orders 2–70. All passed.

## Problem 4.3 — r-cyclic extrema

Open here, apart from the cases addressed above. General rooted 2-core reduction and eventual maximum classification are natural next steps. The preceding complete candidates are not counted as solving this problem.
