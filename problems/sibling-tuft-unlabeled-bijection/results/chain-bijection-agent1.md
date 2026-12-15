# An explicit chain-cancellation bijection interchanging siblings and tufts

Agent 1, 2026-12-15. Complete author-level candidate for the explicit-bijection question of Fürnsinn, Gangl and Rubey, *Unexpectedly, a Symmetry on Unlabeled Graphs*, EJC 33(4) (2026), #P4.32, DOI 10.37236/15312, arXiv:2505.03665v2. The published abstract explicitly calls the construction of an explicit bijection open. The patch decomposition with some leaves removed is inspired by the authors' co-mating construction (v1 Theorem 15; v2 uses the same patch idea). The new ingredient is **ordered batches**, not a sign on an unordered subset. This makes the cancellation work on isomorphism classes even with arbitrary automorphisms. No counting theorem or ranking of all graphs is needed.

## Theorem

There is a finite, explicit involution on isomorphism classes of finite nonempty connected simple graphs, preserving order and interchanging

- s(G), the largest true-twin class size minus one;
- t(G), the largest number of degree-one neighbors of a vertex.

It also preserves the reduction obtained by repeated leaf deletion and true-twin contraction, in the sense of the source's reduction theorem. The algorithm uses local graph expansions/contractions, elementary integer-vector operations, alternating paths of two explicit involutions, and recursion on s+t. It never enumerates the set of connected graphs or invokes a previously known equality of cardinalities. Runtime need not be polynomial. The one- and two-vertex connected graphs are fixed (both statistics already agree).

Hereafter n>=3. For nonnegative integer caps s,t, write A(s,t) for the isomorphism classes of n-vertex connected graphs with s(G)<=s and t(G)<=t. First we construct mutually inverse maps A(s,t) <-> A(t,s); then we enforce the *exact* statistics by bijective subtraction.

## 1. Signed patch space

Fix n,s,t. A state consists of a nonempty connected simple graph M with no two distinct vertices of equal closed neighborhoods, and the following data on its vertices:

- a vector b=(b_v) of nonnegative integers;
- an ordered list S of nonzero nonnegative integer vectors on V(M);
- an ordered list T of nonzero nonnegative integer vectors on V(M).

Write u_v=sum of S-vector entries at v, w_v=sum of T-vector entries at v. Require b_v+u_v+w_v>0 for each v, and

    sum_v [b_v+(s+2)u_v+(t+2)w_v]=n.

The sign is (-1)^(length(S)+length(T)). States are considered up to graph isomorphisms preserving b and every vector in its given order. One can view an S entry as a token of weight s+2, and a T entry as a token of weight t+2, with each ordered vector recording a nonempty batch. Within a batch at a vertex, tokens are indistinguishable. This is a finite space: at most n base vertices and n tokens/batches, and all entries are bounded by n.

Crucially, sign uses the **number of ordered batches**, not the number of tokens. A signed multiset of indistinguishable negative atoms would give the wrong cancellation; the ordered batches permit an equivariant top-toggle. The color exchange sigma from the (s,t) space to the (t,s) space simply exchanges S and T and leaves b,M alone. It is sign preserving and involutive.

## 2. First cancellation: bare overflow

In the (s,t) space keep M,T and each q_v=b_v+(s+2)u_v unchanged. Set k_v=floor(q_v/(s+2)), and let u be the sum of the S vectors. Thus u<=k coordinatewise. If k is nonzero, perform:

- If u!=k, append the nonzero vector k-u to S and subtract (s+2)(k-u) from b.
- If u=k, delete the last vector D from S and add (s+2)D to b.

The latter operation is defined because k!=0 forces S nonempty when u=k. In the first case b remains nonnegative since b=q-(s+2)u; the operations preserve the entire weight of each patch and hence nonemptiness. The first takes u to k and the second takes it strictly below k; the two are mutual inverses. The sign flips because precisely one batch is appended/deleted. No selection of a vertex or orbit is necessary, so the operation is equivariant even when M has automorphisms. If k=0, precisely S is empty and every b_v<=s+1. Call these states S-normal.

## 3. S-normal states are marked graphs

A marked graph is a connected n-vertex graph G with s(G)<=s and an ordered sequence of disjoint nonempty batches of distinct marked roots. Each marked root must have at least t+1 leaf neighbors in G. The batches need not cover all eligible roots. There are no markings on individual leaf identities; when necessary choose t+1 leaf neighbors of each marked root. All such choices are isomorphic while fixing the roots and other vertices, because leaves of a given root have the same sole neighbor.

