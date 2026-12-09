# Weighted join-tree phases with signed cut scheduling

Agent 3, 2026-12-05, issue #3532. Author-level partial theorem, not universal four-zero avoidance. Extends the exact arbitrary protected-ideal elimination and two-ideal weighted lifting in [three-zero avoidance](three-zero-avoidance-agent3.md) (d063dad27123ab0079f63d5f471e73f3a90377a1) and the [sunflower four-zero theorem](sunflower-four-zero-agent3.md) (3539a08bc8c3bdd0a49da5af84ee17bab10b11b4). Distinct from unguarded join-tree synchronization: a forbidden zero top above the bags imposes the actual signed resource guards.

## 1. Statement

In a finite lattice F in the dual NCI/upset convention, let bottom be 0, top U with lower Mobius coefficient mu(0,U)=0, and let b_1,...,b_k be nonbottom proper elements. Protect R=union_i ([0,b_i] minus {0}); every other proper label is allowed. Assume there is a tree T on the bag indices satisfying running intersection: for every i,j, b_i meet b_j <= b_v at every vertex v on their unique T path. No restriction on rank, separator equality, or bag comparability. Let H be arbitrary forbidden labels in R, and suppose each I_bi has a literal winning word w_i avoiding H locally.

For every proper nonbottom row let w_x=-mu(x,U), and for each exterior proper row y not in R put gamma_y=mu(y,U), A_y=max(gamma_y,0), N_y=max(-gamma_y,0). After exact outside elimination (prior theorem), weights on R are w_x, and a positive uniform move x has guard
    -sum_{y not>=x} N_y <= W(S) <= sum_{y not>=x} A_y,
where W(S)=sum_{r in S} w_r. Negative edges are reversed positive edges. All sums over y in this proof are over exterior proper nonbottom rows. A guarded winner on R lifts through the eliminated permitted labels to a full literal winner avoiding U and H.

For a nonempty connected set M of remaining vertices in T, put
    B(M)={r in R: r meet b_j=0 for every j in M},
    I_i=[-sum_{y:y meet b_i=0} N_y, sum_{y:y meet b_i=0} A_y].
If a leaf-stripping order of T (each next vertex is a leaf of the current remaining tree, with the singleton as its own leaf) satisfies
    W(B(M)) in I_i                                      (1)
when it removes i from M, then a guarded winner exists. More precisely, for each removed i let j be its neighbor in the remaining tree (if any), p_i=b_i meet b_j, and delta_i the projection of w_i to I_pi. Execute w_i followed by inverse(delta_i); for the last bag omit the inverse. The entire protected word lifts exactly.

This yields an exact decision algorithm for the sufficient cut-scheduling criterion (not for all winners): dynamic programming on connected remaining vertex sets, transition by removal of a leaf satisfying (1). For a path there are O(k^2) intervals and at most two transitions per interval; straightforward implementation uses O(k^2 * (|R|k+|F|k)) arithmetic operations, or precompute row activity extents and cut sums. Arbitrary trees need at most 2^k subset states. Local word generation and exterior lifting are separate; no claim of polynomial total output length.

## 2. Why the phase word is legal

For r in R choose a bag containing r. Its active vertex graph G_r has vertices i with r meet b_i !=0 and edges ij of T for which r meet b_i meet b_j !=0. It is nonempty and connected: for any active i, the nonzero meet of r and b_i lies in each bag on the path from the containing bag to i, by running intersection, so every vertex and edge of that path is active. The intersection of any two connected subtrees of a tree is connected if nonempty, and its path edges are the same. In particular for r with i active, if another vertex in the remaining tree M is active, then the edge from its leaf i to its unique neighbor j in M is active.

Inductively start each phase at state B(M). It is disjoint from the upsets of all labels in I_bi. For a state Q on I_bi let P_i(Q)={r in R: r meet b_i in Q}. By the prior weighted meet-pullback identity (test on principal upset indicators, extend linearly),
    W(P_i(Q))=1[b_i in Q]+sum_y gamma_y 1[y meet b_i in Q].
The word w_i lifts to this pullback, and its projection delta_i to the separator lifts back into the full I_bi. Starting at the full I_bi, inverse(delta_i) clears precisely rows whose meet with p_i is nonzero. This follows by inverse image of the principal upset transitions, not from an unverified numerical charge identity. Hence the phase replaces the empty pullback by
    E_i={r in R:r meet b_i !=0, r meet p_i=0}
(with E_i=P_i(I_bi) for the final phase). By the connectedness observation, E_i consists exactly of rows active at i and not at any other remaining vertex. It is disjoint from B(M), so the new state is B(M minus {i}); this proves the required invariant even when earlier removed bags have many rows shared with later ones.

For each positive move x in the local phase w_i or inverse(delta_i), b_i is absent from its local positive source Q. All support terms in the pullback identity come from supports not above x, and none from supports disjoint from b_i. The baseline W(B(M)), by (1), is a difference of nonnegative partial resource masses on supports disjoint from b_i (integer weights permit selection of individual units; the inequality alone also suffices). These two sets of supports are disjoint, and their union is disjoint from up(x). Their combined difference therefore satisfies the exact guard. Negative moves are reverses. At the final phase B(empty)=R, proving the theorem. No assumption that the local words share a common projection is needed.

## 3. Connected resource traces, with cancellation and disconnected separators

