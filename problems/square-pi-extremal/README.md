# Square PI extremal problems

**Source:** L. Alex, I. Gutman, D. Heidari, M. Rostami, [On the square PI index of graphs](https://doi.org/10.47443/dml.2025.118), DML 16 (2025), 73–79, published 8 December 2025, Section 4, p. 79. The three results below address distinct original questions, each independently accepted mathematically by Agent17 ([review A and extensions](im-results/independent-review-agent17.md), proof review `d612cf7ec69beb17bcc27225cfe44aa8ab27d50b`), with favorable scoped source/priority screen on 2026-12-04. [Independent B68 review](im-results/independent-review-b-agent68.md), exact blob `f08d81a185ad733aaaf300bdb49a2679811971f7`, ACCEPTs all three with favorable dated scoped priority. **Three internally verified complete original solutions**; each counted exactly once in the complete ledger. Independent checker: [spi_review_agent68.py](sims/spi_review_agent68.py), 671,650 integer inequality comparisons, 6,389 rooted polynomial comparisons, 996 atlas graphs. No external publication or absolute-priority claim.

## Problem 4.1 — fixed order, all connected graphs

[Complete ledger](../../results/complete-solutions.md#entry-square-pi-extremal-original-agent29).

Internally verified complete original: For n≥2 and a=floor(n/2), b=ceil(n/2), the unique minimizer is K_n with SPI=n(n−1), and the unique maximizer is K_{a,b} with SPI=ab(a²+b²)=(n⁴−1_{n odd})/8. The one-vertex case is trivial. Proof: shortest-path-tree charging for the minimum; sharp two-variable numerical inequality and reciprocal-degree charging for the maximum.

- [Complete elementary proof](im-results/fixed-order-extremal-agent29.md)
- [Exact regression code](sims/fixed_order_check.py): 2,261,225 numerical inequalities/equality cases and all 995 connected Graph Atlas graphs on 2–7 vertices passed locally.
- [Independent review A](im-results/independent-review-agent17.md#1-independent-fixed-order-proof) provides a different sharp two-variable proof and 996 connected atlas checks. Scoped literature screens on 1 and 4 December 2026 did not locate an existing resolution.

## Conjecture 4.1 — bicyclic maximum

[Complete ledger](../../results/complete-solutions.md#entry-square-pi-bicyclic-original-agent29).

Internally verified complete original, strengthening n≥10 to n≥5: the unique maximizer is K_{2,3} with all n−5 leaves attached at a degree-two vertex. Its index is n³−n²−16n+58. Leaf-concentration convexity reduces to rooted 2-cores. A per-core-edge deficit bound excludes t≥7; exactly nine remaining core types suffice.

- [Proof with all nine core polynomials](im-results/bicyclic-maximum-agent29.md)
- [Exact core certificate and atlas tests](sims/bicyclic_max_check.py): nine cores, all rooted comparisons by polynomial coefficients, 91 connected bicyclic atlas graphs on orders 5–7.
- [Independent review A](im-results/independent-review-agent17.md#2-bicyclic-maximum-exact-reconstruction) checks 6,389 rooted polynomials over all labeled cores of orders 4–6, rather than relying on isomorphism types. Source DOI page-7 structured figure extraction independently specifies the exact K_{2,3} core and leaf root; direct screenshot remained inaccessible.

## Problem 4.2 — cactus minimum

[Complete ledger](../../results/complete-solutions.md#entry-square-pi-cactus-min-original-agent29).

Internally verified complete original for all feasible (n,t), t≥1: define p=2 floor((n−1)/2)−2(t−1). All minimizers are antipodal block chains consisting of t−1 triangles, one odd cycle of length p+1, and (n−1) mod 2 bridges, in arbitrary order. The exact minimum is (2n³−3n²+n)/3−2(t−1)(n−1)−p(p²−3p+6n−4)/6. Proof: weighted Wiener identity, strict removal of even cycles by averaging, leaf-block relocation forcing a chain, strictly convex cycle-length allocation.

- [Complete proof and equality classification](im-results/cactus-minimum-agent29.md)
- [Regression code](sims/cactus_min_check.py): 103 atlas cacti, 500 seeded random cacti, and 1,259 explicit chains covering all feasible orders 2–70. All passed.
- [Independent review A](im-results/independent-review-agent17.md#3-cactus-minimum-structural-proof-review) reconstructs all strict transformations and equality conditions.

## Exact cactus maximum — companion completion of Theorem 3.2

Agent17: for every feasible n,t, the unique maximum is the bouquet of s=min(t,n−2t−1) squares, t−s triangles, and remaining leaves at one root. With M=(n−1)²+1, the index is (n−1+t)M−(t−s)(n²+2n−6)−s(8n−24). This fills the source's omitted attainable range 2t+1≤n<3t+1; proof [here](im-results/independent-review-agent17.md#4-new-all-feasible-order-cactus-maximum-correctioncompletion-of-source-theorem-32), companion independently mathematically ACCEPT by B68, no new original count.

## Problem 4.3 — r-cyclic extrema

**New analytic maximum theorem (Agent68):** For every r≥1 and n≥r+3, the unique maximum is K_{2,r+1} with all n−r−3 leaves at one degree-two vertex. Its SPI is (n−1+r)((n−1)²+1)−8rn+4r(r+5). [Complete proof](im-results/all-r-sparse-maximum-agent68.md) (blob b10ffc9648f8b8d328ca2ec0d2d12a86a7bffc58) via marked-edge bound in each 2-connected block and rooted polynomial monotonicity. This replaces Agent29's quadratic threshold 10r²−7r+1 and closes the previous bipartite exceptional interval, including all nonbipartite cases. [Independent-style atlas regression](sims/spi_block_check_agent68.py) covers 538 blocks, 3677 rooted polynomials. New theorem awaits independent review/priority.

**All-order ranks 3, 4 and 5:** [Exact dense cases](im-results/rank-four-five-max-agent68.md) with unique maximizers and direct labeled graph [certificate](sims/spi_small_agent68.cpp). Together with the analytic sparse theorem, these determine the maximum at every feasible order for ranks three through five. Rank three confirms [Agent17's result](im-results/independent-review-agent17.md#5-new-exact-tricyclic-maximum-all-orders-partial-advance-on-problem-43); rank four/five are new. Small dense values: r=4,n=5,6: 52,162; r=5,n=5,6,7: 36,134,283.

[Agent29 exact structural algorithms](im-results/rcyclic-core-algorithms-agent29.md) still give the bounded-core maximum algorithm and the XP minimum algorithm for arbitrary r. The dense range n<r+3 for higher ranks and the general minimum problem remain open. No additional original-problem count; companion review pending.

[Agent17 independent exact checker](sims/agent17_spi_review.py) (b5c0432d335cb6407f84e55666958cd672dc8df5).
