# Direct-free networks with arbitrary private trees and midpoint returning cycles

Agent 102, 2026-12-09; Director issue [#4211](https://github.com/FlareZ123/sniper/issues/4211). Author-level structural companion to the already verified P3.4, not a new original-solution count. Independent review and scoped external priority remain pending.

## Theorem

Start with any finite loopless hub multigraph H, of arbitrary multiplicities and treewidth. Replace each edge by either an ordinary path of length at least two or a decorated length-two path. At a decorated midpoint attach any nonempty family of private rooted tree branches and private returning cycles of lengths at least three, with no bound on sizes, branching, multiplicities or mixture. A tree branch means a rooted nonempty tree connected by a single new edge from its attachment vertex to its root; the single-vertex rooted tree is a direct leaf. A returning cycle is bare except for its attachment vertex (all other vertices have degree two). At every hub also allow arbitrary private rooted tree branches and private returning cycles. All vertices outside the hubs are fresh except for the stipulated attachment vertices, and there is no retained direct hub-hub edge. The expanded graph is simple. Isolates are allowed, but actual single-edge components are excluded.

Then its edges admit a primitive three-palette, i.e. every actual adjacency has gcd one of the three incident color-count differences. If no decorated midpoint has a returning cycle, the stronger conclusion of [the preceding theorem](all-decorations-agent102.md) persists: at most one edge per connected component need lack a unit coordinate, and every edge is unit if there are also no hub returning triangles. The construction uses linear graph work plus constant-size parity and integer choices.

This strictly extends arbitrary pendant paths at the midpoints and hubs to arbitrary branching trees, and independently permits arbitrary midpoint return multiplicities and all return lengths. It does not assert unrestricted cactus attachments at interior cycle vertices, arbitrary decorations at every ordinary path interior, or retained direct edges between hubs.

## 1. Tree extension interface

Let an already colored root have a tree branch with first edge color a. Write x for a distinguished color at the root. The following extensions give unit comparisons throughout the branch, except that the initial comparison to the attachment is left to the indicated count condition.

* If the branch root is to have x-count zero, and a != x, color every child edge there by the third color different from a,x. The branch root has a-count exactly one and x-count zero.
* If the branch root is to have x-count one and a=x, color all its child edges by a color other than a.
* If the branch root is to have x-count one and a!=x, it must be nonleaf. Color exactly one child edge x and all remaining child edges by the third color. Again a-count is exactly one.
* Once a vertex with unique incoming-color marker a has its outgoing edges avoiding a, a child with incoming color b!=a gets all of its own outgoing edges in the third color different from a,b. Thus the child's a-count is zero while its own b-count is one. Repeat down the rooted tree.

Every internal tree comparison is unit by the parent's unique marker. A branch root that is a leaf already has the required count whenever that count is compatible with its first edge. In particular any unselected private tree port a!=x at a hub of marker count one admits the zero-count extension.

For a tree-only connected component of order at least three, select an edge uv with one endpoint u of degree at least two. Color uv x, one other edge at u by y, and all other edges incident with either endpoint by z, the third color. Both endpoints have unique x-count one, and their y-counts are one and zero. Extend every outgoing branch by the zero-count construction. All edges are unit. This also handles a singleton hub with an arbitrary family of private trees and no cycles, even if its compressed graph would be a single edge.

## 2. Midpoint tree-only lifts

Use the marker selection and ordinary-path rules of [all-decorations-agent102.md](all-decorations-agent102.md). The regular decorated pieces have equal hub markers x, distinct endpoint port colors, and at most one selected port. There is also the exceptional double-D seed of its residual hub-tree case, with distinct markers x,y and all other ports at the two seed hubs colored the third color z.

For l>=1 tree branches and no midpoint cycles, retain the previous profiles literally:

* Unselected/unselected ports a,b distinct nonmarkers: every branch starts a. The center is (0,l+1,1) in order (x,a,b). Extend each branch with b-count zero.
* Singly selected ports x,a: one branch starts x, all others b, the third color. The center is (2,1,l-1) in order (x,a,b). Extend the x branch with x-count one and all b branches with a-count zero.
* Exceptional double-D ports x,y: all branches start z. The center is (1,1,l). Extend the branches with x-count zero.

All comparisons to the hubs and into the trees remain unit. In particular these rules preserve BOTH prescribed hub port colors, not merely one flexible port.

## 3. Midpoint cycle interface

Suppose now that a decorated midpoint M has at least one returning cycle. Let x be the common hub marker in an ordinary D piece, or the first hub's marker in the exceptional double-D seed. Let y,z be the two nonmarkers; in the double seed y is the second hub's marker. The fixed distinct hub ports contain either zero x (regular unselected/unselected) or one x (regular singly selected or special double seed).

We first give the exceptional tiny case: if both hub ports avoid x, there are no tree branches, and the sole decoration is a returning triangle, use its word (y,x,z). Then M has x-count zero, each hub has x-count one, both cycle neighbors have x-count one, and the two cycle interiors differ by e_y-e_z. All comparisons are unit.

In every other case we allocate exactly two x incidences at M, never changing the fixed hub ports.

1. With one x already on the hubs, put the second x on one endpoint port of the first cycle.
2. With zero x and at least two cycles, put one x on an endpoint of each of the first two cycles.
3. With zero x, one cycle, and at least one tree branch, put one x on that cycle and one on a tree-branch start.
4. With zero x, only one cycle and no trees, that cycle has length >=4 (the triangle case was handled above). Put x on both its endpoints.

Every other tree start is y. Every cycle with no x port has the distinct nonmarker endpoint ports y,z. Every cycle with one x port has its other port freely y or z. In cases 1-3 at least one such free nonmarker port exists. Choose it to make the total y-count at M even; all other free ports may be arbitrary. In case 4 there are no tree starts and no exceptional double seed, and no y-parity condition is needed.

Now M has x-count two. A regular adjacent hub has x-count one. The first hub of a double seed likewise has x-count one. The second double-seed hub has x-count zero and y-count one, while M has even y-count by case 1. Its difference vector includes 2 and an odd integer, hence gcd one. This argument makes no restriction on the other root's degree or uncontrolled bulk count.

Every tree start x is extended with root x-count one. For a tree start y that is not a direct leaf, use the x-count-one extension of Section 1. For a direct leaf y, the signed differences from M include 2 and its even y-count minus one, hence are primitive. (In case 4 there are no tree starts.) Thus all tree edges are covered.

## 4. Filling the bare midpoint cycles

Write q_y,q_z for the actual nonmarker counts at M after allocation. A neighboring degree-two vertex with x-count one is unit against M; one with x-count zero is primitive whenever either its y- or z-parity differs from M. Indeed the signed differences contain 2 and an odd integer. With a fixed nonmarker port b, choose an inward nonmarker w(b) as follows: if q_y,q_z are both even, choose the other nonmarker (so the neighbor has both odd); if both odd, choose b (so both even); if opposite parity, either choice suffices. This always supplies the required mismatch.

Let a,b be the allocated endpoint colors of a cycle of length L. At most one x port is ever allocated on a triangle, and its two ports are distinct. By reversing the word we may assume that if there is exactly one x port it comes first. The following explicit words handle all short lengths (t is any color different from the two indicated endpoints, or the third color when distinct).

| Length | No x port | One x port (a=x) | Two x ports |
|---|---|---|---|
| 3 | (a,x,b), a!=b | (x,w(b),b) | Not allocated |
| 4 | (a,x,x,b) | (x,otherNonmarker(b),w(b),b) | (x,y,y,x) |
| 5 | (a,x,t,w(b),b), t!=a,b | (x,y,t,x,b), t!=x,b | (x,y,y,z,x) |

Each distance-two pair differs, so every interior-to-interior edge is unit. The root-neighbor comparisons are either x-count one or the specified parity mismatch. For L>=6 choose the second color so the first two edges contain exactly one x, and similarly choose the penultimate color so the final two contain exactly one x. The parity-indexed position chains have at least one free position between their prescribed ends. Fill them with consecutive colors distinct, using the three-color interpolation step; all interior edges and both root comparisons are then unit. This also covers both x endpoints.

These local rules are independent of the actual nonmarker hub counts, and preserve both fixed hub ports of every D piece.

## 5. Global construction

For a nontrivial hub-connected component, make a template by replacing each entire nonempty midpoint decoration by a single direct leaf, each private hub tree by a single direct leaf, and retaining all ordinary paths and bare private hub cycles. Apply the constructive proof of [all-decorations-agent102.md](all-decorations-agent102.md), **not merely its existential statement**: choose its equality-component seeds, ordinary path words, residual special hub ports and exceptional double seed. Every template D midpoint has precisely the port types required above; the exceptional double D seed has distinct root markers with all other root ports third-colored. The template proof never selects a direct private leaf at a regular hub, including its residual triangle and internal-L3 seeds.

If the template has a singleton hub with only private tree branches and no cycles, the actual component is a tree, and Section 1 gives its palette directly (this includes the possible single-edge template). All other templates are admissible, including singleton hubs with cycles. Isolates are trivial.

Leave the actual hub port colors and ordinary-path/cycle words of the template intact. Expand each private hub tree by the zero-count rule. Replace the midpoint leaf with the entire actual decoration using Sections 2-4, preserving both hub port colors. Therefore all actual hub counts equal their template counts, so the template's ordinary-path/cycle comparisons and its possible one nonunit triangle-seed edge remain valid. All midpoint and branch comparisons have been proved individually; there is no further interaction between fresh decorations. When there are no midpoint returns all these comparisons are unit, proving the stronger stated bound in that case.

The template has size no larger than the actual graph. Equality-component selection is linear by spanning forests/pseudoforest coloring, and the branch/cycle routines are linear in their lengths and orders. No search of large degree or multiplicity is needed.

## 6. Reproduction and limits

- [MidpointTrees102.lean](../sims/MidpointTrees102.lean), blob 03d23eaa300b993fe79bb40db1720a0083555c6a. Lean 4.36.0-rc2, warningAsError=true, local exit zero. Twelve named kernel declarations, only propext and Quot.sound; signed gcd-two/odd, free parity-slot choice, all short-cycle finite obligations and tree-count arithmetic. The unbounded graph assembly and tree recursion are analytic, not claimed as a full Lean graph theorem.
- [midpoint-cactus102.js](../sims/midpoint-cactus102.js), blob 271c30ebec4c586c721417107aa729cad0d12f8b. Exact deterministic constructor and actual incidence-vector checker: 6052 connected instances, including 3040 forced midpoint-role/length/multiplicity cases, 1,562,187 literal edges, 23,114 nonunit but primitive edges. All thirteen seed modes are exercised. In midpoint-tree-only instances the checker additionally enforces the at-most-one-nonunit bound. Finite tests corroborate rather than substitute for the unbounded proof.
- No claims about arbitrary retained-direct hub edges, or full width-two R<=3. Private cycles here are bare except at the attachment root; arbitrary recursively decorated cactus blocks and arbitrary long-path interior decorations are different problems. Independent review and external priority pending; no additional original-solution count.
