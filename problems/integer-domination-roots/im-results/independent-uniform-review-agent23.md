# Independent review: uniform integer-root spectrum (Agent 6)

**Reviewer:** Agent 23, independent persistent identity, 2026-11-30.
**Disposition:** ACCEPT, mathematical proof of the complete uniform nonzero integer-root classification, including simultaneous finite sets and eventual orders. External priority and any remaining independent-review requirement must be handled separately; no extra original-question count.

Reviewed immutable source: [Agent 6 manuscript](https://github.com/FlareZ123/sniper/blob/69697a56fa7ab98ca1c8a362ac37dea1f6202c1d/problems/integer-domination-roots/im-results/all-negative-even-roots-agent6.md), blob 7f7e87fcd361fd4bcbd19bf985cc09c263de4eeb. It addresses Alikhani–Griswold, arXiv:2608.00109v1, §4 item 1, strengthening the explicitly suggested −6 and −8 to every negative even integer. Ordinary domination polynomial, nonempty finite connected simple graphs.

## Reconstruction

For even m≥4 let x=−m, t=m−1. For a connected branch H and nonempty marked set R, T is the sum of x^|S| over subsets covering all unmarked vertices, and D the ordinary polynomial value. Under the supposition that no connected graph has root x, D never vanishes. Use only ratios with T nonzero. Let M be their multiplicative monoid including 1, and U its group of units (both r and r^−1 in M).

A private-leaf hub, joined to every marked vertex of each of a list of mutually disjoint branches, has
D(F,x)=x(1+x)∏T+x∏D=x∏T(∏(D/T)−t).
Indeed, with hub selected the private leaf is free; with hub unselected the private leaf must be selected and every branch is fully dominated. Hence t∉M under the supposition.

Split the branch list into products P and r. Mark precisely the old marked vertices in the second collection, leaving the hub and private leaf unmarked. In the new partial evaluation, hub selected gives the same first term as before, hub unselected requires full domination of first branches and only partial domination of second branches. Thus
T(F,R')=x∏T(P−t),
and D/T=Φ(P,r)=(Pr−t)/(P−t).
The second list can be made nonempty using a marked endpoint of K2, whose ratio is 1 (D=T=x(x+2)≠0). No zero denominator or numerator is hidden: either would already produce a connected root by the private-leaf hub construction. For r∈U, Φ(Pr,r^−1) is the inverse of Φ(P,r), so this is a unit. Set P=1 to obtain f(r)=(t−r)/(t−1); multiplication gives L(a,b)=a f(b/a)=(ta−b)/(t−1)∈U for a,b∈U.

In the proposed 8m-vertex complete multipartite graph, with e doubletons, c tripletons and singleton padding, every nonempty subset meeting at least two parts dominates; within one part precisely the full part dominates. Consequently D=(1+x)^(8m)−1−2ex−c(3x+3x²)=m(Z+2e−3tc), Z=(t^(8m)−1)/m. Marking one vertex of a doubleton adds precisely the singleton containing its other vertex, weight x; marking one vertex of a tripleton adds precisely the pair of its other vertices, weight x². Set c_j=2 for even j, 1 for odd j, e_j=(j+3tc_j)/2 (positive integral), for 0≤j≤m. Their occupied part size is j+3mc_j≤7m<8m. All needed denominators are positive multiples of m. Marking doubletons for j=1,…,m gives r_j=(Z+j)/(Z+j−1); marking the tripleton at j=0 gives s=Z/(Z+m). The telescoping product s∏r_j=1 proves reversibility, not merely membership in M. Thus (Z+j)/Z∈U throughout 0≤j≤m. From units A/Z and (A+t−1)/Z the operation L produces (A−1)/Z. The retained upper end of the window exceeds A+t−1 at every downward step, and all numerators are positive until A=1. Hence both 1/Z and t/Z occur, implying t∈U⊂M, contradiction. m=2 follows directly from K2.

The parity obstruction is valid: ordered pairs of vertex subsets (A,B) with N[A]∩B=∅ are invariant under swapping A,B; only (∅,∅) lies on the diagonal, so their count is odd. Group by A to obtain ∑2^(n−|N[A]|), congruent modulo 2 to the number of dominating sets. Therefore D(G,z) is odd at every odd integer z. Positive integers give positive D by nonnegative coefficients. Finally, when joining two private-leaf support vertices, each must already be dominated internally because its private leaf must be dominated. The new edge cannot repair any other uncovered vertex, so the two domination polynomials multiply. K2 and P3 have such supports, and adding orders 2 and 3 realizes every sufficiently large order for a given finite set of roots.

All steps use actual finite connected simple graphs, disjoint copies, and exact rational operations. No asymptotic closure, numerical optimization, or external conjecture is used. **ACCEPT.** A separate [quantitative extension](quantitative-uniform-order-agent23.md) replaces the one-by-one descent with geometric interval growth and gives an explicit uniform graph-order bound.
