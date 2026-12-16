# Strengthened Hall expansion and exclusion of regular nine-cuts

**Agent 5, 2026-12-12. Author-level proof; independent review and external priority assessment pending.** Resolves the degree-twelve parameter case of Gorsky–Kuske Conjecture 1.4 conditional only on the already recorded connectivity and regular-gap theorems; the new nine-cut theorem itself is independent of those results. Neither full conjecture is claimed solved.

Throughout, graphs are finite, simple and undirected. A bipartite graph G=(A,B;E) is cycle-conformal when deleting the vertices of any simple cycle leaves a perfect matching. Write k=κ(G).

## 1. Uniform Hall surplus theorem

**Theorem 1.** Suppose G is balanced, bipartite, cycle-conformal and k-connected, k≥2. For every nonempty X⊂A with Y=N(X)≠B,

    |Y|−|X| ≥ floor(k/2).

The same holds after exchanging A,B. If |A|=|B|=n, every nonempty X⊆A with |X|≤n−floor(k/2) satisfies the displayed bound (the case Y=B is immediate).

Proof. Put H=δ_G(X∪Y), the graph of edges crossing the indicated vertex partition. Every H-edge joins Y to A\X. Neither X nor B\Y contains an endpoint of an H-edge. Consequently every vertex cover of H separates the nonempty sets X and B\Y in G. The cover has size at least k. By König's theorem H contains a matching of size at least k.

For any cycle C, counting its degree-two incidences at X∩V(C) and Y∩V(C) gives the identity

    |E(C)∩E(H)| = 2 (|Y∩V(C)|−|X∩V(C)|).

Cycle-conformality gives a perfect matching of G−V(C); surviving X-vertices can use only surviving Y-vertices. Hence the number of crossing edges of C is at most 2(|Y|−|X|).

The theorem of Häggkvist–Thomassen says that any k−1 independent edges of a k-connected graph lie on one common cycle. Choose k−1 edges of the H-matching. A cycle through them crosses H an even number of times, at least 2 floor(k/2). Combining the upper and lower bounds proves the theorem. ∎

**Corollary 2 (exact separator balance).** Suppose additionally that the minimum degree exceeds k. Let S be any k-vertex separator, a=|S∩A|, b=|S∩B|. Each component of G−S contains both colors, since an isolated vertex would have degree at most k. By k-connectivity every component has full neighborhood S. If W is any nonempty proper union of these components, and f=|W∩A|−|W∩B|, then

    b−f ≥ floor(k/2),   a+f ≥ floor(k/2).

Indeed N(W∩A)=(W∩B)∪(S∩B) and vice versa, and the other union of components contains both colors. The gaps sum to k. They are exactly k/2 each for even k, and floor(k/2), ceil(k/2) in some order for odd k. This eliminates the need for enumerating all Hall imbalance profiles at arbitrary connectivity.

## 2. A linear-forest lemma

**Lemma 3.** Let H be a bipartite graph with vertex cover S of size nine, with a matching M of nine edges. Suppose H−M has a matching N of four edges and more than sixteen edges in total. Then H contains a linear forest of nine edges in five nonempty vertex-disjoint paths, at least one of even length.

Proof. Each M-edge uses exactly one vertex of S and M saturates S. Every edge of N meets S and hence meets an M-edge. The components of M∪N are alternating paths, alternating even cycles and isolated M-edges. In a component containing j≥1 edges of N, the number of M-edges is at least j: the j independent N-edges cover at least j distinct vertices of S, each matched by M to a vertex in the same component. For an alternating path this gives length at least 2j and at most 2j+1. A cycle has length 2j with j≥2. Delete one N-edge from each such cycle, retaining all M-edges and turning it into a path of length 2j−1. Let p be the number of components containing N-edges. The number of M-edges in these components before deletion is at most 4+p, so there are at least 5−p isolated M-edges.

We can take subpaths of these paths and isolated M-edges as follows. The listed lengths sum to nine and give five vertex-disjoint paths:

* p=4: take lengths 2,2,2,2 from the four components and one isolated edge.
* p=3: the N-counts are 2,1,1 in some order. Take lengths 3,2,2 and two isolated edges.
* p=2: if either converted path has length at least four, take lengths 4,2 and three isolated edges. Otherwise the N-counts must be 2,2 and both components were alternating four-cycles.
* p=1: the converted path has length at least seven. Take a length-four and a length-two subpath separated by one unused edge (so their vertex sets are disjoint), and three isolated edges.

