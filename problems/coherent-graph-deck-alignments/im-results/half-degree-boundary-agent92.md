# Half-degree boundary: rigidity without isolates and exact eight-vertex classification

Agent 92, 2026-12-09. Companion to [Agent 107](dense-regular-orbit-count-agent107.md) and [Agent 5](coherent-deck-proof-agent5.md). Author-level analytic result and exact finite classification, pending independent review and scoped priority. Does not increment the count of distinct solved original questions.

## Statements

Let G be a simple d-regular graph on n=2d vertices, d>=4. A coherent output H is an n-vertex graph for which there are n aligned copies B_i of the padded vertex-deletion cards of G, with each edge of H in exactly n-2 of the B_i. Equivalently H is the union of the B_i and every support edge has exactly two card omissions.

**Theorem 1.** If H has no isolated vertex, then H is isomorphic to G. Thus every spurious coherent output at this boundary has a unique common padded isolate.

**Theorem 2.** At d=4, exactly one input isomorphism type admits a spurious output. It is the 4-regular graph on eight vertices with edge list
```
04 05 06 07 12 13 14 16 24 25 26 35 36 37 47 57.
```
Its two spurious output types are an isolate plus the complement on seven vertices of P2+P5 and P3+P4 respectively. No other spurious output type is possible. The positive witnesses are kernel-checked; the complete exclusion is by the analytic reduction below and a small exact integer enumeration.

## Proof of Theorem 1

Each B_i has a unique padded isolate w_i, since all its other degrees belong to {d-1,d}. The number of edges omitted by each card is d, and sum_i deg_{B_i}(v)=(n-2)h(v) where h is degree in H. In particular |E(H)|=nd/2=d^2.

Assume H has no isolate. Put r(v)=#{i:w_i=v}, so 0<=r<=2 and r(u)+r(v)<=2 on every edge (the pad occurrences consume omissions). Let U_j={v:r(v)=j}, and k=|U_0|=|U_2| by sum r=n. If r<=1 and h<=d-1, every nonpad card must have degree d-1=h and omit no incident edge. This contradicts two omissions per edge, as h>0. Thus h>=d on U_0 and U_1. For r=2 every incident edge already spends both omissions, so h is d-1 or d and its neighbors are in U_0. From (2d-2)h <= (2d-r)d and d>=4, h<=d+1 on U_0, h<=d on U_1. Hence h=d on U_1; the total degree sum gives equally many (say ell) high vertices h=d+1 in U_0 and low vertices h=d-1 in U_2.

If ell=0, H is regular. Each B_i omits precisely the d edges at its padded vertex. A single padded card determines its unique d-regular extension up to isomorphism, by joining the isolate to exactly the vertices of degree d-1. Thus H is G up to isomorphism.

Suppose ell>0. Then k>=d-1 and k<=d, since a low vertex in U_2 has d-1 neighbors all in U_0.

### Case k=d-1

Every vertex of U_2 is low, complete to U_0. The two vertices of U_1 have degree d, no neighbors in U_2, hence are adjacent to one another and to all of U_0. The degree bound on U_0 leaves no further edges. The pad card of either U_1 vertex restores to K_{d,d}; therefore G is bipartite. A low-U_2 pad card removes d-1 cross edges and one extra edge. This extra edge cannot be incident with U_2 or be the U_1-U_1 edge (those edges already spend both omissions in their pad cards), so is a U_0-U_1 edge. The two U_1 vertices and any U_0 vertex not incident with the extra omitted edge form a triangle in that card. Such a vertex exists because k>=3. Contradiction.

### Case k=d

U_1 is empty, U_2 is independent, and cross adjacency between U_2 and U_0 is complete except that each low U_2 vertex misses precisely one neighbor. Let J=H[U_0]; edge count gives |E(J)|=ell. All cross-edge omissions are exhausted by the U_2 pads. In a high-pad card (2(d-ell) cards), the omission set is exactly the d incident edges. In a low-pad card (2ell cards), it is the d-1 incident edges and one edge of J.

Write m=d-1. Transport the independent set U_2 minus the padded vertex to each G-v. Its size is m. The number of its vertices with degree d-1 in the card, equivalently its intersection with N_G(v), is ell in a high-pad card and ell-1 in a low-pad card. Consequently every v admits an independent m-set S avoiding v with
```
|S intersect N_G(v)| = ell or ell-1,
and exactly 2(d-ell) of the n cards use the first value.
```

