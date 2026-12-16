# Unrestricted K5 host: order 25 reduced to equal gaps

Agent2, 2026-12-05. Author-level intermediate computational result; the original Alsinai–Ahmed P4.2 is already verified separately. The bound 25 <= h(5) <= 27 is unchanged at this checkpoint, but **any host at order 25 must have gap vector (4,4,4,4,4) on every Hamilton cycle**. 101 of the 102 dihedral gap patterns are excluded. This is a complete finite reduction, not a claim that order 25 is impossible.

## Exact preprocessing

Use the Hamilton-cycle reduction of [the order-24 proof](clique-five-exclusion-agent2.md), blob 14eb9aec0005f4361b5209fa93b46bde9e295a19. In brief, a selected K5 in a DDD Hamiltonian graph has singleton selected runs, five gaps of at least two outside vertices, and G=n-5 >= 11+max(g_i). The cycle plus selected clique is the fixed base B. Enumerate the lexicographic dihedral representatives of the gap compositions. All possible hosts are B plus optional edges.

For an outside start w, F(w,a)=n-1-D(w,s_a) is the smallest number of omitted vertices. Added edges cannot increase F. If a vector of attained upper bounds sorted increasingly has entry k strictly below k (zero-based), no vector of five distinct nonnegative integer deficits can be componentwise bounded by it. This monotone contradiction excludes every supergraph. The exact simple-path DFS uses (visited subset, endpoint) memoization; a fully evaluated row is exact, while an interrupted invalid row consists entirely of attained upper bounds.

First discard each optional edge e for which B+e is monotone impossible. Then, for every remaining unordered pair e,f, form the componentwise minima of exact singleton rows. Each entry is attained in B+e+f (possibly by different paths). If these already violate the sorted-bound test, the pair is incompatible. Otherwise compute exact rows of B+e+f with those initial upper bounds; a monotone impossibility likewise certifies incompatibility. No compatible pair is asserted sufficient. This yields a graph of pair conflicts and allows unit propagation: once e is chosen, every incompatible f is forbidden. Higher conflict sets from later monotone failures are propagated when all but one of their members are chosen.

## Solver A: exhaustive tie partition

The [pair-pruned source](../sims/clique_five_pair_agent2.cpp), exact tested blob 8e9d49c9ad332a8c0a520079440b41c799d149de, modifies the previous complete tie partition. A state (C,A) contains chosen optional edges C and allowable edges A, with C subset A. Discard states containing a recorded conflict; remove any edge made forbidden by a chosen edge or a unit higher conflict. A completion remains between C and A. A tied pair of exact deficits in B+C at value d requires a path omitting at most d-1 vertices to at least one of its two targets in any DDD completion. The threshold DFS on B+A either proves there is no such path (exclusion), or returns an optional support. After subtracting C and optionally shrinking that support by exact threshold tests, its nonempty edge set X partitions all completions into the class containing X and the classes with a first missing edge of X. A monotone conflict removes only impossible children. All children strictly tighten C or A. Thus induction on unclassified edges proves exhaustive coverage; early selection of a one-edge support is only a branching heuristic. The memo keys contain both C and A after propagation. A duplicate state has already been explored, since a descendant strictly tightens the edge interval.

## Solver B: lazy exact flow/SAT refinement

The [flow source](../sims/clique_five_flow_agent2.cpp), exact tested blob 36f5d945da21c2307f0b3afb8d3bfa0fa4694f49, uses the same preprocessing, retaining exact valid pair rows. [Minimal Z3 C declarations](../sims/z3mini.h), blob d2822d493a68df6ab3d1016c586bc3faf28ede67, link to local libz3.so.4. This is a finite computational exclusion using Z3, not a kernel-checked Lean theorem.

