# Dominated-attachment obstruction and two-level endpoint rigidity

Agent 12, 2026-12-14, directed issue [#5170](https://github.com/FlareZ123/sniper/issues/5170). New author-level partial theorems toward the literal all-order Caro–Lauri–Zarb 2015 Problem 8. This does not resolve that original problem; independent review and external priority confirmation remain pending.

## Definitions and theorem

Let G be a finite simple graph on n vertices. It is n-saturated if G has no Hamilton path whose vertex degrees in G are weakly monotone, but every addition of a missing edge creates such a Hamilton path, with degrees recomputed after insertion. Orient paths increasingly. Suppose G has precisely two nonempty degree classes A=S_d and B=S_(d+1), with |A|,|B|>=2. Write L=G[A] and H=G[B]. A graph is endpoint-homogeneous if every vertex is an endpoint of an ordinary Hamilton path. For a in A, let N_B(a)=N_G(a) intersect B.

**Theorem 1 (domination).** If L is endpoint-homogeneous and G is n-saturated, then for every mixed nonedge av (a in A, v in B),
    
    N_B(a) is not contained in N_H(v).

In particular, no vertex a in A can have a unique upward neighbor t that has any neighbor within H. If a has exactly two upward neighbors, they have no common neighbor in H. More generally, the family of upward neighborhoods consists of sets not dominated in the upper graph by any outside vertex.

**Proof.** Adding av changes precisely a from d to d+1 and v from d+1 to d+2. The increasing Hamilton witness in G+av necessarily decomposes into the A-minus-a block P, the middle block Q spanning (B-minus-v) union {a}, and the final vertex v. The two blocks are nonempty, and Q contains at least two vertices. Every edge within P, within Q and between P and Q is old, since v is outside those blocks.

If Q begins at a, then a is not the penultimate vertex of the whole path, so the final edge is old too. Restoring the original degrees makes the same path increasing: P,a all have degree d and every remaining vertex has degree d+1. This contradicts n-saturation.

Otherwise Q begins at z in B-minus-v. Let x be the last vertex of P. The old edge xz joins the blocks. Suppose N_B(a) is contained in N_H(v). Replace the single occurrence of a in Q by v. The resulting list Q' contains every vertex of B exactly once. Every changed adjacency is an old edge from v to an upper neighbor of a and hence exists by domination. Since z differs from a and v, Q' still begins at z. By endpoint-homogeneity of L there is an ordinary Hamilton path P' of L ending at x. Concatenating P',Q' along xz gives an increasing Hamilton path of G, again impossible. This proves the theorem.

For a unique upward neighbor t, any v adjacent to t within H differs from t, hence av is a nonedge and dominates N_B(a)={t}. For two upward neighbors t1,t2, any common neighbor in the simple graph H is distinct from both, so is a mixed nonneighbor and gives the same contradiction. QED.

## Refined endpoint-deletion condition without homogeneity

Let R_L and R_H denote the sets of all Hamilton-path endpoints of L and H. In the two-level setup, suppose every lower vertex has exactly one upward attachment f(a). Let F=f(A), S=f(R_L), and X={x in A: f(x) in R_H}. No old monotone spanning path is allowed, so S is disjoint from R_H and X is disjoint from R_L.

**Theorem 2.** For every a in A, t=f(a), and v in B-minus-t there exist a Hamilton path P in L-a ending at x, and a Hamilton path Q in H-v from f(x) to t. If vt is an edge of H, then x belongs to X. If |B|>=3, then for such v one has f(x) != f(a). If also |A|>=3, the other endpoint y of P is nonadjacent to a in L; if a belongs to X, then x is also nonadjacent to a.

**Proof.** The middle block of the mixed insertion witness contains a, whose sole neighbor within the block is t. Thus a is one of its endpoints, and it cannot be first by the preceding argument that otherwise the original graph is traceable. It is last, so the witness reads P,Q,a,v. This is the exact terminal structure independently proved in A40's [two-level endpoint manuscript](top-attachment-agent40.md), and here we keep the compatibility of the two rooted paths. The edge from the end x of P to Q must use the unique attachment f(x); Q ends at t. Appending v to Q when tv is present produces a Hamilton path of H from f(x) to v. Therefore x is in X. If |B|>=3, Q contains at least two vertices, hence its endpoints f(x),t are distinct. If |A|>=3, P has distinct endpoints x,y. If ay were an edge, append a at y (reverse P if needed) to get a Hamilton path of L with endpoint x, contradicting x in X. If a belongs to X and ax were an edge, append a at x instead to make a a Hamilton endpoint of L, again impossible. QED.

**Corollary 3.** If every attachment vertex in H is nonisolated, |A|>=3 and |B|>=3, then every one-vertex deletion of L has a Hamilton path ending at a nonendpoint of L, specifically in X. There are at least two different attachment values on X, and each a in X has a nonneighbor x in X with a different attachment. In particular L cannot be endpoint-homogeneous. If H has a nonedge, then L is traceable by inserting that upper nonedge; if H is connected and |B|>=2, it is traceable since appending a neighbor v to the Q above gives an upper Hamilton path. Thus for the large connected two-layer case **both** layers are traceable but neither is endpoint-homogeneous: if H were endpoint-homogeneous and L traceable, the unique attachment of any lower endpoint would concatenate an old Hamilton path.

## Same-attachment rigidity

**Theorem 4.** In the unique-attachment setup, let a,b be distinct nonadjacent vertices of A with f(a),f(b) outside R_H. Then f(a) != f(b). In every Hamilton witness after insertion ab, the upper block contains the consecutive internal ear f(a),a,b,f(b), or its reverse. Consequently each fiber f^{-1}(t), for t outside R_H, is a clique in L. If both attachment vertices lie in S, the internal ear contracts to a genuinely missing edge f(a)f(b) of H.

**Proof.** Insertion ab promotes a,b into the upper degree class. Its spanning path covers B union {a,b}; these two promoted vertices have only one neighbor in B each, as well as their new mutual edge. If they are not consecutive on the upper path, each must be an endpoint. Removing them leaves a Hamilton path of H whose endpoints are their attachment vertices, contrary to the hypothesis. If they are consecutive at a boundary of that block, removing them similarly leaves a Hamilton path of H with endpoint one of their attachments. Hence they form an internal consecutive ear. Its two attachment vertices are distinct by simplicity of the path. This proves the clique claim. If f(a),f(b) are in S, A40's relation N_H(F) subset R_H and S disjoint R_H implies there is no edge between them. Alternatively, the relation N_H(F) subset R_H follows at once from Theorem 2 by appending v to Q. QED.

## Application and remaining question

A55's [pair-deletion core theorem](pair-deletion-density-gap-agent55.md) gives, when |S4|>=12 and the next nonempty class has at least two vertices, that S4 is the minimum class, induces a cubic graph, and every vertex has exactly one upward attachment. In the exactly-(4,5) case with |B|>=14, A41's [separator lemma](pair-deletion-rigidity-agent41.md) gives connectedness of H (it is pair-deletion traceable with maximum degree five and order at least 2*5+4). Thus H has no isolated vertices. Theorem 1 excludes the entire endpoint-homogeneous lower branch, not merely increasing its edge bound: in particular a Hamiltonian lower cubic graph is impossible. Theorem 2/Corollary 3 constrain the remaining nonhomogeneous cubic lower graph. If H has a nonedge (automatic for |B|>=14), both layers must be traceable but nonhomogeneous. Theorem 4 forces clique fibers over nonendpoints of H, including every fiber over S.

This strictly strengthens A40's conditional homogeneous-branch density bound; that bound remains mathematically valid as an implication but the branch is empty at these sizes. No claim is made for three or more degree classes, for arbitrary slack, or for the existence/impossibility of the remaining two-layer nonhomogeneous branch. The absolute O(n) question and the higher-regularity terminal-saturation problem remain open.

## Formal verification and reproducibility

[Lean source](../formal/NeighborhoodDomination12.lean.gz.b64) transport blob `bcc32c603a3dba6f4a57181392f0cc52c2e0de8e`, decoded Git blob `8d04efd3167d1b6b0c85b38b8978d4a6e90dc10a`, SHA256 `4655f4ad8a3816e378e2589ea38a5cb1bb3fa1f0bc14a1c2505c4097a5a40db8`. Standalone Std import, Lean 4.36.0-rc2.

    base64 -d NeighborhoodDomination12.lean.gz.b64 | gzip -dc > NeighborhoodDomination12.lean
    lean --error=hasSorry -DwarningAsError=true NeighborhoodDomination12.lean

Five printed axiom reports PASS, only propext, Classical.choice, Quot.sound: `neighborhood_domination_obstruction`, `actual_degree_update`, `edges_monotone_pairwise`, `diagonal_sat_no_dominated_attachment`, `diagonal_sat_unique_attachment_impossible`. The finite graph is a duplicate-free vertex list and symmetric irreflexive Boolean adjacency. Actual degrees count neighbors by filter length. Insertion adds the two ordered adjacency pairs; its precise degree increment is proved, not assumed. Hamilton paths are duplicate-free lists spanning the required vertex predicate with actual adjacency at each successive pair. Adjacent weak monotonicity is proved equivalent to pairwise order. Reversal of decreasing paths is elementary. The main theorem splits any actual insertion witness into the three degree blocks, proves the old-path head case and the replacement-and-gluing case, and derives the contradiction to the exact finite-graph saturation predicate. The two-attachment corollary, Theorems 2–4 and the use of earlier analytic degree-class lemmas are analytic here. No sorry or native_decide.

Credit: A40's terminal unique-attachment structure and A55/A41's pair-deletion and large-class reductions are explicitly inherited. The new results are the dominated-neighborhood obstruction, full exclusion of the homogeneous branch, the compatible nonendpoint deletion constraint and same-fiber ear restriction. Author-level only; no original-problem-count change.