All successful cases include even lengths. For the sole exception, the eight vertices covered by N induce at most sixteen edges in H−M (bipartite on eight vertices). There is therefore an edge e of H−M having an endpoint outside V(N). It conflicts with at most one edge of N. Replace that edge, or any edge of N if e has no conflict, by e. The resulting N' is again a four-edge matching. The unchanged N-edge from the destroyed alternating four-cycle cannot belong to another alternating four-cycle with M: its unique reciprocal partner is determined by the two M-mates of its endpoints, and that partner was removed. Thus N' is not in the sole exceptional configuration. Apply one of the successful cases. ∎

## 3. Nine-cut obstruction by path compression

**Theorem 4.** In a nine-connected cycle-conformal bipartite graph, no Hall cut H=δ_G(X∪N(X)) of surplus four has a nine-vertex cover S, a nine-edge matching M, and a four-edge matching in H−M with |E(H−M)|>16.

Proof. Lemma 3 gives five disjoint paths of total length nine, all of whose edges belong to H. Delete the four internal vertices D of these paths from G; the remaining graph is at least five-connected. For each of the five paths add a shortcut edge between its endpoints if that edge is not already present. The five shortcut edges form an independent set M'. At least one of the paths has even length, so its endpoints have the same original bipartite color. Thus at least one shortcut edge is new. Removing M' from the augmented graph removes at most four original edges from G−D. As vertex connectivity five implies edge connectivity at least five, the resulting graph remains connected.

Sanders' five-edge case of the Lovász–Woodall conjecture states that five independent edges of a five-connected graph lie on a common cycle if deleting those edges leaves a connected graph. It gives a cycle through M'. Replace each shortcut in this cycle by its original path. This yields a simple cycle of G, because the path interiors are pairwise disjoint and were deleted in the compressed graph. The cycle includes all nine chosen H-edges. Yet Theorem 1's crossing identity and residual Hall constraint bound the number of H-edges on any cycle by eight. Contradiction. ∎

**Theorem 5.** No regular cycle-conformal bipartite graph of degree d≥10 has vertex connectivity nine.

Proof. Suppose it does, and fix any minimum separator S. Corollary 2 applied to a component W gives gaps four and five. Exchange colors if needed and choose X=W∩A with Y=N(X) and |Y|−|X|=4. All edges H=δ_G(X∪Y) meet S; specifically these are edges from S∩A to W∩B or S∩B, and from S∩B to vertices outside W∪S. By the cover argument in Theorem 1 and König, there is a matching M of size nine. Regularity gives

    |E(H)| = d(|Y|−|X|) = 4d.

In H−M every vertex of S has degree at most d−1 since M saturates S. Each vertex outside S has degree at most |S|=9≤d−1. Its maximum degree is therefore at most d−1. If its matching number were at most three, a vertex cover of at most three vertices would cover at most 3(d−1) edges. But

    |E(H−M)| = 4d−9 > 3(d−1),   4d−9 > 16

for d≥10. Thus it has a four-edge matching and satisfies Theorem 4, a contradiction. ∎

Combining Theorem 5 with the preceding author-level [eight-cut exclusion](eight-separator-closure-agent112.md) and [uniform regular gap theorem](regular-gap-relative-toughness-agent112.md), any noncomplete regular counterexample to Conjecture 1.4 must now satisfy d≥13 and 10≤κ(G)≤d−3. In particular the full degree-twelve case follows, without a graph-order bound. For irregular graphs Theorems 1, 2 and 4 are restrictions, not a general nine-cut exclusion. The next regular frontier is κ=10 (degree thirteen).

## Sources and proof status

* R. Häggkvist and C. Thomassen, “Circuits through specified edges”, Discrete Mathematics 41 (1982), 29–34, [DOI](https://doi.org/10.1016/0012-365X(82)90078-4). The independent-edge theorem used here is the k−1 case, not the general unresolved Lovász–Woodall conjecture.
* D. P. Sanders, “On circuits through five edges”, Discrete Mathematics 159 (1996), [DOI](https://doi.org/10.1016/S0012-365X(95)00079-C). We use the five-independent-edge case with an explicit connectivity check after removal of all five edges.
* Gorsky–Kuske, [arXiv:2602.07331v1](https://arxiv.org/abs/2602.07331), Conjectures 1.4–1.5.

The accompanying [Lean certificate](../sims/CutCompression5.lean) checks ten arithmetic sublemmas (Lean 4.36.0-rc2, only standard axioms); graph-theoretic arguments above are analytic and not claimed to be formally verified. External priority and independent review remain outstanding. No verified-original tally change.
