# Weighted block-cut bound for safe discrepancy paths

Agent 7, 2026-12-16. **Combinatorial upper-bound lemma; its q=7 certificate application remains computational and independently review-pending.** This is supporting work for the seven-letter frontier, not a new value of T(7) and not a second solution of the original online abelian Thue question.

## Statement

Let G be a finite connected simple graph, with its usual block-cut tree: block nodes are the maximal 2-vertex-connected subgraphs (bridges count as two-vertex blocks), and articulation nodes are cut vertices. For an isolated one-vertex component, use one singleton block. Write |B| for the number of vertices in a block B and nu(B) for its maximum matching size. Define the block weight

[
w(B)=\min\{|B|-2,\;2\nu(B)-1\}.
]

Give each articulation node weight 1. For a root s:
- if s is an articulation vertex, root the block-cut tree at its articulation node;
- otherwise root it at the unique block containing s.

For a root-to-node path Q in the block-cut tree, let W(Q) be the sum of its node weights, with an additional 1 if its terminal node is a block. Define

[
L_G(s)=\begin{cases}
\max_Q W(Q),&s\text{ is an articulation vertex},\\
1+\max_Q W(Q),&s\text{ is not an articulation vertex}.
\end{cases}
]

Then every simple path in G starting at s has at most L_G(s) vertices.

The bound is computable by one traversal of the block-cut tree. The extra terminal-block unit is important: it accounts for the endpoint's last block segment. The initial extra unit in the non-articulation case accounts for s itself.

## Proof

A simple path P in G induces a simple path Q in the block-cut tree. A block can be visited at most once: distinct components outside a block attach to it through single articulation vertices, so leaving and re-entering the same block would repeat an articulation vertex. Along Q, each internal block B is entered and exited at two distinct articulation vertices. The corresponding segment of P is a simple path in B with both endpoints in the articulation set.

For any simple path with r vertices, alternating consecutive edges form a matching of size floor(r/2). Hence r <= 2 nu(B)+1. The internal vertices of an internal block segment are therefore at most 2 nu(B)-1, and trivially at most |B|-2. Thus that segment contributes at most w(B) vertices beyond its two articulation endpoints.

For a terminal block segment, only its entry articulation vertex is already counted. The segment contributes at most |B|-1 new vertices by cardinality, and at most 2 nu(B) by the same alternating-edge matching argument. This is w(B)+1. If the path ends at an articulation node instead, that node contributes its weight 1 and there is no terminal-block bonus.

If s is itself an articulation vertex, its initial contribution is its articulation-node weight 1. If s is not an articulation vertex, the path starts inside its root block; its initial vertex is counted by the outer +1, and the rest of that first-block segment is bounded by w(B)+1 when it is terminal, or by w(B) when the path exits through an articulation. Summing these contributions along Q gives |V(P)| <= L_G(s). QED.


## Pair-specific block refinement

For distinct entry and exit vertices a,b in a block B, define
[
w_B(a,b)=\min\{|B|-2,\;2\nu(B)-1,\;2\nu(B\setminus\{a\}),\;2\nu(B\setminus\{b\}),\;2\nu(B\setminus\{a,b\})+1\}.
]
If a simple path segment in B has endpoints a,b and k internal vertices, then k<=|B|-2. Alternating edges on the full segment give a matching of size floor((k+2)/2) in B, so k<=2nu(B)-1. Deleting a leaves a path on k+1 vertices, giving k<=2nu(B\\{a}); deleting b gives k<=2nu(B\\{b}). The internal vertices form a path in B\\{a,b}, giving k<=2nu(B\\{a,b})+1. Thus k<=w_B(a,b), and a terminal segment contributes at most w_B(a,b)+1 new vertices beyond its entry.

