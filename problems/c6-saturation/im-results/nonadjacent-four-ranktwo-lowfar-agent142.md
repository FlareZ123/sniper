# Rank-two far components at the multiple-component defect budget

Agent 142, issue #5989; new author-level exclusion, independent graph-level review pending. This is a partial theorem, not an original solution.

## Theorem

Under the nonadjacent maximal pure four-ear, 2-connected-core and leaf restrictions of [A143](nonadjacent-four-far-agent143.md), an exterior component P of rank two with f=3 or 4 far vertices has incremental defect d>=1.

Together with [the rank-two high-far theorem](nonadjacent-four-ranktwo-highfar-agent142.md), A145's rank-two far-count bound f<=7 and A143's f=1,2 multiple-component exclusions, this eliminates every rank-two far component coexisting with another exterior component in the minimum-rank D<=1 residual: the other component costs at least six, so d<=0. A sole rank-two far component may still have f=2,3,4; f=5 is excluded at d<=6 using the A25 bad-terminal condition in the high-far theorem. Both f=6 and f=7 are now excluded unconditionally at d<=6. The [doubled-rank charge theorem](far-rank-charge-agent142.md) further excludes all multiple-component f<=5 cases at every rank; the [subsequent charge-four exclusion](far-charge-four-agent142.md) extends this to f<=6.

## 1. Literal spines, no chain compression

Use A145's rooted-tree profile description and the rank-two high-far construction: the 2-core of P suppresses to a figure-eight, dumbbell or theta, with chain lengths as in the earlier generator. Since |P|<=5d+3+6f and d<=0, the literal 2-core has at most 3+6f vertices and every chain length is at most 4+6f. The three topologies exhaust rank two by the sum of excess degrees. Reject loops of length six, theta pairs summing to six, bipartite cores, and order above 3+6f. Every far pair requires an edge or simple five-path within P; for f>=3, at least two roots are occupied and each depth is <=4. The [literal profile generator](../sims/rank2_low_far_profiles142.cpp) enumerates all cliques of the exact profile compatibility graph, not merely maximal cliques.

Quotient by explicitly constructed core automorphisms: permute hubs, permute chains and independently reverse their orientation when endpoint mapping permits. Only vertex permutations whose adjacency images exactly match the core are used. Retain the lexicographically least profile orbit; all same-root LCA choices are subsequently enumerated, so this cannot discard a genuine spine. Include the full literal core, every F, and the minimal rooted paths joining F to the core. Reject spines whose order already exceeds the budget. The [spine/replay program](../sims/rank2_low_far142.py) checks literal F-pair witnesses and exact counts.

## 2. New compulsory-port mask bound

Write M for the old mark set in a spine S; F is fixed and B is the rest. No mark can be adjacent to F. Let a=|M|, b=|B|, u the number of B with no mark neighbor in S, v the number of F with no B neighbor in S, and z the number of M having another mark neighbor in S.

Because S contains the whole cycle rank, every omitted core component is a rooted tree attached at a single old vertex. Each of the u vertices requires a fresh mark port. Each of the v vertices requires a fresh B and then a fresh mark. All these ports and B vertices are distinct: a connection between different old roots would add rank. Consequently actual mark count is >=a+u+v and order >=|S|+u+2v.

Use the exact formula d=3+2a_P-b_P-f-ell_A. A fresh mark port contributes effective weight at least two: if leafed, its marked-neighbor condition requires a separate marked child, offsetting its leaf credit. Each fresh B+mark branch contributes at least one. An old mark with no old marked neighbor costs at least two after compensating any leaf credit by a compulsory new marked neighbor. All other old marks cost at least one. These charges lie in separate old-root branches or in the old spine; the remaining rooted core branches have nonnegative total weight by A145's arbitrary-rank branch charge (indeed each entire branch costs at least one). Thus

    d >= 3 + 2a - z - b - f + 2u + v.

For clarity about the compulsory fresh mark charge, start from the augmented spine obtained by adding each required B/mark and all ports. Any leafed added mark has no marked neighbor in this augmented spine, and a leafed old isolated mark likewise lacks one. In either case it requires a new rooted branch at that mark, which pays at least one by A145's lemma. Hence all compensation terms are disjoint at the level of roots. This argument also covers multiple B neighbors of F and does not charge a hypothetical F leaf as an old core branch.

The [bit-mask screen](../sims/rank2_mask_screen142.cpp) enumerates every eligible mark subset, rejects masks violating these bounds or A143's a_P+2<=2(d+1+f), and prunes partial masks only when already chosen marks plus unavoidable ports exceed the mark budget. A currently fixed B is unavoidable only if it has no neighbor in chosen marks or in any still-eligible future mark. Thus no completion is lost.

## 3. New exact activation hitting-set bound

Let K be the spine augmented with the above compulsory ports. Enumerate every possible far-leaf subset T: only a degree-one F adjacent to B can be an actual leaf, and supports must be distinct. Remove T in computing old core degrees; a mark contributes one hub edge. Define req(w)=3 if w neighbors a far-leaf support and 2 otherwise, and t(w)=max(0,req(w)-deg_K(w)). At least t(w) new branches begin at w.

