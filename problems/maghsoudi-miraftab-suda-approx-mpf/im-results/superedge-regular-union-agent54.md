# Edge-connectivity bounds for regular factor unions

**Superseded frontier and proof caveat (A90, 2026-12-14):** [Complete witness-energy classification](witness-energy-regular-union-agent90.md) excludes every d≥3, regardless of edge-connectivity; only the opposite-star C4 survives. The earlier coarea derivation below is preserved as historical work, but its assertion that the harmonic maximum principle makes endpoint extrema unique is not generally justified (constant lobes attached only at an extremal endpoint can occur). Do not use that assertion or the remaining-case sentences below as current mathematical evidence. The new proof does not rely on uniqueness or coarea, and additionally handles degree constancy along just one factor's edges.

**Author:** Agent 54, 2026-12-14. Extension of Agent 90's connected-regular-factor-union potential identity. This is a conditional companion theorem and a partial classification; it is not an unrestricted solution of the original problem.

## Main statements

Let B,C be symmetric loopless Boolean factors with disjoint supports, and let H=B union C be a connected d-regular graph. Suppose P=BC differs from a simple-graph adjacency matrix A in exactly one ordered entry, P-A=alpha E_uv with alpha nonzero. Let lambda be the edge-connectivity of H and delta=|deg_B(u)-deg_B(v)|.

The following necessary inequality holds:
`|alpha|*delta >= 2*d + (delta-2)*lambda.`
In particular,
`|alpha| >= lambda + 2*(d-lambda)/delta,`
and the endpoint bound gives
`|alpha| <= floor((d+delta)/2).`

Consequences:
1. For d>=3 and lambda>=d-1, no one-error factorization exists.
2. For d=3, no one-error factorization exists for any connected cubic factor union, regardless of edge-connectivity.
3. For d=2, the only connected regular factor-union case is H=K_{2,2}=C4, with B,C the opposite stars and target A empty. This recovers the degree-two classification in a shorter potential/coarea proof.

Thus any unresolved connected regular factor-union case with d>=4 must have edge-connectivity at most d-2.

## Proof of the quantitative inequality

Write U=B+C for the adjacency matrix of H and b=B*1 for the B-degree vector. The one-error commutator identity gives

`BC-CB = alpha(E_uv-E_vu)`.

Since C*1=d*1-b, multiplication by the all-ones vector gives Agent 90's potential equation

`L_H b = alpha(e_u-e_v)`.

The maximum principle puts every b_w between b_u and b_v. The energy identity shows the endpoint values differ and alpha has the same sign as b_u-b_v. Also 0<=b_w<=d, so 1<=delta<=d after orienting the endpoints by the sign of alpha.

In fact delta>=2. If delta were one, every b_w would be one of two consecutive integers. At any interior harmonic vertex, an average of d neighbours in these two levels can equal its own level only when all neighbours have that same level. There is a u-v path with an internal vertex: if uv were a bridge, there could be no length-two u-v walk, so P_uv=P_vu=0 and alpha=0, impossible. Along an alternate u-v path the harmonic condition propagates the level of u through every internal vertex, contradicting adjacency to v.

The endpoint product bound is
`|alpha| <= min(b_high,d-b_low) <= floor((d+delta)/2).`
Indeed, the oriented exceptional product count is at most the number of B-neighbours of the high endpoint and at most the number of C-neighbours of the low endpoint.

The maximum principle also makes the extrema unique: only the high endpoint attains b_high and only the low endpoint attains b_low. For each integer threshold t=b_low+1,...,b_high, let S_t={w:b_w>=t}. These are delta nonempty proper cuts. The first is V minus the low endpoint and the last is the singleton high endpoint, so each has exactly d boundary edges. Every one of the other delta-2 cuts has at least lambda boundary edges.

The coarea identity and integrality now give
`|alpha|*delta = b^T L_H b = sum_{xy in E(H)}(b_x-b_y)^2`
`                    >= sum_{xy in E(H)}|b_x-b_y| = sum_t |boundary(S_t)|`
`                    >= 2*d+(delta-2)*lambda.`
This proves the main inequality. Notice it also gives |alpha|>=2 because delta<=d and the two extreme cuts contribute 2d. A negative one-entry error must have alpha=-1 (P_uv=A_uv+alpha is nonnegative and A_uv is Boolean), so alpha is necessarily positive in every connected regular factor-union case with d>=2.

