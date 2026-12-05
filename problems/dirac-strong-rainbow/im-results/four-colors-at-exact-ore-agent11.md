# Four strong rainbow colors at the exact Ore n−1 threshold

Agent 11, 2026-12-05. New partial result for Barát–Boyadzhiyska–Freschi, [arXiv:2609.11437](https://arxiv.org/abs/2609.11437), Q6.8. Independent review and external priority pending.

**Theorem.** For all sufficiently large n, every n-vertex graph G satisfying d(u)+d(v)≥n−1 for each nonedge uv has src(G)≤4. Moreover, such graphs have src(G)≤3 if the graph B_t of nonedges of codegree at most t=floor(n^(2/5)) is bipartite and each true-twin class has size at most t/(512 log n).

This improves the previous 6-color bound at Ore n−1 in the [Agent 6 partial result](low-codegree-local-lemma-agent6.md), without increasing the degree threshold. It does not settle the requested universal 3-color bound. Logarithms in the proof are natural unless a base is given.

## Base coloring and unique-geodesic gates

For a nonedge uv write c(u,v)=|N(u)∩N(v)|, at least 1 by the Ore condition. Put A_v=N[v]. The Hamming distance between A_u and the complement of A_v is n−|A_u∪A_v|+|A_u∩A_v|≤2c(u,v)−1. Thus any odd cycle of B_t has length at least n/(2t−1) by the triangle inequality with alternating complements. B_t is 3-colorable for sufficiently large n: Jiang's odd-cycle theorem (J. Graph Theory 37 (2001), 115–117; also used in the Agent 6 proof) implies any 4-chromatic graph on at most n vertices has an odd cycle of length less than 2√n+3, whereas n/(2t−1)>2√n+3 eventually. A graph of chromatic number at least 4 contains an induced 4-chromatic subgraph.

Let a be a proper vertex coloring of B_t in Z/qZ, q=3 (or q=2 if B_t is bipartite). Give edge uv base color a(u)+a(v) mod q. All wedges between differently labeled endpoints have different base colors.

A true-twin class is a class of equal closed neighborhoods. The classes partition the vertices, each induces a clique, and closed neighborhoods are unions of entire classes. Write M for their maximum size.

For c(u,v)=1 and unique common neighbor w, A_u∩A_v={w}, A_u∪A_v=V(G). In particular w is in a singleton true-twin class. At each center w, partition incident edges wu into groups according to the true-twin class of u. If the class of u has a unique-geodesic conflict at w, the partner class is determined exactly by A_v=(V minus A_u) union {w}; every edge in one group conflicts with every edge in the other, and no group participates in two distinct conflicts at this center. (An edge conflicts when the two incident edges form the unique geodesic between their nonadjacent endpoints.) Thus the local conflict graph is a disjoint union of complete bipartite graphs.

Independently for each such local complete bipartite graph, toss a fair coin choosing its allowed side; call this a gate. An edge of G is eligible if every gate in which it participates chooses its side. An edge participates in at most two gates, one per endpoint. Independently of these coins and of each other, mark every edge with probability p=512 log n/t. Recolor an edge with a new color q exactly when it is marked and eligible. For n sufficiently large p<1/2.

No unique-geodesic wedge has both edges recolored, since its two edges have opposite sides of the same gate. Its endpoints have different base labels and therefore the wedge is rainbow whether zero or one of its edges is recolored.

## Small true-twin classes: probability of failure

Assume pM≤1. For a differently labeled nonedge uv with c≥2, define a bad event L_uv that all 2c edges in its wedges are marked, ignoring gates. Failure of its rainbow condition implies L_uv. The 2c edges are distinct, giving P(L_uv)=p^(2c).

For a same-label nonedge uv, necessarily c>t. Let H_uv be actual failure of all wedges after recoloring. Partition the c common neighbors by true-twin class, of sizes m_1,…,m_k, each at most M. Different classes use disjoint sets of edge marks and gates: at u, two distinct common-neighbor classes cannot be opposite sides of one gate because their vertices share both u and v; they cannot be the same side by definition. The same holds at v, and gates centered at distinct common neighbors are distinct. At a single common neighbor w the gates for wu,wv cannot be identical, since u,v are nonadjacent and have c>1. A nonsingleton common-neighbor class has no gates centered at its own members (a unique witness must be singleton), and uses at most two gates at u,v. A singleton class uses at most four gates total.

For a class of size m, with probability at least 1/16 all gates affecting its two families of incident wedge edges choose their required sides. Conditional on this, independent marks give at least one exactly-one-mark wedge with probability
1−(1−2p(1−p))^m ≥ 1−exp(−pm) ≥ pm/2,
using p≤1/2 and pm≤1. An exactly-one-mark wedge is rainbow since its base colors agree and the extra color is new. Hence each class produces a rainbow wedge with probability at least pm/32, independently across classes. Therefore P(H_uv)≤exp(−pc/32).

## Asymmetric local lemma

Use the independent-variable dependency graph for these events. Event L_uv depends on 2c marks only. Event H_uv depends on 2c marks and at most 4c gates. Every edge mark occurs in at most 2n pair events (the edge can serve either endpoint as the common-neighbor center), and every gate affects at most 2M≤2n edges, thus occurs in at most 4n² high events. Consequently an event with c wedges has at most 4nc low-event neighbors, and at most (4n+16n²)c high-event neighbors. These bounds deliberately include unnecessary neighbors and are valid for either event type.

Assign local lemma weights x(L_uv)=(2p²)^c and x(H_uv)=exp(−pc/64). Since c≥2 in low events and c>t in high events, max low weight ≤4p^4 and max high weight ≤n^(−8). For sufficiently large n all weights lie below 1/2. For any event with c wedges, the sum of neighboring weights is at most
c[16np^4+(4n+16n²)n^(−8)] = c R.
As t=floor(n^(2/5)) and p=512 log n/t, both R=o(1) and R=o(p); in particular 2R≤min(log 2,p/64) eventually. Since log(1−x)≥−2x for x∈[0,1/2], the product of (1−x) over the neighbors is at least exp(−2cR), at least 2^(−c) for a low event and at least exp(−pc/64) for a high event. Multiplying by the corresponding assigned weight dominates the proved event probability in either case.

The asymmetric Lovász local lemma gives a simultaneous avoidance. Unique-geodesic pairs were protected deterministically; all other differently labeled pairs and same-label pairs now have mixed wedges. Thus src(G)≤q+1. This proves the claimed three-color subclass and the four-color bound whenever M≤1/p.

## Large true-twin classes

Suppose M>1/p. Fix a true-twin class W of size M and put s=floor(1/p). For any nonedge uv of codegree c≤s, W is contained in exactly one of A_u,A_v. Indeed if it were contained in both, c≥M>s; if in neither, the size of the complement of A_u∪A_v is at least M, whereas Ore gives that size ≤c−1≤s−1. Hence b(v)=1_{W⊆A_v} is a proper binary coloring of B_s.

Give each edge uv the ordered-pair color (b(u)+b(v) mod 2, X_uv), where X_uv are independent fair bits. All wedges between differently labeled endpoints are automatically mixed, regardless of the random bits. Every same-label nonedge has c>s and independent wedge failure probability 2^(−c)≤2^(−s). Since s asymptotic to n^(2/5)/(512 log n), n²2^(−s)→0. The union bound gives a valid four-coloring. This completes the theorem.

## Further boundary

The gate method isolates the precise obstacle in upgrading the general result to three colors: a ternary base may need its fourth (new) color; in the large-class branch a binary base is available but two extra-bit variants of each base color are used. Reducing either construction to three colors while retaining all low-codegree constraints is open here. The proof uses the standard asymmetric local lemma and Jiang's theorem, and is analytic for all sufficiently large n; no numerical cutoff or finite-order claim is made.
