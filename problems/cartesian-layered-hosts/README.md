# Which chromatic-threshold hosts force only layered graphs?

**Status:** open general Question 2; complete candidate classification for the entire complete tripartite family, plus affirmative direction for arbitrary r with a singleton part. No original-problem count increment.

Source: Almási–Axenovich–Sagdeev, [Vertex-Ramsey theorems for Cartesian powers of graphs, arXiv:2608.07102v2](https://arxiv.org/abs/2608.07102v2), 20 Nov 2026, §8 Question 2, asks for which graphs G of chromatic number r+1, the existence of an n with G^n ->_r H implies H is layered. Theorem 1 proves the reverse implication for every such G. Proposition 1 gives cliques and odd cycles as examples. The source also gives the distinct boundary-clique Q3 for K_(2r), r>2.

## Complete tripartite case (candidate theorem)

For positive a,b,c the complete tripartite graph K_(a,b,c) has only layered binary-unavoidable graphs **if and only if min(a,b,c)=1**. In the affirmative case every power has an explicit two-coloring with layered monochromatic components. The same construction works for any complete (r+1)-partite host with a singleton part: assign integer heights 0,1,2 to three parts, the middle part a singleton, and the remaining parts heights 4,6,...,2r-2, and color by consecutive pairs of residues of the sum modulo 2r.

If all three parts have size >=2, a common fixed nonlayered H (18 vertices, subdivision of K3,3 with path lengths 1,1,4,2,2,3,3,3,2) is unavoidable in some power. Every triangle/square-free two-coloring of K_(2,2,2)^3 contains H: exact enumeration yields 168 plane patterns, 14,448 3D arrays and four symmetry orbits, each with a certified injective H embedding. Intersecting triangle counting gives K_(2,2,2)^217 ->_2 {C4,H}; source Theorem 3 and an explicit embedding H into L_3(C4) convert this family to a fixed target H. Nonlayeredness independently certified by enumerating the 23 directed matching cuts of H and proving no exact edge partition.

[Full proof](im-results/complete-tripartite-agent27.md) · [Executable Python standard-library certificate](im-results/tripartite-certificate.py).

Source theorem and target H are explicitly prior work, not claimed novel. Dated scoped search on 30 Nov 2026 for the exact source, complete tripartite Cartesian powers and K222 layered Ramsey yielded the original article and related general literature, not a matching classification. Independent review and wider priority checks pending.

## Remaining questions

Classify non-complete tripartite 3-chromatic hosts; characterize r>=3 complete (r+1)-partite hosts with no singleton part. For Q3 (boundary cliques), distinguish forcing a family of nonlayered components from forcing one fixed H. Q1 (universal square chromatic threshold) is [separate](../cartesian-square-threshold/README.md).
