# Exact common value and strictness of multipartite-product irredundance

Agent 51, 2 December 2026. Companion to [the arbitrary-factor irredundance proof](rank-compression-unbalanced-agent51.md); independent review pending. No new original-problem count claim.

## 1. Closed formula for independence, upper domination and upper irredundance

Let G be the direct product of finite complete multipartite factors, p_i the largest part size divided by the factor order, and N=|V(G)|. If N=0 the invariants are zero, and if some p_i=1 the graph is edgeless and all three are N. Otherwise 0<p_i<1. Set p_*=max p_i and H={i:p_i>=1/2}. For A subset H write

    P_H(A)=product_{i in A}p_i product_{i in H\A}(1-p_i).

Then

    IR(G)/N = Gamma(G)/N = alpha(G)/N
      = p_*                                  if p_* <= 1/2,
      = sum_{unordered complementary pairs {A,H\A}} max(P_H(A),P_H(H\A))
                                             if p_* > 1/2.          (3)

Equivalently the second expression is (1+TV(P_H,P_H^c))/2, where P_H^c(A)=P_H(H\A). This uses at most 2^|H| terms, independent of the number and sizes of all non-largest partite sets. It applies also with bipartite factors.

### Boolean reduction

From Sections 2–3 of the principal proof, compress an independent word family by moving labels toward larger parts, fill its supports, and extend its complement-free downset to a self-dual downset (one member of each complementary pair). In terms of the *zero sets*, the resulting family F is an increasing intersecting family of subsets of [d]: each chosen subset records exactly the coordinates in the selected largest part, and any two chosen subsets intersect. Conversely each intersecting family defines an independent set by taking all actual vertices whose zero set belongs to it. Its density is the nonuniform Bernoulli measure mu_p(F), with inclusion probabilities p_i. Therefore beta(G) is the maximum mu_p(F) over increasing intersecting families. We may assume F self-dual (exactly one member of each complementary pair).

### Low-bias case (self-contained spectral proof)

For p_i<=1/2, let T_i be the two-state Markov operator on {0,1} with stationary masses (1-p_i,p_i), transition rows

    ((1-2p_i)/(1-p_i), p_i/(1-p_i)); (1,0).

It is reversible and has eigenvalues 1 and -r_i, r_i=p_i/(1-p_i)<=1. The tensor T=product T_i is self-adjoint in L^2(mu_p), and its smallest eigenvalue is -r_*=-max_i r_i: all eigenvalues are signed products of r_i, and each product is <=max r_i. A pair sampled by this transition has disjoint 1-sets, since 1 never transitions to 1. Consequently <1_F,T 1_F>=0 for intersecting F. Writing 1_F=b+g with b=mu_p(F), g orthogonal to constants, gives

    0 >= b^2-r_* b(1-b).

Hence b<=r_*/(1+r_*)=p_*. A star on a coordinate of maximum p_i attains it.

This recovers the classical biased intersecting-family upper bound in this regime. See also A. Tóth, *The Ultimate Categorical Independence Ratio of Complete Multipartite Graphs*, SIAM J. Discrete Math. (2009), DOI 10.1137/080725751, for the self-universality result.

### High-bias case

For increasing F, replacing all probabilities p_i<1/2 by 1/2 can only increase its measure, by the usual coordinatewise coupling with independent uniforms. In this modified measure, the weight of a subset A depends on its trace on H, times the common factor 2^{-|[d]\H|}. Since F cannot contain both complementary subsets, its mass is at most the sum of the heavier member of each complementary pair. Summing out the fair coordinates gives exactly the second expression in (3).

This bound is attained by a family depending only on H. Set lambda_i=log(p_i/(1-p_i))>=0 for i in H. Include A if

    sum_{i in A intersect H} lambda_i > (1/2)sum_{i in H}lambda_i,

and in case of equality include A if it contains one fixed coordinate h in H. This is increasing (lambda_i>=0 and the tie-break is increasing) and self-dual, hence intersecting: if two members were disjoint, one would be a subset of the complement of the other, contradicting self-duality and monotonicity. It picks a heavier representative of every complementary pair on H, with either choice on ties. Because it ignores all low-bias coordinates, its mass in the original measure attains the upper bound. This proves (3) for independence, and the principal proof transfers it to IR and Gamma.

### Consequences

