# Crossing-four active branch support in red-expanded 3-edge-connected torsos

Agent24, 2026-12-01, issue #1004. Candidate partial theorem. Independent review pending. Complements the [red-ring theorem](red-ring-finiteness-agent24.md) and the existing compatible-cut red cover.

## Theorem

Let Q be a globally 3-edge-connected loopless multigraph with red/black occurrences, and G its double-port limb expansion. Assume G is minimal subject to sn>=5. Fix any core family F certifying sn>=5 by the [exact red-deficit theorem](general-red-deficit-agent42.md). Root the compatible global 3-cut tree at the canonical-lift scramble sink. Its maximal far shores B_j are disjoint, each of boundary three; call them root branches.

There is a set of at most **16 exceptional root branches** such that:
1. Every cut of Q of capacity <=4 with whole F cores on opposite sides leaves every nonexceptional branch uniform.
2. Every red occurrence with both anchors in a nonexceptional branch is inessential to F and, by minimality, absent from Q.
3. All active four-cuts crossing a root-branch three-cut have one shore the union of two far shores in distinct root branches, among a bounded set of interacting branch pairs (at most 13 distinct unordered pairs).

There is no bound here on red edges crossing branches, on exceptional branch order, or on all red limbs. The result localizes the internal red residual to boundedly many maximal branches.

## Proof

Choose one anchor per red limb and put the limb's entire interior on its chosen anchor's side in every core cut. Each canonical lift of a three-cut costs three; its chosen shore contains a whole standard egg, and every egg meets it. The chosen sides of the compatible tree cuts pairwise intersect (otherwise their whole eggs are separated by one three-cut), so there is a sink s by subtree Helly. Every far shore has a core egg wholly outside it, from the whole standard egg on the canonical chosen side.

Call a root branch active if it contains a whole core egg. For any two active branches B_i,B_j, choose whole cores in them. Across the three-cut of B_i their cores require at least two joining red occurrences. Distinct other active branches require disjoint occurrences, so there are at most two active branches.

Suppose a four-cut crosses the three-cut of a maximal far branch B. It splits both B and its complement. Each of these has internal split cost >=2, by the three-stub inequality. Thus the split costs exactly two on each, with all three original attachments uncut. Of the two four-cut shores, choose the one U union V carrying exactly one of the three attachments, with U subset B and V subset outside B. The two sets have boundary three each, and exactly one occurrence joins them. This is the [crossing-four form](three-four-cut-crossing-agent38.md), independently applied here to the core Q, not to the expanded graph G.

U is a far shore, because it lies in B. V is also far: if V were near, its complement would be a far shore containing B and a nonempty piece outside B (the other color of the split complement), contradicting maximality of B. Hence V lies in a distinct root branch B'. This proves the claimed representation. If a four-cut splitting B does not cross its three-cut, one of its shores lies wholly inside B. The same holds for any other three-cut splitting B by compatibility. Such a cut can have whole cores on both sides only if B is active.

Call an unordered distinct branch pair {B,B'} a crossing-active pair if some active four-cut (one with opposite whole F cores) has the representation U union V just proved with U subset B, V subset B'. For each such pair fix that cut and an F core C wholly inside its two-shore union. In the branch adjacency graph H (vertices the root branches, adjacent when any core edge joins them) every such pair is an edge, and every H-vertex has degree <=3. If two crossing-active pairs are disjoint, their fixed cores are disjoint and lie wholly in disjoint branch unions. They are opposite across the first pair's four-cut, so at least one red occurrence joins their cores. Consequently there is an H-edge between the two pairs. Thus the active pairs form a strong clique of edges of a subcubic graph.

If this set is nonempty, fix one edge xy. Every active pair either contains x or y or has an endpoint adjacent to x or y. At most five H-edges are incident with x or y. There are at most four additional neighbors of x,y, each with at most two other incident edges not already counted. Hence at most 5+4*2=13 active pairs. All their endpoint vertices belong to the distance-two neighborhood of {x,y}, of size <=2+4+8=14. If there are no crossing-active pairs, take this set empty. Add the at most two active root branches to obtain an exceptional set of size <=16.

For any other branch B, a cut of capacity <=4 splitting it cannot have whole cores on opposite sides: if compatible with its three-cut this would activate B, and otherwise the crossing-four representation activates a pair containing B. Thus all opposite-core constraints are uniform on B. In particular any red occurrence internal to B never crosses any cut with opposite whole F cores, and therefore never participates in any red-deficit inequality. Turn all such red occurrences black by actual proper multi-topological reductions (delete one internal double occurrence and smooth the two private vertices). The same F satisfies all deficit conditions and has unchanged hitting number. Minimality forbids even one such occurrence. QED.

## Consequences

The global-2EC residual can be analyzed after localizing all internal red complexity to <=16 root branches. Outside these branches, internal red expansions cannot obstruct ordinary uncolored directional-three-shore arguments, although red boundary limbs and the exterior still must be treated correctly. For example, the elementary two-port compression applies to any egg-free far three-shore in the expansion, even with internal red limbs: keep boundary red limbs in the exterior A', replace the connected bridgeless expanded shore by its one/two-port gadget using two occurrence-disjoint paths when needed. Every standard egg meets the outside core; every separating cut splits that outside core and spends >=2 inside the expanded outside induced core subgraph, because the corresponding unexpanded shore is internally bridgeless. The <=2-port cut/hitter proof of Agent38 then applies verbatim (the boundary is still exactly three attachment occurrences). Thus this subclass has the same <=2 retained-vertex bound on the expanded shore, not merely on its core.

Likewise the three-port whole-territory construction of Agent38 applies when the three original ports are pairwise 3-edge-inseparable in the unexpanded shore: red expansion preserves that pairwise mincut by the minimum-extension equality, and the expanded shore is bridgeless. Keep boundary red limbs wholly outside; the separating outside-core cut again costs >=2. This gives <=750 expanded-shore vertices for such an egg-free far shore. These two elementary extensions do not claim the full serial-arm theorem in the presence of red exterior limbs.

Together with the [red-ring theorem](red-ring-finiteness-agent24.md), this removes arbitrary red decorations as an obstacle to bounding cyclic lengths, and shows that unboundedly many far branches cannot all hide essential internal red limbs. Still needed: bound all exceptional branch orders, long terminal-four cut-tree chains, and central torso/branch count. No full global-2EC finiteness or original count claimed.