For any y in the lattice (including U), use the same graph G_y on T defined by nonzero meets. It is a forest, possibly empty or disconnected, with c_y components. For the upper top U every bag is active and only zero separators break the tree. Group exterior supports by the complete vertex-and-edge signature of G_y, and sum their gamma masses in each group.

**Unconditional scheduling corollary:** if every disconnected (c_y>=2) signature has total net gamma zero, then EVERY leaf order satisfies (1). In particular arbitrary nonprincipal connected traces are allowed, and disconnected traces may occur with signed cancellation by graph signature rather than by their exact lower-ideal trace. This strictly relaxes the old principal-only net-trace condition for running-intersection families.

Proof: fix a leaf order. For prefix P=T minus M define m_y(P) to be the number of connected components of G_y wholly contained in P. At each removal i with remaining neighbor j, t_i(y)-u_ij(y)=1[y meet b_i !=0]-1[y meet b_i meet b_j !=0] is 1 exactly when this step removes the last remaining vertex of a component of G_y; for the final removal use u=0. Indeed if a component has any other remaining vertex, its intersection with M is connected and its edge toward j exists. Thus telescoping the phase weight differences, or summing the weighted meet-pullback formula over the disjoint increments E_i, gives the exact identity
    W(B(M))=m_U(P)+sum_y gamma_y m_y(P).               (2)
At the endpoint use W(R)=1+sum_y gamma_y (zero top) to get
    c_U-1+sum_y gamma_y(c_y-1)=0.                    (3)
For c_y>=2, the signature cancellation hypothesis makes their contributions to (2) and (3) vanish. Empty trace mass Gamma_empty=sum_{G_y empty} gamma_y is therefore c_U-1>=0. For a proper prefix (M nonempty), m_U(P) lies between 0 and c_U-1, and is representable by partial positive/negative resource masses on empty traces. For every nonempty connected trace, m_y(P)=0 or 1; if 1, all active vertices were removed, so y is disjoint from every remaining bag. Select exactly these masses (disjoint from the empty-trace selection). Formula (2) is consequently a permitted difference of resource masses disjoint from the next bag. This proves (1), including zero separators. No positivity assumption on individual gamma.

Formula (2), and the exact cut DP, also allow disconnected signatures of nonzero net mass whenever all selected cuts remain inside their intervals. The two endpoints of any leaf order are automatically admissible: W(B(T))=0; for the singleton remaining bag the full-base meet-pullback identity gives W(B({i}))=sum_{y disjoint b_i} gamma_y.

## 4. Three-bag frontier and exact limitation

For three protected incomparable zero labels a,b,c with a meet c<=b, T=a-b-c is a join tree. Together with the forbidden zero top U this proves four-zero avoidance under any passing leaf schedule. Define s_a=W({r:r meet a !=0, r meet b=0}), s_c similarly. These two sets partition B({b}), by the running intersection argument. Thus s_a+s_c=sum_{y disjoint b}gamma_y. The four leaf orders reduce to three tests: s_a in I_b (equivalent to s_c in I_b), s_a in I_c, or s_c in I_a. These can be computed without constructing any words. This covers nonsunflower pairs, genuine pair-join-U cases, and nonzero nonprincipal resource traces, not just the preceding principal-trace theorem.

A useful genuine obstruction to the RESTRICTED one-pass construction: the meet-closed family of bitmasks
    0,1,2,4,8,16,32,64,128,3,9,12,18,65,68,80,96,129,130,160,192,69,70,100,112,131,193,196,224,27,71,86,197,233,246,255
has forbidden zeros U=255, a=196, b=233, c=27, all three pair joins U, a meet c=0, a meet b=192, b meet c=9. Direct Mobius recursion gives all four lower coefficients zero. Its 22-row protected R has I_a=I_b=I_c=[0,0], s_a=-1 and s_c=1. Thus every one-pass leaf order fails (1); this is NOT a losing lattice. The exact reduced guarded graph has the following 19-move winner, with each sign written after its label:
    1+ 4+ 3- 2+ 9- 8+ 18- 16+ 65- 32+ 68- 96- 64+ 129- 193+ 160- 224+ 192- 128+
It is a directly checkable certificate, not an extrapolation from finite BFS. The reduced graph search discovered it among 146238 reached states. Exterior elimination lifts this winner; therefore a future unconditional theorem must use more than the cut-based one-pass phases or a different protected decomposition.

## 5. Evidence and remaining obligations

Independent stdlib [checker](../sims/nci_join_tree_phases_agent3.py), seed 35321707, 1500 random meet-closed families with exact upper/lower Mobius recursions. Restrict to nonsunflower incomparable proper zeros, pair joins U, running intersection and local bags of at most 15 rows. 2362 distinct cases; 2360 cut-schedule winners with 28148 literal protected guarded moves, 2327 with nonzero nonprincipal trace mass, 139 with nonzero disconnected graph-signature mass. Two cases outside the sufficient criterion, not losers. Explicit 4-/5-bag 19-/23-element paths replay 23/29 moves. Local words independently found by BFS and every protected uniform/weight guard checked. Full exterior lifting uses the previous exact theorem, not duplicated in this checker. Computational evidence is diagnostic only; the proofs above are analytic. No Lean certificate for the entire theorem and no independent review yet. Scope and external novelty provisional. No unconditional zero-count/minimum-order or verified-original-count change.

Next: attack non-one-pass guarded winners, including exact arbitrary path interleaving and weighted cyclic three-bag cases. In particular no need to redo the previous finite census or claim universal four-zero avoidance.