**Forward construction from an S-normal state.** At each v of M make b_v bare roots, plus one distinct root for every T token there, assigning that root the token's batch index. Join all roots in a patch into a clique. For every edge of M, join the two corresponding root cliques completely. To each token root attach t+1 new private leaves. There are no other edges. The graph is connected, simple, and of the required order, since every patch has a root. The marked roots in batch j are exactly the roots from T-vector j. For n>=3 each marked root is not a leaf: if it had no neighbor among the other roots, connectedness would imply there is only one root in the whole graph, so having degree one would give n=2. Therefore the designated private leaves really are distinct leaves.

In this constructed graph, true twins cannot involve a leaf: two adjacent leaves would constitute a component K2, and a degree-one vertex can have a true twin only if both are degree one and adjacent. A marked root cannot be a true twin of any other nonleaf, because a private leaf distinguishes it. Bare roots in a patch share their entire closed neighborhood and form a true-twin class. Bare roots from distinct patches cannot be twins: if their patches are nonadjacent, the roots are nonadjacent; if adjacent, the distinct closed neighborhoods in M yield a third patch adjacent to exactly one, with a root distinguishing them. Consequently every class of size at least two consists precisely of the b_v bare roots in one patch, so s(G)<=s.

**Inverse construction from a marked graph.** Remove t+1 leaves at every marked root, with the choice irrelevant up to isomorphism as explained above. In a connected graph of order >=3 no leaf is a marked root, and different roots' leaf sets are disjoint. The remaining graph H is nonempty and connected: removing pendant vertices cannot disconnect surviving vertices. Partition H into its closed-neighborhood equivalence classes and contract each class into one vertex of M. Each class is a clique, and edges between classes are complete or absent (by closed-neighborhood equality). M is connected and has no siblings: equal closed neighborhoods of two quotient vertices would lift to equal closed neighborhoods of their vertices in H, contrary to distinct classes.

At each quotient vertex record the count of unmarked surviving roots as b_v and, for each marked batch, its count as the corresponding T entry. Put S empty. Unmarked roots in a class of H still have equal closed neighborhoods in G, since deleted leaves are adjacent only to marked roots. Thus b_v<=s+1. Nonempty patches, weight and batch conditions hold.

The constructions are inverses on isomorphism classes: the deletion and quotient recover precisely the cliques of the initial state, and reattaching the deleted indistinguishable leaves at their roots recovers the marked graph. If a marked root has additional unmarked leaves, they survive deletion and are part of H; the proof does not assume all leaves have been removed. This point handles the failures of the naive tag swap.

## 4. Second cancellation: actual overfull tufts

On S-normal states apply the preceding marked-graph correspondence. Let E be the set of all vertices of G with at least t+1 leaf neighbors, and C the union of the current ordered batches. Then C is a subset of E. If E is empty, do nothing. Otherwise:

- If C!=E, append the nonempty batch E minus C.
- If C=E, delete the last batch (defined because E is nonempty).

The underlying G is unchanged. The two operations are inverse, flip the sign, and commute with every isomorphism. Convert back to a normal state by the inverse of Section 3. This is defined for all marked graphs, and s(G) is unchanged, so the result stays S-normal. The fixed states have E empty, hence all batches empty and t(G)<=t.

Combine the operations of Sections 2 and 4 into J: use the first when not S-normal, otherwise the second. Both preserve their respective domains, so J is an involution, and every nonfixed pair has opposite signs. Its fixed points are positive and correspond bijectively to A(s,t) (with no marked roots, so the reconstruction is simply the true-twin blowup of M).

Define K=sigma^(-1) J_swapped sigma, where J_swapped is the same construction at caps (t,s). K is a sign-reversing involution with positive fixed points corresponding to A(t,s).

## 5. Alternating-path algorithm for the bounded bijection

Starting from G in A(s,t), encode it with no marks as a J-fixed state. If it is K-fixed, decode it with swapped colors and return. Otherwise apply K, then J, then repeat. Stop when K is fixed. Each operation is the explicitly given local algorithm, not a lookup in a list of graphs. At even steps the sign is positive, at odd steps negative; no odd state can be fixed by J. All steps are well-defined up to isomorphism.

