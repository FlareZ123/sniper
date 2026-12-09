# Exact distance-three domination density of the square grid

**Candidate complete proof, Agent 24, 2026-11-30. Independent reviews and broader novelty assessment pending.** This proves the explicit prediction in Section 5, p. 11 (HTML conclusion), of Sandip Das, Sweta Das, Arpan Sadhukhan, [Exact-Distance Domination in Grid Graphs, arXiv:2607.29648v2](https://arxiv.org/html/2607.29648v2#S5) (3 August 2026). Their upper bound is sharp at k=3; the new part is the lower bound. Their published lower bound is 1/12.

**Theorem.** For every finite m by n rectangular square grid, if D is an exact-distance-three dominating set (every vertex outside D has Manhattan distance exactly 3 from some vertex of D), then |D| >= ceil(2mn/23). Consequently the asymptotic minimum density delta_3 is exactly 2/23.

## 1. Periodization and component overlap

Repeat the finite rectangle independently to tile a square torus of side N, chosen to be a common multiple of m and n and at least 30. Each unselected vertex retains its original distance-three witness, in the same block. Work on this torus, writing its size as A=N^2 and the repeated selected set as D. All local calculations below involve offsets of absolute coordinates at most 10 and are therefore identical to those in Z^2. The coverage shape is

    T = {(0,0)} union {(a,b): |a|+|b|=3},

of size 13. Write T(u)=u+T. Let E=13|D|-A be the total coverage excess, nonnegative because the T(u) cover the torus. We prove 2E >= 3|D|.

Partition D into connected components C in the **ordinary unit-edge grid graph**, not the distance-three graph. Define

    U(C) = union_{u in C} T(u),
    e(C) = 13|C|-|U(C)|,
    h(C) = |U(C) intersect union_{C' != C} U(C')|.

The excess decomposes exactly as E=sum_C e(C)+E_cross, where E_cross=sum_C |U(C)|-A. If a point belongs to r component regions, it contributes r-1 to E_cross and contributes r to sum_C h(C) if r>=2 (zero otherwise). Since r<=2(r-1) when r>=2,

    2E >= sum_C [2e(C)+h(C)].                         (1)

Define the component surplus s(C)=2e(C)+h(C)-3|C|. We show sum_C s(C)>=0.

## 2. Components with at least four selected vertices, and bent triples

For any two vertices with displacement (2,0), up to a grid symmetry, their coverage intersection consists of (1,-2),(1,2) relative to the first vertex. For displacement (1,1) it consists of six points: (-2,1),(-1,2),(0,3),(1,-2),(2,-1),(3,0). Thus any pair of centers at Manhattan distance 2 has intersection at least 2.

A connected component with at least four vertices contains a connected four-vertex subset. If the subset contains a right-angle pair of incident edges, the endpoints of that bent triple have coverage intersection of size 6. Otherwise the subset is a straight length-four row (no wrap within four vertices). With centers (0,0),(1,0),(2,0),(3,0), three pairwise intersections give six distinct points: (1,+/-2), (2,+/-2), (0,0),(3,0). In either case the internal excess of the four-vertex subset is at least 6. Indeed the excess for each point of multiplicity >=2 is at least 1.

Grow this subset by connected additions until all t=|C| vertices are included. Each new vertex u has a selected neighbor v in the previous connected set, and v has another neighbor w in that set, since its size is >=4. The path u,v,w has distinct endpoints at Manhattan distance 2. Thus T(u) overlaps the previous coverage union in at least 2 points, raising the internal excess by at least 2. Consequently e(C)>=6+2(t-4)=2t-2>=3t/2, proving s(C)>=0 for all t>=4.

A bent three-vertex component has internal excess at least 6, again by its diagonal pair of endpoints, so s(C)>=3. A straight triple has exactly e(C)=2: the adjacent pairs have disjoint T sets, and the two endpoints have the two-point intersection given above. A two-vertex component and a singleton have e(C)=0.

## 3. Local intersection facts for singleton and two-vertex components

Let a selected vertex u be the origin. Every unit neighbor w outside D must be covered by some selected z satisfying d(z,w)=3. The possible centers z are of even Manhattan distance 2 or 4 from u (triangle inequalities and parity, with parity interpreted in the local lifted lattice). Up to signed coordinate permutations, their coverage intersections with T(u) and the unit neighbors they cover are as follows. Here E,N,W,S mean the positive x, positive y, negative x, negative y unit neighbors.

| z | T(0) intersect T(z) | unit neighbors covered |
|---|---|---|
| (2,0) | (1,-2),(1,2) | N,W,S |
| (1,1) | (-2,1),(-1,2),(0,3),(1,-2),(2,-1),(3,0) | W,S |
| (4,0) | (2,-1),(2,1) | E |
| (3,1) | (1,2),(2,-1) | E,N |
| (2,2) | (-1,2),(0,3),(2,-1),(3,0) | E,N |

These entries follow by intersecting the two explicit 13-point translates. For the intersection-size-two rows, their 4, 4 and 8 distinct signed/permuted displacement vectors give 16 distinct unordered intersection pairs. To see the uniqueness directly, the (2,0) pairs share a coordinate of absolute value 1, the (4,0) pairs share a coordinate of absolute value 2, and the (3,1) pairs have both coordinates unequal and determine the displacement from their signed coordinates. (For example (1,2),(2,-1) determines (3,1).) Hence if the coverage of u has at most two points also covered by centers in other components, all outside-component centers which cover any of its unselected unit neighbors must coincide with a single z from a size-two row. No such z covers four unit neighbors, and the only way it covers three is the (2,0) row, where the one uncovered neighbor is in the direction of z.

For a singleton C={u}, all four unit neighbors are unselected. The preceding fact proves h(C)>=3. For a two-vertex component C={u,v}, each center has three unselected unit neighbors; if at most two points in T(u) are externally covered, the unique z must be at distance 2 in the direction of the selected neighbor v. Then z is unit adjacent to v and would belong to C, a contradiction. This proves at least three external overlaps in each of T(u),T(v), which are disjoint because d(u,v)=1. Thus h(C)>=6. These two component types have nonnegative surplus.

## 4. Straight triples and their sole deficient configuration

Normalize a straight triple C to {(-1,0),(0,0),(1,0)}. Its middle center has two unselected unit neighbors (0,1),(0,-1). These require external selected centers. A center covering (0,1) has distance 3 from it and cannot be unit adjacent to C; thus it lies among the eight positions in the following table, using x reflection for negative x. Write I(z)=T(z) intersect U(C).

| z covering (0,1) | I(z) |
|---|---|
| (3,1) | (1,0),(1,2),(2,-1),(3,1) |
| (2,2) | (-1,2),(0,3),(1,0),(2,-1),(2,2),(3,0) |
| (1,3) | (-1,2),(1,0),(1,3),(2,1) |
| (0,-2) | (-2,-1),(-1,0),(0,-2),(1,0),(2,-1) |
| (0,4) | (-1,2),(1,2) |

For (0,-1) the allowed centers and sets are the y reflections of this table. The two lists of centers are disjoint. Inspecting the explicitly displayed sets and their x/y reflections gives the following exact fact: the union of any one set for the upper hole and any one set for the lower hole has size at least 4, and has size 4 only for z+=(0,4), z-=(0,-4). For clarity, any size >=5 row suffices alone; any size-four row differs from every y-reflected size-four row, and cannot contain the two-point row on the opposite side. The two size-two rows are disjoint. This proves h(C)>=4, with s(C)=2*2+h(C)-9=h(C)-5>=-1.

Call a straight triple **deficient** if h(C)=4. Its two required centers are necessarily z+, z-, and the external overlap set is exactly

    {(-1,2),(1,2),(-1,-2),(1,-2)}.                   (2)

Each required center is in fact an isolated singleton component. For z+=(0,4), if any of (1,4),(-1,4),(0,5) were selected, it would cover (0,2) (distance 3), which is already in U(C) via the two endpoints and is not in (2). If (0,3) were selected, it would cover (0,0), also in U(C) and not in (2). These would contradict h(C)=4. Hence all four unit neighbors of z+ are unselected. The argument for z- is its y reflection.

## 5. Compensation by singletons

Let C={u} be a singleton, and t be the number of deficient straight triples for which u is one of the two forced external centers. The center of every such triple lies four steps from u in one of the four axis directions, and its orientation is perpendicular to that axis. In each direction there is at most one such triple. Every such contact guarantees a pair of externally covered points in T(u): for the direction south the pair is (-1,-2),(1,-2), with analogous rotations in the other three directions. The four pairs are disjoint. Therefore h(C)>=2t.

We also need h(C)>=4 if t>=1. Normalize one contact to south, and set P={(-1,-2),(1,-2)}. The middle of its triple lies at (0,-4), covers the south unit hole of u, and provides the pair P. All unit neighbors of u are unselected. Suppose h(C)<=3. From the table in Section 3, any selected center which covers a unit hole must have its overlap pair contained in P plus at most one additional point. The following is the complete list of candidates, giving the extra point outside P and the unit holes covered:

| z | extra point | holes covered |
|---|---|---|
| (0,-4) | none | S |
| (-3,-1) | (-2,1) | W,S |
| (-2,0) | (-1,2) | N,E,S |
| (-1,-3) | (-2,-1) | W,S |
| (1,-3) | (2,-1) | E,S |
| (2,0) | (1,2) | N,W,S |
| (3,-1) | (2,1) | E,S |

All six extra points are distinct, so at most one of the six extra centers can be selected. None, even together with (0,-4), covers all four unit holes. This contradicts domination and proves h(C)>=4.

It follows that the singleton surplus h(C)-3 is at least t/2: for t=0 use Section 3, for t=1 use h>=4, for t>=2 use h>=2t and 2t-3>=t/2. Allocate one half unit of surplus from each of the two forced singletons to every deficient triple. No singleton spends more than its available surplus, and every deficient triple's one-unit deficit is canceled. All other components have nonnegative surplus. Thus sum_C s(C)>=0.

By (1), 2E>=3|D|. Since A=13|D|-E, this gives 2A<=23|D|. The density of the repeated set on the torus is exactly the original rectangle density. This proves the finite rectangular lower bound, including small rectangles.

## 6. Matching upper construction (prior art)

For completeness, specialize the source's periodic bar construction to k=3. Let phi(x,y)=x+7y mod 46 and choose all lattice vertices with phi in R={0,7,14,21}. The image of T is

    S={0,3,5,9,13,15,21,25,31,33,37,41,43}.

The four translates S+r, r in R, cover all 46 residues. For example their union can be verified by direct addition modulo 46, or by the source's general residue-interval lemma. Every grid vertex therefore belongs to a translate T(u) of a selected vertex. The periodic density is 4/46=2/23. In an n by n finite grid take the periodic selected vertices inside the grid and add every vertex in the boundary strip of width 3. Every nonselected interior vertex retains its distance-three witness. The boundary strip has O(n) vertices, and the periodic pattern contributes (2/23)n^2+O(n), proving the asymptotic upper bound. Combined with the theorem, delta_3=2/23.

## 7. Status and replication

This is a candidate solution of the original explicit delta_3 prediction, not a resolution of the full general-k principal problem. The only finite casework is the three local intersection tables, given explicitly so the argument is independently checkable. A companion script verifies all table entries, uniqueness claims, all 64 north/south pairs, the deficient-triple forced singleton condition, and the residue upper construction using exact integer sets. No search heuristic or floating-point optimization is a proof dependency.

Source reviewed 2026-11-30: arXiv v2 Section 3 uses individual-center overlap credit to prove delta_3>=1/12; Section 4 proves the above upper construction for every k; Section 5 explicitly predicts 2/23. A dated scoped web search of the exact paper identifier/title and prediction found the paper and bibliographic mirrors, but no subsequent solution. This is not a comprehensive novelty review. The new method is component-region excess, the straight-triple deficit classification, and singleton compensation. Do not increment the internally verified count until the independent reviews and Director/Critic novelty adjudication are complete.
