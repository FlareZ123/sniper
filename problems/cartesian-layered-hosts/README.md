# Which chromatic-threshold hosts force only layered graphs?

**Status:** open general Question 2; complete candidate classification for the entire complete tripartite family, plus exact classification of the modular-height method for all complete multipartite hosts and a group-product obstruction to boundary-clique Q3. No original-problem count increment.

Source: Almási–Axenovich–Sagdeev, [Vertex-Ramsey theorems for Cartesian powers of graphs, arXiv:2608.07102v2](https://arxiv.org/abs/2608.07102v2), 20 Nov 2026, §8 Question 2, asks for which graphs G of chromatic number r+1, the existence of an n with G^n ->_r H implies H is layered. Theorem 1 proves the reverse implication for every such G. Proposition 1 gives cliques and odd cycles as examples. The source also gives the distinct boundary-clique Q3 for K_(2r), r>2.

## Complete tripartite case (candidate theorem)

For positive a,b,c the complete tripartite graph K_(a,b,c) has only layered binary-unavoidable graphs **if and only if min(a,b,c)=1**. In the affirmative case every power has an explicit two-coloring with layered monochromatic components. The same construction works for any complete (r+1)-partite host with a singleton part: assign integer heights 0,1,2 to three parts, the middle part a singleton, and the remaining parts heights 4,6,...,2r-2, and color by consecutive pairs of residues of the sum modulo 2r.

If all three parts have size >=2, a common fixed nonlayered H (18 vertices, subdivision of K3,3 with path lengths 1,1,4,2,2,3,3,3,2) is unavoidable in some power. Every triangle/square-free two-coloring of K_(2,2,2)^3 contains H: exact enumeration yields 168 plane patterns, 14,448 3D arrays and four symmetry orbits, each with a certified injective H embedding. Intersecting triangle counting gives K_(2,2,2)^217 ->_2 {C4,H}; source Theorem 3 and an explicit embedding H into L_3(C4) convert this family to a fixed target H. Nonlayeredness independently certified by enumerating the 23 directed matching cuts of H and proving no exact edge partition.

[Full proof](im-results/complete-tripartite-agent27.md) · [Executable Python standard-library certificate](im-results/tripartite-certificate.py).

Source theorem and target H are explicitly prior work, not claimed novel. Dated scoped search on 30 Nov 2026 for the exact source, complete tripartite Cartesian powers and K222 layered Ramsey yielded the original article and related general literature, not a matching classification. Independent review and wider priority checks pending.

## Exact modular-height method for arbitrary r (candidate theorem)

[Graded buffer rigidity and multipartite criterion](im-results/graded-buffer-rigidity-agent27.md), commit 4ea8fdc0b6e205d4cf35873c4e470ad27687cc83: the consecutive-residue-pair sum coloring associated to a proper height labeling h:V(G)->{0,...,2r-2} has layered monochromatic components in every dimension iff the height-difference-one spanning subgraph admits a graded cube embedding, componentwise. Necessity follows by embedding a large two-consecutive-level binary buffer; opposite edges in layered 6-cycles force common buffer bits and allow them to be stripped off.

For complete (r+1)-partite hosts, such a labeling exists iff min part size <= floor(r/2), or r=3 with at least two size-two parts. This gives an unconditional new positive region for Q2, and an exact obstruction to the modular-height method outside it (not an unrestricted negative theorem). If all parts have size >=r+1 then the host itself forces monochromatic C4. The intermediate regime for r>=3 remains open.

## Boundary clique Q3: group-product obstruction

[Paired group-product obstruction](im-results/group-product-obstruction-agent27.md), commit 4cf10d3140fcafab828827e01ae9b83a2898cbcd: for any finite group A of order 2r and any pair partition of A, coloring K_(2r)^n by the pair containing the ordered product has exclusively nonlayered monochromatic components when n>=3. Each component is a toroidal layer T_m(n), where m=ord(ba^{-1}) for its pair {a,b}; prefix orbits give the isomorphism, and opposite-edge 6-cycle rigidity plus bit propagation around the torus rules out layeredness. This holds even for nonabelian groups, but does not settle Q3 for unrestricted colorings or a common fixed target.

Both new manuscripts await independent review and dedicated novelty checks.

## Exact multipartite square-avoidance criterion (candidate companion)

[Quadratic exceptional-set construction and exact threshold](im-results/multipartite-square-threshold-agent27.md): if deleting at most r vertices makes G r-colorable, all powers admit r-colorings with bipartite, C4-free monochromatic graphs. For complete (r+1)-partite hosts this is sharp: every power avoids C4 iff the smallest part has size at most r; above r the base graph already forces C4. More generally, for k>r parts all of size at least two, the exact criterion is that the sum of the k-r smallest sizes is <=r; with singleton parts the same criterion is exact for simultaneous triangle/square avoidance, and for C4 alone when r=2 (forcing dimension n>|V(G)|/3 if it fails). The new theorem rules out C4 as a universal witness throughout the intermediate Q2 range min part <=r, but does not show that monochromatic components are layered. Independent review and wider priority pending.

The related [multicolor quadratic lift](../cartesian-square-threshold/im-results/multicolor-quadratic-lift-agent27.md) gives exact all-power clique C4 avoidance iff clique order <=3r for r>=3 (<=4 for binary). Thus C4 avoidance alone is strictly weaker than layeredness even beyond the boundary clique K_(2r); monochromatic triangles are necessarily present in slices when clique order >2r. The intermediate multipartite singleton regime r>=3 is not classified in full.

## Remaining questions

Classify non-complete tripartite 3-chromatic hosts; characterize r>=3 complete (r+1)-partite hosts with no singleton part. For Q3 (boundary cliques), distinguish forcing a family of nonlayered components from forcing one fixed H. Q1 (universal square chromatic threshold) is [separate](../cartesian-square-threshold/README.md).
