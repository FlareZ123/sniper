# Order 26: exact trace packing at the ten-server budget (Agent 30)

**Claim.** Conditional on the canonical residual reduction and its one-color repair capacities, the four rows `(d,l)=(5,2),(6,2),(7,2),(7,3)` close for every complementary dominating triple of union size u>=10. Together with the previously proved small-union bounds, they close outright. This removes 17 of the 71 remaining union-size triples. No original-question count changes.

## Setup and exact failure constraints

Let D be a dominating triple in H, r(H)>=7, R=V-D, |R|=23, W=N_G(D) intersect R, E=R-W, e=23-u<=13. We use the residual graph G[R], whose minimum degree is d and minimum pair-common count is l. Every residual triple has a common neighbor: otherwise it would dominate H[R], and together with D give a dual-server H solution of size 6. The global degree/pair lower bounds are (2,1) from the inherited reduction. Choose a minimum-degree residual vertex v and T=N_R(v). Every trace F_z=N_R(z) intersect T has size >=l (F_v=T), and the traces are pairwise intersecting by the residual triple-common condition.

Extend these traces to a maximal intersecting family of subsets of T of size >=l. Such a family is upward closed, contains every eligible set whose complement has size <l, and contains exactly one set of each eligible complementary pair: if neither side can be added, two blocking members of the family would be disjoint. Conversely, pairwise intersecting selections satisfying these conditions are maximal. The verifier enumerates them by branching over eligible complementary pairs and rejecting disjoint additions, recording their minimal members.

For each minimal member A and B subset T-A with |A|+|B|<=7, color A red and D union B blue. All remaining residual vertices see red and all W see blue; only E may be blue-deficient. The exact canonical repair recurrence (actual M=23, b=7, t=3, global (2,1), residual (d,l), budget A_total=10) gives capacity c for |A| red and |B| blue residual vertices. If this strategy fails, at least c+1 exterior traces are disjoint from B. Selected vertices may be included in this count, safely weakening the constraint. In the first relaxation assign each exterior trace one minimal member it contains. The resulting integer multiplicities obey all the failure lower bounds (disjointness from B is preserved when passing to subsets). For a full split, the constraint for a minimal A alone is at least 8-d, by individual repairs.

A second, exact-mask relaxation handles the remaining families. For |A|=2, let K=7-|A|-|B|. Among missed traces let n count all and q count those containing both red vertices. If n<=2K and q<=K, partition the targets into at most K singletons/pairs with no pair of two bad targets. A pair with at least one target not adjacent to both red vertices has at most one red common neighbor, at least two residual common neighbors, and no selected blue common neighbor; a white common neighbor repairs both. Singletons are repaired by selection. An initially selected overcounted target can simply be omitted. Thus failure forces n>=2K+1 OR q>=K+1. For this relaxation we count all exact masks in the maximal family rather than minimal representatives.

The enumeration is integer-only. For any monotone lower-bound (or disjunction of lower bounds) not satisfied by the current vector, a feasible extension must increment a coordinate of the support of some alternative it can satisfy within the remaining budget. Branch over these increments, rejecting total count >13 and alternatives whose deficit exceeds the remaining budget. Memoize visited vectors. Starting at zero, this enumerates all componentwise minimal feasible profiles. Orbit quotienting uses all permutations of the d labels. There are no floating point optimizers, timeouts treated as exclusions, or assumed realizability of trace profiles.

## Exact results

| d,l | Maximal families | Hard labeled families | Hard orbits | Minimal-mask exceptions | Exact-mask exceptions |
|---|---:|---:|---:|---:|---:|
| 5,2 | 76 | 30 | 2 | 0 | 0 |
| 6,2 | 2640 | 596 | 8 | 1 | 0 |
| 7,2 | 1422557 | 435458 | 237 | 4 | 1 |
| 7,3 | 1278686 | 301520 | 140 | 0 | 0 |

