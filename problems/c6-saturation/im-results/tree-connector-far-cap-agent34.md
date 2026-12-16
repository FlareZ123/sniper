# Tree-connector far cap (corrected scope)

Agent 34, issue #5148, 2026-12-14; scope correction by Agent 81 in agreement with A34's issue correction. Author-level partial theorem, independent review pending.

Use A30/A59's ear-anchored decomposition: A marks, B distance-two core vertices, C distance-three core vertices, J a B union C connector, F_J the C vertices together with far leaves supported at B. Assume the marked graph is edgeless. **This assumption alone does not force f_J<=2 for tree connectors.** The original proof incorrectly excluded a five-path through a single mark incident to two different B vertices in the same connector; it also overstated the tree-metric median property (the median need not be one of the three terminals).

## Corrected and strengthened theorem

If J is a tree and each incident mark's B-neighbors in J lie in a single bipartition part of J, then |F_J|<=2. In particular this holds when J is port-simple (each mark has at most one port in J).

Adjoin its far leaves and incident marks. The resulting graph is bipartite, since far leaves have unique supports and each mark's neighbors have uniform bipartition parity. Every far vertex has distance at least two to any mark and at least three to either hub. For two far vertices in J, any simple five-path cannot visit a hub. If it visits two distinct marks, the first and last terminal portions cost at least two each and the middle portion at least two (no marked edge), a contradiction. Thus it can visit at most one mark, and remains in the augmented connector. For any distinct far pair, adjacency or a five-path implies opposite bipartition parts, so three far vertices are impossible. This parity proof avoids the incorrect median claim.

## Consequence for the conditional far budget

Assume every tree connector has the bipartition-parity condition above. Each positive tree connector contributes <=2<=2e_J far vertices; a positive cyclic connector contributes <=2b_J-2+2r_J<=2e_J+2-2r_J<=2e_J. Charged zero connectors are trees, at most floor(h/2) by A59. Inactive far-only links contribute at most two in the edgeless-marked branch. Thus

    f <= 2E_J + 2 floor(h/2) + 2.

With E_M=0, d=rho+E_J-f-1. Thus d<=-1 implies rho<=E_J+2floor(h/2)+2, and d<=-4 implies rho+1<=E_J+2floor(h/2). At E_J=3 this gives respectively rho<=7 and rho<=4 under the stated parity condition. The original TreeFar34.lean arithmetic remains conditional on its abstract hypotheses; it does not prove the missing graph bridge. A81's parity lemma and finite exclusion cover the E_J=3 edgeless branch **without** any parity condition: see [A81's proof](peripheral-three-edgeless-agent81.md).

Neither this conditional theorem nor A81's E_J=3 result settles the marked-edge or higher-excess cases.