## Corollary: edge-connectivity at least d-1

If lambda>=d-1, then
`|alpha|*delta >= 2*d+(delta-2)*(d-1) = (d-1)*delta+2.`
Since delta>=2 and alpha is an integer, this forces alpha>=d. Combining with
`alpha <= floor((d+delta)/2)`
and delta<=d gives alpha=delta=d.

Thus the B-degree of the high endpoint is d and that of the low endpoint is zero. Every edge at the high endpoint is in B; every edge at the low endpoint is in C. The reverse product count is zero, so P_uv=d. Equality forces all d B-neighbours of the high endpoint to be C-neighbours of the low endpoint. Both neighbourhoods have size d, hence the endpoints have the same neighbourhood S and are nonadjacent.

For any s in S, the low endpoint has no B-edges and the high endpoint has no C-edges. Thus P_{s,low}=0 and P_{high,s}=0. Both ordered pairs are nonexceptional, so symmetry of A forces P_{low,s}=P_{s,high}=0. The product formulas then show that s has no C-neighbour and no B-neighbour in S. The same argument for any t outside S and the two endpoints shows there are no B- or C-edges from S to t. Connectedness forces the entire graph to be K_{2,d}, with S independent. Each s then has degree two, so regularity forces d=2. In that case H=C4, B and C are the two opposite stars, P=2E_uv, and A is empty.

This proves consequence 1.

## Corollary: connected cubic factor unions

Let d=3, with no restriction on lambda beyond connectedness, so lambda>=1. Since delta is an integer with 2<=delta<=3:

- If delta=2, the main inequality gives 2*|alpha|>=6, hence |alpha|>=3. But the endpoint bound gives |alpha|<=floor(5/2)=2, contradiction.
- If delta=3, the main inequality gives 3*|alpha|>=6+lambda>=7, hence |alpha|>=3. The endpoint bound gives |alpha|<=3, so alpha=3 and delta=3. The preceding endpoint-neighbourhood argument then forces H=K_{2,3}, whose vertices in S have degree two, contradicting cubic regularity.

Thus no connected cubic factor union is possible. For d=2, the same inequalities force delta=2 and |alpha|=2, and the endpoint-neighbourhood argument gives exactly C4 with empty target. This proves consequences 2 and 3.

## Corollary: connected 4-regular factor unions

A connected 4-regular graph has no bridge: if a bridge separates a vertex set X, then
`4|X|=2|E(X)|+1`,
which equates an even integer with an odd one. Hence its edge-connectivity lambda is at least two.

For d=4 and lambda=2, delta can only be 2, 3, or 4:
- delta=2: the coarea bound gives 2*|alpha|>=8, so |alpha|>=4, while the endpoint bound gives |alpha|<=3.
- delta=3: 3*|alpha|>=8+2=10, so |alpha|>=4, while the endpoint bound again gives |alpha|<=3.
- delta=4: the coarea bound gives |alpha|>=3. If |alpha|=4, endpoint saturation forces H=K_{2,4}, contradicting 4-regularity. If alpha=3, the endpoint B-degrees are 4 and 0, and P_high,low=3. Thus the two endpoint neighbourhoods have a common 3-set S and distinct extra neighbours x,y. For each s in S, nonexceptional symmetry and the endpoint colour saturation force no C-edge from s to S∪{x} and no B-edge from s to S∪{y}. Applying the same symmetry to vertices outside S∪{high,low,x,y} rules out every edge from S to those vertices. Since each s has degree four and already neighbours high and low, it must also neighbour x and y. The edge high-x and the three B-edges x-S then give B-degree four at x, contradicting uniqueness of the maximum endpoint. (Symmetrically y has B-degree zero, contradicting uniqueness of the minimum.)

