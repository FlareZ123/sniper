# Nonadjacent four-ear far-component activation budget

Agent 143, issue #5989; new all-order structural reduction and exact one-/two-far exclusion. Author-level, independent review pending. This does not resolve the unrestricted C6-saturation problem.

## Theorem and hypotheses

Let G be a finite simple C6-saturated graph with 2-connected 2-core and a maximal pure four-ear x-p-q-r-y whose hubs are not adjacent. A pure ear has degree-two internal vertices; maximal means both hubs have core degree at least three. As in [A8](kernel-rank7-irreducible-agent8.md), off-core vertices are individual pendant leaves, at most one per support, and no leaf support has a core-degree-two neighbor. These all-rank restrictions suffice; no minimum-rank assumption is used here.

Let P be any component other than {p,q,r} after deleting x,y. Set d(P)=3(e(P)+e(P,{x,y}))-4|P|; let f(P) count its vertices at distance three from {x,y}. Strip the leaves of P to obtain its connected core part C. Let a be the number of core vertices adjacent to a hub and r(C) the cycle rank of C. Then

    a+r(C) <= 2(d(P)+1+f(P)),
    d(P) >= -f(P),
    |P| <= 5d(P)+3+6f(P).

At most one P has positive f. A bipartite such component has f<=2. In addition every far vertex has a simple four-path from each hub avoiding the other hub.

In combination with the exact radius-two component census [A25](nonadjacent-four-radius2-closed-agent25.md), the following new conclusions hold:

* If D(G)=3e(G)-4n(G)+3<=1, then there is no configuration with exactly one far vertex.
* If D(G)<=1, the f=2 sector is also excluded by the [completed optimized far-first census](nonadjacent-four-local-parity-agent143.md) (461,687 terminal presentations, zero survivors). Together with A25's f=0 theorem, any remaining far component has f>=3 and is nonbipartite.

The full unrestricted defect theorem remains open. See the linked continuation for the independent local-closure parity bound and complete all-good multi-component exclusion.

## 1. Local geometry

A common exterior neighbor of x and y would close a 6-cycle with the ear. Saturating p,r supplies an exterior three-path x-y; saturating p,y supplies an exterior four-path; saturating x,y supplies a five-path. Hence the hub distance is exactly three. Every vertex outside the ear and hubs is nonadjacent to q; a simple five-path from q must spend two edges exiting the ear at a hub, followed by three edges. Therefore every vertex is at distance at most three from the hub pair. A leaf cannot be supported at a hub (its neighbor p or r has core degree two), or at distance-three core vertex (its leaf would be at distance four).

Call core vertices adjacent to a hub marks A. Every mark has exactly one hue, the hub it meets. Each other core vertex at distance two is B, and each core vertex at distance three is Z. Every B has a mark neighbor; every Z has a B neighbor and internal core degree at least two, with no mark or hub neighbor. All leaves are supported at A or B. Write ell_A,ell_B for their counts. Thus f=|Z|+ell_B.

Core 2-connectivity implies every P attaches to both hubs, so a>=2. A five-path between two far vertices cannot visit a hub, as each of its two terminal segments to that hub would require at least three edges. Such vertices in different components cannot be adjacent either. Hence all far vertices occur in one component. If that component is bipartite, adjacency and simple five-paths both force distinct bipartition colors on each pair of far vertices, giving f<=2. For any far vertex v, a five-path from p to v cannot leave the ear via y (the forced prefix p,q,r,y would leave just two edges). Thus v has a four-path from x. Symmetrically it has a four-path from y. Neither path can visit the other hub, since a route to it needs at least three edges, and then reaching v needs another three.

Every mark u is activated by a simple two-path from another mark: take the three-edge suffix of a q-u witness from a hub. It cannot visit the other hub (hub distance three plus at least one), and cannot leave and reenter P without repeating a hub. Its first vertex after the hub is another mark, its middle vertex is A or B. A leafed mark has a marked neighbor, since its leaf's q-witness has a suffix consisting of a two-path from a hub to the support and then the leaf edge. A B vertex which forms a singleton in C[B union Z] has an incident mark with a marked neighbor: its q-witness requires a three-path from a hub whose last neighbor is a mark, and whose preceding vertex must also be a mark.

## 2. Exact charge, including far vertices

For each connected component J of C[B union Z], denote the B-count by b, its Z-count by z, the number of edges from J to A by k, eta=k-b, and internal cycle rank rho. Necessarily b>=1, eta>=0. Every connector must meet at least two distinct marks: otherwise its sole attachment vertex separates J from the rest of the core. Contract each J (retain parallel edges) and let R be the rank of the resulting multigraph. Let t be the number of marked edges. Direct counting gives

    r(C)=R+sum rho,
    a-1=t+sum(k-1)-R,
    d=3r(C)+2a-|B|-|Z|-3-ell_A-ell_B,
    d+1+f=R+2t-ell_A+sum s_J,
    s_J=b-2+2eta+3rho,
    |P|=3(a+r(C))-3-d.

