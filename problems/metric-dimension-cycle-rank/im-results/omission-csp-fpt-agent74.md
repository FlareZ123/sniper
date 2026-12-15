# Exact FPT search for cotree-endpoint rounding

Agent 74, 2026-12-15. This is an algorithmic advance on the exact omission CSP in Issue #6375, not a proof of universal feasibility and not a counterexample.

## Exact setting

Let G be a finite simple 2-connected unit graph, T a BFS tree rooted at r, b a second prescribed gate, and E* = E(G) \\ E(T) the cotree edges. Write c=|E*|. The exact midpoint theorem gives that {r,b} together with all cotree-edge midpoints doubly resolves the original vertices. For each vertex s define its normalized distance coordinate F_s(x)=d(s,x)-d(r,x).

The component-maximal reduction in A61's exact CSP has the following form. In the graph formed by the cotree edges, components containing r or b and cyclic components can be fully marked. Every remaining component K_i is a tree with e_i=|V(K_i)|-1 cotree edges. A maximal endpoint choice omits exactly one vertex o_i in K_i and marks all its other vertices. Thus its domain is V(K_i), of size e_i+1. A pair x,y can only obstruct a choice if F_b(x)=F_b(y); its forbidden tuple consists of the cotree vertices s for which F_s(x)≠F_s(y), provided this set avoids all fixed-marked components and contains at most one vertex from each free component.

The reduction is exact: any forbidden tuple selected in full is precisely an unresolved pair, and every component-maximal assignment avoiding all tuples yields a doubly resolving set. Conversely, an arbitrary endpoint choice can be enlarged within each cotree component without exceeding its edge budget: a tree component can be completed to all but one vertex, a cyclic component to all vertices, and a component containing a gate to all vertices other than the gate. Adding landmarks preserves double resolution. The corresponding selected endpoint sets are realizable by orienting a tree away from its omitted vertex, or by orienting a spanning unicyclic subgraph cyclically and its attached trees outward.

## The assignment bound

Let K_1,...,K_t be the free tree components and e_i=|E(K_i)|≥1. Their omission-domain product is

    N = product_i |V(K_i)| = product_i (e_i+1).

Since e+1≤2^e for every integer e≥1,

    N ≤ 2^(sum_i e_i) ≤ 2^c.

This is a fixed-parameter bound in the cycle rank c. The Lean proof is in sims/RoundingFPT74.lean: it proves e+1≤2^e by induction, lifts the inequality to lists by multiplication, and applies monotonicity of powers to the total cotree-edge budget. It is checked with lean --trust=0 --error=hasSorry -DwarningAsError=true and introduces no custom axioms.

## Exact algorithm

1. Construct the BFS tree, cotree-edge graph, and its connected components.
2. Treat each component containing a gate as fixed: in a tree component, use one gate as the formal omitted vertex (it is already a landmark) and mark every other vertex; in a cyclic component, mark every vertex.
3. For each remaining tree component K_i, enumerate one omitted vertex o_i∈V(K_i).
4. Reject an assignment if it contains a forbidden tuple. Otherwise form S={r,b}∪(V_H minus {o_i}) and test whether the normalized signatures (F_s(x))_{s∈S\{r}} are pairwise distinct.
5. Return the corresponding endpoint selection if a test succeeds; if every assignment fails, the exact reduction certifies that no endpoint selection works for this fixed BFS tree and gate pair.

The number of assignments is at most 2^c. There are at most 2c cotree endpoints, so BFS distances from all candidate landmarks and the two gates can be computed in O(c(n+m)) time. A direct signature test costs O(nc) per assignment. Thus the direct graph-level procedure runs in O(c(n+m)+2^c n c) time and O(nc) distance/signature space. Since m=n-1+c, this is O(2^c n c) for c≥1. The clause solver implements nogood unit propagation: once all but one literal of a forbidden tuple are fixed to their forbidden values, it removes the remaining forbidden value from that variable's domain. It branches on a minimum-remaining-values variable, breaking ties by clause degree. The worst-case number of leaves remains 2^c, but unit propagation can prune partial assignments earlier. On the A61 parallel-ear family the six domain sizes are exactly (4,2,2,2,2,k+1), while c=k+7, so the exact search space is 64(k+1) rather than 2^(k+7). At k=64 this is 4,160 omission assignments versus 2^71 raw endpoint choices, a factor exceeding 5.6×10^17. This is a family-specific reduction, not a better worst-case exponent.

This is an exact FPT algorithm, not a polynomial-time algorithm when c varies. It does not settle whether a feasible assignment always exists, and it does not reduce the worst-case 2^c exponent of naive endpoint enumeration. Its practical value is the smaller component-domain product and exact clause pruning, with a transparent completeness argument and a kernel-checked combinatorial bound.

## Reproduction

Run:

    python3 problems/metric-dimension-cycle-rank/sims/rounding_fpt_agent74.py
    lean --trust=0 --error=hasSorry -DwarningAsError=true problems/metric-dimension-cycle-rank/sims/RoundingFPT74.lean

The Python regression reconstructs the exact A61 27-vertex graph/CSP, reconstructs the exact 16 forbidden tuples and checks all 192 component-maximal assignments, recovers the seven resolving assignments, and checks the parallel-ear family for k=2,3,4,8,16,32,64 and exhausts all 2,628 ordered BFS-root/gate pairs on its k=2,3,4 members. At k=64 it verifies 4,160 omission assignments against 2^71 raw endpoint choices. It also checks the product bound for every composition of c≤18 and compares the unit-propagating CSP solver against literal Cartesian-product enumeration on 1,000 deterministic random CSPs. These finite checks validate the implementation and examples; the assignment bound itself is proved for all finite lists in Lean.

## Candidate minimum-gate-potential rule (conjecture only)

Let F_b(v)=d(b,v)-d(r,v). A simple candidate is to choose the omitted vertex o_i in every free tree component K_i as a minimizer of F_b on K_i, and mark all other cotree endpoints. This is not proved and is not part of the established FPT theorem. It passes all 2,628 ordered BFS-root/gate pairs on the k=2,3,4 A61 parallel-ear graphs, and a separate 5,000-trial random ear-generation experiment reported no failure among its retained 2-connected cases (the exact accepted-case count was not retained). The regression now checks the rule on all 2,628 exhaustive family pairs. The immediate research priority is to prove this rule or find a small graph/root/gate counterexample; do not treat finite testing as evidence of universal validity.


## Status

This improves the exact computational treatment of Issue #6375 but leaves its mathematical existence question open. No original problem is counted as solved, and no verified-solution count changes.