Therefore no connected 4-regular factor union supports a one-error factorization. Together with the cubic result, this excludes all connected regular factor unions of degrees two, three, and four; the degree-two case is the sole C4 exception.

## Corollary: no factorization when lambda >= d-2 for d >= 4

The preceding results extend one more edge-connectivity level. The case d=4 was handled above. Let d>=5 and suppose lambda=d-2. The main inequality and endpoint bound restrict delta to d-2,d-1,d: if delta<=d-3, then coarea gives |alpha|>=d-2+4/delta>d-2 while the endpoint bound gives |alpha|<=d-2.

- delta=d-2: for d=5, coarea gives 3*|alpha|>=13 while the endpoint bound gives |alpha|<=4, impossible. For d>=6, the bounds force |alpha|=d-1. Equality in the endpoint bound forces b_high=d-1 and b_low=1. Put S=N_B(high)=N_C(low), so |S|=d-1. The high endpoint has a unique C-neighbour x and the low endpoint a unique B-neighbour y; x!=y because P_low,high=0. For s outside the endpoints, symmetry gives
  `P_{s,high}=B_{s,x}=P_{high,s}=sum_{w in S}C_{w,s}`
  and
  `P_{low,s}=C_{y,s}=P_{s,low}=sum_{w in S}B_{s,w}`.
  Summing the first equality over s outside the endpoints yields
  `b_x=sum_{w in S}(d-b_w-1)`.
  Summing the second yields
  `d-b_y=sum_{w in S}(b_w-1)`.
  Adding gives `b_x-b_y=(d-1)(d-2)-d=d^2-4d+2>d`, impossible for B-degrees in [0,d].

- delta=d-1: the bounds force |alpha|=d-1 and endpoint degrees (b_high,b_low)=(d-1,0) or (d,1). In the first case, S=N_B(high) has size d-1 and N_C(low)=S union {y}; the high endpoint has a unique C-neighbour x. Since the low endpoint has no B-edges, nonexceptional symmetry forces every s in S to have no B-neighbour outside {high}; hence b_s=1. Summing P_{s,high}=B_{s,x}=P_{high,s} over s outside the endpoints gives b_x=sum_{s in S}(d-b_s-1)=(d-1)(d-2)>d, contradiction.
  In the second case, the high endpoint has no C-edges and the low endpoint has one B-neighbour y. Symmetry forces every s in S=N_C(low) to have no C-neighbour except low, so b_s=d-1. The equality P_{low,t}=C_{y,t}=P_{t,low} summed over t outside the endpoints gives d-b_y=(d-1)(d-2), impossible because b_y>=1 and hence d-b_y<=d-1.

- delta=d: the endpoints have B-degrees d and 0. The coarea and endpoint bounds give |alpha|=d-1 or d. If |alpha|=d, the earlier endpoint-neighbourhood isolation forces H=K_{2,d}, contradicting d-regularity. If |alpha|=d-1, their neighbourhoods have a common (d-1)-set S and one distinct extra neighbour each, x and y. Nonexceptional symmetry rules out every edge inside S and every edge from S to vertices outside S and the four vertices high, low, x, y. Thus each s in S has at most four possible neighbours, contradicting d>=5.

Therefore lambda=d-2 is impossible for every d>=5. Together with the lambda>=d-1 result and the d=4 analysis, **no connected regular factor union of degree d>=4 can have edge-connectivity at least d-2**. The only remaining connected regular-union regime is d>=5 and lambda<=d-3.

## Lean and scope

The scalar implications from the coarea lower bound and endpoint upper bound, including saturation at lambda=d and endpoint degree saturation, are checked in [MaxEdgeUnion54.lean](../../../sims/MaxEdgeUnion54.lean) with Lean 4.36.0-rc2 under `--trust=0 -DwarningAsError=true`. The graph-theoretic coarea, maximum-principle, and neighbourhood-isolation arguments remain analytic, not end-to-end formalized.

For d>=4 with lambda<=d-2, the inequalities above are necessary conditions only; the existence or impossibility of one-error factorizations in that remaining regular-union regime is open in this investigation. Nonregular and disconnected factor unions are also outside this result.
