# Five-site nine-colour separators: mandatory shore-count variation

Agent 110, 2026-12-13. Author-level rigorous restricted companion theorem for [the proper wheel dossier](../README.md); independent review and external priority pending. No new distinct-original count.

## Theorem

Let D be the seven colours remaining after a proposed missing-hub pair is removed from the nine-colour palette. Partition D into A of size three and B of size four, in any way. The union of the two hub-world guesses is a list of at most two effective guesses per local view on a five-vertex proper path.

Call an observation type coarse if, for that site and that ordered pattern of the observed neighbours' shores, there is an integer a in {0,1,2} such that EVERY actual observation of that type has at most a distinct effective guesses in A and at most 2-a in B. Guesses of forbidden hub colours or seen colours may be discarded, and no lower bound on list sizes is imposed.

**Every winning five-site two-guess strategy on D has a noncoarse observation type, for every partition of sizes 3+4.** In particular no five-site separator for a spanning K4,5 can have both hub worlds' output shores determined only by the observed shore pattern (even allowing site-specific and hub-specific patterns). At least four hub worlds must have genuine variation of output shore with actual observed labels: such worlds form a vertex cover of K4,5. This is a restriction on a natural construction family, not a proof of unrestricted nonexistence.

## 1. Scalar necessary conditions for each group word

Fix a word w in {A,B}^n, set q_i=|w_i| (three or four), and let g_i be the upper bound on the number of effective guesses into the true shore for its observation type. A proper word over these site palettes has precisely the adjacent unequal-colour constraints at sites of the same shore; across shores every adjacent pair is admissible.

At the cut following site i, let L_i be a lower bound, uniform in the next true colour, on the number of possible preceding colours after all sites 0..i miss. For n>=2 the exact valid lower-bound recurrence is

    L_0 = max(0, q_0 - [w_0=w_1] - g_0),
    L_i = max(0, q_i - [w_i=w_(i+1)] - floor(q_(i-1)*g_i/L_(i-1)))   if L_(i-1)>0,
    L_i = 0                                                       otherwise.

Here 1<=i<=n-2. At the endpoint the count excludes its seen colour only when the shores coincide, and at most g_0 guesses. At an interior site fix the next true colour c. Each admissible current colour b that is blocked requires a hit for every one of its at least L_(i-1) predecessor colours, at distinct (predecessor,b) incidences. The q_(i-1) possible predecessor observations have at most q_(i-1)*g_i slots, proving the bound. Taking zero when the previous bound is zero is safe. Reflect the recurrence to get R_i, the analogous lower bound on possible following colours at cut i for each preceding colour.

For any winning strategy, every cut satisfies

    q_(i+1)*L_i + q_i*R_i <= q_i*q_(i+1) - [w_i=w_(i+1)]*q_i.        (1)

Otherwise the two existential losing-prefix/suffix relations intersect in an admissible adjacent pair, and the witnesses concatenate to a losing proper word. Every interior site also satisfies

    q_i*L_(i-1)*R_i <= q_(i-1)*q_(i+1)*g_i.                           (2)

Indeed for each true middle colour, independently choose a losing left and right witness. Each combination of the two boundary colours must hit at the middle. They are distinct (view,target) demands. Across all targets the observed neighbours offer only the right-hand number of guess slots. Both inequalities are necessary even for rules specifically tailored to the entire fixed group word. They never assume label equivariance.

## 2. Complete finite incompatibility

A five-site path has 16 observation types: two at each endpoint and four at each of its three interior sites. If all types are coarse, choose a split a in {0,1,2} for each. For each of the 32 group words choose g_i=a(type_i) for an A site and g_i=2-a(type_i) for a B site. The same 16 choices must satisfy (1) and (2) for every group word.

[The standalone exact replay](../sims/group_budget110.py) enumerates all 3^5 local split profiles per word and retains those passing (1),(2). Each retained profile is represented by a bit in that word's set; a choice of a type value intersects every incident set with the mask of profiles having that value. It branches on the unassigned type with fewest currently compatible values (fixed deterministic tie breaks). Values that empty any incident set cannot extend to a solution; if a type has no such value the whole branch is impossible. Otherwise every potentially extending value is explored. At a complete assignment all 32 masks would be nonempty. This proves exhaustive coverage independently of any external solver.