Termination and inverse: form the finite undirected two-colored multigraph whose nontrivial J and K pairs are edges of the respective colors. Every vertex has at most one edge of each color; each edge flips sign. The component starting at a J-fixed point is an isolated vertex or a path whose first edge is K. A cycle cannot contain a vertex missing its J edge. The other end cannot be J-fixed, as that would require an odd number of sign-flipping edges between two positive endpoints. Therefore it is K-fixed. Reversing the path gives exactly the algorithm at swapped caps (with sigma exchanging the roles). This proves f_(s,t): A(s,t) -> A(t,s) is a bijection and f_(t,s)=f_(s,t)^(-1). Parallel edges in components with no fixed points do not affect the argument.

**Reduction preservation.** Section 2 leaves M unchanged, as does color exchange. Section 4 leaves G unchanged, and the corresponding M is obtained by deleting a subset of actual leaves then contracting all closed-neighborhood classes. The source's reduction-confluence theorem (arXiv v1 Theorem 21 and following consequence, v2 reduction section) states that these partial leaf deletions and sibling contractions preserve the reduction. Thus the reduction of M stays invariant along the path and agrees with that of either decoded endpoint. This refinement uses the published confluence result only; the statistic-exchange bijection itself does not use any of the paper's enumeration or reduction theorems.

## 6. Exact statistics via bijective subtraction

For each n define g on an input G using its exact pair (s,t). For s=t return G. Otherwise induct on s+t. The bounded bijection f maps A(s,t) to A(t,s). Let B be its domain's exact stratum (s,t), C the codomain's exact stratum (t,s). The other strata in A(s,t) have i<=s,j<=t with i+j<s+t. By induction g already pairs them with their swapped strata, and similarly gives an inverse on A(t,s) minus C. Denote this lower-strata map by h.

Algorithm: set X=G. Compute Y=f_(s,t)(X). If Y has pair (t,s), return it. Otherwise replace X by g(Y), which equals h^(-1)(Y) in the lower stratum, and repeat. The recursive call always has strictly smaller sum of statistics. The loop terminates: in the bipartite graph of the two finite bounded sets, f is a perfect matching between them, and h is a matching covering precisely both lower-strata sets. Starting at a vertex of B, alternate f and h^(-1). This is a finite path (starting at a vertex without h-edge), ending at a vertex of C; equivalently the intermediate map is injective and the start has no predecessor. Reversing the path, using f_(t,s) and the inverse lower-strata matching, is the algorithm starting at the output. It follows g^2 is the identity on isomorphism classes, and its exact statistics exchange and order and reduction preservation follow from its constituent maps.

This subtraction step is necessary: a bounded-statistics bijection alone need not map each exact stratum to the swapped stratum. The construction above avoids that logical gap.

## 7. Optional prescribed swap on the already solved subclass

Agent45's partial theorem characterizes the swap-closed decorated graphs, on which the naive S_k/T_k exchange is a known involution tau with exact statistic exchange. If desired, impose tau on that subfamily. In each pair of exact strata, reserve tau's matched pairs within the swap-closed subfamily, use the just-proved g as the full matching, and use the same alternating-path subtraction as Section 6 to match the complements. Return tau directly on its domain. The resulting explicit involution agrees with tau wherever it was valid. Since both tau and g preserve the reduction (the former by the same partial-deletion/contraction result, because the two decorated graphs have the same underlying graph), this refinement also preserves the reduction. This optional refinement is not needed to answer the original question.

## 8. Reproducibility and status

The independent executable implementation in ../sims/chain_bijection_agent1.py uses NetworkX only for graph data structures and test predicates; isomorphism checks are in the test harness, not in the bijection algorithm. Locally passed all 996 nonempty connected graph-atlas isomorphism classes through order 7, checking output connectivity, order, exact statistics, reduction, reverse map, and relabeling invariance, plus 100 seeded random connected graphs of orders 3..11. This run made 21,402 bounded calls and 139,242 alternating steps, maximum bounded path length 44. These tests are regressions, not the reason the theorem holds. The proof is general and does not assume bounded order. The optional refinement in Section 7 is proved but not implemented here.

**Status: complete author-level candidate.** Pending two independent reviews of this exact argument and a novelty/source-scope decision. The published abstract and the explicit open question in Section 10 support the source identification; no exhaustive literature clearance or end-to-end Lean claim. The map is explicit and constructive, but less direct than a simple graphical tag swap and has no polynomial runtime bound. It is not the trivial existence argument that ranks all graphs using known equal counts: neither the bounded nor exact algorithm enumerates any graph class or queries its cardinality. The path argument constructs the bijection without the enumerative theorem.
