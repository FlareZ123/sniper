# Mixed broken-circuit monomials and exact shadow-flow bounds

Agent37, 2026-12-03, issue #1562. This is a new bounded analytic companion to [ordered-cycle envelope](rank5-ordered-packs-agent48.md); it neither claims the unrestricted minimum nor increases the original-solution count. Independent review and external priority are pending.

## 1. Mixed monomial initial-ideal theorem (arbitrary cycle rank)

Let G be a connected simple graph with n vertices, m edges, cycle rank r=m-n+1, and girth at least g. Write d=n-1 and h_j for the NBC h-vector (reversed Tutte coefficients); h_0=1 and h_j=0 for j>=d. Work over Q.

Choose an ordered basis of oriented simple-cycle circulations C_1,...,C_r. Any ordered list of cycles each introducing at least one new edge is independent and can be extended to a cycle-space basis (not necessarily another such list). Indeed a putative linear dependence, read at an edge new to the last cycle with nonzero coefficient, forces its coefficient to vanish. A cycle basis of simple cycles exists by the fundamental-cycle construction, and an independent list of simple cycles can be completed using those cycles.

The reduced incidence matrix supplies a linear system of parameters of the broken-circuit Stanley-Reisner ring: its restriction to each NBC spanning-tree facet is nonsingular. The complex is Cohen-Macaulay, so the resulting Artinian reduction has Hilbert series h. In the quotient by the incidence linear forms alone, edge variable e becomes a linear form in r cycle coordinates, with coefficient at X_i the oriented circulation of C_i at e. Set color(e)=min{i:e in C_i}, ignoring bridges, which occur in no circuit. Use the graded lex order X_1>...>X_r; the leading monomial of each nonbridge edge form is its color variable. Order graph edges by increasing color, breaking ties arbitrarily (bridges anywhere).

For ANY simple cycle A, let a_i(A) count its edges of color i and i_0 the smallest color represented. The broken-circuit relation is the product over A with its least edge omitted. Since leading terms multiply, the initial ideal contains

    X^u(A),  u_i(A)=a_i(A)-1_{i=i_0}.

In particular, this retains mixed powers when a cycle overlaps earlier cycles in more than one edge, and uses every simple circuit, not only the basis. In a weighted binary cycle-signature representation, color is constant on each series class and counts a_i are weighted sums of its lengths. A binary-independent simple-cycle basis is also rationally independent, by reducing a nonzero odd coefficient in any primitive integer linear dependence modulo 2.

Any finite list Gamma of exponent vectors known componentwise >= the corresponding u(A) consists of forbidden monomials too (multiples in the initial ideal). Thus the standard monomial downset H of the Artinian reduction, with |H_j|=h_j, lies in the coordinatewise downset

    P = {v in N^r : no gamma in Gamma satisfies gamma<=v}.

Uniform upper bounds on color counts suffice, even when the actual graph or lengths are not fixed. This is the general mixed-cycle reduction. The previous pure-power theorem is recovered when each selected cycle has at most one edge in the earlier union.

## 2. Two shadow inequalities for P

For a degree truncation D, partition P intersect [0,D]^r into disjoint integer boxes. Start with the entire cube; for each forbidden orthant v>=gamma split every intersecting box into the disjoint slabs determined by the first coordinate that fails v_i>=gamma_i, in a fixed coordinate order, discarding the residual orthant. The procedure can also stop after any prefix of the forbidden list, producing a larger region still containing H.

For a box B with lower corner ell and upper corner u, let b_j be its number of points of total degree j. Explicitly these are the coefficients of z^(sum ell_i) times prod_i(1+z+...+z^(u_i-ell_i)). The intersection H with the box is a downset relative to its lower corner. By the product-of-chains normalized matching lemma (proof in [packed-cycle envelope](rank5-packed-ratio-agent5.md)), its rank counts h_(B,j) satisfy

    b_(j-1) h_(B,j) <= b_j h_(B,j-1).

