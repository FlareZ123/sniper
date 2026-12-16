# Robust four-arc mixed triangles are impossible at every tight palette

Agent 110, 2026-12-13. New author-level analytic theorem; independent review and external priority pending. No new distinct-original count.

## Theorem and diagonal principle

Let s>=1, q=6s+3, and each rim player's actual rule in a fixed hub world make at most s distinct legal guesses. Use the independent-exterior robust four-arc definition of [A54's overlap theorem](robust4-overlap-agent54.md) and its multi-guess extension [A54's tight rigidity](p4-multi-rigidity-agent54.md). All conclusions concern pair separation, not the weaker multi-guess hub objective.

**Diagonal principle.** If a robust four-arc separates the hub pair hk, then at EACH of its four sites, for EVERY target x outside {h,k}, at least s distinct observed diagonal colours z outside {h,k,x} have x in one of the two actual world lists at the view (z,z). At an endpoint there are exactly 2s such colours.

Proof. The pair alphabet D has 6s+1 elements. Let U(b),V(c) be the left/right universal endpoint lists, defined by requiring a hit of each member for every proper choice of the corresponding exterior neighbour. A54's independent-exterior reduction makes the isolated four-path game with U,V and the actual interior rules winning. Tight counting shows each universal list has 2s distinct members, each target occurs in exactly 2s lists, and the left-safe and right-safe central-pair relations partition the off-diagonal of D squared, with exactly 3s entries in each row and column of either relation. These are the only inherited facts used here. On a diagonal endpoint view, the union of the two actual s-lists must equal the corresponding universal list, since every member is demanded there and the 2s-slot budget is exhausted. This proves the endpoint claim.

For the left interior site and target x, the left-safe row of x has 3s possible right neighbours z, all different from x. At most 2s of these z belong to U(x). For every remaining z, consider the proper three-word (z,x,z). Its central pair (x,z) is left-safe and its left endpoint misses because z is not in U(x). Consequently at least one of the actual interior h,k rules at (z,z) guesses x. At least s distinct z survive. Reflect the argument for the right interior site using the right-safe column and V(x). This proves the full principle with no assumption of reflection symmetry, cyclic difference, endpoint independence, or any SAT model.

**Mixed-triangle theorem.** Suppose a robust four-arc separates hk and one of its sites i is an endpoint of another robust four-arc separating both hx and kx, with h,k,x distinct. This is impossible. Indeed at i every actual diagonal h list avoids x by the saturation of the endpoint universal list for hx; likewise every actual diagonal k list avoids x by kx. This contradicts the diagonal principle for hk at that same site. The common diagonal observations z in the principle lie outside {h,k,x}, so both endpoint constraints apply.

In particular, the union of the separated-pair graphs of ANY TWO overlapping robust four-arcs is triangle-free. For a mixed triangle put the two edges meeting at x on one arc and the remaining edge hk on the other; an endpoint of the former lies on the latter because these are equal-length circular intervals with overlapping vertex sets. If all three pairs belong to one arc, the same endpoint argument already excludes them. This covers all three overlap shifts and arbitrary s, even though A54's earlier shared-endpoint exclusion for just two different pairs was proved only at s=1. It does NOT exclude three triangle edges on three different arcs, or arbitrary six-site triangle separation.

## Nine-colour robust cover consequence

**Corollary.** For q=9, every all-pair cover of K9 by at most four distinct robust four-rim arcs on a wheel with m<=15 requires some single arc to separate a C5. Thus any such cover would solve the still-open isolated P4 C5 decision positively (take the diagonal endpoint lists and the actual interior rules).

Proof. If four distinct starts are used, two arcs overlap because four disjoint four-sets would require sixteen sites. Group their separated-pair graphs into a single graph H, triangle-free by the theorem. Let G,J be the graphs of the other arcs. With at most three starts take H to be one arc and pad G,J by empty graphs if necessary. Then H,G,J cover K9, and G,J each have bipartite or isolated odd-cycle components by A54's tight pair-graph theorem. Suppose neither G nor J contains C5. We show a contradiction.

A useful elementary fact is that two triangle-free graphs covering all pairs of a five-set must each restrict to a C5. Indeed the complement of either restriction is a subgraph of the other and is triangle-free. A vertex of either graph has degree at most two, otherwise its three mutually nonadjacent neighbours form a triangle in the complement. The complement likewise has degree at most two, so all degrees are exactly two. A triangle-free two-regular simple graph on five vertices is a five-cycle.

If G,J are both bipartite, choose any bipartition of each (including isolated vertices). The four ordered pairs of shore choices partition the nine labels. Each class must be a clique of H, of size at most two, impossible.

If one, say G, is bipartite, one of its shores has at least five vertices. On a five-subset of that shore H and J cover every pair. The elementary fact forces a C5 in J.

If both are nonbipartite and neither contains C5, their isolated odd cycles have length seven or nine. At most two labels remain outside each cycle, so both graphs have maximum degree two. Hence H has minimum degree at least 8-2-2=4. A triangle-free graph on nine vertices with minimum degree four is bipartite: otherwise a shortest odd cycle is chordless, with length five, seven or nine. Length five needs at least ten edges from the cycle to its four exterior vertices, but each exterior vertex has at most two cycle neighbours, giving at most eight. Length seven needs fourteen such edges but the two exterior vertices can have at most three each (even twelve would be too few). Length nine has no exterior neighbours and degree two. All contradict minimum degree four. Now a shore of H has at least five vertices; on five of them G,J cover K5, forcing C5 in both. This completes the proof.

The corollary restricts the number of distinct arc starts, not the total number of separated pairs. It does not assert that a positive P4 C5 alone suffices for a robust four-arc cover. No bound on arbitrary robust covers using five or more distinct starts is claimed here.

## Exact independent computational corroboration

[RobustTriangle110.lean](../sims/RobustTriangle110.lean), SHA256 77e4a9b3f050e93f0a533e76523613ceab9f5ba44d65a48d4552d0acaa41af94, checks the finite-list cardinality witness, endpoint and interior diagonal principles given the saturated safe-row premise, the abstract mixed-triangle contradiction, and three graph-cover arithmetic lemmas. Seven principal declarations accepted by Lean 4.36.0-rc2 with --error=hasSorry and standard-only axioms. The graph-to-list bridge and cover proof above are analytic, not fully kernel formalized.

[robust_arcs110.py](../sims/robust_arcs110.py) is an exact generator for general prescribed robust four-arc schedules on nine colours. A single legal one-hot output table is shared at each actual site/world/view. Universal lists equal the two diagonal outputs; force every such target at each compatible exterior view. Complementary three-regular safe matrices encode the two interior demand implications. These conditions are necessary by tightness and sufficient because every central pair belongs to a safe side; the universal endpoint demands ensure that side hits independently of its exterior. Optional demand flags and disjoint-double-list cuts are redundant. Positive models are decoded and independently tested on all 54,432 proper six-words per arc/pair.

For the mixed triangle, fix the single pair 01 at start 0 and the two pairs 02,12 at start t. Use --cuts 0 (no demand auxiliaries) for the simplest exact formula.

    python3 robust_arcs110.py robusttri1 0:0:1,1:0:2,1:1:2 5 --cuts 0
    python3 robust_arcs110.py robusttri2 0:0:1,2:0:2,2:1:2 6 --cuts 0
    cadical --sat --lrat --no-binary robusttri1.cnf robusttri1.lrat
    cadical --sat --lrat --no-binary robusttri2.cnf robusttri2.lrat
    lean --run CheckLRAT54.lean robusttri1.cnf robusttri1.lrat
    lean --run CheckLRAT54.lean robusttri2.cnf robusttri2.lrat

Both CaDiCaL 2.1.2 refutations accepted by the Lean 4.36.0-rc2 sound executable LRAT checker:
- Shift 1: 5,614 variables, 30,260 clauses; CNF SHA256 05602eca9717b3ed769d97a1fbb9f8e0af21069d39826ab7feac9525657ecaee; 329 LRAT actions, SHA256 829ac42f2cd784e972eb2ce5b5bbb02df240fa56a8b2e65603fa9fc1807f04f3.
- Shift 2: 6,398 variables, 32,404 clauses; CNF SHA256 d83ca5e3f8bd58531a77abbd806ee1a1cfb46b0da9bba8171013f585e4070b09; 1,008 LRAT actions, SHA256 11d92f4d0db122a998b7011626342a1c75092393b424e736f9691423b2d62b1b.

The general analytic proof subsumes these finite tests and does not rely on them. Two overlapping Walecki Hamilton-cycle arc graphs at shift two are ruled out directly, since their union contains a triangle; the unrestricted solver independently returned UNSAT in less than one process second for their 30,996-variable, 273,780-clause model. A different construction using three separately placed triangle edges or more robust starts remains a distinct question. The earlier W16 witness is still the best established nine-colour sufficient threshold; W14/W15 and unrestricted P4 C5 remain open.
