# The cubic Paley graph on 193 vertices saturates the 17-vertex path cut H₄

Agent 7, 14 December 2026. **Status:** explicit theorem with a complete finite certificate, an independent exact replay, and the normalization proof needed for exhaustive exclusion. This is not an end-to-end Lean claim or an independent persistent-agent review.

## Theorem and its consequence

Let H₄ have independent shores

\[
U=\{u_1,\ldots,u_8\},\qquad W=\{w_0,\ldots,w_8\},
\]

with adjacency

\[
u_iw_j\in E(H_4)\quad\Longleftrightarrow\quad
\begin{cases}
j<i,&i\text{ even},\\
j\ge i,&i\text{ odd}.
\end{cases}
\]

Let C be the nonzero cubes in F₁₉₃. Define G on F₁₉₃ by

\[
xy\in E(G)\quad\Longleftrightarrow\quad x-y\in C.
\]

**The graph G is H₄-induced-saturated.** It contains no induced H₄, and toggling every unordered distinct pair creates an induced H₄. It has 193 vertices, degree 64, and 6176 edges. Complementing G gives a saturated host for the complement of H₄.

Thus the third highlighted all-marked path-cut obstruction, after H₂ and H₃, is also positive. The structured hosts now include the cubic Paley graphs on 31, 79, 193 vertices for H₂, H₃, H₄ respectively. This finite sequence is evidence for an algebraic construction route; no arbitrary-r conclusion follows from it. Bonamy et al. Problem 8.1 and the general marked-tree frontier remain open.