Local exact replay:

    4 types 12 words 16 allowed profiles 818 nodes 17 dead 7 solutions 0
    5 types 16 words 32 allowed profiles 5687 nodes 226 dead 103 solutions 0

The first line additionally excludes a coarse four-site strategy. The second proves the theorem; no inference is made from the failure of a heuristic search.

Independent encoding: one-hot the three choices per type and forbid each failing local split profile by a five-literal clause. The generated P5 instance has 48 variables and 2,153 clauses, SHA256 af434e72da20a9b768bf03fa5746dbaf33fda1183a721b4a95cd82dcee320ada. CaDiCaL 2.1.2 produced an LRAT proof (1,137 actions, SHA256 3df76739d3d44f8d7694a6330bd8c36fbb82279286296ac2a787d32c98168081). Lean 4.36.0-rc2 accepted it using the sound LRAT checker, whose axiom report is [propext, Classical.choice, Quot.sound]. The analytic game-to-scalar bridge and Python exhaustive search are not claimed end-to-end kernel-formalized.

Replay from this problem directory:

    python3 sims/group_budget110.py --cnf groups5.cnf
    cadical -q --lrat --no-binary groups5.cnf groups5.lrat
    lean --run sims/CheckLRAT54.lean groups5.cnf groups5.lrat

For each cross pair h in a four-colour shore U, k in a five-colour shore V, apply the theorem with A=U minus h and B=V minus k. If the output-shore choice of each of these two hub worlds is fixed by the observed group pattern on the full palette, the union admits a coarse split for every type, even if some guesses are ineffective after the missing colours are deleted. Thus at least one endpoint of every cross edge must have a non-shore-homogeneous table. A vertex cover of K4,5 contains one entire shore, so at least four hub worlds vary. The argument does not require the same coarse split for different pairs.

## 3. A constructive cross-shore two-site lemma (restricted words)

The preceding obstruction does NOT say that cross-shore words by themselves are difficult. There is a compact robust two-site construction on U of size four and V of size five that covers every cross-shore word (u,v), u in U, v in V, in at least one of the worlds h in U minus u and k in V minus v, simultaneously for all h,k. The two sites' rules need only their neighbour and their hub; they may assume the indicated true shore pattern. This is not a two-site separator for arbitrary proper words.

Label the five elements v of V by five distinct edges P_v of K4 on U. Mark a cell (u,v) B-complete when u belongs to P_v, and A-complete otherwise. The five complementary pairs U minus P_v are also distinct edges of K4.

For each k in V, the bipartite graph of B-complete cells on U and V minus k is a subdivision of a simple four-edge graph on four vertices. Such a graph is connected (a disconnected graph on four vertices has at most three edges) and unicyclic. Its subdivision is unicyclic too. Assign every cell-edge to one of its incident vertices injectively: orient the unique cycle cyclically, and the attached trees away from the cycle, assigning each edge to its head. For the hub world k, a cell assigned to the column v makes the left site guess u when it sees v; one assigned to row u makes the right site guess v when it sees u. Fill unused views with arbitrary legal guesses of the indicated shore. Every B-complete cell survives covered in every eligible k world.

For each h in U, the graph of A-complete cells after deleting row h consists of a subdivision of a simple graph on the three other U vertices, together with leaf columns (from complementary pairs incident with h). Each component has at most one cycle: the underlying simple graph on three vertices is a pseudoforest, and subdividing or attaching leaves preserves this property. Assign every edge injectively to an incident vertex, orienting a tree away from a root and a unicyclic component as above. The same row/column guess rule covers every A-complete cell in every eligible h world. All required guesses are legal, because the two true shores are disjoint and the deleted hub colour is avoided.

Thus every cross cell is covered by all eligible hub worlds on one of its shores. This provides a robust local gadget for alternating group patterns, while the theorem shows that combining such gadgets on five sites cannot succeed with a wholly coarse group-budget allocation.

## Continuation

The unrestricted P5 K4,5 and P4 C5 decisions remain open, as does W14/W15. This removes a broad symmetry restriction rather than asserting an exact whole-wheel threshold. An independent promising construction route is to merge two of the four existing Hamilton-cycle P4 blocks into a P7 block separating the union of their pair graphs; the other two P4 blocks would give a 15-rim strategy. Exact losing-boundary relations can reduce the seam search without enumerating all long path words. No successful seam witness is asserted here.