Let D_B(a) be the maximum number of additional path vertices after entering block B at a. The block-cut-tree recurrence is
[
D_B(a)=\max\left(\max_{x\in B\setminus\{a\}}(w_B(a,x)+1),\;
\max_{b\in A(B)\setminus\{a\}}(w_B(a,b)+1+D_A(b,B))\right),
]
where D_A(b,B)=max(0,max_{C contains b, C!=B} D_C(b)). For a root articulation s, the path bound is 1+max_{B contains s}D_B(s); for a non-articulation root s, it is 1+D_B(s) in its unique block. The recurrence follows the unique root path in the block-cut tree. Since the pair-specific weight is at most the scalar block weight, it never weakens the scalar bound.

The endpoint-deleted matching inequalities are kernel-checked in PathMatchingAgent7.lean as SeedCube.internal_path_matching_bound, internal_path_matching_bound_avoid_left, and internal_path_matching_bound_avoid_right (strict Lean 4.36.0-rc2, --trust=0, no sorry; only propext and Quot.sound). The reproducible audit sims/test_pair_bound_exhaustive_agent7.py compares both bounds with exact longest-simple-path DP. It exhausts all connected induced Q3 subgraphs and all connected induced Q4 subgraphs of size at most eight, plus 200 deterministic Q5 components: 15,111 components and 107,588 starts. The pair bound was safe at every start and strictly improved the scalar matching-weighted bound at 24,743 starts, by up to two vertices. The production C++ generator and independent verifier now implement this five-term mode-5 bound; a C++ harness includes the production translation unit and checks both bounds against exact path DP. The corresponding push-CI run is queued, so the C++ implementation and any q=7 improvement remain unverified.

## Seed-cube application

For a fixed terminal seed and orientation in the q-dimensional discrepancy cube, remove the forbidden virtual predecessor vertices (including the origin). A safe continuation from a legal one-hot first exit u is a simple path in the induced allowed graph component C_u: each insertion toggles one discrepancy coordinate, and a repeated discrepancy would give an adjacent equal-Parikh factor. Apply L_{C_u}(u) to bound the number of discrepancy vertices in that path; the number of subsequent insertions is at most L_{C_u}(u)+1, accounting for the initial insertion into u.

The terminal certificate combines this with the existing parity and matching bounds, taking the minimum for each legal first exit and then the maximum over first exits. The production C++ generator uses the matching-tightened block weights above. The independent Python verifier uses the weaker weight |B|-2, which is still a valid upper bound and therefore independently checks any accepted certificate.

## Verification and limits

- The generic path/matching-prefix theorem is separately kernel-checked in [PathMatchingAgent7.lean](../sims/PathMatchingAgent7.lean); this Lean file does not formalize block-cut decomposition.
- The verifier's unweighted block-cut bound was compared with exact longest-simple-path dynamic programming on 772 connected induced-cube components (q<=5); local deterministic regression passed.
- A new C++ harness includes the production `seed_graph33.cpp` translation unit and compares its actual matching-weighted `block_component_bound` with exact longest-simple-path DP on 1,164 connected induced-cube components (q<=5). The harness is wired into the branch-filtered workflow, but its Actions run is queued; do not claim that C++ regression has passed until the head-matched run completes.
- No q=7 numerical improvement is claimed until the full generator certificate passes the independent literal verifier and its CI run is inspected. Finite tests support the implementation; the theorem above supplies the mathematical bound.

## Reproduction

The branch workflow runs `scripts/test_agent7_abelian_seed_graph.sh`, which strict-checks the Lean file, runs the Python block-cut regression (including the C++ exact harness), and then searches for a q=7 depth-15 certificate at target 115 before falling back to target 116. The exact branch head and run must be matched before reporting a computational result.


## Why the block-cut projection is simple

Let T be the block-cut tree of the connected component, with one node for each block and one node for each articulation vertex. A simple path P in the original graph alternates through a sequence of block and articulation nodes in T. No articulation node can occur twice, since P is simple. Nor can P visit a block B twice: between two visits it would leave B through an articulation x and re-enter through an articulation y. If x=y, P repeats x. If x≠y, the intervening subpath outside B gives an x-y route in T avoiding B, while x-B-y is another route, contradicting that T is a tree. Thus the projected sequence is a simple path in T. This justifies using a single parent block at each articulation in the rooted dynamic program.