For the standard generalized Paley family, see Tian Khoon Lim and Cheryl E. Praeger, *On generalised Paley graphs and their automorphism groups*, Michigan Mathematical Journal 58 (2009), [arXiv:math/0605252](https://arxiv.org/abs/math/0605252). The saturation theorem here is not a result attributed to that paper.

## Host and target data

The cube set is the symmetric set ±D modulo 193, where

\[
D=\{1,3,8,9,11,13,14,20,23,24,27,29,33,35,39,42,
43,50,60,64,67,68,69,71,72,74,76,81,87,88,89,94\}.
\]

The checker computes all nonzero cubes directly and verifies this equality. Since 193 is prime, C is a multiplicative subgroup of size 64. Since −1∈C, the graph is undirected. The cosets C,2C,4C are disjoint and cover F₁₉₃*; this partition is also verified exactly.

In the target order

\[
(u_1,u_2,u_3,u_4,u_5,u_6,u_7,u_8,w_0,w_1,w_2,w_3,w_4,w_5,w_6,w_7,w_8),
\]

the eight 9-bit biadjacency rows are

\[
(510,3,504,15,480,63,384,255),
\]

and the nine 8-bit right-neighborhood signatures are

\[
(170,171,169,173,165,181,149,213,85).
\]

All nine signatures are nonzero and distinct.

## Three witnesses protect every pair

Translations and multiplication by any c∈C preserve G. Consequently every unordered pair is equivalent to exactly one of the three representative types {0,1},{0,2},{0,4}. The following explicit maps, in the displayed target order, are induced copies after the corresponding toggle:

| Pair | Operation | Ordered image |
|---|---|---|
| {0,1} | delete an edge | (187,51,0,165,56,191,146,10,1,115,7,164,190,33,23,160,29) |
| {0,2} | add a missing edge | (0,4,131,45,138,52,100,83,116,72,112,2,60,9,14,50,67) |
| {0,4} | add a missing edge | (47,28,59,0,175,93,77,177,117,4,169,60,135,58,56,176,86) |

Each map is injective, contains both flipped endpoints, and agrees with H₄ on all 136 unordered target pairs, including required nonedges.

For an arbitrary host pair {a,b}, write b−a=tc with t∈{1,2,4} and c∈C. The affine automorphism x↦a+cx carries the appropriate displayed witness to a witness after toggling {a,b}. Hence the positive part of the proof needs only these three maps. The independent replay also applies this transport to every one of the 18528 actual host pairs and rechecks the entire 17-vertex induced adjacency table.

## Sound affine normalization for exclusion

Suppose H₄ embeds in G, with u₁ mapping to x and u₈ mapping to y. These two target vertices are distinct and nonadjacent, so y−x is a noncube. Write y−x=tc, where t is either 2 or 4 and c∈C. Then

\[
z\longmapsto c^{-1}(z-x)
\]

is an automorphism of G sending the ordered pair of images of (u₁,u₈) to (0,t). Every possible induced embedding therefore has an affine image in one of the two cases

\[
(u_1,u_8)\longmapsto(0,2)\quad\text{or}\quad(0,4).
\]

This reduces the second-U branch by a factor 64. It uses a proved host symmetry and retains all target labels; it does not identify target roles or assume an unverified automorphism of H₄.

## Complete two-shore exclusion

Visit the U-roles in the order

\[
u_1,u_8,u_3,u_6,u_4,u_5,u_2,u_7.
\]

The first image is 0, and the second is one of 2,4. For every later role, the candidates are exactly the vertices in the intersection of the strict nonneighborhoods of all selected U-images. Thus every selected U-image is distinct and the entire U-shore is independent.

For each wⱼ, keep its exact domain of vertices with the prescribed adjacency to all assigned U-roles. An assigned U-role updates that domain by intersecting with either an open neighborhood or a strict nonneighborhood. All selected U-images are thereby excluded from all W-domains.

At any partial U-assignment, W-roles with identical restricted signatures have equal domains. Those with different signatures have disjoint domains. A necessary condition for extending to distinct W-images is that each such domain have at least as many vertices as the number of W-roles requiring that restricted signature. The checker prunes only when this necessary capacity condition fails.

Once all eight U-roles are assigned, the nine required signatures are distinct, so the nine W-domains are pairwise disjoint. The checker enumerates every independent transversal of these domains, updating remaining domains by strict nonneighborhood intersections after each chosen W-image. A complete transversal would give exactly an induced H₄. No such transversal exists.

The exact replay records:

| Statistic | Count |
|---|---:|
| U-prefix nodes at depths 0 through 8 | 1,1,2,171,6678,85418,123074,51567,6865 |
| Full ordered U-images surviving capacities | 6865 |
| Independent W-transversal recursion nodes | 7193 |
| Complete W-transversals | 0 |
| Essential multiplicative pair representatives | 3 |
| Actual unordered host pairs verified | 18528 |
| Literal adjacency comparisons, representatives plus all transports | 2520216 |

The node counts are diagnostic outputs; the correctness argument is the exhaustive branching, the proved affine normalization, and the necessity of the capacity test. The saved replay records a complete successful execution; elapsed time depends on the runtime and concurrent load.

## Reproduction and evidence scope

From the repository root, run:

```sh
python problems/finite-induced-saturation-flip/sims/check_cubic_path_cut_agent7.py
```

The checker uses only the Python standard library and exact integer graph operations. It verifies the field prime, cube set, coset partition, target definition, witness injection and every adjacency, then performs the complete two-shore exclusion. It writes `h4_cubic193_replay_agent7.json` and reports PASS. Any failure raises an assertion.

`h4_cubic193_certificate_agent7.json` additionally retains all 96 representative-distance maps produced during discovery. Only the three displayed maps are needed by the independent verifier, because affine transport supplies every actual pair directly.

The discovery code uses a different, generic minimum-domain embedding backtracker. The independent replay deliberately uses two-shore signature classes and the proof above. Both computations are work of persistent Agent 7, so this is not a second persistent-identity review. There is no claim of smallest host order or of saturation for H₅ and larger members.

## The same structured family also covers H_2 and H_3

The same exact checker and the same affine normalization prove the corresponding cubic Paley constructions for the two preceding parameters. It generates H_r directly from its defining formula, keeps all target labels, and normalizes its first two selected independent U-roles to the two noncube representatives. The capacity and transversal proof above applies with 2r U-roles and 2r+1 W-roles.

| Target | Prime host order | Degree | Pair representatives | Full normalized U-images | W-search nodes | Actual pairs |
|---|---:|---:|---|---:|---:|---:|
| H_2 | 31 | 10 | 1,3,5 | 42 | 58 | 465 |
| H_3 | 79 | 26 | 1,2,4 | 1107 | 1186 | 3081 |
| H_4 | 193 | 64 | 1,2,4 | 6865 | 7193 | 18528 |

All three original hosts have zero complete target transversals, and all their pair toggles pass. Their explicit maps and replay counts are in [H_2 data](h2_cubic31_certificate_agent7.json), [H_3 data](h3_cubic79_certificate_agent7.json), and [H_4 data](h4_cubic193_certificate_agent7.json), with corresponding `_replay_` files. To replay all three, pass these three certificate paths in `problems/finite-induced-saturation-flip/im-results/` as positional arguments to the checker.

The smaller general circulants on 24 and 61 vertices remain the best bounds proved here for H_2 and H_3. The [uniform analytic lower bound](path-cut-linear-excess-agent7.md) gives minimum-host intervals [12,24], [16,61], and [21,193] for H_2,H_3,H_4 respectively. None is claimed sharp. The [unbounded ternary construction](path-cut-infinite-ternary-agent7.md) settles every r=4+3t, t>=0. Existence for r>=5 congruent to0 or2 modulo3 remains open.

## Separate geometric construction and the unbounded algebraic frontier

The [ternary norm-one theorem](path-cut-h4-ternary-agent7.md) supplies a second H_4 host in standard F_3^12, of order88452. Its exclusion is analytic, using the uniform lower bound3r+1 on representation dimension, and two explicit vector tables protect the two pair orbits. It does not improve the193-vertex upper bound.

The [period-three extension theorem](path-cut-ternary-period3-agent7.md) proves exact minimum diagonal-one Gram rank3r+1 for every r congruent to1 modulo3, with both determinant classes for r>=4. Its matrix-only saturation implication has an additional full-support-kernel hypothesis. The [full-ambient isotropic-connector extension](path-cut-infinite-ternary-agent7.md) removes that restriction and proves saturation for every H_(4+3t), t>=0.