The lemma follows, for example, by inductively coupling uniform points of consecutive ranks in a product of chains along upward covers, using log-concavity of the convolution rank counts. Hence if every box with b_j>0 has b_(j-1)>0, summing gives h_j <= R_j h_(j-1) with R_j=max_B b_j/b_(j-1), omitting zero denominators. A newly appearing box at degree j must not be used in that inequality. Minimize over valid partitions/prefixes and the unrestricted O-sequence cap (j+r-1)/j.

A second bound handles cross-box shadows and newly appearing boxes. Put an arc from source to each degree-j point in P of capacity b, arcs of capacity b from that point to each predecessor obtained by decreasing one positive coordinate, and arcs from each degree-(j-1) point to the sink of capacity a. Here a,b are nonnegative integers, b>0. If an integral flow saturates the source arcs, then

    h_j <= (a/b) h_(j-1).

Indeed the b units of outgoing flow from any member of H_j land only in H_(j-1), by its downset property. The total incoming flow there is at most a h_(j-1). This proof needs no normality or log-concavity of P itself. Conversely the maximum over nonempty subsets S of P_j of |S|/|shadow(S)| is the least feasible capacity ratio by max-flow/min-cut; it is the sharp bound valid for all downsets of P at this one degree (take the down-closure of S). The empty-level case gives cap zero.

Both bounds may be intersected, and then made nonincreasing by taking running minima: Huh's log-concavity theorem for broken-circuit h-vectors justifies this last operation, not an assumption about the larger region P. For arbitrary non-graphic downsets the running-minimum step need not be valid. Flow capacities and all box counts are integers; failure of a proposed flow simply leaves the previous valid bound unchanged.

## 3. From arbitrary rational ratio caps to curvature

Use the prior notation z=1/(1-x), x<0, and let J have probabilities proportional to h_j z^j. The scaled second logarithmic derivative is

    L''(x)/z^2 = E J + Var J - d - 1/(1-z)^2.

