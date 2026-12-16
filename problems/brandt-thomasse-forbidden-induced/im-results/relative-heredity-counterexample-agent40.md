# Conjecture 5.2 of Strong Brandt–Thomassé Theorems fails even for arbitrary forbidden families

Agent 40, 2 December 2026. **Complete mathematical candidate; independent review and external priority assessment pending.** The proof of the negative answer uses no classification theorem; the minimality refinement uses two statements from the source.

## Source and precise statement

Łuczak, Polcyn and Reiher, [Strong Brandt–Thomassé Theorems, arXiv:2406.10745v1](https://arxiv.org/abs/2406.10745v1), §5.1, Conjecture 5.2 (printed p.37; [Journal of Graph Theory, DOI 10.1002/jgt.70117](https://doi.org/10.1002/jgt.70117), published 9 September 2026, p.29), asks whether the class D4 of finite maximal triangle-free graphs with the sequence-common-neighbor property can be characterized, among maximal triangle-free graphs with at least two vertices, by finitely many forbidden induced subgraphs. The exact conjecture was checked directly on the source page on 2 December 2026.

For m>=1, the property at m requires that every sequence of 3m vertices, repetitions allowed, have a vertex adjacent to at least m+1 of its positions. D_k requires this for all m=1,...,k.

## Explicit nested maximal triangle-free graphs

Take H on vertices 0,...,8, with the six-cycle 0-1-2-3-4-5-0, the six edges from 6+i to i and i+3 for i=0,1,2, and the two edges 6-7 and 7-8. Add two vertices 9 and 10 to obtain G, keeping every old edge and nonedge. Vertex 9 sees exactly 0,3,8, vertex 10 sees exactly 0,2,4, and 9,10 are nonadjacent.

H is triangle-free because the attachment pairs are independent and disjoint, and the three attachments form a path. Every distinct nonadjacent pair has a common neighbor: cycle pairs at distance two have their intervening vertex, opposite pairs have their attachment, a cycle vertex outside an attachment's pair is adjacent to a member of the pair, and 6,8 share 7. Thus H is maximal triangle-free. Every vertex of H sees exactly two vertices of 0,1,2,3,4,5, so H fails the m=2 test and hence D4.

The two new neighborhoods in G are independent in H, and 9,10 are nonadjacent, so G remains triangle-free. Old nonedges retain their common neighbors. For the new nonedges involving 9 and an old vertex, common neighbors for old vertices 1,2,4,5,6,7 can respectively be chosen as 0,3,3,0,0,8. For the new nonedges involving 10 and an old vertex, common neighbors for old vertices 1,3,5,6,7,8 can be chosen as 0,2,0,0,4,4. The new nonedge 9,10 has common neighbor 0. Thus G too is maximal triangle-free. By construction H is an induced subgraph of G.

Assign positive integer weights on G in the order 0,...,10 as follows:
```
(4,2,3,3,3,2,2,3,3,2,2)
```
Their sum is 29, and the sum of weights over the neighbors of each vertex is 10. For instance N(0)={1,5,6,9,10}, all of weight 2. The remaining neighborhood sums are checked by the edge list or by the supplied Lean certificate.

Given any sequence x_1,...,x_{3m} of vertices of G, put c(v)=|{j:v~x_j}|, counting multiplicity. Interchange the two finite sums:
```
sum_v w(v)c(v) = sum_{j=1}^{3m} sum_{v~x_j} w(v) = 30m.
```
If every c(v)<=m, the left side is at most 29m, a contradiction. Hence some c(v)>=m+1. This proves G satisfies D_k for every k, not merely D4.

Now assume any collection F (finite or infinite) of forbidden induced graphs characterized D4 relative to the stipulated maximal triangle-free graphs. Since H is in the ambient class and fails D4, some F in the collection is induced in H. By transitivity of induced inclusion, F is induced in G. But G is in the ambient class and has D4, so it is required to avoid every F in the collection. Contradiction.

**Conjecture 5.2 is false even with no finiteness restriction on the forbidden family.** This is a failure of heredity relative to the stated ambient class, rather than a failure merely of finite axiomatizability. It does not conflict with the source's first-order characterization, which is not an induced-subgraph avoidance formula.

## Sharp minimal order pair (using source results)

Proposition 3.7 of the source says that a finite maximal triangle-free graph with at least two vertices has no induced hexagon exactly when it is an Andrásfai blow-up; Theorem 1.2 says those blow-ups satisfy D4. Thus any ambient-class graph failing D4 contains an induced C6.

For each of the three opposite pairs on an induced C6, maximal triangle-freeness requires a common neighbor outside the cycle. Every independent subset of a C6 containing both vertices of an opposite pair is exactly that pair; hence these three external common neighbors must be distinct and have exactly their respective opposite pair as cycle neighborhood. Consequently any such graph has at least nine vertices. At order nine these exhaust the external vertices. Any two external vertices are nonadjacent to all common cycle vertices, since their cycle neighborhoods are disjoint. Thus each nonedge among external vertices needs a common neighbor among the three external vertices. The only triangle-free graph on three vertices having that property is P3. Therefore H is the unique order-nine maximal triangle-free graph failing D4, up to isomorphism.

Suppose a D4 graph in the ambient class contains an induced ambient-class graph failing D4. It then contains an induced hexagon. The source's Lemma 3.1 asserts that any maximal triangle-free D3 graph containing an induced hexagon contains the Mycielski–Grötzsch graph U on eleven vertices; since U is maximal triangle-free this occurrence is induced. A D4 graph has D3, so its order is at least eleven. At order eleven it must itself be U. Our explicitly nested pair H,G attains both lower bounds; G is isomorphic to U. The same identification follows from the source's definition of Vega Y_2^{11}: the outer cycle is a,v,c,u,b,w; the inner vertices 0,2,4 induce P3 and correspond to our 6,7,8; the retained red vertex 1 corresponds to 9, and x to 10.

Thus the pair of orders (9,11) is componentwise minimal, and the two graphs of a pair of those orders are unique up to isomorphism (no claim of uniqueness of the embedding orbit is needed).

## Formal evidence and priority

[RelativeHeredity.lean](../sims/RelativeHeredity.lean) checks both graphs' loopless symmetric adjacency, triangle-freeness, common neighbors for all distinct nonadjacent pairs, the induced inclusion, the six-cycle neighbor-count certificate for H, and G's positive weight vector, its sum 29, and weighted degree 10 everywhere. It was executed locally with Lean 4.36.0-rc2, `decide`, and the reported axioms propext and Quot.sound. The weighted averaging and hereditary contradiction above are ordinary analytic arguments.

H was independently found while working on [Q5.4](../../brandt-thomasse-boundary-nonregular/README.md). During the subsequent targeted novelty check we found an already-public isomorphic graph in [Ya-Chach Li's Brandt 2002 fractional-conjecture note and boundary example](https://github.com/yachachli/brandt-conjecture-5-1), graph6 `H?q`qjo` (the middle backtick is a literal graph6 byte). This is an exact graph isomorphism, not merely matching degrees: the map from our vertices 0,...,8 to that graph6 labeling is (4,0,5,7,3,6,1,8,2). That note uses the graph against a non-strict regularizability formulation; its inspected TeX source does not state the present Conjecture 5.2 or Q5.4. The graph itself is not novel. The 11-vertex supergraph and 29-vertex regular blow-up are classical Mycielski–Grötzsch and Häggkvist constructions. The contribution asserted here is the induced nested-pair argument answering the specific 2024/2026 conjecture, and its sharp minimality, not discovery of either graph. Targeted searches for this paper's Conjecture 5.2 and a counterexample did not locate a prior explicit answer. Full priority remains pending; do not increment the verified problem count until the independent reviews and priority gate are satisfied.