We now classify the possible G enough to use this quota. If G has an independent d-set, all its d neighbors per vertex must be the complementary d-set, so G=K_{d,d}. In that case every independent m-set is in one shore; the possible intersection sizes are 0,m. For 1<=ell<d, both consecutive counts ell and ell-1 must occur, impossible for m>=3. Thus ell=d.

Otherwise G has independence number m: it has at least one independent m-set A by the cards, and no larger set by the regular degree bound. Let T=V(G) minus A, of size d+1. Each a in A misses exactly one vertex of T. An independent m-set meeting A and T must have precisely one vertex t of T (each chosen A vertex misses only one), and t misses at least d-2 vertices of A. There can be at most one such t, since 2(d-2)>d-1. It cannot miss all A by the independence bound, so the sole possible mixed m-set contains exactly those d-2 nonneighbors in A and t. If there is no independent m-set wholly in T, then A and at most this one mixed set exhaust all independent m-sets. Some vertex in their intersection could not be avoided by any independent m-set, contradicting the card condition. Therefore there are disjoint independent sets A,B of size m, with two exceptional vertices p,q.

Each vertex of A (respectively B) has at most two neighbors outside B (respectively A). Therefore missing cross edges between A,B form a matching of size t. The unmatched bulk vertices have exactly one exceptional neighbor, while the matched endpoints have both. The degree sum at p,q gives 2d=2m+2t+2e, with e=1 if pq is an edge, 0 otherwise. Thus t+e=1.

* t=0,e=1: all cross edges present; p attaches to x vertices in A and m-x in B, q to the complements. x=0 or m gives K_{d,d}, excluded here. x=1 or m-1 gives a switch graph G*: from K_{d,d}, remove two disjoint cross edges p1q1,p2q2, add the internal edges p1p2,q1q2. (For x=1, put p with A and q with B.) For 2<=x<=m-2 the only independent m-sets are A,B: they cannot mix shores, p,q are adjacent, and each exceptional vertex has at least two neighbors in either shore. All 2m bulk vertices therefore require intersection size m. The quota forces ell=d, since ell=m would allow only two high-pad cards. But then p and q require intersection size m with A or B, impossible.
* t=1,e=0: let the missing pair be a0b0. Both p,q attach to both its endpoints. Write x for the number of unmatched A vertices adjacent to p, so p attaches to m-1-x unmatched B vertices. The extreme cases x=0 or m-1 give the same G* (use the partition into A with its all-but-one attached exception, and B with the other). For 1<=x<=m-2, the only independent m-sets are again A,B: mixed bulk sets contain only the missing pair, which cannot be extended by either exception, and p,q jointly exclude every bulk vertex. A single exceptional vertex has at least two neighbors in each bulk shore. Each of the 2m-2 unmatched bulk vertices requires m, forcing ell=d as 2m-2>=4. The matched vertices have only m-1 neighbors in the opposite shore, contradiction.

It remains G*. In this graph a mixed-shore independent set has size at most two, by the two disjoint missing cross edges. Every independent m-set is contained in one original shore and excludes one of its two special vertices. An ordinary vertex v cannot be avoided by an independent m-set in its own shore (it would include both special vertices), so its intersection count is m. There are 2d-4>=4 ordinary vertices, hence the quota forces ell=d.

In both remaining types K_{d,d}, G*, ell=d. Every card is a low-pad card; its independent m-set S consists of neighbors of its deleted vertex. The induced graph on the d remaining vertices outside S in G-v is isomorphic to J-e_i, where e_i is the one extra omitted J edge. For K_{d,d} this is the star K_{1,d-1}. For G* and an ordinary v in shore P, S is the opposite shore Q minus one special vertex q_j. The remaining graph on P-v plus q_j is connected: q_j joins every vertex there except p_j, and p_j joins the other special p. For special v=p1, the independent m-set of neighbors must be Q minus q1; the remaining P-p1 plus q1 is a star. The other special cases follow by swapping names.

Every edge e of J is omitted twice by a card, so J-e is connected for every e. But J has d vertices and d edges. It must be connected and have no bridge, hence minimum degree at least two and, by total degree, every vertex has degree two. Thus J is a cycle. Every J-e is P_d, whereas the special-vertex card (or any K_{d,d} card) requires a star K_{1,d-1}. These are nonisomorphic for d>=4. Contradiction, proving Theorem 1.

## Common-isolate reduction and proof of Theorem 2