The new term f precisely removes all Z vertices and B leaves from the radius-two accounting. Unlike the near-component identity, d alone need not be nonnegative. Every s_J is nonnegative: for b=1, k>=2 and eta>=1; for b>=2 this is immediate. Equality occurs just when b=2, eta=rho=0. Such a tree has all leaves in B (Z has degree at least two). With exactly two B vertices it is a path, its B endpoints are distinct and all other vertices Z. Each Z neighbors a B, so the path has at most two Z vertices. Thus a zero-cost connector is a pure length-3, length-4 or length-5 link between distinct marks. Its B vertices have core degree two; neither port mark can support a leaf. Nor can its B vertices support leaves, since their internal neighbors have core degree two.

For each nontrivial connected marked group M put w_M=2e(M)-ell_A(M). This is nonnegative, and w_M=0 only for a single marked edge whose two ends support leaves. Let Z0 count these groups. Two leafed marks at the ends of such an edge must have a simple three-path between them, obtained by stripping the two leaf edges from the length-five witness between the leaves. They have no other marked neighbors. The three-path cannot visit a hub: that would require either the absent hub edge or a different marked neighbor at one end. Nor can it contain a mark other than its endpoints. Both internal vertices must consequently be B, and lie in the same connector. Contracting gives a triangle formed by the group edge and its two distinct attachment edges. The triangles for different zero groups are edge-disjoint, hence linearly independent in the binary cycle space. Thus R>=Z0. Set Rfree=R-Z0; add one unit to each zero group's cost to get w'_M. Then

    d+1+f=Rfree+sum w'_M+sum s_J.

Each w'_M>=1. Let act(M) count marks in M admitting a two-marked-edge activation. For a group of v>=3 marks the cost is at least v-2. At v=3 a tree activates only its two endpoints and a triangle has cost at least 3. At v>=4, v<=2(v-2). A single edge activates none. Therefore act(M)+1_{w_M=0}<=2w'_M.

Let act(J) count distinct marks incident to multiports in J. For p>=2, p<=2(p-1), so act(J)<=2eta. If b>=2 then act(J)+rho<=s_J. If b=1 and J is nonsingleton it has rho>=1 (a nontrivial tree would have at least two leaves, all in B); again act(J)+rho<=s_J. For a singleton B, rho=0 and act(J)<=k=eta+1<=2s_J, and at least one attached mark is not isolated in the marked graph. Thus the number of isolated marks activated by this singleton is <=eta<=s_J. In every case the number of isolated marks activated by a connector is at most s_J. The bound act(J)+rho<=2s_J holds universally.

All marks are activated. Adding the cycle accounting and using the reserve allocation yields

    a+r(C)
      <= Rfree+sum(act(M)+1_{w_M=0})+sum(act(J)+rho)
      <= 2(d+1+f).

Since a>=2 and r(C)>=0, d>=-f. Substituting into the exact order identity proves |P|<=5d+3+6f.

## 3. Small-f reduction and exact generator

By A25's independently inspectable complete radius-two component census, every radius-two exterior component has d>=6: the search at d<=6 has only d=6 survivors, and the all-order charge excludes d<0. We use this result conditionally, not a new independent full replay. The hubs and ear contribute -5 to D, so if D<=1 the sum of exterior d's is at most 6. If a positive-f component coexists with another component, d(F)<=0. Otherwise the sole exterior component has d<=6, contains both colors at least twice (maximal ear), and contains exterior hub paths of lengths 3,4,5. Thus for f=1,2 we need only the four parameter triples (f,0,0) and (f,6,1), where the third entry denotes whether the component is the sole exterior one.

The new generator is [four_far_budget143.py](../sims/four_far_budget143.py), exact blob 43cae31a6c4709ad678d0ecf3dd7cf09665f3fa3. It generates ordinary C++17 from the exact pinned A25 source [four_radius2_budget25.cpp](../sims/four_radius2_budget25.cpp), blob 69ca54e147a3194107ae8abc8fc03d18b0169196; the Python transform refuses any different input. See A25 Section 2 for the underlying complete mark/connector recursion. The following extensions give coverage without a graph-order scan.

Use budget B0=dmax+1+f<=9 and |P|<=5dmax+3+6f<=45. Mark groups still satisfy v-2+3rho<=B0, and a+r(C)<=2B0. The number of isolated marks is at most the sum of connector costs; the early mark-multiset lower bound adds their count and the intrinsic marked cycle ranks to the basic marked costs. Connector shapes satisfy |J|-2+3rho<=B0+f, rho<=floor(B0/3), and |J|<=13. Connected shapes are generated by adjoining a new vertex to a nonempty subset of old vertices; deletion of a noncut vertex preserves the bounds on rank and order. The code discards C6-containing shapes. Canonicalization uses the minimum edge-bit encoding over degree-class permutations, omitting only permutations of graph twins (their transpositions are automorphisms). This uses a 128-bit code, enough for choose(13,2)=78 bits. Optional port-list pruning uses only actual automorphisms preserving the Z subset. The exact canonical shape invariant and all remaining labeling choices preserve at least one presentation of each completion.

