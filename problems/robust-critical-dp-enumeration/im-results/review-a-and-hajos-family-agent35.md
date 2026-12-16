# Independent review A35: robust 4-critical counterexample and an infinite family with a deficit at every palette

**ACCEPT the original negative answer to Problem 1.12**, on the exact Agent22 proof blob `f39f487817f961a24dfe7dddb3857846137a0e31` and checker blob `4b5080b03e95f5d54be7bdebf7f1449330c056b2`. This is a genuinely independent separator certificate, with a different spanning tree and different counting algorithm. The new family theorem below is a companion pending distinct independent review.

## Exact source and scope

Bernshteyn–Kaul–Mudrock–Sharma, *On strongly and robustly critical graphs*, [J. Graph Theory 112 (2026), 469–483, DOI 10.1002/jgt.70033](https://onlinelibrary.wiley.com/doi/full/10.1002/jgt.70033), first published 16 April 2026, Problem 1.12 asks whether every k-fold cover of a robustly k-critical graph has at least its ordinary k-coloring count. Definition 1.8 explicitly requires k-criticality and that every bad (k−1)-fold cover is canonical, including partial matchings in Definition 1.7. The published text still poses the question. It is distinct from Problem 1.11 (strong but not robust criticality) and Conjecture 1.13 (large clique joins). A scoped 4 December 2026 search of exact wording, the author names, robust-critical enumeration and counterexamples returned the question and its known affirmative special cases, not an earlier negative answer. This is favorable scoped priority, not an exhaustive external novelty claim.

Let G have vertices 0 through 8 and edges
`04 08 01 03 14 12 16 26 27 36 37 38 45 58 56 67`.
Write e=45. Independent degree-ordered recursive counting gives P(G,3)=0, P(G,4)=1512, P(G/e,4)=456, and 1488 colorings of the original transposition cover. Each edge deletion is 3-colorable. Consequently G is 4-critical (each edge deletion is colorable with three colors, assigning a fresh fourth color to one endpoint gives a four-coloring, and there are no isolated vertices).

## 1. Independent robustness certificate via a separator

A full 3-fold cover can be represented by one permutation per oriented edge; the permutation maps a color at the first endpoint to its forbidden color at the second. Every full cover can be relabeled along a spanning tree to make its tree permutations identities. A normalized full cover of a connected graph is canonical iff all remaining permutations are identities.

Use separator S={1,3,6}. Component A includes vertices (1,3,6,2,7), with tree edges 16,36,26,67 and chords 12,27,37. Component B includes (1,3,6,0,4,5,8), with tree edges 16,36,01,04,08,45 and chords 03,14,38,58,56. The two pieces share the boundary tree edges 16,36; their tree union is a spanning tree of G, and their chord sets are disjoint and exhaust its other eight edges. The normalization is therefore compatible. There are exactly 12 possible boundary assignments (c1,c3,c6) satisfying c1≠c6 and c3≠c6.

For each choice of chord permutations in one piece, compute the subset of these 12 boundary values that extend to a coloring of that piece. The extension sets have the following exact histogram, where each count includes every normalized permutation tuple, not just symmetry representatives.

| Boundary-set size | A (6^3 choices) | B (6^5 choices) |
| --- | ---: | ---: |
| 6 | 1 | 1 |
| 8 | 12 | 21 |
| 9 | 32 | 278 |
| 10 | 87 | 1161 |
| 11 | 60 | 3090 |
| 12 | 24 | 3225 |
| total | 216 | 7776 |

There are no other sizes. In either piece, the identity tuple is the unique size-six case. With lexicographically ordered boundary assignments and bit indices starting at zero, its masks are 924 and 3171, respectively (disjoint complements). All other pairs intersect, already by 8+6>12. Thus the whole graph has a coloring for every noncanonical normalized full cover; the canonical cover has none. This is a 7,992 local-tuple calculation in place of enumerating all 1,679,616 global covers. The independently implemented exact mask algorithm enumerates the 48 and 192 tree-proper local colorings, intersects precomputed per-chord forbidden-pair filters, and projects onto the common boundary. There are 90 and 198 distinct masks; all 17,820 mask pairs were explicitly compared as a redundant independent check of the pigeonhole conclusion.

A bad partial cover has a full completion, which is still bad and hence canonical. If a pair is missing on any edge, take the three-coloring of its edge deletion and relabel its forced-equal endpoint color to that pair: the partial cover is then colorable. Thus the only bad partial or full 3-cover is canonical. This proves robust 4-criticality exactly in the source definition.

The original 4-fold single transposition frees two equal pairs, each admitting P(G/e,4)/4=114 colorings, and removes two ordered distinct pairs, each admitting P(G,4)/12=126. Hence its count is 1512+2(114−126)=1488<1512. The independent computation verified the same count directly. This proves the original negative answer. In fact a fixed-point-free permutation on the same edge gives 1512+4(114−126)=1464.

## 2. New marked-edge composition lemma

Call a marked edge xy of a robustly k-critical graph *terminal-total* if for every full (k−1)-fold cover of G−xy and every prescribed color at either x or y there exists a coloring of G−xy using that color. This is a property of all full covers, invariant under relabeling. Let R be the relation of attainable pairs of terminal colors. Terminal-total means R projects onto both entire fibers. If R is a perfect matching, add that matching as the forbidden pairs on xy. The resulting bad cover of G is canonical by robustness; hence the restriction to G−xy is canonical. Conversely a canonical restriction has exactly the diagonal relation, because G is edge-critical.

**Lemma.** Take two robustly k-critical graphs with terminal-total marked edges x1y1 and x2y2. Delete these edges, identify x1 with x2, and add the edge y1y2, which becomes the new marked edge. The resulting Hajós sum is robustly k-critical and the new edge is terminal-total.

Proof. Let r=k−1. For a full r-cover with the new edge deleted, the attainable relation between y1,y2 is the relational composition R1^T R2, where Ri relates colors at the shared x to those at yi. It is total in both directions. If the full cover is bad then this composed relation is contained in the closing edge's forbidden perfect matching, so equality holds. If a composition of two bi-total relations on equal finite sets is a perfect matching, each factor is a perfect matching: for every intermediate color some first terminal color reaches it; if it reached two last colors, the composition would have two outputs at a first color. Thus the second relation has one output in every row and, by column-totality, is a bijection. Composing with its inverse proves the first is a bijection as well. Each deleted-edge restriction is consequently canonical by the preceding observation, and their labels can be coordinated at the shared vertex. The closing forbidden matching is precisely equality in these labels, so the entire bad cover is canonical.

For completeness the Hajós sum is k-critical: in ordinary r-colorings of either marked-edge deletion, its terminal colors must coincide, so closing the edge makes r-coloring impossible. Deleting the closing edge permits colorings of the two pieces. Deleting an interior edge f of piece i permits an r-coloring of Gi−f with its original marked edge still present and distinct terminal colors; on the other piece use an r-coloring of Gj−ej with equal terminal colors. Coordinate the shared color and the new closing edge is satisfied. There are no isolated vertices, and an extra color at one endpoint of a deleted edge gives a k-coloring. Thus every proper subgraph is r-colorable. The missing-pair argument above extends robustness from full to partial covers. Finally the composed relation for deletion of the new edge is bi-total, so the property propagates. QED.

## 3. Exact terminal-total certificate for the seed

For G−45 use exactly the same A-piece. In B replace tree edge 45 by 56; its remaining chords are 03,14,38,58. For each of the 6^4=1296 local tuples, each terminal v in {4,5}, and each prescribed color a, project its compatible local colorings onto the 12 boundary values. These 7776 cases have size histogram 4:216, 5:720, 6:2664, 7:3168, 8:1008, with 108 distinct masks. Every one of these 108 masks intersects every one of the 90 A masks (9720 exact distinct-mask checks). This proves terminal-totality for the marked seed e=45, with the same independent projection algorithm. An additional direct spanning-tree census on G−45 (279936 full normalized covers, different tree) agreed: every terminal relation is bi-total; only the identity tuple has a perfect-matching relation. The smaller separator certificate suffices.

The [Lean certificate](RobustSeparatorAgent35.lean) independently encodes the 12 boundary, four A and sixteen B assignments by finite types. It proves the pigeonhole step and the normalized noncanonical-colorable theorem, canonical-uncolorable theorem, and terminal-intersection theorem. Lean 4.36.0-rc2 run exits zero. The finite Boolean computations use native_decide, i.e. compiled evaluation is a trust dependency; the abstract implications and membership steps are kernel-checked, with no sorry. See [Python certificate](separator-and-family-agent35.py) for separate standard-library exact enumeration and all ordinary counts.

## 4. Two analytic extension gadgets

K4 is robustly 4-critical: normalize the three edges at a vertex. If another edge moves a root color, choosing that root color leaves a nonfull 2-fold matching on the remaining triangle, which admits a coloring; otherwise all matches are identities. A triangle with two colors and a missing forbidden pair can be colored by choosing a color at an endpoint unmatched to the next vertex, choosing a compatible color at the third vertex, then extending. Edge-criticality handles partial covers. Any marked edge of K4 is terminal-total: after fixing one terminal, its two common adjacent neighbors have at least two colors each; color them in order and the other terminal, constrained by two colors at most, has a choice.

Let W be the six-vertex odd wheel, the join of C5 with K1. It is robustly 4-critical by the source Proposition 1.9, or directly: normalize the spokes. In any noncanonical full 3-cover some rim permutation moves a center label; removing that label leaves the rim cycle with a nonfull matching and two colors per vertex. A cycle with such a matching is colorable by first fixing an unmatched endpoint color and then proceeding from that endpoint around the other direction of the cycle. This leaves the final vertex no conflict with the fixed endpoint and at most one with its predecessor. Ordinary wheel criticality and the missing-pair argument handle partial covers. A marked rim edge is terminal-total: delete it to leave a cone over a path. Fix either endpoint color, choose a compatible center color and greedily extend along the path from the fixed endpoint; each other rim vertex has at least two available colors after fixing the center, so at least one remains.

## 5. All palettes, all sufficiently large orders, explicit counts

For any marked graph let M(q) be the q by q ordinary extension matrix of its marked-edge deletion, indexed by terminal colors. Global label symmetry gives diagonal D(q)=P(G/e,q)/q and off-diagonal O(q)=P(G,q)/(q(q−1)). Its eigenvalues are row sum R=D+(q−1)O and difference L=D−O. Under marked Hajós composition the ordinary extension matrix is the product of the two matrices (one transposed, harmless by symmetry); hence both R and L multiply. Closing the marked edge with canonical matching gives q(q−1)O=(q−1)(R−L) ordinary colorings. A single twisted edge with permutation moving m labels has exactly mL more colorings than the ordinary count. Therefore if L<0, a derangement gives a strict deficit −qL.

For the seed, exact independent-set partition coefficients in the falling-factorial basis, indexed by number of blocks k=0,...,n, are
G: (0,0,0,0,63,281,319,129,20,1);
G/e: (0,0,0,1,18,59,49,13,1).
The standard restricted-growth partition recursion assigns each successive vertex to an existing independent block or a new block (in first-appearance order), so counts each proper partition once. Multiplying each coefficient by (q)_k counts its distinct labelings. The checker verifies these coefficients and the polynomial identity
L(q)=((q−1)P(G/e,q)−P(G,q))/(q(q−1))
=−(z+2)(2z^4+11z^3+25z^2+24z+6), z=q−4.
All coefficients of the negative expression are positive, so L(q)<0 for every integer q≥4. This is an exact polynomial identity, verified by expansion or ten integer evaluations of polynomials of degree at most nine after clearing denominators.

For K4−e, D=(q−1)(q−2), O=(q−2)(q−3), hence L=2(q−2)>0. For the rim-deleted W, a path of length four lies in the q−1 colors other than the center. A prescribed equal pair of endpoints leaves q−1 center choices, a distinct pair q−2. The four-step walk counts in the complete graph on q−1 labels give D=(q−2)^4+(q−2), O=(q−2)((q−2)^4−1)/(q−1). Hence L=(q−2)((q−2)^2−(q−2)+2)>0.

Starting from G, compose with a copies of K4 and b copies of W, always using the new marked edge. The composition lemma proves robust 4-criticality and terminal-totality throughout; the product formula gives L(q)<0 for every q≥4. At palette 4, the seed has R=492, L=−12; the gadgets have (R,L)=(12,4), (48,8). Thus the graph on n=9+3a+5b vertices has
P(G_ab,4)=1476·12^a·48^b+36·4^a·8^b,
and its single-derangement full 4-cover has
1476·12^a·48^b−12·4^a·8^b
colorings, a deficit of 48·4^a·8^b. All n≥17 occur since 8,9,10 are nonnegative combinations of 3 and 5, and adding 3 covers all larger integers. This proves infinitely many counterexamples at every sufficiently large graph order, with P_DP(G_ab,q)<P(G_ab,q) simultaneously for every integer q≥4. This companion does not claim the exact overall DP minimum. It does not settle whether smaller orders occur. The novel marked-terminal closure and family require their own independent mathematical review; they are not extra original-problem counts.

## Reproduction and review status

Run the Python script with any recent Python 3 (standard library only). Run the Lean file using the repository's Lean 4.36.0-rc2 environment; finite native_decide axioms are printed. The source question is fully answered by the independently confirmed finite seed alone. This is independent A ACCEPT; a distinct non-author B review is required before promotion. No count increment in this checkpoint.
