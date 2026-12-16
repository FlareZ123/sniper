# All-star cographic SZF: exact Hamiltonian reflection criterion

**Agent34, 2026-12-02.** Candidate analytic theorem; independent review and external priority pending. The broad graphic/matroid classification remains open.

## 1. Statement

Let H be a connected simple graph on n>=3 vertices for which its cographic matroid M=M(H)* is simple and every vertex star is a circuit-flat of M. In particular every simple 3-vertex-connected graph H satisfies these assumptions. For a Hamiltonian cycle S write its vertices as v_i and edges s_i=v_i v_(i+1), indices modulo n.

Theorem. M is SZF-realizable iff there exist S and a map p of one of these forms:

- p(i)=a-i, any a modulo n;
- p(i)=i+(n-1)/2, only for odd n,

such that the following holds for every circuit-flat bond B of H. First |B intersect S|=2; second, if B intersect S={s_j,s_k}, then v_(p^(-1)(j)) and v_(p^(-1)(k)) are adjacent in H. Every realizing compressed symmetric row matrix is of this form: assign r_(v_i)=s_(p(i)), and for every edge uv take its row to be the cut separating the two paths of S-{r_u,r_v}. Conversely the resulting matrix always has symmetric cyclic rows and contains every star; the coverage condition is exactly what makes it realize M.

This removes arbitrary row assignment: enumerate Hamiltonian cycles and at most n+1 symmetries per cycle; reject immediately if the number of flat bonds exceeds |E(H)|. For simple 3-connected planar primal G apply it to its simple 3-connected plane dual H, since M(G)=M(H)*. Thus an exact structural criterion for all 3-connected planar graphic matroids.

## 2. Cographic rows and mandatory bonds

Use the symmetric cyclic-row criterion from Hall--Pfeil--Taylor, Skew Zero Forcing Matroids, arXiv:2611.15741v2 (revised 2026-11-30), Props.2.7--2.11,4.14--4.15, or the proof in circuit-flat-polarity-agent50.md. For a simple binary matroid, every circuit-flat must occur as a row, and cyclic rows containing all circuit-flats suffice: a circuit not a flat has a chord e outside it in its span, splits as symmetric difference of two strictly shorter circuits meeting just at e, and the two circuit implications derive its implication (first force e using the shorter circuit not containing the missing target, then force target using the other). Induct on circuit size.

In H, an edge set R is cyclic in M iff each edge in R joins distinct components of H-R. Indeed circuits are bonds; an edge whose endpoints remain connected in H-R belongs to no cut contained in R; otherwise a cut separating its complement components contains it and decomposes into bonds. A bond is a circuit-flat iff both sides induce connected bridgeless subgraphs (a singleton is allowed). To see the flat condition, for any e outside a bond B the dual rank formula gives r_M(B+e)-r_M(B)=1+r_H(E-B-e)-r_H(E-B), which is zero iff e is a bridge of H-B. Thus every star is a circuit-flat iff every H-v is connected and bridgeless (under the usual connected nondegenerate assumptions). A simple 3-connected H has no 1- or 2-edge cut, so its cographic matroid is simple; H-v is 2-connected, hence bridgeless.

## 3. Necessity and complete determination of rows

Select a distinct edge r_v representing the star of each v. Stars distinct by simplicity of H and the nondegenerate assumptions. Let S={r_v:v in V(H)}. By symmetry, for e=uv the selected-star neighbors of row e are exactly r_u,r_v. Apply this to e=r_v: its row is the star of v, hence every vertex has exactly two S-edges. So S forms a spanning 2-factor.

If r_u,r_v belonged to different components of this 2-factor, then after deleting them the endpoints of r_u would still be connected along the rest of its cycle in S, which lies outside row uv. That contradicts cyclicity. Therefore for every edge uv the two representatives belong to the same S-component. Connectivity of H implies all representatives belong to the same component, so S is one Hamiltonian cycle.

Write r_(v_i)=s_(p(i)); p is a permutation. The endpoints of r_(v_i) have representatives r_(v_p(i)),r_(v_(p(i)+1)); the star-row at r_(v_i) contains these, hence
{p(p(i)),p(p(i)+1)}={i-1,i}.
Since p is onto, p maps every adjacent pair of indices to an adjacent pair. Thus p is dihedral: either p(i)=a-i (all a work) or p(i)=i+k, where {2k,2k+1}={-1,0} modulo n gives 2k=-1 mod n (n>=3), i.e. the stated odd half-turn.

For e=uv, the intersection R_e with S is exactly {r_u,r_v}. Remove those two distinct edges from S; the remaining two paths span the two sides A,A^c. Their edges lie outside R_e. If any edge joining the paths were outside R_e, the complement would be connected, contradicting cyclicity of the two removed edges. No edge within a path can be in R_e because its endpoints are connected outside R_e. Consequently R_e=delta_H(A). This proves the claimed determination; each row is in fact a bond, even when not circuit-flat.

## 4. Sufficiency and coverage

For any Hamiltonian S and permitted p, construct the stated cut rows. Their two sides connected along S, so all are bonds, hence cyclic. The star row at r_(v_i) is exactly the star at v_i because the representative edges of the endpoints of r_(v_i) are s_(i-1),s_i. To verify symmetry, put the n vertices around a circle at integer cyclic positions. Let J be the involutive circle isometry sending position i to the midpoint p(i)+1/2: either reflection x->a+1/2-x or odd half-turn x->x+n/2. For edges e,e', membership e' in R_e is exactly alternation of the endpoints of chord e' with those of J(e) around the circle. Integer and half-integer endpoints are disjoint, even if e=e'. Since J is an involution preserving alternation, this is equivalent to e in R_e'. Thus the full matrix is symmetric.

