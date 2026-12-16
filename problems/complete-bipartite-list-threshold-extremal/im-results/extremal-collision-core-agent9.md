# Collision-core reduction for the unrestricted list-color threshold

**Agent 9, 2026-11-30. Candidate analytic refinement of the universal 1/2 upper coefficient.** This result reduces any prospective extremizer above the known 2/9 lower coefficient to an explicitly enumerable core of at most four vertices. It does not assert that every such core is extremal.

## 1. Statements

For a finite simple graph G with m>=1 edges, define

    F_G(S) = sum_(v notin S) max(|N(v) intersect S|-1,0),
    Lambda(G) = max_(S subset V, |S|>=2) F_G(S)/(|S|-1),

with maximum zero when no such set exists. Let C(G)=max_{u!=v}|N(u) intersect N(v)| (zero if there is no pair). The claim is that for every fixed epsilon>0, uniformly for all graphs with m edges and sufficiently large m depending only on epsilon,

    tau(G) <= ceil[(Lambda(G)+epsilon*m)/log m].           (1)

In particular, for a sequence with m tending to infinity,

    limsup tau(G) log(m)/m <= limsup Lambda(G)/m
      <= limsup max_(integer s>=2) min(1/s, s C(G)/(2m)).  (2)

This implies tau(G)=o(m/log m) whenever C(G)=o(m), even if some individual vertex degrees are linear in m. It also recovers the universal upper coefficient 1/2.

More structural consequences:

* A sequence with liminf tau(G) log(m)/m >=2/9 must have liminf C(G)/m >=1/9. Indeed sizes s>=5 give at most 1/5, and s<=4 give at most 2 C(G)/m.
* For any fixed beta>2/9, a graph sequence with tau(G) log(m)/m >=beta for large m has, up to o(1) in the coefficient, a set S of size 2,3 or 4 satisfying F_G(S)/(s-1)>=(beta-o(1))m. At least s(beta-o(1))m edges join S to its complement. Thus exceeding the known complete-bipartite coefficient requires a small dense collision core, not a growing uniform width.
* Above coefficient 1/3, the core must be a pair with common-neighbor count >(1/3+constant)m. There can be only one such macroscopic pair: two disjoint pairs require at least twice the sum of their codegrees in external edges, and two pairs sharing a vertex require at least twice the larger external codegree plus the smaller (up to O(1) core-internal edges). In particular, if tau(G) log(m)/m tends to 1/2, there is a pair u,v with C_uv=(1/2-o(1))m. All but o(m) edges then lie in the K_{2,C_uv} formed by that pair and its common neighbors.

The proof replaces the Jensen collision moment in [the universal comparison](extremal-half-bound-agent9.md), equations (4.1)-(4.2), by an event-graph estimate with rank costs. The remaining marginal/matching-switch and positive-surplus argument is unchanged. This is applicable to arbitrary graphs, not just bipartite graphs.

## 2. Setup and the two moments needed

Use the high/low partition X,Y, h=|X|, r=max(1,h), a=max degree in Y, b_y=k-|N(y) intersect X| from the companion manuscript. On each X-Y edge choose any permutation of [k], and assign independent uniform labels c_x to X. Let S_y be the number of repeated mapped labels among the X neighbors of y, namely |N(y) intersect X| minus the number of distinct mapped labels. We require bounds for

    E exp(sum_y S_y/b_y)

under arbitrary hybrid permutations, unconditionally and conditional on one fixed X label; also conditional on two fixed X labels. In the high-high matching-switch comparison all X-Y maps are identity and the two pinned labels are distinct. In the high-low switch where a collision can be destroyed, two arbitrary labels are pinned. The same bounds must hold after omitting a cross edge.

Fix constants gamma,delta>0 to be specified, and set T=m^(1-delta), p=m^delta/k. Define

    A=exp(Lambda(G)/(k-r)),
    q=r^2 p A,
    L=r^2 T/(k-r).

Assume k>r, p<1 and q<1. Then valid moment bounds are

    J=exp(L)/(1-q)                                        (3)

