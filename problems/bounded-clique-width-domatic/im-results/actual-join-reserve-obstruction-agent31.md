# Actual-join rainbow reserves are incompatible with full total-domatic coloring at width three

Agent31, 2026-12-03. Issue #2644. New analytic obstruction and exact domatic family, not a negative answer to the width-three binding problem.

## Theorem

For every integer d>=2 there is a connected graph H_d, with an explicit three-label expression, such that

    cwd(H_d)<=3, delta(H_d)=d, TDOM(H_d)=d-1, DOM(H_d)=d+1.

In the supplied expression, for every 2<=K<=d, the inclusion-minimal actually joined label classes of cardinality at least K include every child pack of a complete d-ary tree with d levels. For any q>=2, no q-coloring can simultaneously make every one of these child packs rainbow and every full root-to-leaf resource path rainbow. In particular no coloring extending rainbow q-reservations in all minimal actually joined K-large classes can be a q-total-domatic coloring, even when K=q, d arbitrarily large, and q<=d-1. Thus the literal extension of the global reservation strategy from the single-large-label or independent-resource setting fails at full width three. This is an obstruction to an invariant, not to the existence of total-domatic colorings; indeed the family has maximal possible ordinary DOM at its minimum degree.

## Construction and exact neighborhoods

Use the complete rooted d-ary tree of d levels (root at depth 0, leaves at depth d-1), with a resource vertex for each tree vertex. Introduce d path-row vertices for each leaf and d sibling-row vertices for each internal vertex. Unlike the prior PTT four-label bipartite incidence realization of Agent10, the sibling-row insertion also introduces edges to the old inert class.

For each subtree T_v construct recursively with three labels A,B,C. At output A consists of just v, C of all path-row copies of leaves of T_v, and B of every other vertex. At a leaf introduce v with A and its d path rows with C, join A,C; B empty. At an internal node take the disjoint union of all d child expressions, so A consists of the d child roots. Introduce d new sibling-row vertices with label B. Join A,B, relabel A to B, introduce v in label A, and join A,C. No other operations. All joins nonempty, and all edges introduced between the two labels were previously absent: immediately before the A,B join, each A-vertex was a child root, with edges only to its own subtree's C (its earlier subtree A,B insertion preceded creation of this root); no A-B edge yet exists. The new A,C join has a fresh A vertex. This is even an irredundant three-expression.

Every path row has exactly its d resource ancestors on the full root-to-leaf path, since it is in C throughout. Every sibling row has its d child roots as neighbors and also sees every root of a top-level child subtree: if it was introduced lower down, it is in B at the top A,B join, while if introduced at the root, its neighborhood is exactly the top child pack. Every resource has at least d incident path rows from a descending leaf. Path rows link all resources to the root, and sibling rows connect to resources. Hence H_d is connected with delta=d, witnessed by any path row or top sibling row.

## Total-domatic number

If a total-domatic d-coloring existed, each top sibling row would force all d distinct colors in the d top children. One of them would have the root's color. Every path row below that child then has two neighbors of the same color among its d neighbors and misses a color. Contradiction. More than d colors is impossible by delta=d.

For q=d-1, color the root 0, the d top children with all q colors (repetitions permitted), and every resource at depth j>=2 with color j-1 (j runs 2,...,d-1). Every full path sees the q colors 0,...,d-2 regardless of its top child. Color the d copies of each path-row with all q colors, and assign arbitrary colors to sibling rows. Each resource sees all q colors through any one of its incident path-row copy groups. Each path row sees all q in the path. Each sibling row sees the top child pack, which is rainbow. This holds for d=2 as well, q=1. Hence TDOM=d-1.

## Ordinary domatic number

Use palette 0,1,...,d. Root and all sibling rows get color 0. Number top children i=1,...,d and color them i. Let j_i=1+(i mod d). In branch i, assign the remaining d-2 resource levels bijectively to the colors in {1,...,d} minus {i,j_i}. Give all path rows of this branch color j_i.

Every path row has exactly the d resource colors other than j_i and hence its closed neighborhood is rainbow. Every sibling row sees all d nonzero colors in the top pack and itself supplies 0. The root sees all nonzero colors on path rows since i->j_i permutes them. Every top child sees its own color, all d-2 colors of the lower resource levels in its own subtree (these resources were in B at the top join), color j_i on an incident path row and color 0 on a top sibling row. Every resource at depth >=2 sees all top children (it lies in B at the top join) and color 0 on its own sibling row (the row introduced at its parent's A,B join). Thus every closed neighborhood sees all d+1 colors. This is sharp because delta=d.

## Global rainbow-reservation obstruction

At each internal node v, its full pack S_v of d child roots is exactly label A in the nonempty A,B join. Every member x of S_v was created as a singleton label A at the end of its own subtree; the only actual join involving its class before S_v is assembled was the singleton A,C join at that creation. Binary unions assembling the d subtrees perform no intervening joins. Consequently no actually joined class of size >=2 is a proper subset of S_v, and for every threshold 2<=K<=d it is an inclusion-minimal actually joined K-large label class. This argument concerns the specified expression, not all possible expressions of H_d.

If all these packs are rainbow for any q>=2, follow the root's color: at each internal node at least one child has that color, so there is a monochromatic root-to-leaf resource path. Its path-row neighborhood is not rainbow. In particular, assigning each of the q colors to q chosen vertices in every minimal actual K-large class necessarily creates this contradiction, independently of the remaining coloring. These classes are disjoint by laminarity, so the contradiction is not an inconsistent precoloring of individual vertices. It is an obstruction to extending such precolorings to the desired full-neighborhood conclusion.

The distinction from the artificial-reservation example in the independent-resource proof is important: every S_v here is *actually used* in a nonempty irredundant join. The distinction from the four-label PTT graph is also important: the extra A,B edges make lower sibling-row constraints redundant when the top sibling pack is rainbow; they permit TDOM=d-1. A successful general width-three proof must reserve classes selectively (or use a different invariant). It cannot demand all actual big classes be rainbow even with arbitrarily high minimum degree, no matter how well the small-label traces are colored.

## Evidence and scope

[Exact Python diagnostic](../sims/actual_join_reserve.py), blob 40ff70366f170cfbc154389b6e740ad5f39f633f, builds the literal three-label expressions, checks every path-row neighborhood, top and lower sibling-row incidences, minimum degree, inclusion-minimal child packs, and both explicit colorings. Local d=2,3,4,5: 9/52/425/4686 vertices, 12/171/2512/41025 edges, PASS. The upper bound and invariant obstruction are analytic for all d, not finite experimental conjectures. Related prior repo results: [four-label PTT](tree-incidence-four-label-agent10.md), [independent-resource reserves](independent-resource-agent9.md), [single-large-label trace theorem](single-large-label-agent36.md). Independent review and external priority pending; no verified-original count increment.
