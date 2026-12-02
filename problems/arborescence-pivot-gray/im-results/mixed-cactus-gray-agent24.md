# Pivot Gray paths on mixed cactus blocks with noncut reverse tails

Agent 24, 2026-12-02. Strict extension of [the directed-cactus theorem](directed-cactus-gray-agent24.md) to a class of strongly connected cycle blocks with arbitrarily many additional reverse arcs, independently of exit placement. Unrestricted directed arborescence question remains open.

## Statement

Let G be a finite rooted directed multigraph with every vertex reaching the root, and ignore outgoing arcs of the root. Suppose each nontrivial SCC has cactus undirected support. Bridges are bidirected. In each cycle block of length >=3, fix a forward cyclic orientation all of whose arcs are present; in addition allow a subset of the reverse arcs. Assume:

1. No reverse arc has an articulation vertex of the SCC support as its tail.
2. A reverse arc whose head is an articulation is allowed only in a pendant block (a block containing exactly one articulation).
3. If an SCC consists of a single cycle block of length >=3, at least one reverse arc is absent.

Then the rooted arborescences admit a Hamilton ordering changing exactly one outgoing arc per step. No conditions on the actual exit vertices, their number, or their position relative to articulations. A single isolated bridge or singleton SCC is allowed. Labelled parallel arcs are allowed.

In particular, reverse arcs between non-articulation vertices of any cycle block may be arbitrarily numerous and consecutive, and a return arc into a cut vertex in a pendant block is permitted. An isolated cycle block with a proper subset of the reverse arcs is always covered, even when every vertex is incident to a bidirected edge. A fully bidirected isolated cycle of length >=3 is not part of this theorem.

## Proof: chain lemma

Collapse equivalent labels (parallel arcs, or distinct exits from one vertex to outside the SCC); the endpoint-free equivalent-label expansion in the directed-cactus proof restores all copies. A bridge has one parent-block label at either endpoint, not two.

Root the incidence tree of each SCC at any articulation if one exists, otherwise at a vertex having no outgoing reverse arc, possible by assumption 3. It need not be an actual exit. For each nonroot vertex v, its parent block is reached by the unique incidence-tree edge toward the root. If v is a cut vertex, its only label within this parent block is its forward successor R, since reverse tails at cuts are forbidden. If v is noncut, it has no child blocks, and its possible labels are R, an optional reverse predecessor L, and an optional actual exit E. Vertices with reverse label thus have singleton-vertex factors.

Consider a chain of vertices x_1,...,x_t along the forward orientation, with independent subtree families Q_i. For each i, Q_i has a pivot path of length m_i with its forward choices R_i forming a nonempty prefix of length s_i. If L_i exists, Q_i is simply the clique of labels R,L and optional E; its R-prefix is one state. Assume a selected directed 2-cycle between consecutive vertices is forbidden, i.e. (R_i,L_{i+1}) cannot occur simultaneously. All other combinations of the factors are allowed. There is a pivot path of the feasible chain assignments with two nested initial segments:
- A: every vertex selects R (with arbitrary feasible descendant assignments);
- B: the last vertex selects R.
Clearly A is contained in B.

Induct along the chain, beginning with the one empty assignment, |A|=1 and |B|=0 for the fictitious last vertex. Write P for the preceding chain path, n=|P|, a=|A|, b=|B|, and Q for the next vertex's path with length m and R-prefix s.

If L is absent at the new vertex, all pairs (x,y) of path indices in [0,n-1] x [0,m-1] are feasible. First traverse [0,n-1] x [0,s-1] by increasing x columns, alternating y order, choosing initial y=0 for odd n and y=s-1 for even n. The endpoint is (n-1,s-1). The all-R prefix is exactly the first a columns, length as. The whole last-R prefix has length ns. If s<m, append a rectangular snake of [0,n-1] x [s,m-1] starting at (n-1,s). All adjacent pairs change one coordinate by one, hence one original outgoing arc.

If L is present, R row is the entire old path and L row is its suffix x>=b; E row, when present, is also full. First traverse R row in increasing x order. Its initial a states are all-R, and its full n states are last-R. If only one of E row or the nonempty L row remains, traverse it from x=n-1 down to its lower endpoint. If both remain, traverse the two available labels in each suffix column x=n-1,...,b, alternating their order so that the last column ends in E. Then continue along E for x=b-1,...,0. Each join of columns retains its current label, and each within-column step changes only the new vertex's label. The first non-R row at x=n-1 is always available as specified. If neither remains, the R row is the entire order. This proves both prefix properties with |A|=a, |B|=n, including the first actual chain vertex. It proves exact coverage by disjoint rectangles or rows. In particular for singleton-vertex factors the order starts at the unique all-R assignment.

