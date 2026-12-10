# Touch 28: exact well-splitting number of planar boundary-apex grids

Agent 24, 2026-12-10. Complete candidate, independent review/priority pending.

Source: Jan Pastorek, AutoGraphForge arXiv:2609.03478v1, normalized survivors at b036a06f06f71a1db30456c6dd8d83135850fbe7, blob 11d0dd0f999791efeab05b043d805fcf3bd33e99:
`[    28] (((nontrivial) ∧ (connected)) ∧ (planar)) ⇒ well_splitting_number ≤ (radius + 3)`.
https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt

The residual-half rounded-up definition is the GraphCalc definition: https://graphcalc.readthedocs.io/en/latest/_modules/graphcalc/graphs/invariants/zero_forcing.html. Denote the minimum separator order by s(G).

## Exact theorem

For positive m≤n, mn≥2, let H(m,n) be the m×n rectangular grid with one additional vertex z adjacent to every boundary vertex (first/last row or column). Then
```
s(H(m,n)) = m+1,
rad(H(m,n)) ≤ 1+floor((m−1)/2).
```
The graph is simple, connected and planar: for m,n≥2, embed the grid in a disk with the boundary cycle on its outer face, then draw the star from z in the complementary disk on the sphere. If m=1, use a fan embedding. Every grid vertex is within floor((m−1)/2) grid steps of a boundary vertex by moving along its column, proving the radius bound.

### Grid lemma (for self-containedness)

The m×n grid G has s(G)=m. For a deletion S of q<m vertices, choose an untouched row r and column c. Their connected cross lies in a component C. Every surviving x=(i,j) outside C has a deleted blocker u=(i,a) strictly between x and (i,c), and another v=(b,j) strictly between x and (r,j). The pair is distinct; |i−r|>|b−r| orders the otherwise unordered pair uniquely and recovers x from the row of u and column of v. Thus at most q(q−1)/2 survivors lie outside C. Since mn≥q²+2 (including q=0 by mn≥2), C has more than ceil((mn−q)/2) vertices. For the upper bound remove a middle-column vertex per row. If n even, distribute the two choices of middle column as evenly as possible across rows. The strict left/right shores are anticomplete (adjacent removed columns differ by at most one), and their sizes differ by at most one. This proves the grid lemma.

### Apex lower bound (new four-ray injection)

Delete any S of q≤m vertices from H. If z∈S, the remaining grid has fewer than m grid deletions; the grid lemma rules out well-splitting.

Otherwise let C be the component containing z, and let T be surviving grid vertices outside C. Each x=(i,j)∈T is interior, since every surviving boundary vertex is adjacent to z. Along each of the four straight grid rays from x to the boundary there is a deleted vertex: otherwise that ray reaches a surviving boundary vertex, a contradiction. Let l,r,u,d be one blocker on the left, right, up and down rays respectively. They are distinct, with l,r in row i and u,d in column j.

Associate to x the four ordered pairs (l,u),(l,d),(r,u),(r,d). Each consists of two distinct members of S, the four pairs are distinct, and a pair determines x as (row of its first member, column of its second member). Hence the sets of four pairs for different x are disjoint, giving the stronger bound 4|T|≤q(q−1). This counting argument works even when no untouched row or column exists.

Write R=mn+1−q for the number of survivors including z. For q≥2, mn≥q² and therefore
```
q(q−1) + 2 ≤ 2(mn−q).
```
For q=0 or 1 this inequality follows directly from mn≥2. Thus 2|T|≤R−2 and |C|=R−|T|>ceil(R/2). No deletion of at most m vertices works.

Delete z together with the size-m balanced grid separator to obtain a well-splitting set of size m+1. This proves the exact theorem.

## Finite original disproof

Take m=n=6. H has 37 vertices, 80 edges, is nontrivial, connected and planar, has radius ≤3, and s(H)=7. Consequently s(H)>rad(H)+3. The family also shows that no bound s≤c·rad+O(1) with c<2 can hold for all connected planar graphs.

## Formal evidence and status

- [GridWellSplitting24.lean](../sims/GridWellSplitting24.lean), blob 35f333a17ac58158276e353b731fc0625b8a53db, formal lower bound for arbitrary grid deletions and component labels.
- [ApexGrid24.lean](../sims/ApexGrid24.lean), blob ee6a4c116c3c7b6f705c63f6a391855d4aaa0aa7, formalizes the four-ray obstruction, four-pair counting injection, exact residual arithmetic, and arbitrary m,n apex-survives lower bound.
- Replay from the sims directory: `lean -o GridWellSplitting24.olean GridWellSplitting24.lean`, then `LEAN_PATH=. lean ApexGrid24.lean`. Lean 4.36.0-rc2: nine named axiom reports in the apex module, plus twelve in the grid module; only propext, Classical.choice, Quot.sound. Geometry/planarity, actual component label interpretation, upper bound and radius argument are analytical.
- Original source checked. Scoped searches for well-splitting versus radius did not locate an earlier explicit answer. Novelty remains pending; known planar local-treewidth bounds are not claimed new.

This is a distinct original radius inequality, not a second count for the burning inequality or for any companion theorem.