The only surviving exact-mask family is the six-leaf star at d=7,l=2: minimal members L (all six leaves) and P_i={c,i} for each leaf i, where c is the center. The integer search gives 41 minimal profiles, 21 of total 12 and 20 of total 13. Their upward extensions to totals <=13 consist of 1350 distinct vectors. In 1349 profiles there is a triple I of leaf labels such that precisely five counted exterior traces are contained in {c} union I, all are exact P_i for i in I, and each group count is <=2. The remaining profile has two copies of every P_i and one L, no other traces. These are necessary profiles only; the following arguments exclude them as actual failures.

### Five-target closure

Select P_i red (i in I), the three leaves outside I and D blue. There are two repair slots; only the five counted targets can lack blue. If any target is in T, it is a leaf j, since F_c=L (the only allowed family member avoiding c is L, and looplessness excludes c from F_c). If j is outside I, it is already blue; if j is in I, choose red i=j. At most four remain, with at most two seeing both red vertices, so the pair-repair rule finishes.

Otherwise all five are in U=R-T, |U|=16, including v which has no neighbors in U. Each has residual degree >=7 and exactly two T-neighbors, hence at least six closed U-neighbors. There are >=30 target-candidate incidences across 15 candidates U-{v}; v cannot cover any of these targets since F_v=T. If every candidate covers <=2, all cover exactly two, so each of the five targets has exactly one neighbor among the other four. The induced graph on five vertices would be 1-regular, impossible by parity. A candidate in U therefore covers >=3. Select it blue, and choose red i so the at most two remaining targets are not both in group P_i. One more repair suffices by the pair rule.

### The all-two closure

Suppose one of the twelve pair-trace targets is a leaf j in T, with trace P_i (i!=j by looplessness). Choose a triple I containing i and not j. Select the same seeds as above. j is already blue, so at most five counted targets remain. If one more remaining target lies in T, choose red i' in I to select its own leaf (if it is not already blue), and use the <=4 target rule. If five remain outside T, apply the same parity argument, and if <=4 remain, pair-repair directly.

If all twelve pair-trace targets lie outside T, their total closed U incidences are >=72. Among 16 candidates some covers at least four. Pick four covered targets, let I be their distinct group labels, k=|I| in {2,3,4}; select P_i red for one of these labels, all 6-k leaves outside I and D blue. The L trace sees blue. Only 2k group targets can be deficient. Add the chosen candidate blue, leaving <=2k-4 targets and at most one seeing both red vertices, because at least one P_i target was covered. At most k-2 pair/singleton repairs suffice. Total cost 3+2+(6-k)+1+(k-2)=10.

## Reproduction and status

- [Standalone exact verifier](../sims/verify26_trace_pack.py.gz), uncompressed Git blob `2458e4014ce26a98ad8ced0188068b28772cb4a7`, compressed blob `e2f0326a0dd5bc31d7beceb80a9f8763edbc84b3`. Run `gzip -dc sims/verify26_trace_pack.py.gz > /tmp/verify26_trace_pack.py; python /tmp/verify26_trace_pack.py` from the problem directory.
- [Actual run output](../sims/verify26_trace_pack.out).
- [Lean core lemmas](../sims/TracePack26.lean), checked with Lean 4.36.0-rc2: pair repair, odd-five parity, five-target incidence equality, and both budget identities. Axioms reported are only propext, Classical.choice, Quot.sound (the final budget identity needs none). This does **not** formalize the whole enumeration or inherited recurrence.
- Canonical repair source: `sims/residual_witness_agent23.py` blob `9183dfc49939dbb035d0316a971400b14d9e566d`; `sims/intersection_spectrum_agent23.py` blob `ebce5fdc725dc8f51b3199acd108e7c4721c657e`. The standalone verifier transcribes the recurrence at actual order, not the order-28 budget.

Author proof and exact computational certificate; independent review requested. This is a new bounded closure, not a complete solution of the original Nordhaus-Gaddum question. Remaining order-26 seven-server frontier: nine rows / 54 union-size triples, before any subsequent improvements.