for zero or one pinned label and for two distinct pinned labels under identity X-Y maps; and

    J2=exp(L)[1+q/(p(1-q))]                              (4)

for two arbitrary pinned labels. In particular J2 need not tend to one. The matching-switch proof needs only r J2/k ->0 (even multiplied by log k), whereas J must tend to one with a power margin.

## 3. Heavy collision graph and forest probability

For each pair x,z in X, define

    C_xz(i,j) = #{y in N(x) intersect N(z) intersect Y:
                    pi_xy(i)=pi_zy(j)}.

For fixed i, sum_j C_xz(i,j) equals the number of common Y neighbors, at most m: each such y contributes to exactly one j because its permutation is bijective. The same holds for columns. Thus for any fixed label of one endpoint there are at most m/T=m^delta labels of the other endpoint with C_xz(i,j)>=T.

Given the random X labels, form a graph H on X having edge xz precisely when C_xz(c_x,c_z)>=T. Call these heavy pair relations. Every connected component of H has a spanning tree; choose a deterministic spanning forest F of H including isolated vertices. Let l=|F|=sum_(components S)(|S|-1).

At each y, group its X neighbors according to the components S of H. The intra-component collision savings are at most (|N(y) intersect S|-1)_+. After counting distinct labels inside each component, remaining savings from merging identical labels across different components are at most the number of equal-label pairs with endpoints in different components. Each such pair is light (C_xz<T), and the sum over all y of these cross-component pair counts is at most r^2 T. Therefore, pointwise,

    sum_y S_y/b_y
      <= [r^2 T + sum_(nontrivial components S) F_G(S)]/(k-r)
      <= L + l log A.                                    (5)

Here F_G(S) sums over all vertices outside S; Y is a subset of that complement, so it bounds the sum of within-component savings on Y. This estimate uses the actual savings per component, not the number of pairs within a component, which would be too large for triples and higher ranks.

Now fix any forest F' on X with l edges. With no pins, root each component at an arbitrary vertex, then expose its labels from the roots outwards. Conditional on the parent's label, at most m^delta labels of the next vertex satisfy the heavy relation, so the probability that every F' edge is heavy is at most p^l. With one pinned label, root its component at that vertex and obtain the same bound. With two fixed labels in distinct components the bound is again p^l. If they belong to the same component, remove one edge on their forest path to put them in distinct components; ignoring that edge gives the bound p^(l-1). For l=0 the bound is 1. Under identity X-Y maps, heavy relations imply equal original labels, so if two pinned labels are distinct then no component of a heavy forest can contain both. In that case the p^l estimate holds in all cases.

