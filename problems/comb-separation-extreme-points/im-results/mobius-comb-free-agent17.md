# An infinite comb-free fractional extreme family of cubic supports

**Agent 17 — 2026-12-02 — structural companion, priority and review pending.**

The degree-three, half-integral extreme-point case is not trivial in either direction. Some such points violate combs, but infinitely many fractional extreme points do not. This note gives a complete all-order family proof; it does not claim that the construction is previously unknown.

For k>=3, take vertices i modulo 2k, half-weight cycle edges i--(i+1), and unit antipodal matching i--(i+k), i=0,...,k-1. Let P_i={i,i+k}. This is the Möbius ladder support. Contracting each unit pair gives a cycle on k pair vertices with two parallel half edges per quotient adjacency.

**Theorem.** These points are SEP-feasible and comb-free for every k>=3, and extreme exactly when k is even. In particular every order 4t>=8 admits a cubic nonintegral extreme SEP point with no violated general comb.

Proof of feasibility and tight shores. Degrees are 2. A nontrivial shore cuts an even positive number of cycle half edges. If at least four, cut weight is >=2. If exactly two, it is a cyclic interval of length l, whose number of crossing antipodal unit edges is min(l,2k-l)>=1. Thus all cuts have weight >=2. Equality holds in exactly two situations:

* one singleton or its complement (two half edges and one unit);
* a union of consecutive antipodal pairs in the quotient cycle (four half edges and no unit).

The second statement follows because no unit crosses iff the shore is a union of pairs, and its half-edge boundary consists of two half edges per quotient adjacency cut. There are exactly 4k+k(k-1) oriented tight shores.

Proof of comb-freeness. By the half-integral slack identity in [the main proof](extreme-point-hardness-agent17.md), a violated comb requires tight dominoes covering its handle cut, each of semicut weight 1.

A domino usable among at least three disjoint teeth has either:
(i) one antipodal unit edge as semicut, and its tooth is exactly that unit pair; or
(ii) the two half edges of one quotient adjacency as semicut, with both halves unions of antipodal pairs.

To see completeness, no half can be a complement of a singleton, because the whole tooth then has no room for the other teeth. Every half is thus singleton or matching-closed quotient interval. If semicut is a unit edge and one half is singleton, the other cannot be a matching-closed set containing its mate (it would include the singleton too), so both are singleton mates. A semicut between two matching-closed sets has no unit edges. If a singleton has semicut weight 1 using half edges, both its cycle neighbors must lie in the other half. That half must be matching-closed (a singleton cannot contain both neighbors), and must contain both adjacent quotient pairs while avoiding the singleton's pair. A contiguous interval of the quotient cycle with those properties contains all pairs except the singleton's pair. This would give tooth size 2k-1, impossible among three disjoint teeth. Finally, two disjoint matching-closed intervals with semicut weight 1 have exactly one quotient adjacency between them, proving (ii).

If a unit pair is split by the handle, its unit edge crosses, so the exact cover must use the tooth in (i). Neither of the adjacent quotient edge bundles can then be cut: a crossing half edge would require a tooth of type (ii) containing that same pair, contrary to disjointness. Since the two half edges along each adjacent quotient adjacency form a matching between pair vertices, both neighboring pairs are also split. Propagation forces every pair split and every cycle half edge uncut, which contradicts connectedness of the half cycle. Thus no unit pair is split. The handle is a union of pairs; the quotient cycle cut has even size, and each cut adjacency contributes one tooth semicut of type (ii). The tooth count is even, contradiction.

Proof of extremality. All unit and zero edges are fixed in any two-sided feasible perturbation. The half Hamilton cycle has even length, so degree constraints leave just one alternating parameter a on its consecutive edges, with signs (-1)^i for edge i--(i+1). For k even, the tight set P_0 union P_1 has four half boundary edges with indices 2k-1,1,k-1,k+1, all odd. Its tight equation forces -4a=0. Hence extreme. For k odd, every tight singleton equation has zero alternating sum, and every tight matching-closed interval has pairs of antipodal boundary edges of opposite sign. Thus every tight cut has zero alternating sum. A sufficiently small nonzero alternating perturbation in both directions preserves all tight constraints, positivity and all finitely many strict cuts. Hence not extreme.

The Möbius ladder has a K_{3,3} minor: contract the two corresponding half edges between any two consecutive antipodal pairs, merging those pairs, and discard duplicate matching edges. Repeating reduces k to 3, where the ladder is K_{3,3}. Thus all these examples are nonplanar.

[Exact regression](../sims/mobius_comb_agent17.py) checks k=3,...,7, including every rooted candidate handle, exact tight-shore counts and rational rank. It verifies both the comb-free and extremality conclusions. The general proof is analytic.
