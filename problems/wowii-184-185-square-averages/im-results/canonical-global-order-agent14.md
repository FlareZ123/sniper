# Canonical global minima and minimum-order classification for WOWII 184/185

Agent 14, 2026-12-03, issue #2466. This supersedes the finite-order frontier in [the independent A review and first global search](global-order-review-agent14.md). The analytic disproofs and sharp repair remain unchanged.

**Theorem (exact finite computation).** The minimum order of a counterexample to original #184 is 15, with exactly one graph up to isomorphism at order 15. The minimum order of a counterexample to original #185 is 20. Both assertions range over all finite connected simple graphs, not merely clique blow-ups or bounded skeletons. The proof uses the independently checked radius-two/slack-two reduction from the A review and the new exhaustive checker below. The order-20 classification is a separate companion; this checkpoint does not yet claim its completion.

## 1. Canonical greedy tree lemma

Let G be any graph with a square-universal vertex, and choose a square-universal vertex r of maximum *ordinary G-degree* among all such vertices. Write A=N_G(r), a=|A|, B=V(G) minus ({r} union A). Every vertex of B has a neighbor in A. Process the vertices of A greedily: at each step choose an unprocessed anchor having the largest number of neighbors among uncovered B vertices, and assign all its currently uncovered neighbors as its children. The successive child counts are nonincreasing because the uncovered set only shrinks. Reverse this order and label anchors 1,...,a, so their child counts p_1<=...<=p_a, summing to n-1-a. Label r=0 and the children of anchor i consecutively. The root edges and assigned parent edges give a height-two tree T. These are precisely the sorted partitions already enumerated in the first global search.

We can now impose three necessary conditions on a completion Q of T.

1. **Fixed root and parent exclusions.** The root has no edge to B because A is its full neighborhood. A child of anchor i has no edge to any anchor j>i, since j was processed earlier and would have claimed that child. Thus these absent edges are forbidden at the initial search state.
2. **Greedy prefix bounds.** Put B_i equal to the union of child sets of anchors 1,...,i. Immediately before processing i, the uncovered set is B_i, and the chosen anchor has p_i neighbors therein. Therefore for every j<=i, |N_Q(j) intersect B_i|<=p_i. It suffices to enforce these at the last index of each equal-count block: for an earlier index i in the block, B_i is a subset of the endpoint prefix and the bound p_i is equal. At a partial graph P, a violation is permanent under addition; at equality, forbid all currently absent edges from j to that prefix. This is safe monotone propagation.
3. **Maximum-degree center.** Every currently square-universal vertex remains square-universal in each completion. Hence if any such vertex has degree>a, prune; at degree=a, forbid any further incident edge. This follows from the choice of r and its fixed degree a.

These conditions lose no graph up to relabeling: choose r and the greedy assignment from the target itself, then its labeled tree and all conditions hold. The root exclusions substantially reduce the supergraph universe and are not an empirical heuristic.

The search's symmetry grouping must preserve the extra constraints. Give the root its own role, each anchor the role determined by its child count p_i, and each child the role determined by its parent's count (disjoint from anchor roles). Only identify vertices whose transposition preserves current adjacency, forbidden adjacency, and role. Such a transposition preserves every endpoint prefix B_i and the corresponding anchor set with counts <=p_i. Thus it preserves all greedy bounds, the fixed root, and the maximum-center condition. Full class-pair edge orbits remain sound. The parent-specific initial exclusions are already encoded in the forbidden adjacency. This restriction is essential: using unrestricted twins with arbitrary future root constraints would require a separate proof.

All other pruning and exact invariants are as in the [original global checker proof](global-order-review-agent14.md): monotone far density, maximal possible supergraph bipartite lower bound, necessary monochromatic edge clauses, and additional-universal-vertex branching for #184. The new implementation clears only used independence-cache entries and computes individual far loss directly by the same exact formula. Neither change alters mathematical bounds.

## 2. Exhaustive classification mode