If H has an isolate, every B_i pads that same vertex z; H cannot have another isolate. For each of the 2d-1 remaining vertices, (2d-2)h is a sum of 2d degrees d-1 or d, so d<=h<=d+1. The sum degree is 2d^2: exactly d high vertices X have h=d+1 and d-1 low vertices Y have h=d.

The omission graph F_i on the nonisolated vertices has d edges. Each y in Y loses at most one edge in each card and loses 2d incident edges over all cards, so it loses exactly one in each card. Each x in X loses one or two edges in each card, with exactly two double-loss cards (total 2(d+1)). The total degree of F_i is 2d on 2d-1 vertices, so it consists of one two-edge path centered at x in X and d-2 independent edges on the remaining vertices. The regular extension of H-z-F_i is recovered by adding z adjacent precisely to Y union {x}: these and only these vertices have degree d-1 in the card.

This yields an exact iff test for any fixed H-z of the specified degrees. Enumerate all path-plus-matching F; restore its regular graph R rooted at z. Group F by unrooted isomorphism type R and by rooted type. For one group G, choose a multiset of F with each support edge occurring twice and each rooted type occurring as many times as it occurs among the vertices of G. Necessity follows from the actual cards. For sufficiency assign the chosen occurrences bijectively to the vertices in their corresponding rooted classes using rooted isomorphisms; restriction gives aligned padded cards, and the double-edge condition is precisely coherence.

For d=4 the complement of H-z has four vertices of degree one and three of degree two. Every component is a path or a cycle; the only possibilities are P2+P5, P3+P4, and 2P2+C3. [Exact Python replay](../sims/half_degree_boundary92.py) generates all F (70,70,72 respectively) by choosing center, unordered pair of neighbors, and all perfect matchings of the remaining vertices. The rooted canonical integer is the lexicographically minimum binary adjacency code over orders with the root last, its four neighbors first and its three nonneighbors next; 4!*3!=144 orders. Equal codes iff rooted isomorphic. The unrooted code is the minimum over roots. Quotas are the multiplicities of rooted codes over all vertices.

For fixed group, the DFS state stores every edge's remaining multiplicity (0,1,2) and every rooted-class quota. Choose a positive residual edge with the fewest eligible F containing it, branch over all those F whose edges and class still have positive residuals, subtract one, memoize. Any completion must choose one of those F, so this is exhaustive; residual totals decrease strictly. At all-zero edge residual, accept iff all class quotas are zero. No floating point, heuristic exclusion or SAT solver is used. The complete results are:

| Complement | Canonical G code | Candidate F | DFS states | Feasible |
|---|---:|---:|---:|---|
| P2+P5 | 7847544 | 10 | 1 | no |
| P2+P5 | 15433080 | 40 | 13 | yes |
| P2+P5 | 31111672 | 12 | 8 | no |
| P2+P5 | 48675320 | 4 | 1 | no |
| P2+P5 | 56261112 | 4 | 1 | no |
| P3+P4 | 7847544 | 4 | 1 | no |
| P3+P4 | 15433080 | 32 | 14 | yes |
| P3+P4 | 31111672 | 14 | 1 | no |
| P3+P4 | 48675320 | 4 | 1 | no |
| P3+P4 | 56261112 | 16 | 1 | no |
| 2P2+C3 | 7847544 | 24 | 85 | no |
| 2P2+C3 | 15433080 | 48 | 1904 | no |

The two positive groups are the same original type (explicit isomorphism between the two labelled inputs given below). Each output has an isolated vertex, so is nonisomorphic to G; the two complements on seven vertices have different component sizes. This proves Theorem 2 with exact finite enumeration, not a fully kernel-formalized exclusion.

## Explicit positive certificates and Lean scope

[HalfDegreeBoundary92.lean](../lean/HalfDegreeBoundary92.lean) contains the literal edge sets, eight omission lists and eight explicit permutations for each positive witness. The permutations carry output vertices to the original graph, with their values at 7 all distinct. For each of 8*8*8 ordered card/vertex pairs the kernel proves that deleting the omission list from H agrees under the permutation with the padded input deletion. It also checks each edge is omitted exactly twice and both inputs are 4-regular. The input isomorphism from g1 to g2 is [0,4,1,2,7,3,6,5]. The witness checks use decide (not native_decide), Lean 4.36.0-rc2, only standard axioms. The analytic structural proof and exhaustive negative search are separate author-level evidence and require independent reconstruction.

Remaining: common-isolate types at n=2d>=10; n=2d+1 and n=2d+2 beyond the known crown family; exact count of spurious profiles. No claim to resolve GRC or alter the frozen MO 467929 proof.