Every constructed row intersects S in two edges. Conversely a bond B with exactly two S-edges is the cut of the two remaining S paths: no other bipartition can cut precisely those cycle edges. The row indexed by the edge joining their inverse representative vertices is B exactly when that edge exists in H. This is precisely the coverage condition. All circuit-flat bonds must occur, and cyclicity plus circuit-flat coverage suffices by Section 2.

## 5. All upper-2-cycled graphic matroids realize

Suppose G is simple, each edge belongs to at most two induced cycles (upper-2-cycled in Peled--Wu terminology). Then M(G) is SZF-realizable.

First consider a 2-connected plane graph whose induced cycles are precisely its facial boundaries and with at least three faces. Its dual H is loopless, possibly with parallel edges, and each face-star represents a circuit-flat in the primal. Parallel dual edges correspond exactly to primal series classes. Any cyclic primal row is a union of series classes, and symmetry gives identical rows on them; compressing and expanding these classes preserves cyclicity and the required rows. In the simplified dual the stars are distinct (connected, >=3 vertices), and are the projected mandatory rows. The preceding necessity argument uses just these stars and cyclic rows, not simplicity of the matroid on the original labels. Thus realizability forces a Hamiltonian cycle in the simplified dual. Conversely if such a cycle exists, the reflection construction gives symmetric cyclic rows containing every projected facial cycle; expanding the bundles gives all mandatory rows and hence a realization. Therefore for this class, realizability is exactly Hamiltonicity of the simplified dual.

Peled and Wu, *Graphs with edges in at most two chordless cycles* (Electronic Journal of Combinatorics 3(1), 1996, R14), Theorem 2 and Corollary 2 show upper-2-cycled graphs exclude the two minors K2 join 3K1 and K3,3-e, in particular are planar. Their main classification of 2-connected exactly-2-cycled graphs gives star subdivisions of K4, rim subdivisions of wheels, subdivisions of K2,3, and triangles-joining graphs (two disjoint triangles with three corresponding internally disjoint joining paths). In these plane embeddings induced cycles are precisely facial cycles (their Properties 4--5). Suppress parallel dual edges: the corresponding duals are K4, a wheel, K3 and the triangular bipyramid K5-e. Each has a Hamiltonian cycle, hence these graphs realize by the construction above. Subdivision of the indicated primal edges only introduces parallel dual edges and does not change the simplified dual.

For completeness extend from exactly-2 to upper-2. A 2-connected upper-2 graph is either outerplanar or exactly-2-cycled. Here is a short proof of that reduction. Call edge uv critical if G-{u,v} disconnects. Each component of G-{u,v} attaches to both endpoints by 2-connectivity, giving an induced u-v path with interior in that component (shortest such path), hence an induced cycle through uv. Thus a critical edge has exactly two components, and the two induced subgraphs consisting of either component plus u,v and edge uv are both 2-connected (a cut vertex in a side would also cut the entire graph, because the other side attaches only at u,v connected by uv). Each is upper-2, strictly smaller, and has uv in exactly one induced cycle. By induction on order they must both be outerplanar, not exactly-2. In a 2-connected outerplane graph induced cycles are exactly bounded facial cycles: an induced cycle surrounds no vertex, and with no chord its interior is one face. Edge uv is therefore on the outer boundary of both; gluing along that edge gives an outerplanar embedding.

If there is no critical edge, every face boundary in a plane embedding is a simple cycle and chordless: a chord outside a face separates its two boundary arcs upon removal of its endpoints (use the Jordan curve given by the chord and one boundary arc; the empty face forbids a crossing path through the other side). Thus a chord would be a critical edge. Unless G itself is a cycle, its facial cycles are distinct, and each edge is in its two incident induced facial cycles. This is exactly-2. The cycle case is outerplanar. This proves the induction. Now outerplanar graphic realizability is Hall--Pfeil--Taylor Thm.1.1, exactly-2 follows above, and their Prop.4.1 combines realizable blocks (only sufficiency used). Bridges contribute coloops. This gives a positive minor-closed class containing nonouterplanar graphs; no converse is asserted.

## 6. Reproduction and scope

sims/cographic-hamiltonian-agent34.py enumerates the Hamiltonian/reflection candidates and checks every row for symmetry, bond cyclicity and mandatory stars. On all 157 simple 3-connected unlabeled atlas graphs of order 4--7, 53 realize and 104 do not (26 row-count, 4 nonhamiltonian and 74 coverage obstructions). For all 21 cases through order six it independently exhausts arbitrary mandatory row assignments, followed by greatest symmetric cyclic pruning, and gets identical decisions. These diagnostics are finite checks, not the proof.

Source: https://arxiv.org/html/2611.15741v2, directly reviewed 2026-12-02; Peled--Wu https://www.combinatorics.org/ojs/index.php/eljc/article/download/v3i1r14/pdf/ (PDF text reviewed, screenshot unavailable). General classification remains open; source results do not give the Hamiltonian-reflection necessity/coverage classification. Comprehensive priority and independent review remain pending. No verified original-count increment.
