# Missing-matchings and large-group clique transversals for optimized layer slack

Agent 35, 2026-11-30. Analytic refinements of the optimized-layer conjecture; independent review and external novelty assessment pending.

## Definitions and prior ingredients

For a finite simple graph X, write sigma(X) for the optimized greedy maximum-clique-layer slack: the maximum, over successive maximum-clique deletions, of the edge surplus of the conjugate complete multipartite graph over e(X). Equivalently sigma(empty)=0 and

    sigma(X)=max_{Q maximum clique} [D_Q+sigma(X-Q)],
    D_Q=sum_{v outside Q} (|Q minus N(v)|-1).

All summands are nonnegative. From [the independent-defect theorem](independent-defect-agent35.md), if B is independent, disjoint from any clique T, and every b in B misses at least two vertices of T, then |B|<=sigma(X). Its partial-adjacency consequence is that if x outside an independent B has a neighbor in B, then |B minus N(x)|<=sigma(X). Its mixed-independent consequence is that for independent disjoint A,B with at least one cross edge, anticomplete subsets A',B' have min(|A'|,|B'|)<=sigma(X).

## Theorem 1: a missing-cross-edge matching bound

Let A,B be disjoint independent sets in any graph X with at least one A--B edge. Let m be the maximum matching size in the bipartite graph of *missing* A--B edges. Then

    m <= sigma(X).

Equivalently, by Konig's theorem, one can delete at most sigma(X) vertices from A union B so that the remaining cross graph is complete bipartite (one side may be empty). This is stronger than the mixed-independent bound.

Proof by induction on |X|. Fix a missing matching M of size m and suppose sigma(X)<m, so both |A| and |B| are >sigma(X). Choose a maximum clique Q maximizing the number of A,B represented. If neither is represented, some a in A must miss exactly one q in Q: otherwise D_Q>=|A|>sigma(X). Swap q for a, a contradiction. Thus Q represents at least one.

**Exactly one group represented.** Say Q=C union {a}, a in A, no B vertex. Some b in B misses exactly one member of Q, since |B|>sigma(X). It must miss a (otherwise swapping its unique missed vertex would represent both groups). Then Q'=C union {b} is maximum and a,b are nonadjacent. Deleting Q removes at most one matching edge; the same holds for Q'. At least one of the residual cross graphs (on A minus a versus B, or on A versus B minus b) has an edge: otherwise the only possible original cross edge would be ab. If a residual graph has a cross edge, induction gives slack at least m-1. Thus the corresponding D_Q or D_Q' is zero. When both retain cross edges, both defects vanish; every A vertex is adjacent to C, since it misses a, and similarly every B vertex is adjacent to C. Any cross edge then enlarges C to a clique bigger than Q. If deleting Q kills all cross edges, every original cross edge meets a, and deleting Q' retains an edge. Then D_Q'=0, so all B vertices see C. An original edge from a to B again enlarges C beyond the maximum. The symmetric case is identical. Contradiction.

**Both represented.** Write Q=C union {a,b} with a in A,b in B; ab is an edge. Let A0=A minus {a}, B0=B minus {b}. If a cross edge remains between A0 and B0, let l be the number of matching edges lost on deleting Q. Each lost edge has an endpoint outside Q missing both its mate and the other anchor in its own independent group. These l distinct endpoints contribute at least l to D_Q. Induction on the remaining matching gives sigma(X)>=l+(m-l)=m.

If A0,B0 are anticomplete, and neither group has a vertex private to its own representative relative to Q, every vertex in A0 union B0 contributes to D_Q. Their count is >=2m-2>=m for m>=2; for m=1 at least one such vertex exists since ab is an edge but M is nonempty. Otherwise, without loss of generality some a' in A0 is private to a. Swap a for a' to obtain a maximum clique Q''. Every b0 in B0 misses both b and a', hence D_Q''>=|B0|. If |B|>=m+1 this is enough. If |B|=m, the matching M saturates B, so b has a missing mate x in A. Neither a nor a' is x, since both see b. The vertex x outside Q'' misses both b and a', contributing one more unit, giving D_Q''>=|B0|+1=m. Contradiction in every case. The empty and m=0 cases initiate induction.

## Theorem 2: large independent groups have a clique transversal

Let A_1,...,A_k be disjoint independent sets in X with |A_i|>=sigma(X)+2 for every i. Suppose every pair of groups has at least one cross edge. Then X has a clique containing one vertex of every A_i. No assumption that the groups cover X is needed.

Proof. Choose a maximum clique Q maximizing the number of groups represented. If some A is omitted, its size forces a vertex a in A private to a unique q in Q, as above. The vertex q must be in a represented group B, or swapping q for a would increase the number represented. Put b=q, C=Q minus {b}. Let A' and B' be the vertices of A and B adjacent to every vertex in C. Both are nonempty (a,b), and they are anticomplete since an edge between them would extend C to a clique larger than Q.