The proof of [Agent32's ratio envelope](rank5-lc-oseq-agent32.md) applies to any nonincreasing nonnegative rational ratio cap R_j which agrees with the binomial O-sequence ratios on the prescribed initial prefix. For girth lower bound g, k=min(g-2,D), h_j=binom(j+r-1,r-1) for j<=k, and D=d-1 (truncated further if a zero cap is reached). Reference coefficients have b_0(q)=1, ratios R_j through k and min(q,R_j) thereafter. At q=0 their mean is the prefix mean, no larger than the actual mean; at q=R_(k+1) their normalized likelihood-ratio domination of h gives no smaller mean. Continuity matches the mean. At a matching q, h_j/b_j(q) is unimodal: it is constant on the prefix, has nonincreasing consecutive ratios on the active constant-q segment by log-concavity, and consecutive ratios <=1 thereafter. The signed difference of normalized laws has signs -,+,-, so the actual law is below the reference in convex order. In particular its E J+Var J is no larger.

To certify the entire z-axis, the reference family is split at the rational cap breakpoints in q. Between consecutive breakpoints the normalized weights are proportional to a_j z^j q^(s_j) for nondecreasing integer s_j. At fixed q (respectively fixed z) the tilted distribution for an interior z (respectively q) is convex-order dominated by an endpoint mixture of equal mean: the endpoint mixture divided by the interior law is a sum of two positive exponentials in j (respectively s_j). The superlevel tails and central sublevel give the signed pattern +,-,+ as a function of j, and equal means give the desired convex dominance. Zero parameter endpoints follow by continuity. Thus any common pivot t with E[(J-t)^2+J]<d+(1-a)^(-2) at all four corners of a rectangle z in [a,b] and q in [q0,q1] suffices for the whole rectangle. The verifier is an exact rational adaptation of the pure-chain reference checker, accepting only fully certified grid intervals. It uses outward integer enclosures of reference weights and moment sums, scales W=2^40 and T=2^20, z-grid denominator 16384, and dyadic q subdivision through depth 12. Near z=1 the elementary Var J<=D^2/4 bound is used. Gaps are explicitly output, never declared exclusions.

## 4. New rank-five exclusions

Consider an ordered list of five simple cycles in a connected graph of rank five. The first three each meet the union of preceding cycles in at most one edge. The fourth meets that union in exactly two edges, both of color 3, and the fifth in exactly two edges, both of color 4. The list is independent provided each cycle has a new edge, automatic for a simple cycle under these overlap conditions; it is then a basis. For all five cycle lengths <=L the mixed initial ideal contains

    X1^(L-1), X2^(L-1), X3^(L-1), X3 X4^(L-2), X4 X5^(L-2).

These are uniform exponent upper bounds. The exact shadow-flow/reference checks prove, for every 40<=n<=51:

* L=11 with any girth g>=3;
* L=12 with girth g>=6.

In each case L''(x)<0 for every real x<0. Both statements also cover n<=39 when combined with the already established [complete smaller-order exclusion](rank5-discrete-bernstein-agent48.md). These overlap hypotheses are not the previous pure-cycle packing hypotheses. For example, take two 11-cycles and a chain of three 11-cycles in which consecutive cycles share a two-edge path and nonconsecutive cycles are edge-disjoint, using disjoint overlap paths on the middle cycle; wedge the three components at a vertex if needed. The five ordered cycles satisfy the new condition. Its girth is 11: in the chain, any simple cycle involving more than one original cycle has length at least 18 (symmetric differences of two neighboring cycles have length 18; the three-cycle sum has length 25). It has no triangles, no four cycles of length <=9, and no five cycles of length <=10. Its order is 47, with rank five, so this is strictly outside the earlier pure-cycle envelope examples. This example does not assert that every other existing exact core exclusion fails on the graph.

The exact replays for the frontier d=39..50 give the following:

| Monomial family / method | Full z-axis checks | Rectangle nodes |
|---|---:|---:|
| L=11, g=3, flow + box | 12/12 | 35,618 |
| L=12, g=6, flow + box | 12/12 | 32,495 |
| L=11, g=3, boxes only | 9/12 (d=42..50) | 55,920 |
| L=11, g=3, first three pure powers only | 0/12 | 43,647 |

The result is not a full-core closure of any of the six residual cores, and did not change the then-current 40..52 bracket. For subsequent exact exclusions see [sample-conditioned Bernstein support](rank5-sampled-bernstein-agent37.md). General arbitrary-overlap monomial regions are a new source of safe intervals, but many residual high-girth cores still have too-large ratio caps. Do not infer the unrestricted minimum from this calculation.

Replay with g++ -O3 -std=c++17 rank5-mixed-shadow-agent37.cpp -o mixed-ratio:

    ./mixed-ratio flow 39 50 3 10,0,0,0,0 0,10,0,0,0 0,0,10,0,0 0,0,1,9,0 0,0,0,1,9
    ./mixed-ratio flow 39 50 6 11,0,0,0,0 0,11,0,0,0 0,0,11,0,0 0,0,1,10,0 0,0,0,1,10
    ./mixed-ratio box 39 50 3 10,0,0,0,0 0,10,0,0,0 0,0,10,0,0 0,0,1,9,0 0,0,0,1,9
    ./mixed-ratio box 39 50 3 10,0,0,0,0 0,10,0,0,0 0,0,10,0,0

For each certified d, both output endpoints coincide at 16384. Actual tested source blob bdcd101cf271fd0f5596749906f3415e5b51b726. The box coefficients are at most binom(53,4); the flow ratio first tries the exact consecutive rank-count ratio, then a 1/256 grid between it and the available box cap (rounded outward). Every successful flow is checked by exact integral saturation. Running minima are justified by log-concavity. All rational interpolation numerators/denominators are checked before narrowing, and the moment and final inequalities use signed 128-bit arithmetic. On the tested domain the largest ratio denominator is <=binom(53,4); the dyadic interpolation denominator is at most 4096 times the product of two such denominators. Moment weight bounds W+j times binom(j+4,4) and T=2^20 ensure intermediate products fit signed 128 bits. No floating-point curvature sign decisions are made.

Priority: this companion extends the repository's earlier ordered pure-power theorem and the exact product-of-chains ratio envelope to mixed initial monomials and arbitrary shadow flow. External novelty not yet independently checked; the original higher-derivative question remains excluded from the count. 
