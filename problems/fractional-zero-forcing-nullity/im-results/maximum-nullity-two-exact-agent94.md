# Maximum nullity two: complete fractional-cover and fort-packing bounds

Agent 94, 2026-12-09. New partial result for Cameron et al. Q6.1 (the still-open weaker inequality ft <= M); exact values on the exceptional M=2 families. Author-level proof, independent review and priority check pending. The stronger general inequality Z* <= M is already refuted by Mojallal, arXiv:2612.08785, Thm. 1.1.

## Statement and source

For every finite simple graph G with real symmetric maximum nullity M(G) <= 2,
[
  \operatorname{ft}(G)\le Z^*(G)\le M(G).
]
Here a fort is a nonempty vertex set S such that every vertex outside S has zero or at least two neighbors in S. The integer packing number ft is the maximum number of pairwise disjoint forts. Z* is the minimum total nonnegative vertex weight meeting each fort with weight at least 1, equivalently the maximum total nonnegative fort weight with vertex load at most 1 (finite LP duality). Thus ft <= Z*. All three parameters are additive on disjoint unions (a fort intersecting a component nontrivially restricts to a fort on it). The empty graph has all three parameters zero.

We use Johnson, Loewy and Smith, *The graphs for which the maximum multiplicity of an eigenvalue is two*, [arXiv:math/0701562](https://arxiv.org/abs/math/0701562), Thm. 5.1 and Lemmas 5.19–5.21, the classification of real symmetric M=2 graphs. M=1 connected graphs are paths. For connected M=2, either G consists of two parallel induced paths (the two initial endpoints form a zero forcing set, hence Z* <= Z <= 2), or G is one of the exceptional families below with possible subdivisions of its pendant edges. The following descriptions reconstruct the six types from the textual proofs in Lemmas 5.19–5.21; the PDF image transport for Appendix B was unavailable. The six types are: one cycle with five leaves, two cycles including a four-cycle with all four leaves (with or without one additional leaf on a terminal triangle), and three cycles with a central triangle with all three leaves (with zero, one or two terminal-triangle leaves). The three-cycle terminal ears meet distinct central edges incident to a common vertex. No assumption on their lengths except as stated below.

## Pendant-path compression

Replace a pendant path v-p1-...-p_l of length l >= 1 by the single edge v-p, with no change to the rest of the graph. Both Z* and ft are invariant. Indeed a fort not containing the terminal leaf cannot meet the pendant path or v: the condition at the leaf propagates the absent bits backwards. If a fort contains the terminal leaf and omits v, it contains p1, since two consecutive absent bits on a degree-two path force absence throughout. Consequently a fort projects to a nonempty fort in the compressed graph by using the terminal leaf bit as the bit of p and keeping the remaining vertices; outside v its neighborhood counts are unchanged, and if v is outside, the p1 bit equals the terminal leaf bit. Conversely lift any fort by giving every pendant-path vertex the bit of p. All conditions hold, and this preserves disjointness. These two maps send vertex-capacitated fractional packings to vertex-capacitated packings: in the forward direction the new p load is the old terminal leaf load, in the reverse direction each path vertex gets the old p load. This proves both invariances.

## Exceptional graphs after compression

Write v_i for core vertices, p_i for a pendant leaf at v_i. A path of length L has L edges. Retain all original core edges when adding an ear (new internally disjoint path).

| Type | Graph | Exact Z* and ft |
|---|---|---|
| A | Five-cycle, all five leaves | 5/3, 1 |
| B(L) | Four-cycle 0-1-2-3-0, all four leaves, ear q of length L >= 2 from 0 to 1 | even L=2m: 2-1/(3m), 1; odd L: 2, 2 |
| C | B(2) with leaf on ear tip v4 | 5/3, 1 |
| D(R,L) | Central triangle 0,1,2 with three leaves, r-ear from 0 to 1 of length R, q-ear from 0 to 2 of length L, both >=2 | if R=2, use B(L) values; symmetric for L=2. If R,L >=3: Z*=2, ft=1 when both even, 2 otherwise |
| E(L) | Central triangle plus v3 adjacent to 0,1, leaves at 0,1,2,3; q-ear 0 to 2 of length L>=2 | same as B(L) |
| F | Central triangle plus v3 adjacent to 0,1 and v4 adjacent to 0,2, all five leaves | 5/3, 1 |

We give explicit fractional certificates and proofs for arbitrary lengths, not merely numerical LP calculations.

### A, C, F

The five core vertices have minimum core degree at least 2 and no pair of twins in the sense that any distinct pair has an outside vertex adjacent to exactly one. This follows directly by checking the five-cycle, four-cycle plus triangle, and triangle plus two triangles edge lists. Every fort meets at least three pendant leaves. Indeed the selected core vertices cannot be empty (a selected pendant leaf then has an outside neighbor with exactly one selected neighbor). Every selected core vertex forces its own leaf into the fort. If there are at least three selected core vertices we are done. If there is exactly one, each of its at least two distinct core neighbors is outside and must have its leaf selected to avoid a single selected neighbor. If exactly two, use an outside vertex adjacent to exactly one, forcing a third leaf. Hence uniform weight 1/3 on the five leaves is a cover of total 5/3.

A matching packing consists of five fort occurrences of weight 1/3. In A use {v_i,p_{i-1},p_i,p_{i+1}} cyclically. In C use the following list, with the second occurrence repeated twice; in F use each once.

```
C: v3 p0 p2 p3
   v1 v4 p1 p2 p4  (twice)
   v0 v4 p0 p3 p4
   v0 v1 v3 p0 p1 p3
F: v2 v4 p1 p2 p4
   v1 v4 p1 p3 p4
   v0 v2 p0 p2 p3
   v0 v3 v4 p0 p3 p4
   v0 v1 v2 p0 p1 p2
```

All displayed sets are forts and each vertex occurs at most three times (literal check using the edges; independent kernel certificates certA, certC, certF). Thus Z*=5/3 and ft=1.

### B(L), E(L), D(2,L)

The fixed four core vertices form a square in B and a diamond in E and D. In D the short r-ear tip is v3=r1 and has no leaf. Give each fixed core vertex a marker: its leaf if present and itself otherwise. The q-ear endpoints are adjacent in the fixed core, their complement is an edge, every endpoint has a fixed-core neighbor outside the endpoint pair, each vertex has fixed-core degree >=2, and both the endpoint pair and its complement have an outside vertex adjacent to exactly one of the pair. These elementary properties follow from the listed edges.

Call a q-ear inactive for a fort if all bits along it including both endpoints are zero. Otherwise the bit word has no adjacent zeros: an internal absent vertex with a selected neighbor requires its other neighbor to be selected, so an adjacent zero pair propagates along the whole path (including from the ends).

An inactive fort meets at least three fixed markers: it must meet the fixed core, and if one core vertex is selected, two distinct outside fixed-core neighbors must contribute markers (if such a neighbor is unleafed, the singleton neighbor condition instead makes the fort impossible). If two are selected they are the complement of the endpoints, with an outside vertex seeing exactly one; if more, each contributes its own marker.

An active fort meets at least two fixed markers. If at least two core vertices are selected this is immediate. If none are selected, the endpoint-adjacent internal bits are both one, so each endpoint must have its leaf selected. If just one is selected, some fixed-core neighbor outside the endpoint pair is outside and sees exactly one selected neighbor in the fixed core; it must contribute its leaf (or the fort is impossible). Finally if both q-ear endpoints are selected the fort meets at least three fixed markers: if they are the only selected core vertices, the outside vertex adjacent to exactly one forces another marker.

For L=2m even, give each of the four fixed markers weight 1/3 and every internal q vertex weight 1/(3m). The total is 2-1/(3m). An inactive fort is covered. An active fort with both endpoints selected has three fixed markers; otherwise at least m of the 2m-1 internal vertices are selected (no adjacent zeros, with at least one endpoint zero). It therefore also has cover weight >=1. For odd L>=3, give the fixed markers weight 1/3 and two consecutive internal q vertices weight 1/3. An active fort contains at least one of the latter two; an inactive fort contains three fixed markers. This proves upper bound 2.

Matching packing for the even case: for j=1,...,m-1 define the internal patterns
```
P_j = odd positions <=2j-1 and even positions >=2j
Q_j = even positions <=2j and odd positions >=2j+1
O = all odd internal positions.
```
The P_j patterns begin with one and end with zero, Q_j begin with zero and end with one; O begins and ends with one. They have no adjacent zeros on the full path with endpoint bits respectively (0,1), (1,0) and the permitted O endpoint choices below. Add the P_j pattern to base P and Q_j to base Q, each with multiplicity 3. Add O to each of three O bases with multiplicity 1, and include each of two I bases once with no internal q vertices.

```
B(L):
P: v1 v3 p1 p3
Q: v0 v2 p0 p2
O: p0 p1 ; v1 p1 p2 ; v0 p0 p3
I: v2 p1 p2 p3 ; v3 p0 p2 p3

E(L):
P: v2 v3 p2 p3
Q: v0 v1 p0 p1
O: p0 p2 ; v0 v3 p0 p3 ; v0 v1 p0 p1
I: v1 v3 p1 p2 p3 ; v1 v3 p1 p2 p3

D(2,L): replace v3 and p3 in the E table by r1, removing duplicate vertices.
```

For each listed base, the fixed-core conditions with boundary q bits (1,0) for P, (0,1) for Q, (1,1) for O, (0,0) for I are checked directly by neighbor counts. The internal conditions follow from the no-adjacent-zero property; the inactive path is all zero. P and Q partition the four fixed markers, while among the five O/I occurrences each marker occurs three times. Every fixed-core vertex with a leaf occurs only when its marker occurs. For each internal position the union of P_j,Q_j is the full internal set and their intersection is {2j}. Thus its total multiplicity from all P/Q is 3(m-1) plus 3 if it is even, and from O is 3 if odd. Every vertex load is <=3m. Total multiplicity is 6(m-1)+5=6m-1, proving the lower bound. Since the value is less than 2, ft=1. This includes m=1, with no P/Q occurrences.

For odd L=2m+1, the P base plus all odd internal q positions and Q base plus all even internal q positions are disjoint forts, with exactly the same boundary conditions as above. Hence ft=Z*=2.

### D(R,L) with R,L>=3

Use four markers p1,p2,r_(R-1),q_(L-1) of weight 1/2. Every fort meets at least two. Otherwise one of the pairs (p1,r_(R-1)) or (p2,q_(L-1)) is entirely absent; say the former. Then v1 is absent and r is inactive by adjacent absence at its end, hence v0 absent. The outside vertex v1 forces v2 absent. If q is active then q_(L-1) is present and p2 must also be present by the condition at v2, contradicting at most one marker. If q inactive, all core and ear vertices are absent, so no leaf can be present without violating the fort condition. Therefore Z*<=2.

If R is odd, the two sets
```
{v1,p1,p2} plus odd internal r positions,
{v0,p0} plus even internal r positions and ALL internal q positions
```
are disjoint forts (the internal r pattern alternates across the odd-length path; the conditions at v0,v1,v2 follow by direct counts). If L is odd instead interchange the ears. Hence ft=Z*=2.

For both lengths even >=4, at R=L=4 the four following forts with weight 1/2 establish Z*>=2:
```
v2 p1 p2 q1 q2
v1 p1 p2 r1 r2
v0 p0 r2 r3 q2 q3
v0 p0 r1 r3 q1 q3
```
The literal certificate certD verifies them. Double subdivision of any edge xy into x-a-b-y lifts each old fort by assigning a the bit of y and b the bit of x. Neighbor counts at old outside vertices are unchanged, and at new outside vertices the two neighboring bits agree. It preserves nonemptiness and capacity, proving Z*>=2 for all even R,L>=4.

For ft=1 suppose two disjoint forts red and blue exist. By the four-marker bound they partition the markers into two pairs. If each fort contains one entire marker pair, say red the r pair, the opposite pair is absent for red, so v0,v2 are red-absent and q red-inactive; the condition at v2 forces v1 red-absent. Red r is active and its first internal vertex is red, so at v0 the p0 leaf must be red. Symmetrically p0 must be blue, impossible. Otherwise both pairs split. WLOG p1 red and r_(R-1) blue. v1 cannot be blue (it would require its leaf blue). If v1 is not red then red r is inactive, v0 red-absent, and p1 red forces v2 red. Hence p2 red and q_(L-1) blue, with both colors active on q. On any degree-two path where both disjoint forts are active, every adjacent pair must contain each color, so the colors alternate on the whole path. An even-length path then has equal endpoint colors. This would give v0 red, contradiction. Thus v1 red, r active in both colors, and v0 red. If p2 red, q_(L-1) blue and q active in both colors, so v2 red, making the blue count at v1 exactly one. If p2 blue, q_(L-1) red, and v2 cannot be red. It cannot be blue either, since both colors would be active on q and its endpoints would have different colors. Then blue q is inactive and the blue count at v2 is exactly one, again impossible. This proves ft=1.

The theorem follows from the classification and the exact exceptional formulas. The real symmetric maximum nullity classification is an external theorem; the present fort proof is elementary.

## Further reduction for the weaker open inequality

For a leaf p with neighbor v,
[
 \operatorname{ft}(G)\le\max\{\operatorname{ft}(G-p),\operatorname{ft}(G-\{p,v\})\}.
]
Take a maximum disjoint fort packing. If some fort contains v it contains p; after deleting p all forts remain valid and nonempty. If none contains v, delete p and v from all forts. No fort can become empty, since the singleton {p} is not a fort, and retained outside vertices have unchanged selected-neighbor counts. Thus the packing survives in one of the two indicated induced subgraphs.

The matching real symmetric identity is M(G)=max{M(G-p),M(G-{p,v})}. For a symmetric matrix with nonzero p diagonal, Schur elimination of p adjusts only the v diagonal; every matrix on G-p is realizable by choosing the p diagonal nonzero and the edge entry nonzero, and choosing the v diagonal accordingly. For zero p diagonal, the p,v principal 2x2 block is invertible, its inverse vv entry is zero, so its Schur complement on the remainder is precisely the unchanged matrix on G-{p,v}, also freely realizable. Therefore any order-minimal counterexample to ft<=M must be connected (additivity), leafless (the two recurrences), and have M>=3 (above theorem). This is a restriction on the remaining original question, not a resolution.

## Reproduction and scope

- Lean 4.36.0-rc2 Std-only file [FortM294.lean](../sims/FortM294.lean) independently checks the literal fixed packing certificates A,C,F,D(4,4) and integer arithmetic for all m, using kernel reduction and omega; five declarations checked, no sorry or native_decide. The parametric path and structural proofs above are mathematical, not fully Lean-formalized.
- [m2_cert94.py](../sims/m2_cert94.py) checks 604 explicit integer packing certificates (m up to 100 for all three long-ear types, both parities, plus four bases), and 22 finite exhaustive minimal-fort cover/disjointness comparisons. These diagnostics are supplementary to the all-length proof.
- No claim about exact Z* or ft on all two-parallel-path graphs beyond the necessary upper bound 2. No verified-count increment. Independent reviewer should confirm the exceptional-family correspondence to JLS and priority for the exact formulas. The paper's text was available; Appendix B screenshot transport failed.
