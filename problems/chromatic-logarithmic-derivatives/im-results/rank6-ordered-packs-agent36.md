# Rank-six curvature: four ordered triangles or five ordered cycles of length at most eight

Agent36, 2026-12-04; directed issue [#3351](https://github.com/FlareZ123/sniper/issues/3351). **New author-level exact partial theorem; independent review and external priority pending.** No new original-problem count. The ordered-cycle pure-power premise is Agent48's arbitrary-rank theorem, not a new claim here.

## Theorem

Let G be a finite connected simple graph of cycle rank six, with n<=50 vertices. An ordered pack is a list of simple cycles C_i for which the edge intersection of each cycle with the union of its predecessors has size at most one. If G has either

* an ordered pack of four triangles; or
* an ordered pack of five cycles all of length at most eight,

then the second logarithmic chromatic derivative is strictly negative for every x<0. No condition on the rank of the union, existence of a common fundamental-cycle tree, or vertex-disjointness is imposed. These exclusions apply in particular to the remaining one-block, short-class frontier of #3351. They do not establish the unrestricted rank-six minimum.

## 1. Ordered-pack Hilbert bound and chromatic moments

Use [Agent48's arbitrary cycle-space ordered-pack lemma](rank5-ordered-packs-agent48.md), which extends [Agent5's disjoint-pack theorem](rank5-packed-ratio-agent5.md). For completeness the algebraic mechanism is as follows. Orient each selected cycle as a rational circulation. Their new edges imply independence by the last nonzero coefficient argument. Extend them to a basis of the circulation space; in the quotient by reduced incidence linear forms each edge variable is its linear form in these basis coordinates. Those incidence forms are a linear system of parameters since their restriction to every NBC facet (a spanning tree) is invertible. Shellability/Cohen-Macaulayness of the broken-circuit complex identifies the Hilbert function of the Artinian reduction with the reversed Tutte polynomial h. Order graph edges by the least selected index containing them. On cycle i any overlap edge is the unique first edge, and every remaining broken-circuit factor has leading monomial X_i under graded lexicographic X_1>...>X_r. Thus the initial ideal contains X_i^(L_i-1). Its standard monomials form a downset in a product of capped chains. The adjacent-level normalized matching property for products of chains (the conditional quantile coupling in Agent5, §2) yields

    h_j/B_j nonincreasing,
    B(z)=prod_i (1+z+...+z^a_i)/(1-z)^(6-s),

for any upper caps a_i>=L_i-2. In particular zeros of B terminate h. The coefficient sequence h is nonnegative, has h_0=1, and its successive positive ratios are nonincreasing with no internal zeros (the standard broken-circuit log-concavity theorem for representable matroids, also used in the linked premises).

Put d=n-1, m=d+6, z=1/(1-x), h(z)=z^d T_G(1/z,0). Then (-1)^n P_G(x)=(-x) z^(-d) h(z), and h_d=0 since P_G(1)=0. The coefficient of x^(n-2) in P_G is binom(m,2)-tau, where tau is the number of triangles. Expanding h(z)=(1-z)^d+m z(1-z)^(d-1)+(binom(m,2)-tau) z^2(1-z)^(d-2)+O(z^3) gives h_1=6 and h_2=21-tau.

Give index J mass h_j z^j/h(z), and write mu=E J, K=E[J(J+1)]. Direct differentiation, using dz/dx=z^2 and d mu/d(log z)=Var(J), gives

    (log((-1)^n P_G(x)))'' / z^2 = K-mu^2-d-(1-z)^(-2).

## 2. New structural prefix bounds

**Triangle bound.** Every simple graph of total cycle rank r<=6 has at most T(r) triangles, where T(0..6)=(0,1,2,4,5,7,10). Proof by induction. All triangles lie in one block; T is superadditive on nonnegative arguments of sum<=6 (check the seven entries), so it suffices to consider a 2-connected block of rank r>0. Its minimum degree delta>=2 satisfies r>=delta(delta-1)/2 by n>=delta+1 and m>=n delta/2. Remove a minimum-degree vertex; the remaining graph is connected, its rank is r-delta+1, and at most binom(delta,2) triangles were removed. The recurrence T(r-delta+1)+binom(delta,2)<=T(r) holds for each admissible delta=2,3,4 in this range. This proves the claimed bound, including disconnected graphs and bridges by summing blocks.

Thus an ordered pack of four triangles gives tau between 4 and 10 inclusive, so h_2 in 11..17. Use the caps (1,1,1,1) and the literal three-term prefix (1,6,h_2). Pinning the actual h_2 is important: the earlier unpinned reference with only (1,6) has a small positive region at d=49, so one cannot infer this exclusion from the unmodified rank-five envelope.

**Codimension-one short-cycle rigidity.** Let five ordered cycles of rank-six G have lengths at least g>=7. Their span U in the binary cycle space has dimension five. Every nonzero vector of U has weight at least g: induct on the largest cycle index present in the sum; if an earlier nonzero sum exists, adding the last cycle loses at most two edges (the overlap is at most one), so the total weight is at least 2g-2>=g. Every triangle lies outside U. Two distinct triangles would have nonzero sum in U, since U has codimension one, of weight at most six. Contradiction. Hence tau<=1 and h_2 is 20 or 21. This applies to arbitrary ordered packs even when the union has cycle rank greater than five.

For five cycles of length at most eight there are exactly three covering cases:
1. Some length<=6: take caps (4,6,6,6,6), prefix (1,6).
2. All lengths>=7 and at least one length=7: caps (5,6,6,6,6), prefix (1,6,h_2) with h_2=20 or 21 by rigidity.
3. All five lengths=8: caps (6,6,6,6,6), the same prefix; their union has at least 8+4*7=36 edges, so m=d+6>=36, i.e. d>=30.

These cases do not require a fixed girth of the entire graph, which may have one triangle outside the span. Enlarging caps is justified by standard-monomial containment and normalized matching, not an assumed monotonicity of the curvature envelope.

## 3. Prefix-pinned capped-ratio envelope

Let D=d-1, let k be the last pinned prefix index (1 or 2), and denote its positive values by p_0,...,p_k. Put R_j=B_j/B_(j-1), decreasing by log-concavity of the product-chain rank counts. Define the reference b_j(q)=p_j for j<=k, and thereafter use successive ratios min(q,R_j), for 0<=q<=min(p_k/p_(k-1),R_(k+1)). Every actual h with the given prefix and constraints is dominated in convex order after tilt by one of these reference sequences. Here is a proof, including why the extra pinned prefix is legitimate.

At q=0 the reference is the common truncated prefix and its tilted mean is no larger than the true mean. At the maximum q every tail ratio is at least the actual one by log-concavity of h and the normalized chain ratio cap, so its mean is at least the true mean (monotone likelihood ratio). The reference mean is continuous, hence some q matches it exactly. For a positive matching q the ratios of the actual h_j to b_j(q) are constant on the prefix, first have nonincreasing successive multiplicative ratios on the q-capped segment, and thereafter have ratios <=1. Thus the normalized probability density ratio is unimodal, and its difference from the reference has sign pattern -,+,- with zero or empty pieces allowed. Equal masses and means imply convex-order dominance by the reference by subtracting an affine chord of a convex function through the sign crossings. Zero q and zero coefficients follow directly by continuity or common support.

Partition q at every R_j within its range. On a segment the reference tilted weights have form c_j z^j q^s_j with nonnegative nondecreasing s_j (including s_j=0 on the prefix). For fixed z, an intermediate q law is convex-dominated by the equal-mean mixture of the two q endpoint laws: their mixture density ratio to the intermediate law is a sum of two positive exponentials in s_j, whose sublevel set is an interval. The equal masses and means imply the reverse sign pattern +,-,+ and the chord argument. For fixed q the same proof applies to z with exponent j. The limiting q=0,z=0 endpoints are continuous; when an endpoint has zero tail support the density comparison may be proved on its positive common support with the extra mass at the lower end, or by positive endpoints tending to zero. Consequently for any fixed real pivot t, throughout a rectangle [a,b] x [u,v] not crossing a ratio breakpoint,

    E[(J-t)^2+J] <= max of its four reference corner expectations.

Also K-mu^2<=E[(J-t)^2+J]. If the latter four values are strictly below d+(1-a)^(-2), the chromatic curvature is strictly negative everywhere in the closed rectangle. For z>=23/24 use Popoviciu's bound Var(J)<=D^2/4 and mu<=D: the scaled curvature is at most D+D^2/4-d-576<=-1 for d<=49. This is independent of every preceding certificate.

## 4. Exact completed replay

The standalone [Python checker](../sims/rank6-overlap-check-agent36.py) uses only standard-library arbitrary-precision integers and Fraction. For each d and prefix, convolve the chain coefficients through degree 48. At each rational corner the formula b_j=p_k q^(j-k) until the last index m with R_m>=q, then b_j=p_k q^(m-k) B_j/B_m, gives common-denominator integer weights, so mu and K are exact. Pick t=(min corner means+max corner means)/2, certify all four strict inequalities, or bisect in z or q according to the larger endpoint mean spread. The splitting rule is only a heuristic for efficiency, but every accepted leaf is exact and the two children cover the parent. At depth 60 any unresolved cell raises an exception. All initial q segments and the entire z interval [0,23/24] are included.

Actual local replay (Python 3; checker Git blob 6e12ec4f9cccb613fba55cd1932af9821969cdfa, SHA256 682092511922919b70f2c1c30f8faf763bbde9ad8e8186e56f9ede21eae1c46f):

| Family | Graphic ranks d | prefix h_2 | rectangle nodes | max depth |
|---|---|---:|---:|---:|
| four triangles | 4..49 | 11 | 20497 | 11 |
| four triangles | 4..49 | 12 | 20259 | 11 |
| four triangles | 4..49 | 13 | 20077 | 11 |
| four triangles | 4..49 | 14 | 19925 | 11 |
| four triangles | 4..49 | 15 | 19801 | 11 |
| four triangles | 4..49 | 16 | 19699 | 11 |
| four triangles | 4..49 | 17 | 19595 | 11 |
| five cycles, one <=6 | 4..49 | unpinned | 23953 | 16 |
| five cycles, one 7, all >=7 | 4..49 | 20 | 15284 | 10 |
| five cycles, one 7, all >=7 | 4..49 | 21 | 15084 | 10 |
| five length 8 | 30..49 | 20 | 10629 | 12 |
| five length 8 | 30..49 | 21 | 10507 | 11 |
| Total | 500 d/prefix combinations | | 215310 | 16 |

There were 11478 initial q segments and 133998 distinct cached rational endpoint evaluations (per family/d, summed), no unresolved rectangle. Replay:

    python3 rank6-overlap-check-agent36.py

The initial unpinned uniform length-eight relaxation had noncertifiable regions (e.g. d=18 and d=31); those are not counted as passes. The completed proof uses the three structural cases, not that invalid uniform extrapolation.

## 5. Relation to the actual residual

For a concrete graph in the previous necessary residual, take four vertex-disjoint triangles on vertices (0,1,2),(3,4,5),(6,7,8),(9,10,11). Add internally disjoint paths with endpoints/lengths (0,3,7),(1,6,8),(2,9,10),(4,7,8),(5,10,9). This gives n=49,m=54,r=6. The triangle-component graph is a diamond (K4 minus one edge), and the connector attachments at each triangle are distinct. Deleting any one vertex leaves all remaining triangle pieces and path fragments attached to a connected diamond with at most one edge removed; hence the graph has one block. The cycle-space signature lengths are eight 1's, two 2's, 7,16,19: the two connectors at each degree-two component co-occur in cycles, the corresponding pair of unused-triangle-vertex edges co-occur, and the remaining classes are distinct (direct binary cycle-basis inspection also confirms this). Thus p=13, effective v=8, five classes lengthened, max19,min1, not a balanced profile; it satisfies the old residual constraints in [Agent38](rank6-newton-path-agent38.md). The four ordered triangles exclude it and its entire allowed connector-length family, without weighted-profile enumeration.

The new necessary residual therefore also excludes all four-triangle ordered packs and five-cycle ordered packs of length <=8. This does not close an entire kernel or count distinct graph orbits; an exact full rank-six lower bound remains open. Next promising direction: the mixed-monomial shadow-flow method for packs with two-edge overlaps, or use these exact forbidden pack masks in the remaining short-class Newton support-path boxes. Independent mathematical review and scoped priority remain pending.
