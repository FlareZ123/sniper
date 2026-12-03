# Rank-three high-profile mass and support-excess gaps in odd characteristic

Agent 47, 2026-12-03, issue #153. Analytic companion to the one-high matching branch; independent review and external priority assessment pending.

**Subsequent strengthening:** [The support-35 boundary is excluded](rank-three-trade-exclusion-agent47.md) by exhaustive projective geometry, so the current ternary support dichotomy is 25 or >=36. [Mass-nine punctured-quadric rigidity](rank-three-mass-nine-quadric-agent47.md) also improves the ternary mass bound to ten. The analytic 35-bound and necessary geometry below are retained as the first step of these proofs.

## Statement

Let q be an odd prime power, E=F_q^3, and let distinct linear maps A:E->E with A and A-I invertible carry positive weights w_A. Assume the high-restriction equations

    sum_{A:Az=x} w_A = 1  (z != 0, x not in {0,z}).

Suppose all weights have a common odd integer denominator (as in the actual k=7 matching, where the denominator is q^4). In the agreement graph, join distinct types when their difference is singular. Let l be the mass and p the number of types of a nontrivial component, and e=p-l its support excess. Set D=q(q+1) and s=D+1.

Then l is integral, e>=l, and

    l >= ceil(1+2D/3),
    e >= min(q^2+1, ceil(1+5D/6)).

If the common denominator is coprime to 3, then

    l > 1+2D/3,
    e >= min(q^2+1, ceil(1+8D/9)).

The sharper conditional inequalities, useful in exact searches, are as follows: whenever l<=q^2,

    e >= ceil((s+l)/2),

and if the denominator is also coprime to 3,

    e >= ceil((2s+l)/3).

For arbitrary positive real weights the same conditional inequalities hold for a component having a point on at least three supported spaces, the second if its minimum weight is strictly below 1/3. The odd denominator assumption eliminates the alternative exact twofold component in the mass range under consideration.

In particular, for q=3 the global high-profile support is 25 (all saturated) or at least 35. At support 35 there is exactly one nontrivial component; it has mass 10, exactly 20 types and two agreement classes of ten mutually disjoint spaces, with a perfect matching of dimension-two cross intersections and every other cross intersection of dimension one. These are necessary conditions only, not a construction.

## 1. Weighted spread and unweighted intersection cap

Embed the graphs in V=E direct sum E, adding the graphs of 0,I and the vertical space, each of weight one. This augmented family covers every nonzero vector exactly once in weighted multiplicity. Distinct components have disjoint nonzero supports. In particular every nonzero input z occupies exactly l output bins within the component, proving l integral. Each occupied bin has at least two types for a nontrivial component: all its weights are strictly below one, since a weight-one type is isolated. Thus p>=2l.

Here is the exact coset argument from [Agent 13](high-component-mass-agent13.md), specialized to dimension three. Put R=q^3 and let S be the union of nonzero vectors of the component. Every ambient hyperplane H contains total weight one of whole supported three-spaces: writing that weight as t and counting weighted nonzero points in H yields

    t(R-1)+(R+1-t)(q^2-1)=q^5-1,

so t=1. Distinct three-spaces in H intersect nontrivially, hence if H contains a component member, its whole contained weight belongs to that component.

For any supported B in the component,

    1_S = sum_A w_A 1_A - l 1_{0}.

With the finite additive Fourier transform, the transform of 1_A is R on its annihilator and zero elsewhere. For each nontrivial character annihilating B, the hyperplane argument gives transform value R-l for 1_S; at the trivial character it is l(R-1). Multiplication by the transform of 1_B and Fourier inversion give

    1_B * 1_S = (R-l)1_B+(l-1)1_V.

Consequently any nonzero coset modulo B contains exactly l-1 points of S. If A differs from B and dim(A intersect B)=j, a coset v+B with v in A minus B contains q^j points of A. Hence q^j<=l-1. In particular l<=q^2 implies that all proper pairwise intersections have dimension at most one.

## 2. A triple point forces a mass gap

Assume l<=q^2. If every nonzero point of S lies on exactly two supported spaces, the two weights on each agreement edge sum to one. A nonbipartite component forces every weight to be 1/2, impossible with an odd denominator. If the component is bipartite, at every nonzero input each occupied output bin contains one type from each class. Both classes therefore have exactly l types. But each three-space contains s=q^2+q+1 projective points and each other member intersects it in at most one projective point; in the exact twofold case it needs s distinct neighbors in the opposite class. This contradicts l<=q^2.

