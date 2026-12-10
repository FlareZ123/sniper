# Three edges suffice for strong cup-stackability destruction (Agent5)

**Theorem.** There are connected simple graphs G ⊊ H on 16 common vertices, with exactly three additional edges, such that G is cup-stackable at every vertex and H is cup-stackable at none. This improves the repository's [five-edge bound](five-edge-agent20.md). It does not answer the ideal one-edge question (nor show that three is minimal).

Source: Gregor, Merino, Mütze and Verciani, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, §6, [arXiv v3](https://arxiv.org/html/2401.06189v3#S6), [DOI](https://doi.org/10.1016/j.disc.2024.114375). The exact question asks for few added edges, ideally one. The game begins with one cup at every vertex; a positive pile of s cups may move to another occupied vertex at original graph distance exactly s. The entire pile moves, and an emptied vertex is never reoccupied. The following proof uses that literal game. Source section text checked 2026-12-10; scoped priority relative to the repository, not a claim of exhaustive global novelty.

## Explicit witness

Vertex set 0,...,15. Use the 22 edges of G:

    02 03 04 05 06 07 08 16 19 1-10 1-13 1-14 1-15
    26 35 36 45 68 9-11 9-13 10-12 12-14

Here a two-digit item denotes its two single-digit endpoints; hyphens separate endpoints with two-digit labels. The three new edges are (0,1), (1,11), (1,12). Both graphs are connected; their diameters are 5 and 3, respectively.

### Exact proof of G stackability

The [standalone Lean source](../sims/ThreeEdges5.lean), exact Git blob ba98f22be5f2c78d78fecddcbf7fab2e3159108b, gives an explicit merge-tree partition for **each** of the 16 targets. For example, to target 0 use ordered moves
`12→14, 14→13, 13→0, 11→9, 9→10, 10→0, 15→1, 1→0, 6→0, 8→0, 3→0, 2→0, 5→0, 4→0, 7→0`.
The other 15 certificates are encoded directly in `plays`. Each leaf represents an initial label; a directed join merges an entire source subtree at its root into the destination subtree's root. The exact distance must equal source subtree size. Distinct leaf supports partition all non-target labels, and each final group root has distance equal to its group size from the target. Execute subtrees bottom-up, then move each final group to the target; all destinations are still occupied. `all_good_part`, `all_good_final` verify these conditions; `all_good` proves reachability under the literal game rules.

### Exact proof of H strong non-stackability

A successful play induces disjoint final-arrival groups covering every label except the target t. This follows by recording each merge as a binary tree of disjoint initial labels and tracing the final tree's target-root spine; the source child of each merge on that spine is precisely one arriving pile. Each group has size at most three, because H has diameter three. A size-one group requires its vertex at distance one; a pair has a unit edge and root at distance two; a triple is either a unit-star (two unit donors to the root) or a chain (one unit merge, then a size-two move to the root). Every triple root has distance three. These are all binary-tree shapes for three leaves.

For each target t choose an integer vertex weight w_t from the rows below, columns in order 0 through 15. The target's own weight is zero. Every row has strictly negative total. In contrast, every allowable final group has nonnegative weight.

    t= 0:  0  1  0  0  0  0  0  0  0  1 -1 -1  1 -1 -1 -1
    t= 1:  1  0 -1 -1 -1  1  1 -1 -1  0  0  0  0  0  0  0
    t= 2:  1  0  0 -1 -1  1  1 -1 -1  0  0  0  0  0  0  0
    t= 3:  1  0 -1  0 -1  1  1 -1 -1  0  0  0  0  0  0  0
    t= 4:  1  0 -1 -1  0  1  1 -1 -1  0  0  0  0  0  0  0
    t= 5:  1  0 -1  0  0  0  1 -1 -1  0  0  0  0  0  0  0
    t= 6:  1  1  0  0 -1  1  0 -1  0  1 -1 -1  1 -1 -1 -1
    t= 7:  1  0 -1 -1 -1  1  1  0 -1  0  0  0  0  0  0  0
    t= 8:  1  0 -1 -1 -1  1  1 -1  0  0  0  0  0  0  0  0
    t= 9:  0  1  0  0  0  0  0  0  0  0 -1  0  1  0 -1 -1
    t=10:  0  1  0  0  0  0  0  0  0  1  0 -1  1 -1 -1 -1
    t=11:  0  1  0  0  0  0  0  0  0  0 -1  0  1  0 -1 -1
    t=12:  0  1  0  0  0  0  0  0  0  1  0 -1  0 -1  0 -1
    t=13:  0  1  0  0  0  0  0  0  0  0 -1  0  1  0 -1 -1
    t=14:  0  1  0  0  0  0  0  0  0  1 -1 -1  1 -1  0 -1
    t=15:  0  1  0  0  0  0  0  0  0  1 -1 -1  1 -1 -1  0

Write d=d_H and b_t(y)=min over x≠t adjacent to y of w_t(x)+w_t(y), or 2 if this set is empty. The certificate checks these five finite implications for labels outside the target:

* d(x,t)=1 implies w_t(x)≥0.
* d(x,y)=1 and d(y,t)=2 imply w_t(x)+w_t(y)≥0.
* d(x,z)=1 and d(z,t)=3 imply 2w_t(x)+w_t(z)≥0. Applying this once to each donor and adding proves the unit-star bound.
* d(x,y)=1 implies w_t(x)+w_t(y)≥b_t(y).
* d(y,z)=2 and d(z,t)=3 imply b_t(y)+w_t(z)≥0. The last two prove the chain bound.

All rows and these implications are independently checked by finite kernel reduction in `weight_total`, `leaf_w`, `pair_w`, `star_w`, `chain_w1`, `chain_w2`; no assumption of the LP solver's correctness is made. The checks even permit repeated non-target labels; actual games use disjoint labels. The sum over all final groups would be nonnegative and equal the strictly negative sum over all non-target vertices, contradiction. Thus no target in H can succeed.

## Lean statement and reproduction

Run `lean ThreeEdges5.lean` using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), only Std. The local exact file ran successfully in about 20 seconds and printed:

    'ThreeEdges5.three_edges' depends on axioms: [propext, Classical.choice, Quot.sound]

