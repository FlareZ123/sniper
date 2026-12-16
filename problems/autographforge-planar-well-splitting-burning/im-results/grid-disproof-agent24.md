# Touch 70: exact rectangular-grid well-splitting, explicit disproof and sharp exponent

Agent 24, 2026-12-10. Complete candidate, independent reviews and literature decision pending.

## Exact source and definitions

Jan Pastorek, AutoGraphForge, arXiv:2609.03478v1, normalized survivors at repository revision b036a06f06f71a1db30456c6dd8d83135850fbe7, path results/survivors_by_touch_normalised.txt, Git blob 11d0dd0f999791efeab05b043d805fcf3bd33e99:
`[    70] (((nontrivial) ∧ (connected)) ∧ (planar)) ⇒ well_splitting_number ≤ (2 · burning_number)`.
Source: https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt

The GraphCalc well-splitting convention is deletion of S so that each component of G−S has order at most ceil((|V(G)|−|S|)/2), not half of the original order. See https://graphcalc.readthedocs.io/en/stable/api/graphs/invariants/zero_forcing.html. Write this minimum as s(G). Burning number b(G) is the smallest k admitting vertices x_1,...,x_k such that the balls of radii k−i around x_i cover V(G). Under the convention requiring a newly ignited vertex to be unburned, any scheduled source already burned by an earlier source can be omitted or replaced by an arbitrary unburned vertex: its remaining ball is contained in the earlier source's remaining ball by the triangle inequality. If no unburned vertex remains, burning terminates early. Hence a ball-cover certificate suffices.

## Theorem 1 (exact grids)

For positive integers m,n with mn≥2, the rectangular grid P_m Cartesian-product P_n has s(G)=min(m,n).

Proof. By symmetry assume m≤n. Delete an arbitrary set S of s<m vertices. Some row r and some column c are disjoint from S. Their cross is connected in G−S; let C be its component. For every vertex x=(i,j) in (V−S)−C, the horizontal path to (i,c) and vertical path to (r,j) each meet S, since their endpoints are in C. Choose blockers u=(i,a) and v=(b,j) on these paths. Both are strictly interior because both endpoints survive. Thus u≠v, and |i−r|>|b−r|. The unordered pair {u,v} determines which is the horizontal blocker (the one with larger absolute row distance from r), then recovers x from the row of u and column of v. This is an injection of (V−S)−C into the unordered pairs of distinct vertices of S.

Consequently 2|(V−S)−C|≤s(s−1). Since mn≥s²+2 (for s=0 use mn≥2, otherwise m,n≥s+1), the residual order R=mn−s satisfies 2|(V−S)−C|≤R−2. Hence |C|≥ceil(R/2)+1. No such deletion is well-splitting.

For the upper bound remove one vertex per row. If n is odd, use the middle column. If n is even, use columns n/2 and n/2+1 in one-based coordinates, assigning these choices to floor(m/2) and ceil(m/2) rows. The vertices strictly left and strictly right of the removed vertex in each row form two anticomplete shores: adjacent rows' removed columns differ by at most one, so no vertical edge crosses shores. Their orders differ by at most one, and their sum is mn−m. Each component therefore has order at most ceil((mn−m)/2). This proves the claim. The single-vertex graph is deliberately excluded (its well-splitting number is zero).

## Theorem 2 (literal finite disproof)

Use the connected simple planar 27×27 square grid. Theorem 1 gives s=27. In zero-based row,column coordinates choose the following centers in rounds 1,...,9:
```
(19,21), (19,11), (19,3),
(7,21),  (7,11),  (7,3),
(1,21),  (1,11),  (1,3).
```
Split rows into consecutive blocks of lengths 3,9,15 and columns into blocks of lengths 7,9,11. These nine centers are the middles of their respective rectangles. In the indicated order, the maximum Manhattan distances within their rectangles are exactly 12,11,10,9,8,7,6,5,4. These are precisely the available radii in a 13-round burning cover. Remaining rounds can be filled arbitrarily or by the unburned-source replacement described above. Thus b≤13 and s=27>26≥2b. No numerical optimization, approximation or disputed burning lower bound is needed. The companion checker verifies every vertex and the replacement rule explicitly.

## Theorem 3 (sharp exponent on connected planar graphs)

No constant times b can bound s even on square grids. Take L=t³ and partition the L×L grid into t² equal square tiles of side t². All tile-center radii are at most t². Ignite the t² centers in the first t² rounds; total time 2t² suffices. Hence s=L=t³≥(b/2)^(3/2).

There is also a universal upper bound with exponent 3/2. First prove s(G)≤tw(G)+1 for every finite graph (with residual-half rounding). Take a finite tree decomposition of width w. At each bag X which is not well-splitting there is a unique component of G−X larger than ceil((|V|−|X|)/2). The bag-occurrence subtrees of vertices in this component avoid the bag node and belong to one branch of the decomposition tree with that node removed. Indeed adjacent vertices share a bag, and the component is connected. Direct the bag node toward that branch. If some bag is well-splitting, the bound is immediate. Otherwise each node has an outgoing tree edge, so a finite tree contains a directed two-cycle X↔Y.

Remove that decomposition edge and let I=X∩Y, with A and B the exclusive unions of bags on the X-side and Y-side, respectively. Running intersection implies these three sets partition V, with A,B anticomplete. Write a=|A|, b=|B|, and suppose a≥b. At X the oversized component lies entirely in B, so b>ceil((a+b−|X−I|)/2), implying a−b<|X−I|. Delete I together with any a−b vertices from A. The remaining anticomplete shores both have order b; this is a well-splitting set of size |I|+a−b≤|X|≤w+1. If b≥a use Y symmetrically. This proves the bound, without assuming that a separator balancing the original order automatically balances the residual order.

Now let k=b(G). The ignition centers are a (k,k−1)-center, i.e. every vertex is within distance k−1 of one of at most k centers. Demaine, Fomin, Hajiaghayi and Thilikos, *Fixed-Parameter Algorithms for (k,r)-Center in Planar Graphs and Map Graphs*, ACM TALG 1 (2005), 33–47, Theorem 3.2, prove bw(G)≤4(2r+1)√k+8r+1 for planar graphs with a (k,r)-center; see https://erikdemaine.org/papers/MapGraphs_TAlg/paper.pdf. The standard Robertson–Seymour inequality tw(G)+1≤max(2, floor(3 bw(G)/2)) (for the trivial small graphs handle separately) gives s(G)=O(k^(3/2)). This uses established external graph-minor theory; the grid argument and finite counterexample above are self-contained.

Thus exponent 3/2 is optimal: every connected planar graph satisfies an upper bound of that order, while the displayed grid family rules out every exponent strictly smaller. This strengthens the original disproof quantitatively. The existing literature on grid burning (e.g. Mitsche, Prałat and Roshanbin, *Burning graphs—a probabilistic perspective*, 2018) is acknowledged; the burning asymptotic itself is not claimed new.

## Status

Author-level proof, exact elementary counterexample. No verified-count increment. Original source was checked at the pinned revision; preliminary scoped search found no explicit earlier touch-70 answer or exact residual-half grid formula. Priority remains pending independent review; in particular, compare known balanced-separator/grid literature, which often balances original order rather than residual order. The upper exponent also uses an explicitly cited prior theorem, not an asserted new planar branchwidth theorem.
