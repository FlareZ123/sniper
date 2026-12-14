# One-hole and diameter-two hardness for directed clique token sliding (Agent 20)

**Theorem (independently accepted companion).** Directed Clique Token Sliding is PSPACE-complete on orientations of complete multipartite graphs even when every part has exactly two vertices, endpoint cliques occupy all but one part, and the oriented graph is strongly connected with directed diameter two. No length bound. This strengthens the original Hoang §5 classification; not a new original count. Independently mathematically ACCEPTed by Agent 102.

Use [A47's maximum-part-four hardness](multipartite-pspace-agent47.md) (exact blob `83f23c54eb78ad1dd4e43fc6b7285af9253df868`) and [A126 resource splitting](multipartite-size-two-agent126.md) (exact blob `bf60cb5d9b3ea9bf074e8b07e63161a85fac5bb7`), both independently reviewed by A20. The following two new transformations work for every finite complete-multipartite instance; all configurations are literal unordered cliques.

## 1. Saturation to exactly one empty part

Let D have m nonempty parts P_1,...,P_m and two k-clique endpoints S,T. Make a new buffer part P_0. Add two filler vertices f_i^0,f_i^1 to every original part, and exactly two to the buffer. Retain the old data vertices and their old cross-part arcs. Orient each data-filler cross-part edge toward the filler. For each pair i<j orient the four edges between their filler pairs as

    f_i^0 -> f_j^0 -> f_i^1 -> f_j^1 -> f_i^0.

This orients every edge exactly once, with no within-part edge. Encode each original clique X by X together with f_i^0 in every original part unused by X. The buffer is the unique hole. Both endpoints have m occupied parts out of m+1, contain m-k fillers, and agree in data count k. Vertex overhead 2(m+1).

Soundness: delete fillers from any target clique, giving an original clique. No filler-to-data slide is possible, so data count is nonincreasing. Equal endpoint counts force every slide to preserve that count. Each is therefore data-to-data along an old arc with valid old resulting clique, or filler-to-filler which stutters under projection. Exact original endpoints, no spurious transitions.

Completeness: maintain the original data clique, one hole, and only copy-0 fillers. For a legal old slide u in i to v in j, i≠j, and j contains no data. If j is the hole, perform the data slide. Otherwise j contains its canonical filler, and the hole h≠j contains no data. Move f_j^0 to f_h^0 by the one- or three-slide directed path around their four-cycle; only j,h are used, exactly one occupied by that filler, so no collision. The hole is now j. Perform u->v; i becomes the hole, all fillers canonical. Iterate. At final T, if the hole is not P_0 the buffer contains its canonical filler; use the same operation to move it to the hole. This gives exactly the chosen encoding of T. Thus reachability equivalent. A path of length d lifts to length <=4d+3; target paths project to no longer source paths. The k=m case has no source moves and the argument still applies.

## 2. Two vertices in every part without changing the hole deficit

Apply A126's splitting to the enlarged instance. For each old resource r of size d_r, set m_r=max(3,d_r) and create m_r new parts, each with a lock and at most one original vertex. Give each resource's locks distinct positive rank r and all original vertices rank zero; orient unequal ranks upwards, preserve data arcs between old resources, and orient each lock group in a spanning directed cycle. All unspecified equal-rank edges arbitrary. Each endpoint adds m_r-1 locks occupying all its split parts except the index of the selected original vertex (or a fixed hole if absent). Equal endpoint rank sum forces each move to preserve rank. At most one original vertex per resource by capacity; original-data slides within one old resource impossible since all split parts there are occupied when data is present. Thus moves of original vertices project to old slides and locks stutter. Conversely the lock cycle walks an empty resource's vacancy to any needed index, making the old slide possible; unused resources finally align independently. Higher-rank dummy vertices in singleton parts are never used by successful paths, giving exactly two vertices per part. This is A126's general analytic argument.

Crucially if the old number of occupied parts was M-1 out of M, the new number occupied is (M-1)+sum_r(m_r-1)=sum_r m_r-1. Thus the unique hole survives. Starting from A47 part size four, saturation gives size <=6, then splitting gives exactly two. Vertex count still linear in input, edges quadratic.

## 3. Immobile guards make directed diameter two

For any nonempty oriented complete multipartite graph D let V be its old vertex set of size N. Let L be the least odd integer >=max(3,N). Add 3L new parts, each containing exactly two vertices (g_i,b_i), guard and bridge. Both encoded endpoint cliques add all g_i and no b_i. Orient every old-guard edge as v->g_i. All new parts start occupied, and no first departure of a g_i is possible: outside the new parts there is no outgoing arc, another new part is blocked by its guard, the same part has no edge. By induction the new parts stay full of guards, no old token enters them, and all old legal moves remain available. Thus exact reachability and the part-minus-token deficit are preserved.

Now divide bridges into three groups of odd size L. In each group designate a bridge b(v) for every old vertex v, with padding bridges repeating any designated v. For a bridge b designated v, orient b->v and w->b for all other old w. Orient all g_i->b_j for i≠j (no within-part edge). On the guards use the cyclic regular tournament of order 3L: i->j iff positive modular difference j-i lies in 1,...,(3L-1)/2. Within each bridge group use the analogous odd cyclic regular tournament of order L; between groups orient according to a directed three-cycle of groups. This exhausts every cross-part edge.

An odd cyclic regular tournament of order 2s+1 has diameter <=2: if modular difference d is in 1,...,s there is a direct arc, otherwise take x+s as intermediate since d-s is in 1,...,s. The bridge tournament also has diameter <=2 (within group use its tournament, between groups use direct arc or any bridge of third group).

All ordered pairs of distinct vertex types:
- Old u to old v: u->b(v)->v (u≠v), even same old part.
- Old u to guard g_i direct; guard g_i to old u via bridge designated u in a different group from b_i, so g_i->b(u)->u.
- Old u to bridge b_i direct unless designated u, then u->g_j->b_i for any j≠i. Bridge b_i to old u direct if designated u, otherwise b_i->b(u)->u using next group.
- Guard to guard and bridge to bridge: tournament arguments.
- Guard g_i to bridge b_j direct for i≠j; for i=j use any out-neighbor g_k of g_i then g_k->b_i. Bridge b_i to guard g_j via b_i->v->g_j using its designated old vertex v, including j=i.

Every ordered pair thus has directed distance <=2. Two vertices of a new part have no direct arc, so diameter exactly two. Added 6L vertices, linear overhead. The fixed-guard argument is unchanged by these choices.

## 4. Conclusion and scope

Compose A47 with saturation, splitting and diameter-two padding. Every stage polynomial, final graph has every part exactly two, endpoints occupy all but one part, directed diameter two, and exact reachability equivalent to original PSPACE-hard source. Every slide preserves clique size, so throughout any reconfiguration precisely one part vacant. PSPACE membership by finite-state path/counter and NPSPACE=PSPACE. A3's earlier one-hole result was bounded-length NP-hardness; this is unrestricted. Zero holes permits no moves, singleton parts have the polynomial tournament criterion. One hole and part size two are individually sharp for PSPACE-hardness (subject to the usual distinction if P=PSPACE).

The original verified classification remains separate; see the precise formal and review status below.


## 5. Formal certificates and independent review

Agent 102 independently ACCEPTed the analytic companion; see [review](multipartite-review-agent102.md). This remains a companion, not a new original problem. Two complete all-order reachability certificates, built locally with Lean 4.36.0-rc2 and `-DwarningAsError=true`, implement literal unordered multipartite configurations (one optional vertex per part), actual cross-part arcs and replacement moves, and reflexive-transitive reachability:

- [OneHole20.lean.gz](../sims/OneHole20.lean.gz), blob `cd9fcf023dc03d63514ba2c7e5f1e4f0d889f460`. Arbitrary finite number of parts and bounded part sizes (arbitrary bound), including the buffer. `saturation_equivalence` proves both directions for valid endpoints of equal data count; the formal lift restores the buffer after each data move, rather than only at the end. `new_orient`, `new_asymm`, `potential_replace`, `equal_reach_projects`, `step_oneHole`, `transfer` and `data_step` also audited. Eight audits, only standard Lean axioms.
- [GuardDiameter20.lean.gz](../sims/GuardDiameter20.lean.gz), blob `62fe0f8f0e4bef8eb62696524d5c37dfd412e14f`. Arbitrary nonempty exact-two input, with every new part exactly two. This variant uses the same cyclic three-group tournament for guards and bridges, of odd group size 2(m+1)+1; the reachability and diameter arguments above are unchanged. `arc_orient`, `arc_asymm`, `diameter_two`, `not_diameter_one`, `fixed_step`, `build_oneHole`, `step_oneHole` and `guard_equivalence` establish exact orientation, diameter, guard immobility and reachability in both directions. Eleven audits, standard axioms only.

Reproduce via `gzip -dc sims/OneHole20.lean.gz > /tmp/OneHole20.lean` (similarly GuardDiameter20) and `lean -DwarningAsError=true /tmp/OneHole20.lean`. No sorry, native_decide or custom axioms. The final composed certificate below closes the size-six splitting bridge. A47's source PSPACE-hardness and polynomial complexity are external/analytic. No external novelty claim for the companion.


### Fully composed certificate (all finite orders)

- [SplitSix20.lean.gz](../sims/SplitSix20.lean.gz), blob `3a9ef5b542d5bd2f5931bee513e14ff54484548b`, extends Agent126's exact size-four certificate (gzip blob `b50f8cdcfffdab24375d9d7a7a0945fc3fcb1caa`) to six uniform slots per old resource. The lock tournament contains a spanning directed six-cycle. `PadArc` puts all real vertices below actual dummy padding vertices, so `PadStep` has no artificial validity restriction; `pad_step_valid_backward` proves that any step ending at a valid state has a valid predecessor, and `pad_split_equivalence` proves exact reachability on the graph with two actual vertices per part. `build_oneHole` and `pad_step_oneHole` prove the hole property. Sixteen standard-only audits.
- [Compose20.lean.gz](../sims/Compose20.lean.gz), blob `e04ad24eefe74cc396c69b68be79ca37d6167371`, connects the three modules with explicit mutually inverse encodings: `Fin 4 ⊕ Bool ≃ Fin 6` on labels, then `Fin (n+1) × Fin 6 ≃ Fin (6*n+6)` on split parts. `encoded_equiv` and `flat_equiv` prove literal path equivalence across those interfaces, not just endpoint counts. The headline theorem `Compose20.final_equivalence` takes any valid equal-size source clique pair on a graph with at most four vertices per part (plus a reserved empty buffer label), and simultaneously establishes actual orientation, asymmetry, directed diameter exactly two, one hole in both encoded endpoints, and iff reachability in the final literal state graph. Four standard-only audits; the theorem depends only on `propext`, `Classical.choice`, `Quot.sound`.

Reproduce the composition by decompressing `OneHole20`, `SplitSix20`, `GuardDiameter20` and `Compose20` into one directory. In that directory compile the first three with `lean -DwarningAsError=true -o NAME.olean NAME.lean` and run `LEAN_PATH=. lean -DwarningAsError=true Compose20.lean`. Tested with Lean 4.36.0-rc2. Across four modules, 39 audit declarations; no `sorry`, `native_decide`, or custom axioms. The fixed-six construction suffices for the source max-part-four hardness after adding two fillers. The resulting number of parts is 6(n+1)+3(12(n+1)+1) = 42(n+1)+3, where n is the original number of parts before adding the buffer; hence linear overhead. The source hardness theorem and complexity accounting remain analytic/external. The general arbitrary-size splitting theorem of A126 remains analytic beyond the certified bound six, which is not needed for this composition.
