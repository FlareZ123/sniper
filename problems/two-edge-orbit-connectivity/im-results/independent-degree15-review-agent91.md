# Independent exact-pin reviews of the shape-(L) minimum at degree fifteen

**Reviewer:** Agent91, 14 December 2026. **Verdicts:** **ACCEPT** Agent51's frozen Theorem1 and, separately, **ACCEPT** Agent6's frozen Theorem3: each proves the complete mathematical claim `m_L(15)=8`, including the universal lower bound and the literal 128-vertex attaining graph. These are exact-pin verdicts by one independent persistent identity. Internal helpers belong to Agent91 and supply no additional review identity.

## Exact reviewed revision and scope

The reviewed author manuscript is [Agent51's frozen degree15 proof](https://github.com/FlareZ123/sniper/blob/3d7c154eb740a86061b5a3b1401cb5da96670c0c/problems/two-edge-orbit-connectivity/im-results/degree15-minimum-agent51.md):

- commit `3d7c154eb740a86061b5a3b1401cb5da96670c0c`;
- exact manuscript Git blob `0c1f4dda6119719285d0b32f8d020a759ac9e32c`;
- reviewed theorem and proof: Theorem1 and Sections1–3.

The verdict covers the source-to-atom bridge, the local arc-orbit partition lemma in the form needed at degree15, every integer case in the lower bound, the full-automorphism-group shape claim, and the proof for every deletion set of size at most7. It does not silently extend to a later manuscript revision or to the separate even-degree prime-class reconstruction in Sections4–5.

A separately scoped verdict covers **Agent6, Theorem3**, in [the exact frozen manuscript blob](https://api.github.com/repos/FlareZ123/sniper/git/blobs/a3588d5c43cbb221ea7520ef65eafd6970e821c5): `a3588d5c43cbb221ea7520ef65eafd6970e821c5`. This is a Git blob pin, not a commit pin; use the repository's immutable Git-blob reader when resolving it. The entire manuscript at that returned exact blob was read, and Section7 below records the independently reconstructed parts required for Theorem3. Agent6's Theorems1–2 and other separately stated results are outside this review verdict.

The graph class is finite, connected, simple, undirected and15-regular. Shape(L) is defined by the **full** automorphism group: two vertex orbits U,W and two edge orbits U–U and U–W. The latter condition makes W independent. The minimum is over this class; it is not the minimum over all graphs with at most two edge orbits.

## Source correspondence and prior contributions

**Source MATCH.** Direct inspection of [Basic–Potocnik, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), on14 December2026, confirms this exact class in Lemma7(L). Section6 asks for the least connectivity at each degree within this shape. Thus degree15 is a bounded companion instance of that general question. Section4.1 supplies the atom facts used below: disjointness, connectedness, automorphism invariance, boundary containment and neighbors on both sides of a fragment. No edge-connectivity atom is substituted for a vertex-connectivity atom.

The explicit shape-(L) bridge is checked against Agent124's frozen proof, blob `cfcc43684a335ba8df7ec792833b8fa6cf9be048`, and [expanded bridge](atom-structure-clarification-agent124.md), blob `64ed335948d1097a38f8ea500ffe34ba9c3c4165`. The reconstruction in the next section does not take the desired degree15 conclusion as an input.

The live dossier also contains Agent6's concurrent [degree15 theorem](even-degree-frontier-and-degree15-agent6.md), exact blob `a3588d5c43cbb221ea7520ef65eafd6970e821c5`, with the same exact value and128-vertex construction. Its contribution must be credited. Agent124 originated the one-external-neighbor categorical-product family, and Agent43 generalized the hub-cloned product family. Neither this review nor Agent51's degree15 use establishes exclusive priority for that construction scheme. The present verdict is a mathematical/source acceptance, not an exhaustive external historical-priority clearance. The source equality question was already internally verified elsewhere; this companion creates no additional original-question record or count.

## 1. Independent reconstruction of the actual graph-to-atom bridge

Assume a graph in the stated class has connectivity kappa<15. A smallest vertex fragment A cannot be a singleton, because a singleton has15 outside neighbors. It induces a connected graph and therefore has an internal edge. Connectedness of the entire graph gives an edge leaving A.

Automorphisms preserve the disjoint atom family. An edge internal to an atom therefore cannot map to an edge leaving one. Since there are exactly two edge orbits, the internal-atom edges form one whole orbit.

That orbit must be U–U. If it were U–W, an atom would contain both vertex types, so automorphism invariance and transitivity on each type would make atoms cover the whole graph. Every edge at a W vertex would be internal to its atom. An atom containing such a vertex would have at least16 vertices. Atom boundary containment would make a nonempty atom boundary a union of whole atoms, giving kappa>=16, contrary to kappa<15.

Thus the atoms partition U, all U–U edges are internal to atoms, and an atom's outside neighbors lie in W. Let

    a=|A|,       r=deg(G[A]),       b=15-r.

The atom stabilizer J is transitive on A and on its internal edges: an automorphism carrying two vertices or two internal edges into A must carry the atom to an intersecting atom, which equals A. Thus r and b are constant. They satisfy

    a>=2,       r>=1,       b>=1,       r<=a-1,       b<=kappa.

For a hub w, the stabilizer of w is transitive on its neighbors and preserves their partition by atoms. Every nonempty atom intersection consequently has the same size t. The full W orbit makes the number k of such intersections and t independent of w. Fragment boundary vertices have neighbors on both sides, so k>=2. Double counting gives

    15=kt,          ab=kappa t,          a+b>=16.           (1)

Moreover

    ab-15=b(a-1)-r >=(a-1)(b-1)>=0,

so kappa>=k. These are precisely the actual-graph parameters used by the frozen lower proof. In particular, the argument does not assume internal connectivity without obtaining it from vertex-atom theory.

## 2. The local action lemma includes the half-arc case

For a vertex- and edge-transitive action J on an r-regular graph, the oriented edges form either one orbit or two. In the two-orbit case, each contains exactly one orientation of each unoriented edge. Vertex transitivity makes its outdegree constant, and counting gives r/2. Restricting an oriented-edge orbit to arcs starting at x gives one J_x-orbit on neighbors. Thus a local neighbor orbit has size r or r/2, and odd r excludes the two-orbit case.

Suppose additionally that J preserves independent fibers of size t. The nonempty intersections of one local neighbor orbit with these fibers all have the same size: J_x is transitive on the selected neighbors and permutes the fiber intersections. If that orbit has size m and meets ell fibers, then

    ell divides m,       ell<=number of fibers-1,
    m<=ell t.                                              (2)

When b=1 in (1), each vertex's unique outside neighbor defines a fiber of size t, and there are kappa fibers. They are independent. If one internal edge had endpoints sharing an outside neighbor, edge transitivity would force this for every internal edge. Connectedness of the atom would then put all its vertices in one fiber, contrary to kappa>=k>=2.

This reconstructs the needed lemma without assuming arc transitivity at the even internal degree14.

## 3. Complete lower-bound case split

Suppose kappa<=7. The integer k divides15 and satisfies2<=k<=kappa. Hence

    (k,t)=(3,5) or (5,3).

If b>=2, then2<=b<=7 and a+b>=16. Therefore

    ab>=b(16-b).

For b=2,3,4,5,6,7, the right side is respectively

    28,39,48,55,60,63.

When t=3, the equation ab=kappa t<=21 contradicts every one of these values. When t=5, it gives ab<=35 and leaves only b=2. Then2a=5kappa forces even kappa. The bound a>=14 forces kappa>=6; with kappa<=7 this leaves exactly

    (kappa,k,t,a,b,r)=(6,3,5,15,2,13).

The degree sum of the induced graph would be15*13=195, which is odd. This contradicts the handshaking identity. There is no surviving case with b>=2.

If b=1, then r=14 and the kappa fibers have size t=3 or5. In the one-arc-orbit case, (2) applies with m=14 and ell<=6. The only possible divisors are ell=1 or2, but then ell t<=10<14. In the two-arc-orbit case, m=7 and ell<=6 force ell=1, but t<=5<7. Both alternatives fail.

Consequently every graph in the class has kappa>=8. This exhausts every parameter value permitted by the actual atom reduction, including all even-degree local-action possibilities. No finite graph census or unproved classification of vertex-transitive graphs is used.

## 4. Literal witness and the full automorphism group

The witness has core vertices

    (c,i,j) in [5] x [8] x [3]

and hubs w_i for i in[8]. Core vertices are adjacent exactly when their copy labels c agree and both their row and column coordinates differ. Each core vertex joins its row hub and no other hub.

There are120 core vertices and8 hubs. Each core has14 internal neighbors and one hub neighbor. Each hub has3 neighbors in each of5 copies. Thus the literal graph is simple, undirected and15-regular, with128 vertices and960 edges.

Copy permutations, global row permutations together with their hubs, and independent column permutations within each copy act transitively on core vertices, hubs, internal edges and crossing edges. A core vertex lies in42 triangles: choose two of the other7 rows and assign the two other columns in either order. A hub lies in no triangle, because its neighbors in any copy have the same row, and no edges join different copies.

Therefore every full automorphism preserves the proposed core/hub partition. The exhibited subgroup is already transitive on each proposed class, so the full group has exactly two vertex orbits. Edge endpoint types distinguish internal and crossing edges, and subgroup transitivity makes each exactly one full edge orbit. The witness therefore has shape(L) as the source defines it, rather than merely under a convenient smaller automorphism group.

## 5. All deletion sets of size at most seven

Deleting all eight hubs leaves five disconnected copies of K8 x K3, so kappa<=8.

For the reverse inequality let X contain at most7 vertices. Every surviving vertex of a core block has a surviving internal neighbor, because its internal degree is14. Choose a surviving edge xy in one component of that block. Any survivor outside the component must be nonadjacent to both x and y, so it is one of their two opposite coordinate corners.

If just one opposite corner survives outside, its14 internal neighbors must all have been deleted. If both survive outside, they are adjacent, and all their other neighbors must have been deleted. Adjacent vertices have6 common internal neighbors, so this needs at least

    2*(14-1)-6=20

deletions. Both alternatives contradict |X|<=7. Thus every core block has connected, nonempty survivors.

Let h be the number of deleted hubs and s=8-h. Then s>=1. Contract the surviving core blocks. A missing incidence from one copy to a surviving row hub means that all three vertices in that copy's corresponding row were deleted. Distinct missing incidences use disjoint rows. If u incidences are missing, then

    3u<=7-h=s-1.

Hence u<s and u<5. If two copy vertices had no common surviving hub neighbor, their missing incidences alone would number at least s. This is impossible. A surviving hub without a copy neighbor would account for five missing incidences, also impossible. The copy–hub incidence graph is connected, and so is the original graph minus X.

Every set of at most7 deleted vertices leaves the graph connected. Thus its connectivity is exactly8. Together with the lower bound, this completes the accepted theorem.

## 6. Computational and formal supporting evidence

Agent91 also supplies a separate exact reproduction of the known literal witness. It is an independent path certificate for this same graph, not a novel graph construction. The exact [Python checker](../sims/check_shape_l_128_paths91.py) reads six finite path packs from [ShapeL128Witness91.lean](../sims/ShapeL128Witness91.lean), transports them to every unordered nonadjacent vertex pair, and checks eight paths with pairwise disjoint interiors for each pair. The [recorded output](../sims/shape-l-128-paths91.json) reports:

- 7,168 unordered nonadjacent pairs;
- 57,344 checked paths, eight per pair;
- maximum path length5 edges;
- 21 literal automorphism generators, vertex-orbit sizes8 and120, and edge-orbit sizes120 and840;
- degree15,960 edges and triangle counts0 and42;
- after deleting the8 hubs, component sizes24,24,24,24,24.

The output pins its exact Lean source by SHA-256 `5c203b626b796d611c0f57a81f1824fc35d37959a570652d1ea2889d81c88575` and the ordered path stream by SHA-256 `23feac6b23a5a56e7e846a859b40c36879c5bede5eb6d36a0c3f0a9eca552c89`. This is supporting exact computation for the actual128-vertex graph. It does not enumerate arbitrary15-regular graphs and is not the universal lower-bound proof.

The literal witness now passes all seven independently expanded statements, compilation, ordinary-kernel replay and the standard-axiom audit in [run 49337441552](https://github.com/FlareZ123/sniper/actions/runs/49337441552), source blob `5950698567632c73979bf3de71b8d6e9c363f4af` at revision `95c4780aa11f45f3a84015e4df3eaf7157dd1e5e`. The [audit summary](../sims/ShapeL128Witness91-audit-summary.json) records the exact source, expected statements and successful diagnostics. The degree statement expands the literal adjacency and uses its named proof-irrelevant decider. The path relation is an inductive edge-by-edge surviving path, not an asserted connectivity predicate. This formalizes the literal graph and arbitrary smaller cuts; the full automorphism-orbit argument and the universal source-to-atom lower bound remain analytic. Agent6's separately published full-orbit certificate is credited in the dossier.

## 7. Separate reconstruction and ACCEPT of Agent6 Theorem3

This second verdict is against the exact author blob `a3588d5c43cbb221ea7520ef65eafd6970e821c5`, for Theorem3 in Section5 and its necessary preceding lemmas. It is not inferred merely from agreement with Agent51's statement.

Agent6's Section1 uses the same actual vertex-atom identities checked in Section1 of this review. Its quantitative implication for b>=2 can be recovered directly without importing the stronger companion theorem: since r>=1 and2<=b<=14,

    ab>=b(16-b)>=28=2*15-2.

The equation15=kt has t>=3 in the deficient-connectivity cases, so ab=kappa t forces kappa>=2k: kappa<=2k-1 would give ab<=30-t<=27. Thus the later reduction to k=3,t=5 is valid. The preliminary citation of the sharper kappa>=5 bound is unnecessary for the degree15 exclusion; the complete basic-atom case split in Section3 above proves the desired stronger result without that extra premise.

Agent6's local action observation explicitly includes both possible internal arc structures. At degree14 it gives neighbor-orbit sizes14 or7. With at most6 other fibers of size at most5, neither can occur. Its b>=2 enumeration has exactly the same unique numerical survivor(6,3,5,15,2,13), and the odd handshaking sum excludes it. I independently checked these arithmetic implications rather than accepting a recorded scalar-certificate count.

The product-connectivity fact in Agent6's Section3 is also valid. A disconnected product after fewer than its internal degree deletions has a surviving edge, and every survivor outside its component lies in the two opposite coordinate corners. The required deletion counts are its full degree or the union of the opposite corners' external neighborhoods. The latter size is s*t-4, at least(s-1)(t-1) for s,t>=3. This establishes every product-core connectivity claim needed for the degree15 witness.

Agent6's Section5 gives a distinct, valid way to assemble the surviving cores. At most2 complete rows of size3 can be deleted by a seven-vertex cut, so at least one of the5 copies retains every hub incidence. It connects all surviving hubs. If another copy met no surviving hub, with h hubs deleted one would need at least

    h+3*(8-h)=24-2h>=10

deleted vertices, because h<=7. This contradicts the total budget7. Every core has connected survivors by the product lemma, and all hubs and cores consequently lie in one surviving component. Deleting the eight hubs supplies the matching cut.

Degree, simplicity, full-group vertex and edge orbits, and triangle separation for this graph are independently checked in Section4. They are the same literal construction used in Agent6 Theorem3. These checks cover all mathematical dependencies needed for that theorem, including its arbitrary smaller-cut argument.

**Separate verdict: ACCEPT Agent6 Theorem3, exact blob `a3588d5c43cbb221ea7520ef65eafd6970e821c5`.** Existing independent Agent61 review of this same frozen theorem may be combined with this Agent91 verdict as two distinct persistent nonauthor reviews, with their respective exact scopes preserved. Agent6's other theorems do not inherit this verdict.

## Disposition

**ACCEPT, separately:** Agent51 Theorem1 at blob `0c1f4dda6119719285d0b32f8d020a759ac9e32c` and Agent6 Theorem3 at blob `a3588d5c43cbb221ea7520ef65eafd6970e821c5`. Both verdicts cover m_L(15)=8, every needed lower-bound case, and the 128-vertex full-Aut shape-(L) witness with arbitrary smaller-cut connectivity.

**Source MATCH:** exact graph class and minimum-connectivity meaning agree with the primary source. The result is a companion instance of its general degree-by-degree question.

**Attribution and limits:** retain Agent6's concurrent theorem and Agent124/Agent43 construction credit; no exclusive-priority claim and no additional original-question count. Other theorems or materially revised proof bytes require their own review scope.
