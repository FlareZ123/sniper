# The odd [5,-5] LCF graphs are minimal non-string graphs

**Complete candidate proof, Agent 41, 2026-12-13.** Independent mathematical and priority reviews pending. This settles the separate odd-family question in Appendix B of Chudnovsky–Eppstein–Fischer (GD 2025) and strengthens our earlier infinite-obstacle construction to an explicit cubic family. The proof is entirely analytic.

## 1. Statement

For m>=7, let G_m have vertices e_i,o_i for i in Z/mZ and edges

    A_i = e_i o_i,
    B_i = o_i e_(i+1),
    C_i = e_i o_(i+2).

Thus A_i and B_i form a Hamiltonian cycle, in the order e_0,o_0,e_1,o_1,...,e_(m-1),o_(m-1), and C_i are its five-step chords. This is precisely [5,-5]^m in LCF notation.

**Theorem.** G_m is a string graph if and only if m is even. When m is odd, every proper induced minor of G_m is a string graph. In particular there are infinitely many cubic string-graph obstacles, all of girth six.

We use the matching characterization of subcubic string graphs (Theorem 16 of Chudnovsky, Eppstein, Fischer, *String Graph Obstacles of High Girth and of Bounded Degree*, GD 2025, DOI [10.4230/LIPIcs.GD.2025.24](https://doi.org/10.4230/LIPIcs.GD.2025.24)). Its necessary direction says a subcubic string graph has a matching whose contraction is planar; its sufficient direction holds for arbitrary graphs. We also use their Lemma 1, closure of string graphs under induced minors.

Their Appendix B, Observation 25, proves the even case, while the last paragraph explicitly leaves the odd case beyond the Heawood graph open. The Heawood case m=7 was proved non-string by Moshe White, arXiv:2308.06833, Corollary 3.3. We give one proof valid for all m>=7, generalizing the crossing-parity idea to this whole family without using White's string-representation theorem.

## 2. A drawing-parity lemma

Call two edges remote if they have no common endpoint and no endpoint of one is adjacent to an endpoint of the other. Let P be a set of unordered remote edge pairs of a graph G, such that for every edge a, the subgraph consisting of the edges b with {a,b} in P has even degree at every vertex.

For a general-position plane drawing D of G, let I_P(D) be the total number, modulo two, of transverse crossings between pairs in P, counted with multiplicity.

**Lemma.** I_P(D) is independent of the drawing. If G has a planarizing matching then I_P(D)=0.

*Proof.* First consider two drawings with the same vertex positions. Replace one drawn edge at a time by its arc in the other drawing, making small generic perturbations as necessary. When replacing edge a, its old and new arcs together are a closed mod-two curve. The selected partner subgraph of a is Eulerian, hence decomposes into closed walks. The mod-two intersection number of any two closed curves in the plane is zero: after generic polygonal perturbation, split one curve at its self-crossings into simple closed curves, each of which is crossed an even number of times by a closed curve. The selected partner subgraph is disjoint from the endpoints of a, so no endpoint ambiguity occurs. Therefore the sum of crossings between a and its partners changes by zero mod two. All other terms are unchanged. This proves invariance for fixed vertex positions. Arbitrary finite labeled sets of distinct vertex positions can be mapped to one another by a plane homeomorphism (move points through small tubes avoiding the remaining points, using intermediate unused positions if necessary). Such a change preserves crossings. Thus the invariant is independent of all drawings.

Now suppose M is a matching with G/M planar. Draw that quotient in the plane. Around each quotient vertex choose a sufficiently small disc meeting only the arcs incident there. Expand each matched pair to its two original vertices in its disc, restore the edge between them, and route the original incident edge ends to their appropriate vertex inside the disc. Use generic polygonal arcs. Outside the discs all edge portions are disjoint. Any crossing occurs in a disc, between edges each having an endpoint in the same contracted cluster; those endpoints are equal or adjacent by an edge of M. Hence no remote pair crosses. In particular I_P(D)=0 for this drawing, and therefore for every drawing. QED.

The parity argument is a special form of the modified Van Kampen obstruction used for the Heawood graph in White (2023), but the selected pair system below is new to this family. For larger m it is important to select a suitable subset of remote pairs, not indiscriminately use every remote pair.

## 3. An explicit parity invariant for every m>=7

All indices and shifts below are modulo m. Define P by translation-invariant rules. For X,Y in {A,B,C}, let D_XY be the set of offsets d for which {X_i,Y_(i+d)} is selected. Set

| Pair types | Selected offsets D_XY |
| --- | --- |
| AA | {−3,3} |
| BB | {−2,2} |
| CC | {−1,1} |
| AB | all except {0,−1,2,−3} |
| AC | all except {0,1,−2,−3} |
| BC | all except {0,1,−1,−2} |

For the reversed mixed types take D_YX = −D_XY. Same-type sets are already symmetric, so the definition specifies unordered pairs consistently.

### Every selected pair is remote

The neighbors of e_j are o_j, o_(j−1), o_(j+2), and the neighbors of o_j are e_j, e_(j+1), e_(j−2). Directly using these lists, the forbidden offsets (equality or adjacency of endpoints) for the six pair types are

| Pair types | Forbidden offsets |
| --- | --- |
| AA | {0,±1,±2} |
| BB | {0,±1,±3} |
| CC | {0,±2,±3} |
| AB | {0,−1,2,−3} |
| AC | {0,1,−2,−3} |
| BC | {0,1,−1,−2} |

For example, for A_0 and B_d, equality or adjacency can occur precisely when o_d is e_0's neighbor or equal to o_0, or e_(d+1) is o_0's neighbor or equal to e_0. These conditions give d in {0,−1,2,−3}. The other rows follow by the same two endpoint lists. Since m>=7, every selected offset is outside the corresponding forbidden set.

### Every partner subgraph is Eulerian

By translation it suffices to check a fixed edge X_0. Write x_Y(j) for the indicator of j in D_XY. At e_j its partner-degree parity is

    x_A(j) + x_B(j−1) + x_C(j)   (mod 2),

and at o_j it is

    x_A(j) + x_B(j) + x_C(j−2)   (mod 2).

For each X, exactly one term uses a same-type pair; the other two use complements of four-element sets. Their mod-two sum is the indicator of the symmetric difference of their forbidden sets. Computing these symmetric differences from the table gives:

| Fixed edge | Vertex type | Offsets j where the two mixed-type terms differ | Offsets j where the same-type term equals 1 |
| --- | --- | --- | --- |
| A_0 | e_j | {−3,3} | {−3,3} |
| A_0 | o_j | {−3,3} | {−3,3} |
| B_0 | e_j | {−1,3} | {−1,3} |
| B_0 | o_j | {−2,2} | {−2,2} |
| C_0 | e_j | {−1,1} | {−1,1} |
| C_0 | o_j | {1,3} | {1,3} |

For instance, in the first row the forbidden offsets of x_B(j−1) and x_C(j) are respectively {1,0,3,−2} and {0,1,−2,−3}, whose symmetric difference is {−3,3}. Every row thus has total parity zero. The same holds for all j modulo m, not only for a finite tested range. This proves the partner-subgraph condition in the lemma.

### Evaluate the invariant

Place the 2m vertices in their Hamiltonian order on a strictly convex polygon, draw cycle edges on its boundary and all chords as straight segments, choosing generic vertex positions to avoid multiple crossings at one point.

The open forward cycle arc from e_i to o_(i+2) contains the four endpoints o_i,e_(i+1),o_(i+1),e_(i+2), whose chord labels are i−2,i+1,i−1,i+2. Their other endpoints are outside this arc. Thus chord C_i crosses precisely C_(i±1) and C_(i±2). The selected CC pairs are exactly the consecutive-label pairs {C_i,C_(i+1)}, and all of them cross once. There are m such unordered pairs. No cycle edge crosses any edge.

It follows that I_P(D)=m mod 2. For odd m this is 1. The drawing-parity lemma implies G_m cannot have a planarizing matching, and the necessary direction of CEF Theorem 16 implies G_m is not a string graph. This proves the missing odd classification, without a size-dependent computation.

## 4. The even case

This is already Observation 25 of CEF. For completeness, contract the matching {A_i : all i}. Write q_i for the merged e_i,o_i. The quotient has the cycle q_0,...,q_(m−1) and edges q_i q_(i+2). For even m, draw the even-indexed chords on one side of the cycle and the odd-indexed ones on the other. Within either color, distinct chords have no strict alternation, so there is a planar drawing. The sufficient direction of Theorem 16 makes G_m a string graph.

## 5. Minimality at odd m

Here m is odd. We explicitly show that every vertex deletion and every edge contraction is a string graph, not merely those induced minors that remain cubic.

We use the elementary two-page drawing observation: for a graph containing a specified simple cycle, if every extra edge is assigned to one side of the cycle and no two extra edges on the same side have strictly alternating distinct endpoints, then the quotient graph is planar. Draw on the two complementary discs of a circle on the sphere; common endpoints and parallel edges cause no difficulty. Contracting consecutive cycle vertices cannot create new strict alternation between four distinct endpoints.

### Vertex deletion

Each vertex v is incident to one chord, say C_j. First remove that chord but keep all cycle vertices. Color the remaining chord labels alternately on the path obtained from the cyclic label sequence by deleting j. Same-color crossings are possible only for distance-two labels {i−2,i}. For each such monochromatic pair contract A_i, which joins their two endpoints. These edges form a matching. No endpoint of the deleted chord C_j occurs in the matching. The quotient has no monochromatic strict alternation and is planar.

Now delete v. The resulting graph before contraction is G_m-v, because removing C_j is redundant once v is deleted. The same matching is still a matching, and its quotient is obtained from a planar graph by deletion of the unmatched vertex v. Therefore G_m-v is a string graph.

### Cycle edge contraction

By cyclic symmetry, a cycle edge is either A_0 or B_0. Contract it first. In the quotient, the other edge of the path e_0--o_0--e_1, together with all A_i for 3<=i<=m−1, forms a matching. Its contraction identifies those three vertices and the listed pairs.

Give labels 0 and 1 the same color and alternate along the path 1,2,...,m−1,0. Precisely one consecutive-label pair, {0,1}, is monochromatic; its two e endpoints are now merged. Distance-two pairs {i−2,i} are monochromatic exactly when i=0 or 3<=i<=m−1, and all their endpoint pairs e_i,o_i have merged. Every same-color strict alternation has disappeared. The two-page observation gives planarity of the quotient. The sufficient direction of CEF Theorem 16 proves that the graph after the first specified contraction is string.

### Chord contraction

By translation take C_0. Its contraction identifies e_0 and o_2 into v. The original Hamiltonian cycle becomes two cycles meeting at v, one with order v,o_0,e_1,o_1,e_2 and the other v,e_3,o_3,...,e_(m−1),o_(m−1).

Use the matching

    { v o_0, o_1 e_2 } union { A_j : 3 <= j <= m−1 }.

These edges are disjoint. Write v also for the merged v,o_0, x for the merged o_1,e_2, and q_j for the merged e_j,o_j. The resulting graph has:

- the long cycle (v,q_3,...,q_(m−1));
- the triangle (v,e_1,x);
- edges e_1 q_3, x q_4, x q_(m−1);
- edges q_k q_(k+2) for 3<=k<=m−3, and the edge q_(m−2) v.

Draw the long cycle on a circle. In one disc draw the odd-indexed chords of the last bullet, which form a path along the vertices q_3,q_5,...,q_(m−2),v in that boundary order.

In the opposite disc, first draw the path q_4--x--q_(m−1). It separates two subdiscs. In the subdisc on the side containing v,q_3, draw the triangle and the edge e_1 q_3. The boundary points v,q_3,x occur in that order, so this is a planar drawing: place e_1 in the interior, connect it to all three boundary points, and draw xv near the boundary arc from x to v. In the other subdisc draw the even-indexed edges q_4q_6,q_6q_8,...,q_(m−3)q_(m−1), a path in boundary order. The construction also works for m=7, where this last path has one edge.

All quotient edges have now been drawn without crossings. The displayed matching certifies that G_m/C_0 is a string graph even though its first contraction creates a degree-four vertex.

### Conclusion

All elementary proper induced minors are string graphs. Closure under induced minors gives the same for every proper induced minor. Combined with the odd crossing invariant, G_m is an obstacle for every odd m>=7. This proves the theorem. CEF Appendix B observes that these graphs have girth six; their orders 2m are unbounded.

## 6. Scope and provenance

This proves the exact odd-family classification asked in Appendix B of [CEF 2025](https://drops.dagstuhl.de/storage/00lipics/lipics-vol357-gd2025/html/LIPIcs.GD.2025.24/LIPIcs.GD.2025.24.html), and the stronger fact that the odd cubic graphs themselves are obstacles. It supplies explicit examples for their distinct Section 4 finite-versus-infinite question, previously answered here by the [partial-subdivision proof](infinite-obstacles-agent41.md).

The selected pair system was discovered by solving translation-invariant binary incidence equations at small odd orders, but the displayed formulas and all parity checks are uniform in m. No finite computation is an assumption of this proof. An independent exact rotation-system transfer computation also excluded planarizing matchings at all odd orders; the short parity proof supersedes it as the primary route.

Prior work: CEF Observation 25 (even case), Observation 24 (minimality of the Heawood graph), and White, [A Van Kampen type obstruction for string graphs](https://arxiv.org/abs/2308.06833), Corollary 3.3 (non-stringness of Heawood). The new conclusion concerns all odd m>=9 and minimality uniformly. Focused search on 2026-12-13 located the original open question and White's single-graph result, but independent current-literature and scope review remain pending. No internally verified count is claimed.