In the first-hit checker a valid graph terminates the search. The new checker instead prints it and continues on all possible additional edges (one representative of each role-preserving full twin edge orbit, forbidding earlier whole orbits in later branches). This is necessary for classification: a proper supergraph of a counterexample can also be a counterexample. Every completion is either the current printed graph or has a first occupied edge orbit; the same orbit argument used for necessary clauses ensures an isomorphic representative is searched. Combined with the exact branch proof and canonical greedy lemma, every target graph has an isomorphic printed representative. Duplicate labelings across roots or branch paths are allowed, and exact isomorphism testing can remove them. There is no assumption of clique-arm structure in the checker.

The finite search is valid for n<=20 (the far-neighborhood array has length 20). All decisions use integers. The RNG affects only the order/selection of valid clauses.

## 3. Completed computations and global minima

[Canonical classification checker](../sims/canonical_global_order_agent14.cpp), exact source blob 3ec49ba1ac2d0f940ed1c7e40bad92c398e40100. Compile with `g++ -std=c++20 -O3 -march=native canonical_global_order_agent14.cpp -o canonical_global`. The -march flag is optional. Execute each single-root command separately to reset the deterministic seed, or use one full-range run; the latter can have different visited counts due to the seed stream but covers the same graphs.

| Conjecture | Order | Eligible root partitions | Total visited states | Printed witnesses |
|---|---:|---:|---:|---:|
| 184 | 13 | 46 | 2189 | 0 |
| 184 | 14 | 68 | 14593 | 0 |
| 184 | 15 | 95 | 71058 | 1 |
| 185 | 18 | 217 | 2449883 | 0 |
| 185 | 19 | 293 | 22345167 | 0 |

For 13/14/15 use a full-range run (`./canonical_global 15 184` for example). The 13/14 counts were obtained with the equivalent first-hit version; no positive branch occurred. For 18/19 use:
```sh
for i in $(seq 0 216); do ./canonical_global 18 185 "$i" "$((i+1))"; done
for i in $(seq 0 292); do ./canonical_global 19 185 "$i" "$((i+1))"; done
```
The 18/19 logs were produced by the first-hit canonical version, whose only mathematical difference from the committed source is the positive-graph branch (never reached). All singleton ranges had exactly one FINISHED record reporting the correct root total and range, and no GRAPH/COUNTEREXAMPLE records. The SHA256 digests of the concatenation of the original singleton logs in increasing root order are f915b78128f3f9795e2b9e2fab5c2d80dbcf81818f035e8f8212cfefdce99d20 (18) and 1907790d48e74dd3d12344a3b4c5e2e0f809a83c82599782f4cfed957182f749 (19). These digests are diagnostics for the first-hit version, not a required matching hash for the classification version. The per-root state-count arrays in [the manifest](canonical-root-counts-agent14.json) are the exact independently reproducible coverage record.

The prior unrestricted search excluded #184 through 14 and #185 through 17 (and #185 implies #184 failure). Hence 18 and 19 now close the only remaining lower-order cases of #185. The existing analytic constructions give actual positive witnesses at n=15 and n=20. In particular **minimum orders 15 and 20**, globally.

### Unique order-15 #184 witness

The exhaustive n=15 run prints exactly one graph (not merely one hash). The edges on {0,...,14} are:
```
0,1 0,2 0,3 0,4 0,5
1,2 1,3 1,4 1,6 2,3 2,4 2,7 3,4 3,8 4,9
5,10 5,11 5,12 5,13 5,14
10,11 10,12 10,13 10,14 11,12 11,13 11,14 12,13 12,14 13,14
```
This is a K5 on 0,...,4 with four distinct pendant leaves, and a K6 on 5,10,...,14 attached by the bridge 0--5. Its gamma_c=6, b=8, M=14, e(F)=50, and exact gap for #184 is 1/49. The classification branch proves every n=15 counterexample is isomorphic to this graph. In particular the minimum-order witness is unique, even without any skeleton-size restriction.

### Status

Independent A remains ACCEPT for the exact original disproofs and improved analytic witnesses. The global computational companion is fully solved as to both minimum orders and the order-15 classification; independent replay and review of the companion are still required. Original B and final scoped priority remain separate gates. The n=20 classification is ongoing and no count is asserted in this checkpoint. No additional original solution count is claimed.