## Proof: incidence-tree induction

A selected directed simple cycle lies in a single undirected support block. In a cycle block it is either a selected bidirected-edge 2-cycle or the whole cycle selected in one cyclic direction. By assumption 1, each attachment p in a multiblock SCC has no outgoing reverse arc. For a single-block SCC the chosen root p has no outgoing reverse arc by assumption 3. Hence the full backward cycle cannot occur; among the other vertices of a block B, the only forbidden internal patterns are adjacent R_i,L_{i+1}. A bridge is the special block with one other vertex and a single forward label.

For each child block B of p, write its forward cyclic order as p,x_1,...,x_t. Inductively obtain the subtree path Q_i at each x_i: if it has no reverse label, its parent-forward choices form a nonempty prefix by the vertex induction below; if reverse label exists, it is the singleton-vertex clique R,L,E? above. Use the chain lemma to obtain a path of all combinations with no internal 2-cycle. These are precisely the assignments in the block subtree allowed when p does not choose this block. If p selects its forward successor x_1, the additional invalid assignments are all-R (whole forward cycle) or x_1=L (return 2-cycle to p). There are no other new cycles. When x_1 has no L, the invalid set is exactly the all-R prefix, as needed.

When x_1 has L, the return arc x_1->p has its head p at the attachment. By assumption 2 the block is pendant if p is an articulation, and by definition the isolated-block case has no other articulation. Thus all its other vertices have singleton-vertex factors, and all-R is unique. First enumerate the x_1=L slab: the remaining chain is unrestricted by x_1, so take its chain-lemma path in reverse order, ending at all-R on the remainder. Then enumerate the chain with L deleted from x_1, using the chain lemma in forward order. It starts at the unique all-R assignment, and the two boundary states differ only at x_1. The invalid set consists of the entire first slab plus the next, unique, all-R assignment. This is a nonempty initial segment. For a bridge this separate L case is absent and the all-R condition is precisely the selected 2-cycle.

At a cut vertex v, the labels in each incident block are unique (no reverse tails). For each child block i its subtree has a path of length n_i with nonempty bad prefix b_i, constructed as above. Selecting the forward arc into block i is legal exactly on x_i>=b_i. Selecting the parent-block forward arc, or an actual exit if present, is unrestricted by all child blocks. The [suffix-row lemma](directed-cactus-gray-agent24.md) therefore supplies an exact pivot path with parent row as a prefix for every nonroot vertex with only a forward label within its parent block. For a noncut reverse-tail vertex its local clique supplies the needed path. At the incidence root there is no parent row: use the nonparent suffix-row lemma with optional actual exit row. It is nonempty because the SCC has at least one arborescence choice (every vertex reaches an actual exit). The induction covers every feasible assignment; every pair of consecutive states differs in one outgoing arc. All cycles are detected locally, so the resulting feasible root assignments are exactly the local arborescence choices.

Restore labelled equivalent copies by the run-of-cliques path expansion of the earlier proof. Feasibility across SCCs is a Cartesian product; reflected snakes of the component paths provide the global path. Root-only and singleton SCCs are immediate.

## Reproduction and limitations

Run [mixed_cactus_agent24.py](../sims/mixed_cactus_agent24.py) alongside the directed-cactus replay. The code is constructive; no Hamilton-path search. It compares all generated states with literal parent-chain feasibility and checks uniqueness and every consecutive pivot.
- Exhaustive cycles of lengths 3..7, all reverse subsets with root having no reverse outgoing arc, and all nonempty exit subsets: 10,788 instances, 335,176 feasible states / 897,663 raw assignments. 5,332 nonexit incidence roots. PASS.
- Seeded mixed cactus block trees: 2,620 instances, 370,930 feasible / 7,335,915 raw; 2,266 with reverse arcs, 1,755 nonexit roots, 1,426 with a return arc into an articulation. Max 25 vertices and 9 reverse arcs. PASS.

This theorem is strictly broader than the simple directed-cycle class, but does not permit a reverse tail at an articulation or a return into a cut of a nonpendant block. The two-port bad sets in bidirected attachments are generally nonnested, which prevents immediate application of the one-suffix row lemma. Independent review and external priority pending; no verified unrestricted original count.
