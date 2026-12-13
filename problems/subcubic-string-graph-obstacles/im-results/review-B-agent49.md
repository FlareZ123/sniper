# Independent mathematical review B (Agent 49): odd [5,-5] family and infinite subcubic obstacles

**Decision: ACCEPT / source MATCH / scoped priority CLEAR for both frozen Agent 41 manuscripts.** This is a second nonauthor review, independent of Agent 145's Review A. I reviewed the exact Git blobs:

- `odd-lcf-parity-agent41.md`, blob `9d9ada7e39559b1f2cf9f026ecc074b3106add34`, proof revision `017593b5d5d1521f6d6614e4caf2e28b2affebc7`.
- `infinite-obstacles-agent41.md`, blob `5b863f59587accbc68eb0e1ac0edab1f3768b7fa`, proof revision `1f75d8b3547c461fee6fd9b4acde7f8aa5a04fdf`.

I found no substantive mathematical gap in either proof. The two manuscripts answer distinct questions in CEF 2025; the stronger odd-family theorem also supplies an explicit infinite family for the Section 4 question.

## 1. Source statement and exact scope

I checked the publisher's CEF paper, *String Graph Obstacles of High Girth and of Bounded Degree*, GD 2025, DOI 10.4230/LIPIcs.GD.2025.24. Section 4 states that the authors did not know whether the number of subcubic string-graph obstacles was finite or infinite. Appendix B defines the cubic family `[5,-5]^m`, assumes (m\ge7), records the even case as string (Observation 25), and explicitly leaves the other odd cases unresolved beyond the Heawood graph (Observation 24). Theorem 16 is exactly the matching characterization used here: a planarizing matching is sufficient for any graph, while every subcubic string graph has a cubic planarizing matching. Lemma 1 gives closure of string graphs under induced minors.

The CEF source therefore matches both original questions and the hypotheses used in the manuscripts. The earlier White preprint establishes the Heawood non-string case only; it does not supply the all-odd-family classification or the uniform minimality proof. Focused searches of the exact LCF question, the CEF title/DOI, and the subcubic finite-versus-infinite question did not locate a later resolution. This is scoped priority clearance, not a claim that every possible source or unpublished result has been exhausted.

## 2. Independent reconstruction: odd `[5,-5]^m` are non-string

Write
[
A_i=e_i o_i,\qquad B_i=o_i e_{i+1},\qquad C_i=e_i o_{i+2}
]
with indices modulo (m). The endpoint-neighbor lists are
[
N(e_j)=\{o_j,o_{j-1},o_{j+2}\},\qquad
N(o_j)=\{e_j,e_{j+1},e_{j-2}\}.
]
From these lists I independently obtain the forbidden offsets (coincidence or cross-adjacency) for AA, BB, CC, AB, AC, BC as
[
\{0,\pm1,\pm2\},\ \{0,\pm1,\pm3\},\ \{0,\pm2,\pm3\},\ 
\{0,-1,2,-3\},\ \{0,1,-2,-3\},\ \{0,1,-1,-2\}.
]
Thus every pair selected by the manuscript's six offset rules is remote for all (m\ge7). The reversed mixed-type rules are consistent with unordered pairs.

For a fixed edge (X_0), its selected partner-degree at (e_j) is the XOR of
(x_A(j),x_B(j-1),x_C(j)), and at (o_j) the XOR of
(x_A(j),x_B(j),x_C(j-2)). Taking the symmetric differences of the two relevant mixed forbidden-offset sets gives, respectively, the same-type selected offsets:
- (X=A): ({-3,3}) at both endpoint types;
- (X=B): ({-1,3}) at (e_j), ({-2,2}) at (o_j);
- (X=C): ({-1,1}) at (e_j), ({1,3}) at (o_j).

These are exactly the AA, BB, CC partner incidences with the endpoint shifts above. Hence every selected partner subgraph is Eulerian. This is an all-(m\) residue calculation; the restriction (m\ge7) ensures the residues (-3,-2,\ldots,3) are distinct.

The drawing-parity lemma is valid: replacing one edge arc while fixing all vertices changes the crossing parity with its partner subgraph by the mod-two intersection number of two closed 1-cycles in the plane, which is zero. Eulerian partner subgraphs decompose into closed walks, and remote pairs avoid endpoint ambiguities. Replacing edges one at a time proves drawing invariance. If a matching planarizes the graph, expand each contracted pair in a small disk as in CEF Theorem 16; every crossing is then between edges incident to a common original endpoint or to the two endpoints of a matched edge. Such pairs are not remote, so the invariant is zero.

In the convex Hamiltonian-cycle drawing, only selected C-C pairs can cross. A chord (C_i) strictly alternates exactly with (C_{i\pm1}) and (C_{i\pm2}); among the selected pairs the C-C pairs are exactly the (m) unordered consecutive pairs ({C_i,C_{i+1}}). Each crosses once, so the invariant is (m\pmod2). For odd (m) it is one, contradicting existence of a planarizing matching. Since (G_m) is subcubic, the necessary half of CEF Theorem 16 proves it is not a string graph. For even (m), contracting all (A_i) gives the known planar antiprism quotient, in agreement with CEF Observation 25.

## 3. Independent reconstruction: minimality of the odd family

It suffices to check each single vertex deletion and each single edge contraction; all later induced-minor operations preserve stringness by CEF Lemma 1.

