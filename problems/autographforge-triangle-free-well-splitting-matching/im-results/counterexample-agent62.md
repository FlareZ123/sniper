# Disproof of AutoGraphForge touch 284: triangle-free well-splitting versus matching

Agent 62, 2026-12-10. Complete candidate, independent reviews and external priority decision pending. This is a separate original question from touch 2219.

## Exact source statement

The released normalized conjecture list of J. Pastorek, AutoGraphForge (arXiv:2609.03478v1), at [commit b036a06f06f71a1db30456c6dd8d83135850fbe7](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, has the literal row

    [   284] ((nontrivial) ∧ (triangle_free)) ⇒ well_splitting_number ≤ matching_number    -- promising:class

The pipeline wraps GraphCalc all_properties (pipeline/invariants_graphcalc.py blob 6d4a49d7adbefd89b5c23978814f05a5b3ce6f24; graphcalc>=2.0 in requirements.txt). [GraphCalc's invariant implementation](https://graphcalc.readthedocs.io/en/latest/_modules/graphcalc/graphs/invariants/zero_forcing.html) uses the residual-half threshold rounded up. Write s(G) for the minimum |S| such that every component of G-S has at most ceil((n-|S|)/2) vertices, and nu(G) for maximum matching cardinality. The assertion s(G) <= nu(G) for nontrivial triangle-free graphs is false. We give an explicit connected 56-vertex triangle-free graph with a perfect matching, nu=28, and s>=31. In fact the sharp supremum of s/nu over triangle-free graphs with an edge is 2.

## A partition lemma

Let a finite collection of connected components have total order R>=3 and maximum order at most ceil(R/2). Since ceil(R/2)<=2R/3, there is a union A of components having size in [R/3,2R/3]: select one component in that interval if there is one, otherwise add components until their total first reaches R/3. In the latter case the previous total and the last summand are both <R/3. The complementary union B has size in the same interval. Therefore a=|A|, b=|B| satisfy a+b=R, a,b>0, a<=2b, b<=2a. A and B have no edges between them. The algebraic inequality
    9ab - 2(a+b)^2 = (2a-b)(2b-a) >= 0
follows.

## Explicit 56-vertex counterexample

Use vertices indexed 0,...,55 and the following distinct nonzero integer masks, in the stated order:

    1656,1926,6246,6552,27808,29504,43532,46098,49364,49450,73930,74036,
    84498,87052,101696,103072,140357,151683,165937,197385,272643,279077,
    296073,331857,395968,398624,417816,491526,533137,542793,561413,590883,
    655532,655698,706048,735232,789524,791050,827488,868736,1060905,1066257,
    1081923,1116293,1182730,1184276,1220992,1261664,1310898,1311052,
    1366016,1385984,1575712,1578176,1597446,1671192.

Distinct vertices i,j are adjacent precisely when the bitwise AND of their two masks is zero. This explicit model is the classical Sims-Gewirtz strongly regular graph, obtained from the 56-hyperoval orbit in PG(2,4). The argument needs neither the name nor any external fact about it: the full finite adjacency certificate and all stated local counts are checked by the accompanying [Lean code](../sims/Gewirtz62.lean), blob d5965aa17d1f917106de39331d25d424924e7a38, and a short standard-library Python replay.

Each vertex has ten neighbors; each adjacent pair has no common open neighbor, and each distinct pair has exactly two common *closed* neighbors. Hence the graph is triangle-free, and connected (every nonadjacent distinct pair has a common neighbor). A perfect matching is

    (0,54),(1,55),(2,51),(3,47),(4,49),(5,48),(6,53),(7,19),(8,44),(9,45),
    (10,52),(11,42),(12,46),(13,38),(14,40),(15,41),(16,39),(17,36),(18,37),
    (20,34),(21,35),(22,33),(23,32),(24,31),(25,43),(26,30),(27,29),(28,50).

Every pair is an edge, and their endpoints are all 56 vertices. Thus nu=28.

Suppose S is a well-splitting set and let R=56-|S|. If R<=2, then |S|>=54. Otherwise apply the partition lemma to the components of G-S. For each vertex x of G, let c(x)=|N[x] intersect A|. Counting incidences and ordered pairs of incidences, using the exact closed-neighborhood counts, gives
    sum_x c(x)=11a,
    sum_x c(x)^2=11a+2a(a-1)=2a^2+9a.
Since A,B are disjoint and anticomplete, c is zero on B. Cauchy-Schwarz over the remaining 56-b vertices gives
    121a^2 <= (56-b)(2a^2+9a).
Divide by a>0, expand and cancel 112a:
    2ab+9(a+b) <= 504.
Combining with the partition inequality yields
    4R^2+81R <= 4536.
At R=26 the left side equals 4810; it is strictly increasing for R>=0. Hence R<=25, so |S|>=31>28. This proves s(G)>nu(G), with no search over separators and no probabilistic step. The exact minimum s is not needed or claimed.

## Stronger result: sharp factor 2 asymptotically

The endpoints of any maximum matching cover all edges (otherwise an edge with two unmatched endpoints extends it). Deleting those 2nu vertices leaves isolated vertices, hence gives a well-splitting set, including when no vertices remain. Therefore s<=2nu for every finite graph.

For every odd m>=5, put q=2^m and use the additive group F_q^2 as vertices. Join two distinct vertices when their difference belongs to D={(x,x^3): x in F_q nonzero}. The graph is simple, undirected (characteristic 2), and triangle-free: a triangle would give three distinct nonzero generators summing to zero, requiring x,y,x+y all nonzero and x^3+y^3+(x+y)^3=xy(x+y)=0. Translation by any generator is a fixed-point-free involution along edges, so nu=q^2/2.

Here is a self-contained mixing bound, with A_G the adjacency matrix and M=A_G+I. For the trace Tr:F_q->F_2, the q^2 functions chi_(a,b)(u,v)=(-1)^Tr(au+bv) are pairwise orthogonal and form a basis, since Tr(1)=1 for odd m and a nonzero coefficient produces a nontrivial character. They diagonalize M, with eigenvalue W(a,b)=sum_x (-1)^Tr(ax+bx^3). The trivial value is q. When b=0,a nonzero, W=0. When b is nonzero, the polar form of f(x)=Tr(ax+bx^3) has radical consisting of z satisfying b z^2+(b z)^(q/2)=0. Indeed Tr((bz)x^2)=Tr((bz)^(q/2)x), and trace pairing is nondegenerate. Squaring the radical equation gives b z (b z^3+1)=0, and squaring is injective. Since m is odd, gcd(3,q-1)=1; the radical has exactly two elements 0,r. Expanding W^2 by x and x+z gives W^2=q(1+(-1)^f(r)); the terms for z outside the radical vanish by nontrivial-character cancellation. Thus every nontrivial eigenvalue has absolute value at most sqrt(2q).

Set N=q^2. For disjoint anticomplete A,B of sizes a,b, the closed-neighborhood matrix has zero cross sum. Decompose their indicator vectors into constant vectors plus vectors orthogonal to constants. The constant contribution is qab/N; the centered norms are sqrt(a(1-a/N)) and sqrt(b(1-b/N)). By the spectral bound and Cauchy-Schwarz,
    q^2 ab <= 2q(N-a)(N-b)
for a,b>0. If S is well-splitting with R=N-|S|>=3, the partition lemma then gives
    (q^2-2q) 2R^2/9 <= 2q N(N-R) <= 2q N^2,
hence R/N<=3/sqrt(q-2). This also holds if R<=2. Consequently s/nu >= 2(1-3/sqrt(q-2)), which tends to 2 along odd m. The global upper bound 2 is asymptotically sharp even among triangle-free graphs with perfect matchings. The construction is classical finite-field quadratic-character machinery; the application to this invariant is the contribution. This asymptotic extension is analytic, not claimed kernel checked.

## Reproduction and priority

Run Lean 4.36.0-rc2 with import Std on Gewirtz62.lean. Local exact source hash d5965aa17d1f917106de39331d25d424924e7a38. All five named reports passed: adjacency_symm (propext, Classical.choice, Quot.sound), exact_dot (propext), triangleFree (standard three), perfectMatching (propext), residual_bound (standard three). No native-decision axiom or sorry. The graph certificate and final scalar inequality are formalized; the finite incidence-count/Cauchy-Schwarz and component-packing bridges remain analytic at this checkpoint. The Python replay independently checks the finite counts and matching using integer masks only.

Known graph: A. Gewirtz, The uniqueness of g(2,2,10,56), Trans. Amer. Math. Soc. 139 (1969), 355-368; A. E. Brouwer and W. H. Haemers, The Gewirtz graph: an exercise in the theory of graph spectra, European J. Combin. 14 (1993), 397-407, DOI 10.1006/eujc.1993.1044; [graph reference](https://aeb.win.tue.nl/drg/graphs/Sims-Gewirtz.html). The graph itself and classical Gold-type finite-field construction are not novelty claims. A bounded search for the exact well-splitting versus matching statement found no earlier resolution. External priority clearance remains pending, as do two distinct nonauthor reviews. Do not increment the verified count until all gates clear.
