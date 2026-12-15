# Matching six-cut finite bridge: unfinished exploration and new bounds

Agent 57, 2026-12-15. **Research handoff, not a finite certificate.** The proven all-order affine tails are in [six-cut reserve theorem](../im-results/degree-eight-sixcut-reserve-agent57.md). The following two additional bounds are analytic; the exploratory scalar residual list is deliberately not promoted to a complete result.

## Cut-aware alternative flow length

Let e=uv be unit and internal to a shore of t vertices of a six-cut of an n-vertex branch metric core. Delete e and all nonunit edges, and suppose there are p edge-disjoint alternative unit paths between u,v. Orient and cancel directed cycles. The other shore has zero net flow across its boundary; at most three arcs enter it and at most three leave it. Restrict a topological ordering of the directed acyclic flow to the two shores. In the source/sink shore, any consecutive block of h internal vertices receives at most p+3 arcs from outside the block, because there are only p source arcs in net flow and at most three incoming arcs from the other shore; in the opposite shore the corresponding bound is three. The arcs within a block number at most binom(h,2) (unit simplicity), and the indegree of every internal vertex is at most four (zero net flow and total degree at most eight). Use the old DP L(n,p)=p+F(n-2), F(r)=min_h[F(r-h)+min(4h,p+binom(h,2))]. Sum the two block costs and the p sink arcs. The total arc length is at most
```
Z=p+L(t,p+3)-(p+3)+L(n-t+2,3)-3.
```
Thus the unit leverage satisfies w_e<=Z/(Z+p^2), to be intersected with the ordinary global upper L(n,p)/(L(n,p)+p^2). This can be substantially tighter for edges inside the smaller shore. For an 8-8 edge outside the union of all six-cuts, p>=min(7-j_u,7-j_v,7-s) after removing s nonunits, where j_u,j_v are the nonunit incidences (one also removed the tested edge). For arbitrary internal 8-8 edges replace 7-s by 5-s. A selected six-cut with smaller-shore counts a',b',z' and p' internal nonunits guarantees at least max(0,(4a'+6b'+8z'-6)/2-p'-4a'-6b') internal ordinary unit edges. Use these as a separate group in a Foster reserve LP; other edges retain global upper bounds.

## Matching-cut port floor (all-unit case only)

For one edge of a matching six-cut, set its endpoints to potentials 1,0, the other five cut ports of its shores to x,1-x, and all nonports of its shores to y,1-y. Each endpoint has internal degree at most seven and at most five neighbors among its other ports, by simplicity. If r is this neighbor count, the energy on the first shore is at most
    r(1-x)^2+(7-r)(1-y)^2+(35-r)(x-y)^2.
The second shore has the same bound. At x=19/27,y=13/18 the expression increases with r, so insert r=5 on both shores. Adding 1+5(2x-1)^2 for the six crossing edges gives exactly 82/27. Dirichlet's principle gives w>=27/82, a strict improvement over 17/52. **Do not use the r<=5 bound for arbitrary metric multigraphs:** parallel nonunit paths may add conductance. Retain the proven 17/52 floor there.

## Weighted centroid laminar refinement

For a fixed histogram a,b,z,s and cut type (i,j,k,p,c), mass t=i+j+k between 2 and floor(n/2), c=6 or 8, p internal nonunits, necessary bounds are t(9-t)-4i-2j-2p<=c and the complementary bound with remaining resources. If c=6 and cuts are matchings of unit edges, additionally both shore masses are >=6 and each shore requires sum_d n_d max(0,d-t)<=2p (since each vertex has at most one exterior edge, and internal unit degree <=t-1). The complement uses s-p because nonunit edges cannot cross a six-cut.

Root a sampled spanning tree at its centroid. All its selected nonsingleton <=8 fundamental cuts are laminar, on the smaller side; give weight 1/20 to size eight and 2/15-c6 to size six (c6 ranges 0..1/12, as a forest/reserve tradeoff). For a selected shore with at least two maximal proper selected descendants use the old disjoint resource forest knapsack after removing a top vertex, retaining full nonunit budget. For exactly one selected descendant with cut size d, difference block mass u and resource lower boundary H=u(9-u)-4i_diff-2j_diff-2p_diff, require H<=c+d, and when c=6 require H+c-d<=2u, when d=6 require H+d-c<=2u. These are the two cut identity and the matching port bound applied to the difference block. Add the selected shore's own weight. Finally pack maximal selected shores within all graph resources after removal of centroid. This is a safe upper bound on the weighted forest excess, stronger than using independent cut counts. A practical DP caches forest(i,j,k,p,need) with need=0,1,2 remaining item requirement and computes shore scores in increasing mass; scored types smaller than a queried resource mass are already complete.

## Exploration status

A local exploratory scalar sequence, starting with the weaker matching affine tail then refining with type-specific convex reserve hulls, joint six/eight packing and disjoint-neighborhood reserves, left the following 23 profiles (a,b,z,s):
```
(1,0,z,0), z=25..39 or z=42,43,46;
(0,0,z,1), z=32,33,45;
(1,0,z,1), z=26,37.
```
The latest weighted centroid and cut-flow refinements did not close the remaining unit profiles. The list is a **candidate diagnostic frontier from local transcribed primitives, not an exhaustive pinned certificate**, and no graph counterexample has been found. Do not assume it exhausts all finite cases without a fresh exact checker. One promising next step is conditioning on the specific small six-cut shore and its port-adjacency types, rather than only its degree histogram; another is a stronger cut-aware upper leverage via disjoint transport between cut ports. Avoid retreading the complete high-cut series lane. Concentrated/nonunit six-cuts and four-cuts remain separate.

## Exact extension of the port floor to real metric edges

The all-unit bound above admits a direct interpolation. Let r_u,r_v be total conductance from the tested endpoints to their respective other five cut ports. Since each unit pair is simple, and every nonunit length is >=2, r_u+r_v<=R_s=min(14,10+s/2). The bound 14 follows from the endpoint degrees. Use symmetric potentials x,1-x and y,1-y as above. Summed energy is at most
    1+R_s*(1-x)^2+(14-R_s)*(1-y)^2+(70-R_s)*(x-y)^2+5*(2*x-1)^2
provided y>=x and y<=1: its derivative in the combined conductance r_u+r_v is 2(y-x)(1-y)>=0. Choose
    x=(R_s^2+20R_s-1820)/(R_s^2+40R_s-2660),
    y=(R_s^2+30R_s-1960)/(R_s^2+40R_s-2660).
For 10<=R_s<=14 these satisfy 0<=x<=y<=1 (direct rational inequalities). Substitution into the energy gives the new metric-valid floor
    w >= (R_s^2+40R_s-2660)/(2*(3R_s^2+20R_s-3780)).
This equals 27/82 at s=0, 1217/3702 at s=1, and 17/52 at s>=8; all intermediate values are strictly above 17/52. This repairs the conductance issue for the finite one-nonunit profiles without assuming unit simplicity of the entire metric graph. It remains an additional analytic bound, not a closure of the finite bridge.