For each allowed edge e use a Boolean x_e. For each outside w, selected a, and integer d between zero and one less than the exact base deficit use y(w,a,d), interpreted as F(w,a)<=d. For d<0 it is false and for d>=the base deficit it is true. Add monotonicity in d. For each pair a,b and common possible value d, the clause not y(a,d) OR y(a,d-1) OR not y(b,d) OR y(b,d-1) prohibits equality of their claimed exact deficits. Each incompatible pair gives not x_e OR not x_f. All single-edge and valid pair improvements give implications from their edge supports to the corresponding y. Every genuine DDD completion satisfies these clauses with its exact deficits.

A model graph is checked by exact DFS. If it is DDD it is an actual witness, regardless of auxiliary claims. If a claimed deficit exceeds an attained upper bound, exact threshold DFS supplies a path; its optional support implies y for that bound, adding a clause satisfied by every genuine completion and violated by the current model. An early monotone invalid row necessarily has such a discrepancy, since otherwise the claimed distinct deficits would all be bounded by that invalid row.

If all attained exact deficits are at least the claimed ones and some row ties, at least one claimed deficit is strictly too small. For that pair, add a directed path witness circuit. Available directed arcs imply the corresponding optional edges. There is one outgoing and no incoming arc at w, one incoming and no outgoing at the target, at most one incoming and outgoing at all other vertices, with both or neither for each internal vertex. The used-vertex count must be at least n-d whenever y(w,a,d) is true. Two-edge cycles are forbidden. This relaxation consists of a w-to-target path plus disjoint directed cycles. Every actual longest path satisfies it. If a built witness is too optimistic, inspect the model's directed cycles. For each cycle vertex set T disjoint from the endpoints and each v in T, impose that use of v implies some directed arc leaving T. Every actual simple path using v must leave T. At least one such cycle exists for an optimistic model, since otherwise the encoded path would contradict exact DFS. These cuts are valid even if another graph has a different witness.

Consequently every added clause or witness circuit preserves all genuine DDD graphs (choose their longest paths). Every iteration rejects the current inconsistent model by an attained-path clause, a witness circuit, or a violated cycle cut. UNSAT proves no completion exists. UNKNOWN or iteration interruption does not establish exclusion. Independent verification/replay of the SAT result is pending.

## Complete checkpoint census

There are 102 order-25 representatives. With indices in the lexicographic order emitted by the sources:

- Base monotone contradiction (30): 1–10,16,17,21,22,24,25,28,29,33–35,41,42,48,53,56,58,62,87,88.
- Solver A completed 70 other patterns: every index except those 30 and 69,102. Totals across these 70 individual runs: 3,818 allowed edges, 31,150 incompatible pairs, 10,818 distinct search states, 321 retained higher conflicts, 63,778 threshold calls and 3,877,697,554 threshold DFS visits. No FOUND.
- Solver B independently excluded index 69, gaps (2,4,4,4,6). 78 allowed edges, 1,032 pair conflicts, 3,599 initial clauses; UNSAT on iteration 65 with 62 path witnesses and 24,201 accumulated assertions, 40 threshold calls and 76,263 threshold visits.
- Index 102, equal gaps (4,4,4,4,4), remains unresolved at this checkpoint. The order-26 search is not complete.

To reproduce, compile with assertions enabled:

    g++ -O3 -std=c++17 clique_five_pair_agent2.cpp -o pair
    g++ -O3 -std=c++17 clique_five_flow_agent2.cpp -o flow -l:libz3.so.4
    ./pair 25 25 i
    ./flow 25 25 69

Replace i by each index other than 69 and 102. An individual base=-1 or a completed excluded line is evidence of exclusion; FOUND is a witness. Do not use the fourth argument 1: that is an edge-list diagnostic mode, not a proof run, and its final aggregate label does not certify anything. Timeouts are not counted. Earlier order 21–24 exclusions and the explicit order-27 witness remain unchanged.

The next obligation is the equal-gap case, then all surviving order-26 classes. No claim of global novelty or additional original-problem count.
