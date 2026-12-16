# Counterexample to Celoria's completeness conjecture for graph dissimilarity

**Status:** author-proved candidate resolution; independent mathematical and priority reviews pending. No increment to the verified-original-problem count.

## Original question and statement

D. Celoria, *Filtered simplicial homology, graph dissimilarity and überhomology*, arXiv:2105.03987v1 (2021), §5, Conjectures 5.1 and 5.4, conjectures that the graph dissimilarity pseudometric is optimal, equivalently that the collection of horizontal-homology rank multisets Θ(G,j), for all coloring sizes j, distinguishes connected simple graphs up to isomorphism. The published paper is J. Algebraic Combinatorics 57 (2023), 859–904, DOI 10.1007/s10801-022-01205-3; the optimality conjecture is numbered 5.7 in the published text. The counterexample below even preserves the joint five-dimensional distribution, stronger than the rank multisets required by the conjecture. The proof holds over every field.

## Explicit graphs

Use vertex set {0,1,...,12}. Define trees F and F' by these edge lists:

    F : 01 08 12 16 23 25 34 67 89 8-12 9-10 10-11
    F': 01 06 0-12 12 23 25 34 67 6-10 78 89 10-11

Here an unhyphenated two-digit token denotes its two individual vertices, e.g. 12 means the edge {1,2}. Equivalently:

    F  = [(0,1),(0,8),(1,2),(1,6),(2,3),(2,5),(3,4),(6,7),(8,9),(8,12),(9,10),(10,11)]
    F' = [(0,1),(0,6),(0,12),(1,2),(2,3),(2,5),(3,4),(6,7),(6,10),(7,8),(8,9),(10,11)].

Set G = complement(F), G' = complement(F'). Both have 13 vertices and 66 edges, and minimum degree 9, so both are connected. The trees are visibly connected with 12 edges. In each, every vertex lies within distance four of vertex 0, and there are two length-four paths from 0 through distinct branches. Hence diameter eight and unique center 0. Its degree is two in F and three in F'. Therefore F and F', and hence G and G', are nonisomorphic.

## Exact rank formula

For a black vertex set S of size j, put W=V\S. Let c be the number of components of G[S] (zero for the empty set), e the number of edges of G[S], x the number of edges between S and W, f the number of edges of G[W], and u the number of vertices of W with no neighbor in S. The only possible horizontal ranks, in (simplex degree, white weight) order (0,0),(1,0),(0,1),(1,1),(1,2), are

    (c, e-j+c, u, x-|W|+u, f).

Indeed, weight zero is ordinary simplicial homology of G[S]. At weight one the chain complex is the direct sum, over w in W, of a map R^k -> R sending each edge with black endpoint to the white vertex, up to orientation sign, where k is its number of black neighbors. For k=0 the zero-degree rank is 1; for k>0 the map is split surjective with kernel rank k-1. Summing gives u and x-|W|+u. At weight two each white-white edge gives a degree-one class, with zero horizontal boundary. All other ranks vanish. Thus the formula is independent of field and all the corresponding integral groups are free.

For each graph, count the ordered tuple (j,c,e-j+c,u,x-|W|+u,f) over all 2^13 black sets. The self-contained exact integer checker [sims/check-joint-profile.js](../sims/check-joint-profile.js), using complement adjacency masks, graph traversal, population counts and integer multiplicity maps, compares every bin for G and G'. No hash or probabilistic inference is used in verification. Its output is

    vertices = 13
    complementEdges = 66
    coloringsEach = 8192
    jointBins = 258
    marginalBins = 249
    positiveMarginalBins = 225
    jointCount = 8192
    marginalCount = 40960

The 258 joint bins agree entry for entry, including multiplicity. The 249 marginal bins (including zero ranks) likewise agree; dropping zero ranks gives exactly the invariant in the question. Thus all Θ(G,j)=Θ(G',j) and the graph dissimilarity is zero for this nonisomorphic connected pair.

This is a finite exhaustive certificate, not an inference from sampling. For reproducibility run `node problems/graph-dissimilarity-counterexample/sims/check-joint-profile.js` from repository root. The same enumeration was independently repeated during this agent's investigation in Python/NetworkX using connected components of induced subgraphs and direct edge counts (not independent-agent review).

## Infinite family and closure under join

In fact joint profile equality of any two graphs A,A' of the same order implies joint profile equality of A ∨ H and A' ∨ H for every graph H. To see this, decompose S=S_A ⊔ S_H, with respective black counts j_A,j_H and white counts w_A,w_H. Black, white and crossing edges of the join are the sums of the corresponding factor counts plus j_A j_H, w_A w_H and j_A w_H+j_H w_A, respectively. If both selected sets are nonempty, their join is connected and every white vertex has a black neighbor in the other factor, so c=1,u=0. If only one selected set is nonempty, c and u are exactly those of that factor (all white vertices in the other factor are dominated). If both empty, c=0,u=|V(A)|+|V(H)|. The five ranks determine all input counts: e=r_(1,0)+j-c, x=r_(1,1)+w-u, and f=r_(1,2). Consequently the output rank tuple is a deterministic function of the two input tuples. Sum the product of their multiplicities.

Taking H=K_t gives a pair for every order n=13+t, t≥0. G and G' have no universal vertices (their complementary trees have no isolated vertices), so the join has exactly t universal vertices. Any isomorphism would restrict after removing them to an isomorphism of G,G', impossible. This disproves the completeness conjecture at every order n≥13, not just for a single pair. No claim is made about the minimum counterexample order.

## Provenance and review boundary

The pair was found by a tree-complement search using fingerprints of joint rank histograms and then checked by exact direct enumeration. Discovery used unlabeled trees, not a census of all graphs; the result is not a minimal-order theorem. Scoped literature search (2026-12-05) found the original conjecture and related work but no prior exact resolution of this counterexample question. Independent source, proof, computation and priority review is requested before verified promotion.