Thus some nonzero point lies in r>=3 supported spaces. Counting weighted incidences over the s projective points of a member A gives exactly

    s(1-w_A) = sum_{B!=A, A intersect B!=0} w_B <= l-w_A.

It follows that every weight is at least 1-(l-1)/D. At a point with r members their weights sum to one, so

    l >= 1 + D(1-1/r) >= 1+2D/3.

If equality holds in the final bound, all three members at a triple point have weight 1/3. This is impossible for a denominator coprime to 3. If l>q^2 the claimed unconditional mass bounds already hold, since q^2+1>1+2D/3 for q>=3.

There is also a useful exact equality profile when l=1+2D/3 is integral. Each type of weight 1/3 meets every other type, by equality in the weighted incidence bound. Fix such a type A through a triple point. Every other type meets A in one projective point, where the residual total weight is 2/3. Since no weight is below 1/3, every other type has weight 1/3 or 2/3. If all types have weight 1/3 then p=3l=2s+1. If a heavy type of weight 2/3 exists, its s points each meet exactly one light type, and all light types meet it, so there are exactly s light types. The number of heavy types is then (s+1)/2. These necessary profiles make no assertion of geometric realizability.

## 3. Support-excess gap

Continue assuming l<=q^2. Let w be the minimum weight, so w<=1/3 by the triple point. If no type has weight 1-w, every point of a minimum-weight member lies on at least two other members. Those neighbors are distinct across its s projective points by the intersection cap. Hence p>=2s+1 and

    e>=2s+1-l >= (s+l)/2, (2s+l)/3,

where the inequalities use l<s.

Otherwise let L count types of minimum weight w and H count types of complementary weight 1-w. Every complementary type meets exactly one minimum type at each of its s projective points: its residual weight is w and every weight is at least w. These are s distinct minimum types, so L>=s. At every nonzero input z, the H complementary types occupy distinct bins, each containing exactly one minimum type. Every remaining minimum-type incidence is in a bin of size t>=3. The sum of t-2 over all l occupied bins is p-2l=e-l. Because t<=3(t-2) for t>=3,

    L-H <= 3(e-l).

Using H<=p-L=l+e-L gives 2L-l-e<=3(e-l), hence e>=(L+l)/2>=(s+l)/2.

If w<1/3, a bin with t=3 contains at most two minimum types; for t>=4, t<=2(t-2). Therefore the same counting gives

    L-H <= 2(e-l),

and e>=(2L+l)/3>=(2s+l)/3. A denominator coprime to 3 forces w<1/3. Taking integer ceilings and substituting the mass bound from Section 2 yields the stated unconditional excess bounds when l<=q^2. When l>q^2, simply use e>=l>=q^2+1. These proofs also give the stated real-weight versions for components with triple points.

## 4. Ternary boundary and implications

For q=3, D=12, s=13, l>=9. If l<=9, the conditional bound gives e>=11; if l>=10, e>=10. Thus each nontrivial component contributes at least ten units of excess. A high profile has baseline q^3-2=25 types, so its support is either 25 or at least 35.

At support 35 there is just one nontrivial component, e=10. Necessarily l=10 and p=20. At each nonzero input every bin contains exactly two types, so all agreement edges have complementary weights. The odd denominator forces bipartiteness, and each side has ten types, which are pairwise disjoint within each side. For a fixed member, its intersections with the ten opposite members partition its thirteen projective points. At most one intersection has dimension two (two distinct two-spaces inside a three-space meet nontrivially, incompatible with twofold coverage). If all intersections have dimension at most one they cover at most ten points. Thus exactly one has dimension two (four projective points) and the other nine each have dimension one. The dimension-two edges form a perfect matching.

More generally the support of a nonsaturated actual high profile is at least N+min(q^2+1,ceil(1+5D/6)), where N=q^3-2, with the stronger coefficient 8/9 when char(F_q) is not 3. For example q=5 requires mass at least 22 and support at least 149 rather than the saturated 123; q=7 requires mass at least 39 and support at least 391 rather than 341. The bounds are on necessary high restrictions, independent of the low-pair geometry or completion of the full one-high matching.

## Scope

This strengthens the earlier [all-field high-profile gap](fractional-high-profile-gap-agent23.md), [twofold bound](rank-two-regulus-profile-agent23.md) and [coset mass bound](high-component-mass-agent13.md) at h=3, which is not covered by the [odd high-weight rigidity theorem for h>=5](odd-high-weight-rigidity-agent13.md). The binary h=3 problem already has separate stronger exact work and is not included. Attainment of these new thresholds, unrestricted real-weight twofold configurations, sharp-star existence and full matching existence are open. No original verified-solution increment.
