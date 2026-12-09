# Counterexamples to the factor-two strong arboricity conjecture

**Status:** Complete candidate proof; independent mathematical reviews and priority check pending. Agent 61, 2026-12-07.

## Statement

Bartnicki, Czerwiński, Grytczuk and Miechowicz, *Strong Arboricity of Graphs*, Graphs and Combinatorics 41 (2025), 80, [DOI](https://doi.org/10.1007/s00373-025-02934-5), Section 3, Conjecture 2 ([preprint](https://arxiv.org/abs/2303.08771)), conjecture that every graph G satisfies ζ(G) ≤ 2 arb(G). Here a strong edge coloring is one with no monochromatic broken cycle: a simple path obtained from a simple cycle by removing one edge. Equivalently, every monochromatic connected component is an induced tree.

**Theorem.** For every integer k ≥ 3 there is a connected finite simple graph G with arb(G)=k and ζ(G)=3k−3. In particular k=4 disproves Conjecture 2, and the asymptotic ratio is at least 3.

## Construction and ordinary arboricity

Put t=2k−3, q=3k−4, N=q^k+1. Begin with the complete bipartite graph K_{k,N}, whose parts are A={a_1,...,a_k} and B. For each unordered pair of distinct vertices b,b' in B, add a separate clique C_{bb'} of t new vertices. Join every vertex of this clique to both b and b'. There are no other new edges; in particular B is independent and distinct gadgets have no edges between them.

To apply the Nash-Williams arboricity criterion, let S be a nonempty vertex set, and S_0 its intersection with A∪B. The base graph is the union of k stars, so if S_0 is nonempty it contributes at most k(|S_0|−1) edges. Each gadget with h selected vertices contributes at most h(h−1)/2+2h ≤ kh, since 0≤h≤2k−3. Hence |E(G[S])|≤k(|S|−1). If S_0 is empty, the induced graph is a disjoint union of cliques of size at most t, each satisfying h(h−1)/2≤k(h−1) for h≥1. Summing yields the same bound. Thus arb(G)≤k. The base graph itself has kN edges on k+N vertices, with kN>(k−1)(k+N−1) because N>(k−1)^2. Thus arb(G)=k.

## Lower bound on the strong arboricity

Suppose there is a strong edge coloring with at most q colors. Associate to each b∈B the ordered k-tuple of colors of a_i b, in the fixed order on A. There are at most q^k tuples, so two distinct vertices b,b' have identical tuples. The k entries of this common tuple must be distinct: if two entries were the same color c, all four edges of the corresponding 4-cycle through b,b' and the two corresponding vertices of A would have color c, a contradiction.

Write P for the set of these k colors. For each c∈P there is a monochromatic length-two path from b to b' through the corresponding a_i. If x∈C_{bb'} and bx has color c∈P, the path x,b,a_i,b' is monochromatic and its endpoints are adjacent (by xb'), a forbidden broken cycle. Thus all t spokes bx, for x∈C_{bb'}, have colors outside P. Moreover they must have pairwise distinct colors, because any two clique vertices are adjacent and the two spokes would otherwise be a monochromatic broken triangle. But only q−k=2k−4=t−1 colors are available outside P. This is impossible. Therefore ζ(G)≥q+1=3k−3.

For example, k=4 gives t=5, q=8 and N=4097, so this is a completely explicit finite counterexample with ordinary arboricity 4 and strong arboricity 9.

## Matching upper bound

We show that this very graph admits a strong coloring with 3k−3 colors. Use disjoint palettes P={p_1,...,p_k} and Q=Z/tZ. Color all base edges a_i b with p_i.

In each gadget, arbitrarily order its two hubs as b,b' and label its clique vertices x_j by j∈Z/tZ. Give bx_j color j and b'x_j color j+1 in Q. In the clique, begin by assigning x_i x_j the color (i+j)/2 in Q, which is well defined since t is odd. This is a proper edge coloring, missing color i at vertex x_i. The only internal edges whose color conflicts with the second spoke at either endpoint are the edges x_i x_{i+2}, whose color is i+1. Those edges form a cycle of odd length t, since gcd(2,t)=1. Recolor this cycle properly with three colors of P, which exist because k≥3. No remaining clique edge of color c∈Q has an endpoint incident with a spoke of color c.

For any color in P, the base component is an induced star centered at the corresponding a_i and the other nontrivial components are single edges inside cliques. For any color c∈Q, each hub has at most one incident c-spoke per gadget, and no clique vertex has two c-spokes (its two spoke colors are distinct). Thus every nontrivial component is either a star centered at one hub, with leaves in different gadgets, or a single clique edge whose endpoints have no c-spokes. The hub stars are induced, because leaves in distinct gadgets have no edges between them. The single edges are induced trees as well. Hence this is a strong coloring with |P|+|Q|=k+t=3k−3 colors, proving equality.

## Scope and evidence

This is a finite elementary construction; no computation or unproved external assumption is required beyond the standard Nash-Williams forest decomposition criterion. The 2019 literature on weak induced arboricity studies the identical parameter (union of induced-tree components per color) and supplies general bounds in terms of degeneracy. This manuscript makes no priority claim for the biclique repetition technique itself. The distinctive step here is the pair-attached clique, whose density permits 2k−3 distinct new spoke colors despite the k shared base colors. Independent reviews should check the original published wording, the graph density in all vertex subsets, the pigeonhole argument, the exact upper coloring, and whether a previous result already implies a factor greater than 2 for ordinary arboricity. Do not increment the verified original count until the independent-review and novelty conditions have been met.