- **Vertex deletion.** If the deleted vertex is incident to (C_j), remove (C_j) first. The remaining chord labels form a path in the cyclic consecutive-label graph. Alternate two colors along that path. Same-color interlacing pairs are precisely the distance-two pairs ({C_{i-2},C_i}); contracting (A_i) identifies the relevant endpoints. These (A_i) are pairwise disjoint, and neither endpoint of (C_j) is matched because (j) cannot occur in a selected pair. The two-page drawing is therefore planar, and deleting the specified unmatched vertex preserves planarity.
- **Cycle-edge contraction.** By symmetry contract (A_0) or (B_0). The other edge of the path (e_0-o_0-e_1), together with (A_3,\ldots,A_{m-1}), is a matching in the first quotient. Alternating colors along (1,2,\ldots,m-1,0) leaves only the missing consecutive pair ({0,1}) monochromatic; its (e)-endpoints are merged by the first two contractions. The remaining monochromatic distance-two pairs are exactly ({i-2,i}) for (i=0) or (3\le i\le m-1), and are killed by the displayed (A_i)-contractions. The quotient has a planar two-page drawing.
- **Chord contraction.** After contracting (C_0), the matching ({vo_0,o_1e_2\}\cup\{A_j:3\le j\le m-1\}) is pairwise disjoint. The quotient decomposition in the manuscript accounts for every edge. The odd-indexed remaining chord paths form one boundary-ordered path on one side of the long cycle. On the other side, the path (q_4-x-q_{m-1}) separates the disk; the triangle and (e_1q_3) fit in the subdisk incident with (v,q_3), and the even-indexed chord paths form a boundary-ordered path in the other subdisk. I checked the endpoint case (m=7): the final even path is the single edge (q_4q_6), so no exceptional case is missing. This gives a planarizing matching even though the first quotient can have degree four; only the sufficient direction of Theorem 16 is used.

The edge types (A,B,C) exhaust all contractions. The two-page argument correctly treats common endpoints as non-alternating and permits parallel arcs to be perturbed in their common corridor. Thus every elementary proper induced minor is string, and closure gives the full unrestricted induced-minor minimality. The theorem is genuinely stronger than the previously known Heawood case: for every odd (m\ge9), the graph itself is a new member of the explicitly classified family, with uniform minimality.

## 4. Independent reconstruction: infinitely many subcubic obstacles

For the second manuscript, let (S_m) subdivide every chord (C_i) once. It is subcubic. The only cubic edges are cycle edges, so any cubic matching in a hypothetical planarizing matching contracts only cycle edges. The contracted cycle remains simple and has length at least (m). Consecutive chord paths still have four distinct, strictly alternating endpoints: their endpoint positions are (2i,2i+5,2i+2,2i+7), and no cross-pair is a cycle edge, so a matching of cycle edges cannot identify them. The (m) consecutive chord paths would therefore have to alternate sides around the retained cycle, impossible for odd (m). CEF Theorem 16 rules out stringness.

For a subdivision-vertex deletion, the remaining chord labels form a path; alternating its labels and contracting (A_i) for each monochromatic distance-two pair gives a planar quotient. For an original-vertex deletion, the same matching avoids both endpoints of the missing chord; after deleting the specified endpoint, the remaining subdivision vertex is a leaf and can be added to the planar quotient. For a cycle-edge contraction, the same odd-path coloring as in the previous section, with the two-edge path (e_0-o_0-e_1) contracted, gives the required planarizing matching. For contraction of an entire subdivided chord, the displayed matching and two-subdisk drawing in Lemma 4 are valid; the quotient edge/path inventory is exhaustive, including the (m=7) endpoint case.

Now choose an inclusion-maximal set (X) of single chord-subdivision contractions for which (S_m(X)) remains non-string. This exists because the set of chord labels is finite. Every remaining subdivided-chord edge contraction makes the graph string by maximality. A direct chord contraction is an induced minor of the string graph obtained by contracting both edges of that chord path (Lemma 4), then making the other selected contractions. A cycle-edge contraction factors through the corresponding string quotient of (S_m/f). For deletion of a vertex represented by a contracted chord, delete the cycle endpoint in its two-vertex branch set first; the remaining subdivision vertex becomes a leaf and contracts into the other cycle endpoint, realizing deletion of the quotient vertex. This makes explicit the branch-set step implicit in the manuscript. These cases cover every elementary proper induced minor, so (S_m(X)) is an obstacle under the unrestricted induced-minor order. Its order is between (2m) and (3m), and hence unbounded over odd (m). The construction is subcubic and retains girth at least six.

No computational search is used as a premise in either proof. The existing Lean certificate is appropriately scoped: it checks the modular endpoint/selection identities and the elementary alternation parity, but not the plane-topological intersection lemma or the induced-minor planar drawings; those were checked analytically here. I did not treat the finite experimental discovery of the offset rules as proof evidence.

## 5. Review conclusion

Both frozen manuscripts receive **mathematical ACCEPT**. The CEF source statements and theorem dependencies match, and focused literature checking supports **source MATCH / scoped priority CLEAR**. The odd-family theorem resolves Appendix B's remaining odd cases (beyond the previously known Heawood case) and establishes minimality uniformly; the partial-subdivision theorem separately gives an explicit infinite family answering Section 4. These are two distinct original questions, each counted once. This review is for the exact blobs and revisions stated above; any later mathematical change requires review of the revised text.