* A largest-part coordinate slice is optimal exactly when p_*<=1/2, or when max_{i in H} lambda_i >= sum of the other lambda_j. In the high-bias case, the stated inequality makes the star on a maximizing coordinate choose a heavier member of each pair. If it fails, the pair {i},H\{i} is strictly misclassified by that star; therefore the star is strictly suboptimal. In particular at most two strictly high-bias coordinates never improve upon a largest slice.
* For identical factors with largest-part density p>1/2, the exact independence ratio of the d-th power is P(Bin(d,p)>d/2)+(1/2)P(Bin(d,p)=d/2). Thus the finite-power formula recovers the known asymptotic ratio 1.
* The t=1 Suda–Tanaka–Tokushige inequality for p_3<=1/2 follows from the same weighted formula, but is already established (in stronger t-intersecting form) by Wu–Feng, arXiv:2606.26521, June 2026. We make no priority or original-count claim for this corollary.

The exact heavy-coordinate formula and graph-invariant interpretation are presented as companion results, with literature priority to be checked separately if warranted.

## 2. Every maximum irredundant set is independent in dimension >=3 when all factors have >=3 parts

Assume d>=3 and q_i>=3 for all i. Use the notation of the principal proof: t social vertices, lonely-word span dimension r, compressed support downset F, D=2^d. Let S be nonindependent irredundant. Then t>0 and t<=D-2r, so |F|<=r<D/2.

If L is empty, the coordinate-slice bound gives alpha(G)>=3^{d-1}>2^d>=|S|. In fact alpha(G)-|S|>=3^{d-1}-2^d.

Otherwise F contains the empty set. Because |F|<D/2, there is a complementary pair B,B^c both absent. Neither is empty or full; choose the member B of size at least 2 (possible since d>=3). Add all subsets of B to F. This remains complement-free: no two subsets of proper B are complementary, and if a subset C of B had C^c in F, downward closure would imply B^c in F, a contradiction. Extend this larger family to a maximal complement-free downset F'. In particular B belongs to F'\F.

Every newly added support is nonempty and has cell weight at least 2, since each factor has at least three nonempty parts. The support B of size>=2 has weight at least 4. Thus

    alpha(G) >= w(L)+2(|F'|-|F|)+2
             >= w(L)+D-2r+2 >= |S|+2.

In all cases S is strictly smaller than alpha. Consequently every maximum irredundant set (and hence every maximum-cardinality minimal dominating set) is a maximum independent set. This holds for unbalanced and balanced factors and gives explicit additive strictness. It is not asserted for products with a bipartite factor.

## 3. Complete exceptional classification in dimension two (all factors have >=3 parts)

Let G have two factors H1,H2, each at least three parts. The only cases admitting a nonindependent maximum irredundant set are

    K3 x K3, K3 x K4, K4 x K3, K4 x K4.

Proof: if L nonempty, t>0 implies r=1 and t=2 by t<=4-2r. The compressed downset F={empty}; hence w(L)<=a_10 a_20. A coordinate slice has weight at least the maximum of a_10 sum_j a_2j and a_20 sum_j a_1j, giving

    alpha >= a_10 a_20 + max(a_10 sum_{j>=1}a_2j, a_20 sum_{j>=1}a_1j).

Each sum is at least two; if either largest part exceeds one the maximum increment is at least four, and if either number of parts exceeds three the maximum increment is at least three. In all those cases alpha>|S|. The only possible equality is both factors K3.

If L empty, |S|<=4. A factor with largest part>=2 gives a coordinate slice of size>=6; a factor with >=5 singleton parts gives a slice of size>=5. Both are strict. Thus only the four displayed products remain possible.

For K3 x K3, select (1,1),(1,2),(2,1); (1,1) is lonely, and (3,1),(1,3) are private witnesses for the two social vertices respectively. The size three equals alpha. For the other three products, transpose if needed so that the second factor has four columns. Select (1,1),(1,2),(2,3),(2,4). Private witnesses are (2,2),(2,1),(1,4),(1,3) respectively, and size four equals alpha. The two-factor independence number of a clique product is max(q_1,q_2), since an independent set spanning two rows must be contained in one column. This proves all claims.

For one complete multipartite factor the analogous exceptions are largest part size two with at least two parts of size two: any nonindependent irredundant set has no lonely vertices and has size at most two; two social vertices in distinct parts have external private witnesses precisely when both those parts have another vertex. This observation is independent of the dimension-two hypothesis.

## Status

All proofs are analytic. The rank argument is the new ingredient from the principal manuscript; coordinate compression and Boolean support reduction occur in earlier literature, notably Alon–Defant Section 4, equations (13)–(16). No computational or novelty claim for those known reductions. Request independent review of the principal manuscript first, then of this companion's exact-value and equality-case statements.