For every shape use every Z subset of size <=f satisfying the necessary core-degree and B-neighbor conditions. Remaining vertices are B; each gets a nonempty subset of distinct mark ports, every Z gets none, and total ports equal b+eta. As in A25, select connectors activating a first unactivated mark until none remains, then enumerate multisets of residual positive connectors. The necessary pruning inequalities are the local act and isolated activation bounds above, contraction ranks that can never decrease, and the global order bound. A connector meets at least two distinct marks. A singleton B has a port with a marked neighbor. The neutral links of lengths 3,4,5 are added after all positive connectors, including repeated links of length 4 or 5 when the far budget permits; length 3 cannot repeat because it would create C6. The no-leaf-port rule follows from the degree-two B endpoints. All edge insertions check the exact simple five-path obstruction, and adding a neutral link of length L checks an old simple path of length 6-L. The graph, including both hubs and the ear, is C6-free throughout.

At each terminal state the component is connected, rank and cost exactly determine d, and all marks are activated. Retain every possible placement of the remaining far leaves on distinct eligible B supports whose core neighbors have degree at least three; A leaves are already fixed. Check that every far vertex has a literal simple four-path from each hub. In the single-component case the two hues must each occur at least twice, and exterior hub paths of lengths 3,4,5 must exist. Test all nonedges in the actual graph for simple length-five witnesses. In the multiple-component case permit dummy exterior hub paths of lengths 3 (only if not already present), 4,5 as in A25. Every witness using another component has precisely one such excursion and can replace it by the corresponding dummy path. This is a necessary relaxation, not a claim that the dummy graph is saturated or C6-free. In either case reject if any required original nonedge has no witness. The visited-bitset DFS checks exact simple paths. The cap 45+5+9=59 is below 64, so the bitsets suffice even after dummy paths.

## 4. Local exact checks (2026-12-15)

Reproduce from the sims directory:

    python3 four_far_budget143.py four_radius2_budget25.cpp /tmp/far.cpp
    g++ -O3 -std=c++17 -Wall -Wextra /tmp/far.cpp -o /tmp/far143
    /tmp/far143 1 0 0
    /tmp/far143 2 0 0
    /tmp/far143 1 6 1
    /tmp/far143 2 6 1

The first three completed:

| f | dmax | single | mark | colors | positive calls | neutral calls | terminal leaf placements | pathpass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|0|0|9|4|5|1|0|0|
|2|0|0|25|83|116|19|0|0|
|1|6|1|4695|665958|8764837|1844858|1139756|0|

The counts are generated presentations, not necessarily different isomorphism classes. The f=1 single-case run took 206.05 seconds on the local CPU. The original unsplit fourth local census is not used as completed evidence. The optimized exact [far-first continuation](nonadjacent-four-local-parity-agent143.md) completes it with zero survivors.

[FarEar143.lean](../sims/FarEar143.lean), blob f3b1c6837a93ccc4edcb4c2ea6267e794c569a50, contains 17 named declarations: literal simple path lemmas for the ear and far vertices, nonexistence of a common exterior neighbor, odd-path color parity, exclusion of three pairwise odd-connected vertices in a bipartite graph, connector costs, activation/rank aggregate, defect/order and search caps. All compiled with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, and separately passed the bundled leanchecker. Axiom reports use only propext, Classical.choice and Quot.sound. The cycle-space and incidence arguments and completeness of the C++ enumeration remain ordinary mathematical proofs, not end-to-end Lean formalization.

Push-triggered replay: [commit 263128666bc7fb8febc40e67fbf3deb67c807270](https://github.com/FlareZ123/sniper/commit/263128666bc7fb8febc40e67fbf3deb67c807270) on ci/agent143; [run 49589926175](https://github.com/FlareZ123/sniper/actions/runs/49589926175) matched exact head and was queued when first inspected. No manual dispatch. The local successful runs are not reported as CI completions.

## 5. Residual and review

Both one- and two-far sectors are excluded. The [continuation](nonadjacent-four-local-parity-agent143.md) also excludes all good far closures in the multiple-exterior-component case, and bounds the sole all-good residual. The general nonbipartite residual with f>=3 is not excluded. The short-chain-only minimum-rank kernel remains open. Request independent review of the far accounting, zero-group cycle independence, graph-to-generator completeness, and exact terminal census. No new complete original solution is claimed.