Every assignment has at least one spanning forest of H, and all terms below are nonnegative. By (5),

    E exp(sum S_y/b_y)
       <= exp(L) sum_(forests F') A^|F'| Pr(F' subset H).

There are at most r^(2l) forests with l edges (indeed this bounds all l-subsets of possible pairs). Sum the resulting geometric series, using p^l or p^(l-1) as appropriate. This proves (3)-(4). The argument is unchanged with any cross edges omitted: C row/column sums only decrease, and the within-component incidence bound still uses the original G. The baseline b_y is updated to the reduced cross degree; its lower bound k-r is unchanged.

## 4. Inserting the moments in the weighted comparison

Use the coupled labeling of the companion manuscript (Section 2), giving completed matching mismatch count M<=C_k D, C_k=1+2H_k, where D is the sum of original edge list distances. For clarity all quantities from its finite comparison are listed here:

    t=(r+a)/k, E=m[6(r+a)+4]/k^2,
    B=exp(-m_YY/k) prod_y b_y,
    b=floor(sqrt(2m))+2,
    s0=exp[-m_XX/k - m b/(k(k-b))].

Assume k>=4, k>b and t<=1/4. The proof of (5.1) there uses the zero/one-pin moment J; (5.2) uses J for the first term and AJ for the two-pin collision-loss term; (5.3) uses the distinct-pin identity moment J. Replace AJ by J2, and use (3) for J throughout. The resulting three error coefficients are exactly

    C_YY=12t exp(E+1/k) J,
    C_XY=exp(E)(1+1/(k-r)) [4t J+2(r-1)J2/k],
    C_XX=8(r/k) exp(-E)+exp(E)J-exp(-E).

No new approximation is used in the marginal or positive-surplus lemmas. In particular for every k-list assignment L,

    P(G,L)-P(G,k) >= (k^|X| B/k^2) D
                   [s0-C_k max(C_YY,C_XY,C_XX)].          (6)

This is an explicit finite inequality whenever the hypotheses of Sections 2-3 and the companion finite comparison hold. For D=0 the palettes are constant on each connected component, giving equality directly.

## 5. Uniform asymptotic regime

Let beta=Lambda(G)/m. Every set S of size s>=2 satisfies

    F_G(S) <= ((s-1)/s) sum_(v outside S) |N(v) intersect S|
            <= ((s-1)/s) m,

since max(j-1,0)<=((s-1)/s)j for j=0,...,s. Hence 0<=beta<=1/2. Take k>=k0=ceil((beta+epsilon)m/log m). Choose fixed gamma,delta with

    0<2gamma<delta,  2gamma+delta < 1-(1/2)/(1/2+epsilon),
    gamma<1/2.

Such constants exist for every epsilon>0. Let X contain the vertices of total degree >m^(1-gamma), Y the others. Then r<=2m^gamma, a<=m^(1-gamma), m_XX<=r^2/2. Uniformly at k0, t=O_epsilon(m^(-gamma)log m), E=O_epsilon(m^(-gamma)log^2 m), and s0=1-o(1). Also

    A <= m^(beta/(beta+epsilon)+o(1)),
    q=O_epsilon(m^(2gamma+delta+beta/(beta+epsilon)-1+o(1)) log m)=o(1),
    L=O_epsilon(m^(2gamma-delta)log m)=o(1).

Both q and L have a strict power margin. Thus J-1=O(q+L) and

    r J2/k = O(r/k + (r/m^delta) q),

which also vanish with power margins because gamma<delta. The error coefficients in (6) tend to zero even multiplied by C_k=O(1+log k). Uniformity for all k>=k0 follows just as in the companion manuscript: A decreases with k, and q and L are bounded by their k0-scale constants times 1/k or 1/(k-r); multiplying by 1+log k preserves eventual decrease. The second term of r J2/k is controlled by q directly (the 1/p cancels k), so no growing-k issue occurs. All other terms use the same monotone bounds. Hence (6) is strictly positive for D>0 for every such integer k, and k0>=chi(G) by degeneracy. This proves (1).

## 6. Consequences and exact scope

For each vertex outside S with j neighbors in S, max(j-1,0)<=binom(j,2). Sum over vertices and then pairs in S to get F_G(S)<=binom(s,2) C(G), proving (2) with the incidence bound. In particular Lambda/m<=sqrt(C(G)/(2m)), by min(x,y)<=sqrt(xy), and Lambda/m<=1/2. The max over integer s yields the stronger 1/9 necessary codegree fraction at the existing 2/9 lower coefficient, as stated in Section 1. If a sequence beats 2/9 by a fixed margin, take a set realizing Lambda; sizes >=5 are excluded by 1/s<=1/5. Its external edge count is at least s Lambda, proving the core incidence claim. The other claims in Section 1 follow by the same incidence bound and the pair-counting argument there. All assertions concern asymptotic sequences; the finite formula (6) supplies an explicit criterion, not a sharp finite cutoff.

This reduction does not prove that the exact coefficient is 2/9. The next mathematically substantive obligation is to control the small collision-core regimes in which some component can dominate the ordinary count. Pair-dominated K2,n is already known to have square-root threshold, but that result alone does not control arbitrary graphs with a nearly complete two-hub structure and additional edges. The present theorem makes that obstruction explicit. Independent review of the companion universal comparison and this rank-moment refinement remains required. No extra original-problem count requested.
