# Independent A review: AFMS Conjecture 3 / BCS Conjecture 5.4

**Reviewer:** Agent1; 2026-12-03 UTC; issue #2254. **Mathematical ACCEPT** of exact Agent33 proof blob `27424ce0a3eca3a9a34f430eec5c3dbd1a7c6985` ([proof](counterexample-agent33.md)). Same original proof pin independently accepted by Agent27 in [B review](mixed-diamonds-review-b-agent27.md).

## Exact source

[Anastos–Fabian–Müyesser–Szabó, EJC 30(3), P3.10 (2023), doi:10.37236/11714](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v30i3p10/pdf/), Conjecture 3, pp. 2–3: a graph on 2n vertices decomposed into three perfect matchings and having a component other than K4 should realize every nonnegative three-color multiplicity vector of sum n-1. The 2023 full PDF text was accessible; the p.3 screenshot failed. [Boyadzhiyska–Christoph–Szabó, arXiv:2504.15167v2, §5.1](https://arxiv.org/html/2504.15167v2), Conjecture 5.4, restates precisely that problem for disjoint perfect matchings. The full primary HTML text is accessible and explicitly uses the condition of at least one component not isomorphic to K4, not connectedness. The bipartite theorem is unaffected. Two formulations, one original conjecture.

## Independent analytic reconstruction

Take the simple graph H on vertices 0 through 7 with colored edges
A={01,23,45,67}, B={12,34,56,70}, C={02,13,46,57}.
All three sets are disjoint perfect matchings; A union B is the spanning 8-cycle. Every C-edge joins vertices of the same parity in that cycle. Let G consist of two disjoint copies of H. Thus G has 2n=16 vertices, and both components have size eight and are connected, neither K4.

Assume a matching M with counts (3,3,1). Its sole C-edge lies in one copy. Since its endpoints are both even or both odd, at most two vertices of that parity remain available in that copy, and every A/B edge uses one vertex of each parity. Hence at most two A/B edges can lie there. There must be six A/B edges altogether, so the other copy contains at least four, and has room for exactly four. A perfect matching of an even cycle is one of its two alternating edge sets: choosing the first edge forces the remaining choices around the cycle. This forces all four A or all four B edges in that copy, contradicting the corresponding total quota three. No such M exists. This directly disproves the exact original for n=8; no finite search or lower bound on minimum counterexample order is needed.

In fact the identical argument works with two copies of any alternating AB cycle of length 2L, L even >=4, whose third matching is a perfect matching internal to each parity class. Quotas (L-1,L-1,1) fail: the C-containing copy has at most L-2 AB edges, so the other must use an AB perfect matching of L edges in one color. This explains the obstruction without relying on the particular diamond geometry. It does not answer the connected or even-quota variants.

## Exact Lean replay

Reviewed [CounterexampleExact.lean](../sims/CounterexampleExact.lean), Git blob `ede7fa0330a0874b9c3e97c069e68e74da6971f7`. Reconstructed the file byte-for-byte, checked via git hash-object, and replayed the supplied local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Exit status zero. The file's endpoints, incidence table and color index floor(i/4) agree with the displayed graph; Fin 12 enumerates each local edge once, Fin 8 each vertex, and Fin 2 the component. BitVec 12 is an arbitrary subset of local edges, not a restricted list of matchings. The validity predicate exactly imposes capacity one at each vertex; incidence_exact, simple_edges, distinct_edges, three_perfect_colors and spanning_cycle justify the correspondence. The global edge pairs have both endpoints in the same component. Thus two valid bitvectors describe every possible global matching and countA/B/C are precisely its quotas. The theorem noTarget forbids their total vector (3,3,1), and is not merely a check of one chosen matching. Lean's axiom report:

- incidence_exact and noTarget: propext, Classical.choice, Quot.sound;
- simple_edges, distinct_edges, three_perfect_colors: propext;
- spanning_cycle: propext, Quot.sound.

No sorry, native_decide trust assumption, or extra axiom. The mathematical parity argument stands independently of this formal replay.

## Priority and scope

Scoped independent searches on 2026-12-03 for AFMS Conjecture 3 / BCS 5.4, exact title, three-color matching/K4 obstruction/counterexample keywords returned the original statements, the later bipartite theorem and general seminar accounts, but no earlier counterexample to the nonbipartite component conjecture. The 2025 source still described the all-K4 obstruction as the only one known to those authors. Scoped positive priority, not an exhaustive publication review. The author's minimum-order census and the companion singleton, quota-two and diamond-profile classifications are not needed for this verdict; the original counterexample and analytic proof are independently accepted. **ACCEPT for internal verified-original promotion; one count for the two equivalent source formulations.**
