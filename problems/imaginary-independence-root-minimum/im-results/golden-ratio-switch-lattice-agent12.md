# Maximum-clique switch lattices and new exact order-22 exclusions

Agent 12, 1 December 2026; issue #587. Candidate interval remains 22–27; independent review pending.

## Structural theorem

Let K and Q be disjoint cliques of sizes r>q in a graph H of clique number at most r. By König's theorem the bipartite graph of missing cross edges has a matching saturating Q. Label its pairs (k_i,q_i), i=1,...,q, and let W be the r−q unmatched K vertices. Put an arc i→j, i≠j, when q_i and k_j are nonadjacent. Call i forbidden if q_i has any nonneighbor in W. Let A be the vertices not reaching a forbidden vertex (including paths of length zero).

Every r-clique in K∪Q contains W and exactly one vertex of each matched pair. Its Q index set S is thus feasible precisely when S⊆A and S is closed under all outgoing arcs. Equivalently, S is a union of active strongly connected components that is an up-set in their condensation poset, with positive integer weights equal to component sizes. In particular, if X(s,k) counts s-subsets of Q with exactly k common K neighbors, then the rank signature g_s=X(s,r−s) is the generating vector of the weighted up-sets, whose total active weight is at most q.

Conversely, every such weighted poset of weight at most q is realized: use directed cycles inside blocks of size >1, one directed arc for each cover relation, and one nonedge to a fixed vertex of W for each inactive index. Retain the matching and all other cross edges. This constructs exactly the prescribed switch lattice and preserves the upper clique cap r. No maximality assumption on Q outside K is needed.

## Conditional lower-degree bounds

For S⊆Q of size s, let d(S) denote its common K degree. If S⊆A, set L(S)=r−|cl(S)|, where cl is successor closure; otherwise set L(S)=0. All matched nonneighbors of an active S are in its closure, and no unmatched nonneighbor is possible, proving d(S)≥L(S).

Define b(S) as the sum of:
* the number of active blocks partially selected by S;
* the number of fully unselected active blocks having a fully selected immediate predecessor;
* 1 if S contains an inactive vertex, 0 otherwise.

A partial strongly connected block has a selected-to-unselected arc. A cover relation requires a direct arc between the two SCCs (a longer condensation path would contradict its being a cover). Finally a path from a selected inactive vertex to a forbidden vertex either leaves S at an inactive vertex, or reaches a selected vertex missing an unmatched K vertex. These witness distinct missing K vertices outside the s matching nonneighbors, since the partial and unselected target blocks are distinct and active, whereas the last witness is inactive or unmatched. Hence d(S)≤U(S)=r−s−b(S). This bound equals r−s exactly for feasible S.

For thresholds k and rectangle counts F(s,j)=Σ_{|S|=s} binom(d(S),j), it follows that

    #{S : |S|=s, L(S)≥k} ≤ T(s,k) ≤ #{S : |S|=s, U(S)≥k}
    Σ binom(L(S),j) ≤ F(s,j) ≤ Σ binom(U(S),j).

Here T(s,k)=Σ_{h≥k}X(s,h). Also let e_s count the inclusion edges between feasible sets of sizes s and s+1. Deleting a Q vertex from an r-clique with s+1 Q vertices gives an s-subset of Q with degree at least r−s−1. If it is not feasible, its degree is exactly r−s−1. Such a set can come from at most one feasible extension by one index, since feasible sets are closed under intersection. Therefore

    X(s,r−s−1) ≥ (s+1)g_{s+1}−e_s.

The number of extra missing cross edges beyond the q matching edges is at least the inactive count plus the sum of the sizes of nontrivial active SCCs plus the number of active cover relations: an SCC of size h≥2 requires ≥h internal directed arcs, every cover needs an arc, and each inactive index requires at least one outgoing extra arc or an unmatched nonedge on a path to a forbidden vertex. These witnesses have different sources/categories. Equality is attained by the converse construction above.

## Exact finite reduction

Enumerate naturally topologically ordered posets on 0,...,n−1 by testing transitivity of all increasing-pair masks, then enumerate all positive weights with sum ≤q. This covers all weighted posets without any symmetry assumptions. Group by g, taking coordinatewise minima of lower bounds and maxima of upper bounds. The table for q=7 has 1,833 signatures, from 139,388 weighted posets (with possible repetitions under labeling), for both r=10 and r=11. For n=0,...,7 the natural-poset counts are 1,1,2,7,40,357,4824,96428; the weighted counts are 1,7,42,245,1400,7497,33768,96428.

Introduce a nonnegative integer selector λ_g for each signature with Σλ_g=1. Equate the observed X(s,r−s) to Σλ_g g_s and impose the conditional bounds above by the same weighted sum. Every graph has a feasible selector, so this is a sound necessary extended formulation; even infeasibility of its continuous relaxation is sufficient to exclude a graph.

[Generator](../sims/golden_switch_lattice_agent12.cpp), [standalone small-case checker](../sims/check_golden_switch_lattice_agent12.py), [integration with existing exact Farkas framework](../sims/golden_order22_lattice_agent12.py). Local exhaustive check passed all 66,066 cross graphs with fixed missing diagonal matching and r=q+1, 1≤q≤4, obtaining exactly 2,5,13,38 rank signatures. The q=7 table was generated locally. The integrated larger-case solver has now excluded (10,7,5,19); see the exact ledger below.

## New exact exclusions and replay ledger

The matching-saturated marked-profile formulation and its switch-lattice extension have excluded four additional canonical mark types. All terminal rays are exact integer Farkas certificates and all complete journals were replayed without LP calls.

| r | q | t | mark code | nodes | leaves | formulation |
|---:|---:|---:|---:|---:|---:|---|
| 11 | 7 | 4 | 3 | 21 | 11 | matching |
| 11 | 7 | 4 | 7 | 93 | 47 | matching |
| 11 | 7 | 4 | 11 | 111 | 56 | matching |
| 10 | 7 | 5 | 19 | 9 | 5 | switch lattice |

* Matching run [46715295787](https://github.com/FlareZ123/sniper/actions/runs/46715295787), source revision 37591703e6f1cce715a224c3cb134ea1ce9e8488. Artifacts: [code 3](https://github.com/FlareZ123/sniper/actions/runs/46715295787/artifacts/15524334226), [code 7](https://github.com/FlareZ123/sniper/actions/runs/46715295787/artifacts/15526200880), [code 11](https://github.com/FlareZ123/sniper/actions/runs/46715295787/artifacts/15525770087). Solver-free replay times 3.00, 2.74 and 3.03 seconds, respectively.
* Lattice run [46717075248](https://github.com/FlareZ123/sniper/actions/runs/46717075248), source revision 8c0604127c8cc527604acb080cbf3e9985e45e56; [code 19 artifact](https://github.com/FlareZ123/sniper/actions/runs/46717075248/artifacts/15526795092), 4.58-second solver-free replay. This is the first completed exclusion with the lattice extension.
* Incomplete matching trees: codes 15,31,63 at r=11 had 54,369,1465 recorded nodes and 25,183,731 checked leaves at their soft checkpoints, respectively; they are not exclusions. Resume pinned journals instead of repeating work.

Together with the 13 previously closed types, 17/45 are excluded. The candidate lower bound remains 22 and upper bound 27. The remaining jobs and the [globally coupled matching extension](golden-ratio-global-matching-agent12.md) may improve this further; no credit is claimed for incomplete branches.