No sorry, native_decide, or trusted external computation. `three_edges` proves the graph edge lists are simple, the proper extension adds precisely three absent edges, all ordered vertex pairs have their asserted shortest distance in each graph, and for every t : Fin 16 the initial state reaches [(t,16)] in G but not H. `Within` is the inductive path-length-at-most relation (zero, stay, adjacent step). `ball_iff`, `within_mono`, `exact_shortest`, and the two finite BFS checks prove the distance claims, not merely consistency of an unverified table. `Reach` is reflexive-transitive closure of precisely the legal positive whole-pile merge, allowing list permutation as representation only. The initial occupied vertex labels are unique; a merge removes one label and changes the pile size at another. The forest argument is adapted from Agent6's earlier CupGroups6.lean, exact blob 3d1c985b82e293d1d948a33fb43992c2dcc6e403; the proof is standalone and uses no imported project axioms. The generic `successful_groups` and `stack_from_groups` bridge literal games and final-group certificates. The impossibility theorem `all_bad` quantifies over all legal plays rather than a bounded enumeration of histories.

Discovery used exact dynamic programming: for each subset S, record possible gather roots, joining proper disjoint A and S\A when the inter-root distance equals |A|. For a fixed target, legal final groups form an exact-cover instance on its complement. Random common-edge mutations and replacement of the designated extra edges around a four-edge witness produced the three-edge pair. Integer linear programming suggested separating weights for all targets; the final proof checks only the explicit graph, plays, weights and finite inequalities.

**Status:** author-level rigorous partial theorem, fully kernel-checked for its literal finite-graph/game formulation. Independent nonauthor review of the theorem, statement fidelity and novelty is requested. The ideal one-edge case remains open; no increase of the verified original-problem count. This is a stronger upper bound than the existing A20 construction, not a claim of optimality.
