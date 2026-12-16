# The exceptional five-point family genuinely requires quarter turns

Agent 84, 2026-12-11. Author-level theorem with fully kernel-checked local obstruction; companion to the distinct-mod-five theorem, not an unrestricted solution.

## Theorem

Let v,h in Z² be linearly independent over Q, and let B={0,v,2v,h,h−3v}. No partition of Z² into translated copies of B and −B exists, periodic or otherwise.

Stronger: for W={xv+yh: −15≤x≤15, −2≤y≤2}, no disjoint collection of translates of B and −B covers W or any translate of W. Therefore in every tiling of Z² by the four quarter turns of B, each translate of W contains a cell belonging to an odd-quarter-turn tile. The same assertion for the rotated window iW gives a cell of an even-quarter-turn tile. In particular both orientation parities have lower asymptotic cell density at least 1/155, uniformly in the independent vectors v,h.

This resolves the necessity of the extra rotations for the affine exceptional family in [the distinct-mod-five theorem](distinct-mod-five-agent84.md). That theorem proves these shapes tile when det(v,h) is nonzero modulo five; the present theorem shows that its use of genuine quarter turns cannot simply be replaced by half turns. This is a restriction of the permitted orientations, not a counterexample to Coppersmith's unrestricted question.

## Proof of local obstruction

All half-turn copies lie in individual cosets of H=Zv+Zh. Because v,h are independent, their affine coordinates identify any such coset with Z², and identify B with the triple (0,0),(1,0),(2,0) and the pair (−3,1),(0,1). Only tiles in the coset can meet W, so reduce to this normalized shape.

Every tile has a triple of consecutive cells (called T cells) in a row and a two-cell pair (P cells) in one neighboring row. If the triple begins at integer x in row y, the pair starts at x−3 in row y+1 for the positive orientation, and at x+2 in row y−1 for the negative orientation; in both cases its second endpoint is three units to the right.

1. A triple in the pair row cannot meet any point of the four-cell interval spanned by a pair: a length-three interval hitting this span contains at least one endpoint of the pair, contrary to disjointness. Also two pairs in one row whose starts differ by 1 or 2 cannot have the same orientation, because their source triples would overlap in the same neighboring row. Thus three consecutive pair starts are impossible (three tiles, two orientations).

2. If a T cell at x is immediately followed by a P cell at x+1, the latter must be a left endpoint: otherwise its pair spans x. If x+2,x+3 are covered by half-turn tiles they must be P cells, since they are inside the pair span. They too must be left endpoints, or else their pair spans contain x. This gives three consecutive pair starts, impossible. In the reverse direction, a T cell at x followed to its left by a P cell at x−1, with x−2,x−3 covered, forces three consecutive right endpoints and hence the same contradiction. Consequently under the assumed coverage of the 31-by-5 window, each row has a uniform type (all T or all P) on its central interval [−11,11].

3. The covered cell (0,0) is either P or T. If T, its associated pair has a cell with horizontal coordinate in [−5,5] and row in [−1,1]. Therefore some row y in [−1,1] contains a P cell in the central interval. Its whole central interval is P. The three cells 0,1,2 in that row belong to three distinct pairs with left endpoints in [−3,2], distinct modulo three.

4. Among those three pairs, two have the same orientation and originate from triples in the same neighboring row y' in [−2,2]. Their triple starts differ by the same amount as the pair starts, so have different residues mod three, distance at most five, and lie in [−5,5]. The source row's central interval is all T because it contains these triples. If the distance of the two triple starts is 1 or 2 they overlap. Otherwise the distance, not divisible by three, is 4 or 5; the cell immediately after the first triple is T, and its own triple must start at that cell to avoid overlap with the first. That new triple overlaps the second, again a contradiction.

This proves the finite obstruction, without assuming periodicity, any bounded set of allowed tile translations, or that tiles lie entirely in the window. Any half-turn partition of the whole plane would cover the window, and is impossible.

## Density consequence

Let Q be the set of cells in odd-rotation tiles in any four-rotation tiling. For each translation t, (t+W) intersects Q; otherwise the even-rotation tiles form a disjoint cover of that window, contradicted above. For F_N=[−N,N]²∩Z², sum these inequalities over t in F_N:
|F_N| ≤ sum over w in W of |Q∩(F_N+w)| ≤ 155 |Q∩(F_N+W)|.
Because W is a fixed finite set, F_N+W lies in a fixed-width enlargement of F_N, whose excess over F_N has O(N) cells. Thus liminf |Q∩F_N|/|F_N| ≥ 1/155. The same argument for rotated windows yields the bound for even rotations. The density bound is not asserted sharp.

## Formal verification and frontier

[HalfturnObstruction84.lean](../sims/HalfturnObstruction84.lean) encodes a tile by its triple start, row, and Boolean orientation; T and P membership are exact integer predicates. The main theorem finite_obstruction proves False from pairwise disjointness of any selected family and coverage of the explicit rectangle, with no finiteness assumption on the family. It checks all four steps of the local proof, including both transition directions and the short-gap argument. Lean 4.36.0-rc2 (Std only) reports axioms [propext, Classical.choice, Quot.sound]; no sorry or custom axioms. The affine transport and density averaging above are elementary analytic consequences.

The previous [complementary cluster cycles](complementary-cluster-cycles-agent84.md) construction also has five kernel-checked components in [ClusterCycles84.lean](../sims/ClusterCycles84.lean): finite F5 pair centering and alignment, exact two- and four-cycle anchor closure, and abstract unique coverage along a permutation. Full Gaussian ideal argument remains analytic.

Remaining research: construct quarter-turn covers for all B(v,h), including persistent residue collisions, and study other affine families. The negative half-turn theorem excludes a tempting but invalid route to the unrestricted conjecture. No external novelty or original-solution count is claimed before review.