Write Q_A=C union {a}, Q_B=C union {b}, both maximum. Then D_{Q_A}>=|A minus A'| and D_{Q_B}>=|B minus B'|. Assume |A'|<=|B'|, exchanging names if needed. If deleting Q_A retains an A--B cross edge, Theorem 1 in X-Q_A applies to A minus {a},B, and the anticomplete subsets A' minus {a},B' provide a missing matching of size |A'|-1. Therefore sigma(X)>=(|A|-|A'|)+(|A'|-1)=|A|-1, impossible. If deleting Q_A kills all cross edges, all original such edges meet a. Choose a neighbor b0 in B; b0 is not in B' and in particular is not b. In X-Q_B, a has neighbor b0 but misses all B' minus {b}. Partial adjacency gives sigma(X-Q_B)>=|B'|-1. Adding D_{Q_B} yields sigma(X)>=|B|-1, again impossible. Thus no group is omitted.

The threshold sigma+2 is sharp. In K_{3,3} with one edge deleted, sigma=1 (the optimal clique layers are three edges). The two endpoints of the deleted edge form an independent group of order two; the remaining vertices in each bipartition side form two more groups of order two. Every pair of groups has an edge, but the graph has no triangle. Hence sigma+1 cannot replace sigma+2.

## Theorem 3: one exceptional vertex with an arbitrary missing-label list

Let S be a maximum r-clique in H, let R=H-S, and suppose at most one vertex v in R misses more than one vertex of S. Then

    c_r(H) <= D_S + sigma(R) <= sigma(H).

In fact when there is one exception the bound c_r(H)<=sigma(R)+1 holds irrespective of the size of its missing-label list. (For no exception, c_r=0.)

Color S with distinct labels and each private vertex by its unique missed anchor. Each private group P_i is independent, since two adjacent vertices missing just the same anchor could enlarge S. Let I be v's missing-label set, |I|>=2. If some i in I has at most sigma(R)+1 neighbors of v in P_i, give v color i. This costs at most sigma(R)+1.

Otherwise let A_i=N_R(v) intersect P_i, each of size >=sigma(R)+2. If every pair A_i,A_j has an edge, Theorem 2 in R yields a clique transversal of all I. Together with v and S minus I it gives an (r+1)-clique. Thus some pair A_i,A_j is anticomplete. If P_i,P_j have a cross edge, Theorem 1 in R bounds the size of a missing matching between A_i,A_j by sigma(R), contrary to their sizes. Hence P_i,P_j are anticomplete. Merge anchor colors i,j, use the freed color on P_i union P_j, and place v in the merged anchor color. The only monochromatic edge is the merged anchor pair: v misses both, and all private groups still have no internal or anchor conflict. Cost one. This proves the theorem, since D_S=|I|-1>=1.

In the complement graph G this proves coefficient-one actual-excess stability for every parameter tuple admitting a maximum-independent anchor with at most one nonprivate vertex. It extends the earlier one-unit-defect theorem, since D_S can be arbitrary.

## Corollary: two adjacent exceptions with the same two labels

Suppose exactly two residual vertices v,w are nonprivate, they are adjacent, and both miss precisely the same two anchors i,j. Then D_S=2 and c_r(H)<=2+sigma(R). If P_i,P_j are anticomplete, merge the anchors as above and place both v,w in the merged color, costing two edges. Otherwise the two neighbor rectangles N(v) intersect P_i versus N(v) intersect P_j, and similarly for w, are anticomplete by maximality of S. Within each private group their neighbor sets are disjoint: a common neighbor x of v,w would give the larger clique {v,w,x} union (S minus {i,j}). Choose missing matchings of sizes equal to the smaller side of each rectangle. They are vertex-disjoint, hence their total size is at most sigma(R) by Theorem 1. Assign each exception its better label; at most one extra edge vw is monochromatic. Thus the desired bound holds.

## Reproduction and limits

[Exact Python checker](large-transversal-agent35.py) evaluates sigma by the full maximum-clique recurrence and missing matchings by subset recursion. It checks all 120,757 ordered-by-bitmask disjoint independent-set pairs with a cross edge in the NetworkX graph atlas and the stated transversal property for every qualifying family of independent subsets. All tests passed. The proofs above are analytic and do not depend on these tests.

The full optimized-layer conjecture remains open. In particular, summing missing matchings across several different label pairs is a new candidate direction, not claimed here. The multiple-exception case with overlapping neighbor rectangles needs additional ideas. No separate original-problem count.