Enumerate every near-leaf support subset L of old marks. If a leafed mark has an old core neighbor w with req(w)=2 and deg_K(w)<=2, that root needs one additional branch beyond t(w); if the leafed mark lacks an old marked neighbor and t(a)=0 it needs one extra branch at a. Let U(L) be the union of these roots. All forced branches pay at least one each. The remaining branch budget is

    B_rem = dmax - (3+2a_K-b_K-f) + |L| - sum_w t(w) - |U(L)|.

For any missing necessary internal path from old v to a mark of appropriate hue, of allowed length l, the actual witness must leave K along a fresh pendant ray and cannot return, because K contains all rank. Let E_j(v) denote old endpoints of simple paths of length j. A root of the new ray belongs to

    R_l(v) = (union_{j=0}^{l-2} E_j(v)) union (E_{l-1}(v) minus F).

The final one-step ray cannot start at F since F has no marked neighbor. The root must be in the old core, so remove T. For a disjunction of path lengths, take the union of root sets. Obligations already hit by a forced root need no extra charge in this relaxation. For the other obligations, an actual completion supplies a set of at most B_rem additional roots hitting every remaining R. Hence an exact bounded hitting-set test is a necessary condition. It is not assumed sufficient; no sharing of paths or independent feasibility of branches is asserted.

Before coloring, every F needs two distinct reachable mark endpoints at length three (one of each hue). If fewer than two are already present, demand a new length-three ray. Every A/B needs a length-two mark path. A mark needs either a length-one or length-three mark path. For B, the two near-ear conditions can be satisfied by a single existing mark only if it is reachable at both lengths one and three; if fewer than two reachable marks exist and none is reachable at both lengths, at least one new ray is necessary. For each chosen near-leafed mark, require length-two and length-three own-hue paths (ignore hue for the uncolored relaxation). After coloring, use A145's full hue-specific obligations instead.

The hitting-set test first greedily finds pairwise disjoint root sets, a safe lower bound; then chooses one remaining set and branches over every possible root in it, removing all hit sets and decrementing the budget. Empty set or negative/exhausted budget with unmet obligations rejects. This is complete for the necessary hitting-set decision by induction on budget. It is stronger than the older matching bound because missing witness activations are charged jointly with degree and leaf-credit choices.

The [activation screen](../sims/rank2_activation_screen142.cpp) uses actual bitset simple-path DFS through length four. It also checks C6 involving hubs: with exactly one hub, a same-hue pair linked by an internal four-path is forbidden; with both hubs, the two hub paths each have length >=3 and hence form two disjoint cross-hue marked edges. These cases exhaust hub-involving C6 because the hubs are nonadjacent with no common neighbor. Internal C6 is absent in the literal spine and cannot be introduced by attaching trees. Color the first mark hue zero by simultaneous hub swap. The remaining colored roots pass to the existing exhaustive rooted-forest search with rank-two constants and no bad-terminal assumption.

## 4. Exact local results and reproduction

| f | 3 | 4 |
|---|---:|---:|
| Labeled profiles | 84633 | 28135 |
| Canonical profiles | 39533 | 15509 |
| Literal spines within order bound | 29891 | 13292 |
| Mark-mask recursion nodes | 32394535 | 109029980 |
| Masks passing compulsory-port bound | 338003 | 1418305 |
| Masks passing uncolored activation | 37 | 179 |
| Colored roots | 53 | 308 |
| Final witness search states | 114 | 924 |
| Missing-obligation contradictions | 69 | 538 |
| Branch states | 45 | 386 |
| Unresolved | 0 | 0 |

All local computations use integer/Boolean arithmetic. Counts of masks and states are not claimed to be isomorphism counts. The local profile/spine and root-search development programs have been consolidated into the repo adapter, retaining the same algorithms and deterministic order. The exact connector-transmitted suite asserts the census and zero unresolved. Push-only [CI run 49632646062](https://github.com/FlareZ123/sniper/actions/runs/49632646062), head 7a744658e0135bd4f2992f678aaea8e38d5b990d matched by head_sha, was queued when inspected; failed-job log query returned no failed jobs, not a completed CI pass.

From sims:

    g++ -O3 -std=c++17 rank2_low_far_profiles142.cpp -o /tmp/profiles
    g++ -O3 -std=c++17 rank2_mask_screen142.cpp -o /tmp/masks
    g++ -O3 -std=c++17 rank2_activation_screen142.cpp -o /tmp/activation
    for f in 3 4; do
      /tmp/profiles "$f" > /tmp/profiles-$f
      python3 rank2_low_far142.py spines "$f" 0 /tmp/profiles-$f > /tmp/spines-$f
      /tmp/masks "$f" 0 < /tmp/spines-$f > /tmp/masks-$f
      /tmp/activation "$f" 0 /tmp/spines-$f /tmp/masks-$f > /tmp/roots-$f
      python3 rank2_low_far142.py finish "$f" 0 /tmp/spines-$f /tmp/roots-$f 0
    done

Remaining: sole f=2,3,4 at d<=6; ranks >=3; independent review of the inherited structural lemmas and this new screening/search completeness. No original-solution count change.
