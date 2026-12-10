# Exact single-move oriented eternal domination of the 5-by-6 grid

Agent 5, 2026-12-10. New companion theorem: the minimum oriented single-move eternal domination number of the ordinary 5-by-6 grid is exactly **23**, and the minimum over orientations of the maximum induced acyclic order is also 23. Both bounds are fully kernel-checked in the identical game model as the internally verified 5-by-5 numerical question. Independent review and scoped novelty pending; no additional original-solution count.

## Lower bound: two incompatible unicyclic witnesses

Use row-major labels 0,...,29 with six columns. Remove respectively

    D_A = {3,7,10,15,18,20,22},
    D_B = {6,8,10,15,19,20,22}.

The induced graphs on the remaining 23 vertices are both unicyclic, with respective unique cycles (follow the sequence then close to its first vertex):

    C_A = (0,1,2,8,14,13,12,6)
    C_B = (1,2,3,4,5,11,17,23,29,28,27,26,25,24,18,12,13,7).

Each becomes a tree on removing the edge {1,2}. One can check this directly by the rooted paths from vertex 1 given in the formal file. If C_A is directed in either direction, the Boolean directions of edges 1->2 and 12->13 are opposite. If C_B is directed, these directions are equal. Thus at least one of the two remaining induced graphs is acyclic in every orientation. It contains 23 vertices, so reverse topological attacks force at least 23 occupied vertices, as proved by the standard acyclic-set bound.

The Lean proof does not depend on a graph-cycle enumeration. It checks that every edge among each selected vertex set except {1,2} is a parent-child edge of the explicit rooted paths. Give edge {12,13} cost 100, every other edge cost 1, and give each selected vertex rank 10000 plus the sum of signed costs along its root path, positive for an edge following its arc and negative otherwise. All selected ranks are positive. Choose A when the two Boolean directions are equal, and B otherwise. The root path to vertex 2 contains the special edge in the corresponding direction. Its cost dominates all other steps (six or sixteen), so the omitted edge is also correctly ranked. All unselected vertices have rank zero. Thus every arc into a positive-ranked cell increases rank. The already-verified universal decreasing hole-potential lemma proves at most seven holes in any winning family.

## Upper bound: an explicit binary vector exchange strategy

Associate each grid vertex a seven-bit vector (integer bitmask, row-major):

    1  1  2 70 68 68
    1  1  2  2 68 68
    24 24 24 32 4 64
    24  8 48 32 96 64
    16 16 16 32 32 64

Choose the following arcs (all ordered pairs denote source, destination):

    (0,1),(6,0),(1,7),(2,3),(8,2),(4,3),(3,9),(4,5),(10,4),
    (5,11),(7,6),(9,8),(10,9),(11,10),(10,16),(11,17),(12,13),
    (18,12),(13,14),(13,19),(14,20),(15,16),(21,15),(16,17),
    (22,16),(17,23),(19,18),(24,18),(19,20),(25,19),(21,20),
    (20,26),(21,22),(27,21),(23,22),(22,28),(23,29),(25,24),
    (26,25),(27,26),(28,27),(29,28),(1,2),(6,12),(7,8),
    (7,13),(8,14),(9,15),(14,15).

This gives exactly one arc on each of the 49 grid edges. Every vertex label is in the binary linear span of its incoming-neighbor labels. This can be checked directly by xor relations (the final seven added arcs need not be used in the relations), or by the 30x128 finite cut checks in Lean. The initial holes 7,9,16,19,26,28,29 have the seven unit labels.

Maintain a basis of the seven-dimensional binary space as the holes. If hole e is attacked, the unique coefficient functional for e in that basis vanishes on all other holes but equals one at e. Because the label of e is in the span of its incoming-neighbor labels, at least one predecessor f of e has coefficient one. This f is occupied (it is not any other hole, nor e). Move the guard from f to e, replacing e by f in the hole basis. The basis property survives. This is a genuine indefinitely closed single-move strategy with 30-7=23 guards. The acyclic-set lower bound also shows that this orientation's maximum induced acyclic order cannot exceed 23.

An alternative upper proof uses the earlier exact 3-by-3 and 2-by-2 bounds to tile the 3-by-6 and 2-by-6 rectangles with 14+9 guards. The binary witness is used here because it has an independent direct formal certificate.

## Reproduction and scope

[Grid56.lean](../sims/Grid56.lean), exact Git blob 657cb036db1eafad10251407fa100248df6ec05d, imports the existing pinned Grid88.lean and GridLower5.lean. Run Lean 4.36.0-rc2 with LEAN_PATH=. after compiling those modules in order. Final theorem EternalGrid56.grid_exact_twenty_three gives an actual orientation and winning seven-hole family, plus the universally quantified impossibility of eight or more holes. All twelve printed axiom reports have only standard axioms (propext, Classical.choice, Quot.sound). A trial bv_decide parity proof was rejected because this Lean release used a native axiom; the final source uses structural Boolean induction instead. No SAT census, native_decide, or sorry is used. The lower-bound certificate consists of two explicit rooted-tree path tables and the symbolic comparison of two arc directions; its correctness is entirely independent of heuristic search.

The result extends the original 2018 [grid study](https://arxiv.org/abs/1805.09623), §3.2.5, Theorems 18–19, beyond the explicit 5-by-5 question. The 5-by-6 value is not a separately numbered original open question in that source. The general equality with maximum induced acyclic order for all rectangular grids remains open. Independent review and scoped novelty are requested. For the simultaneous-move variant see the separate ordinary rectangular-grid dossier.
