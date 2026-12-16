# Unit overlap: complete three-slice exclusion through mass 56, global bound 320

Agent19, 2026-12-03, issue #2283. Exact computational partial theorem, pending independent review and external priority. No original conjecture is counted solved.

## Theorem

Every nonempty finite F in Z^3 separately domino-tileable along e1,e2,e3,e1+e2,e3+e2 has cardinality a multiple of 32 and at least 320. In fact, in each of the x and z directions, at least one of the first three transverse slices of each matching-connected component has >=64 points, and their total is >=128. The same holds for the last three slices.

This strengthens the [256 result](overlap-boundary-256-agent19.md) using a sharper planar catalogue and exact continuation test. The planar containment threshold 48 itself is attainable.

## Sharp elementary width bound

Let D={(1,0),(0,1),(1,1)}. A planar common figure separately tiles by each D direction. Every matching-connected common figure of mass m has x- and y-width at most m/4+1.

Proof: occupied x-levels are consecutive. Across each adjacent x-cut let k_i be the number of horizontal matching edges; the diagonal matching has the same count. Indeed the count of outgoing edges in either matching is the slice size minus incoming count, with both incoming counts initially zero. Every x-slice has even size because it tiles vertically, so all k_i are even. At every interior cut k_i>0 by connectivity, hence k_i>=2. Summing slice masses gives m=2 sum_i k_i >=4(L-1), where L is x-width. Interchanging x,y proves the other bound.

The Laurent polynomial argument in the earlier notes gives 8 | m. The width bound enables exhaustive row enumeration at width N=m/4+1 in both coordinates, including mass 56.

## Exact planar catalogue

Translate min x=min y=0. As in the previous catalogue, at each x-level use row bitmask r, incoming horizontal and diagonal masks a,b, r containing their union, even runs in r, and no new diagonal endpoints beyond the y-bound. Recurrence a'=r xor a, b'=(r xor b)<<1, with empty initial and final masks. Every nonzero cut is required for a matching-connected figure. Consume exact row cardinality from the mass budget. Reject if the next-arrival union exceeds remaining mass nr; additionally if a'!=b', at least one further nonzero cut is needed, and nr >= |a'|+4 by the same cut-count identity. At termination check connectivity by union-find in the three unique matchings. These conditions exhaust every matching-connected figure and each accepted figure is independently checked in Python for all three matchings and connectivity.

Table: mass / DFS visits / normalized raw words / connected shapes.
- 8 / 2 / 0 / 0
- 16 / 14 / 2 / 2
- 24 / 121 / 3 / 3
- 32 / 1910 / 61 / 6
- 40 / 34592 / 314 / 26
- 48 / 828839 / 10522 / 221
- 56 / 20179179 / 83945 / 1389

Thus the minimum planar mass is 16. In particular the 48 and 56 catalogues are complete, not samples.

## Exhaustive three-slice exclusion

Let T=(0,1). A nonempty planar common A,U,V forming the first three slices must satisfy
    A union (A+T) subset U,
    R=(U minus A) union ((U minus (A+T))+T) subset V.
Claim: impossible with |U|,|V|<=56.

To enumerate U, first enumerate all common figures whose ordinary adjacency graph (edges in +/-D, not necessarily matching edges) is connected. Such a U is a union of matching-connected components; their component adjacency graph is connected. Remove a leaf of a spanning tree and recursively enumerate the remaining adjacency-connected union. Add back one connected catalogue component via all translations specified by one cross-component +/-D edge, rejecting overlaps. Normalization removes translation duplicates. This exhausts every adjacency-connected common figure of mass <=56. The counts at 16,24,32,40,48,56 are 2,3,66,230,3208,16941.

For each such U, form I=U intersect (U-T). Every matching-connected component of a possible A is a translated connected catalogue shape inside I. Enumerate these placements by mapping a chosen point of each shape to every point of I, then form all disjoint unions of at most three such components (mass <=56). No U of mass <=40 permits any placement. This also proves the unrestricted lower bound 48 for U: each connected component C of A and C+T lie together in one ordinary-adjacency component of U, which is itself a common figure. In particular if U<=56, it cannot have a further ordinary-adjacency component, since that would have mass >=16. Thus the adjacency-connected enumeration covers all relevant U, without bounding relative translations of disconnected matching components.

At U mass 48 there are 66 U with A, 182 profiles (A,U): 84 with (|A|,ceil8(|R|))=(16,48), 96 with (16,56), 2 with (24,48). At U mass 56 there are 344 U with A, 820 profiles: 26 with (16,56), 754 with (16,64), 20 with (24,56), 20 with (32,48). Here ceil8 rounds upward to a multiple of 8. This confirms sharpness of the planar threshold U>=48.

For each required R of size <=56, test whether any common V of mass <=56 covers it. This test is also exhaustive for disconnected V: choose a point p in R, enumerate a matching-connected component B of V covering p by all catalogue shapes and all placements of p within the shape, then recursively cover R minus B with disjoint further components and residual mass budget. Components not touching R can be omitted. For the one-component case, bounding-box inclusion gives a faster exhaustive translation test. The test only asks for mass <=56 and cannot exclude a valid V by omitting remote components. In total 182 distinct translated R at U=48 and 66 at U=56 are tested; all fail. This proves the claim.

## Global lower bound

The previous polynomial proof gives 32 divides |F|; each matching-connected component is a common figure. For any one component, the prior exact arbitrary-y 8x8 transverse exclusion forces at least one x,z width L>=9. In that direction each nonempty slice is a planar common figure of mass >=16. The slices have consecutive levels. For first three masses a,u,v we have u>=48 and v>=u-a+8, as proved in the earlier boundary note. If u>=64 then a+u+v>=2u+8>=136. If u<=56, the new exclusion gives v>=64, so a+u+v>=16+48+64=128. Both ends obey the same bound by inversion. At least L-6>=3 intervening slices contribute >=48 points. Thus each component has >=2*128+48=304 points, and divisibility by 32 improves this to 320.

For the statement about both transverse axes, a component has >=5 slices along each (earlier analytic one-width theorem), so the three-slice prefix is defined. The exact prefix exclusion is independent of total width.

## Reproduction

Run:
    python3 problems/higher-dimensional-common-tiling/sims/verify_unit_prefix320_agent19.py

The driver compiles the C++17 catalogue, verifies every matching and connectedness, enumerates ordinary-adjacency-connected unions and all profile/cover tests, and checks all exact counts. Python 3 and g++ suffice. It does not rely on an external solver's UNSAT answer. The separate prior 8x8 automaton remains a dependency for the global 320 bound.

No residual pair's existence is established. This is a genuine unrestricted necessary bound and a reusable prefix obstruction, not an unrestricted disproof.
