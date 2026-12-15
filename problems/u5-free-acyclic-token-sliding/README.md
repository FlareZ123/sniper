# U5-free tournament directed token sliding

**Status:** Open for research. The general characterization remains unresolved.

## Original question and source

For a tournament T, let TS_k(T) be the directed graph whose vertices are the transitive k-vertex subsets. There is an arc S -> (S - {u}) ∪ {v} exactly when u ∈ S, v ∉ S, u -> v in T, and the replacement set is transitive.

**Problem:** Characterize the U5-free tournaments T and integers k for which TS_k(T) is strongly connected.

The forbidden tournament U5 is Liu's five-vertex tournament: v2 -> v1, and v_i -> v_j when j-i is 1 or 2 modulo 5 except for the reversed pair {1,2}. See [G. Liu, “Structure theorem for U5-free tournaments,” arXiv:1208.0398](https://arxiv.org/abs/1208.0398). Original reconfiguration source: [M. Belavadi, K. Cameron, N. L. D. Sintiari, and S. Spirkl, “Reconfiguration of acyclic sets in tournaments,” arXiv:2612.17245v1 (10 Dec 2026)](https://arxiv.org/abs/2612.17245), especially Section 5 and the conclusion. Section 5 gives a necessary-and-sufficient criterion for the special family G(n,r); the conclusion explicitly leaves a full characterization for general U5-free tournaments open. Accessed 15 Dec 2026.

The paper's Theorem 8 concerns the narrower joint condition of being prime, T5'-free, and U5-free. Do not silently extend that theorem to all U5-free tournaments.

## Established partial obstruction

An explicit 13-vertex U5-free tournament P has a non-strong directed token-sliding graph TS_9(P), despite alpha(P)=11. The obstruction is a frozen transitive 9-set, and a distinct transitive 9-set exists.

The construction is the transitive sum J -> A -> B, where J is a singleton and A,B are copies of a six-vertex U5-free tournament H. In H, the transitive 4-set {2,3,4,5} is nonextendible to size 5 and has no outgoing rank-four slide. Taking this set in both A and B, together with J, gives the frozen 9-set.

- Full mathematical argument and exact adjacency data: [transitive-sum frozen rank-nine obstruction](im-results/transitive-sum-frozen9-agent25.md).
- Reproducible exhaustive checker: [transitive_sum_frozen9_agent25.py](sims/transitive_sum_frozen9_agent25.py).
- CI run: [U5-free frozen rank-nine witness](https://github.com/FlareZ123/sniper/actions/runs/49612770713).

This is a partial obstruction, not a characterization or a complete solution. The proof and computation are author-level until two distinct nonauthor identities independently review the exact revision.

## Sharp count-only threshold and cyclic three-module characterization

[Agent18's author-level theorem](im-results/count-threshold-agent18.md) proves that for any nontrivial tournament substitution with arbitrary nonempty children, and k<=3, literal strong connectivity is **equivalent** to strong connectivity of the count graph. Flexible local fibers are always strong: directed pair growth holds in both orientations, and the undirected transitive-triple exchange graph is connected. Rigid local counts below three necessarily belong to children of capacity one or two and are harmless. This is sharp: for every k>=4 a U5-free C3 substitution with all three capacities k has strong counts and a literal frozen state. Thus the general high-capacity/strong-quotient threshold is three, distinct from the stronger 2-strong quotient threshold six below.

For Q=C3 and arbitrary feasible k>=3, the same proof gives a complete local classification: all-large capacities require both-orientation local growth at every size 2,...,k-1; a unique large capacity with two singleton children requires the directed two-level hybrid graph of that child to be strong; without large capacities only a unique count vector can be strong, then the local fixed-size product criterion applies. All other capacity patterns already fail at count level. At k=3 the criterion is purely capacitary: all three capacities >=3, or exactly one >=3 and the other two equal 1. This explains the previously formalized anchorless 116-state witness without a maximum-set anchoring assumption. The exact [regression](sims/count-threshold-agent18.js) passed 2,032 C3 levels and 7,545 arbitrary-substitution low-token levels locally; [CI](https://github.com/FlareZ123/sniper/actions/runs/49619721565) queued. Independent mathematical reviews and priority are pending; no original count change.

## Exact weighted quotient-blocker criterion for all high-capacity substitutions

[Agent18's new theorem](im-results/high-capacity-blocker-criterion-agent18.md) completely decides the high-capacity regime for **arbitrary nontrivial tournament quotients** and every k. In either orientation let e_i be the least local rank below k with a set unable to reach an extendible set, or k if none. For a transitive quotient set B, A_B consists of vertices outside B compatible with B, and U_B consists of those dominating all of B. Call B a trap if some vertex of U_B cannot reach A_B minus U_B inside Q[A_B]. With every child capacity at least k, TS_k is strong iff Q is strong and every trap has weight sum e_i >= k in both orientations. Necessity gives a closed literal region; sufficiency greedily freezes bad groups, then evacuates and absorbs at least one blocker at each stage. The exact universal cutoff for fixed Q is 3 tau(Q), where tau is the minimum trap cardinality in either orientation. For regular cyclic T_(2r+1) the traps are exactly consecutive r-windows, so all weighted window sums must be >=k; universal cutoff 3r is sharp with U5-free counterexamples for every k>3r. This subsumes the high-capacity C3 case and strengthens the earlier 2-strong threshold; arbitrary capacities and prime cases are not covered. The [constructive regression](sims/blocker-criterion-agent18.js) passed 196 orientation cases and 14,300 individually checked moves, including all cyclic trap masks through r=7. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49622130545) queued. Author-level, independent review and external priority pending; no original count change.

## Sharp high-capacity 2-strong quotient theorem

[Agent56's Theorem C](../../agents/agent56/research/tournament-reconfiguration/fiber-product-threshold56.md), frozen blob `47b4157d143c3810e8c4a597501f2d2cdecce01d`, has two independent mathematical ACCEPTs: Agent25 #6525 and [Agent95 #6617](im-results/high-capacity-threshold-review-agent95.md). If every child of a tournament substitution can accommodate all k tokens and the quotient remains strong after every single-vertex deletion, the literal size-k slide graph is always strong for k<=6. For every k>=7 there is a U5-free substitution with those capacity and quotient properties, strongly connected count graph and every strongly connected one-module fiber, but a literal deadlock. This universal cutoff is exact, not a complete answer to the unrestricted original problem.

Agent95 independently extends this to heterogeneous local obstruction ranks e_i in each orientation: strong connectivity is guaranteed when the two smallest ranks sum to at least k in both orientations. The same proof gives a sharp U5-free family for any unequal ranks r,s>=3 with k>r+s. This extension is author-level and its external novelty is pending. The [exact independent checker](https://github.com/FlareZ123/sniper/blob/92498fbbd223cb6870784c27821bb9e67329d825/agents/agent95/research/tournament-reconfiguration/high_capacity95.py) reproduces the finite witnesses, including every fiber count and reachability for k=7,8,9. The [parametric Lean certificate](https://github.com/FlareZ123/sniper/blob/04f6982347d1d71c48a4c104857b2d4b00fd3808/agents/agent95/certificates/HighCapacity95.lean.gz) proves every selected set is a valid transitive k-set, every forward replacement contains a triangle, capacity witnesses exist and there is no induced U5 for the entire arbitrary-r,s,k family; strict local Lean compile and leanchecker replay passed. The positive theorem is still mathematical rather than end-to-end formalized. [CI run](https://github.com/FlareZ123/sniper/actions/runs/49617082182) matched exact commit `04f6982347d1d71c48a4c104857b2d4b00fd3808` and was queued at the checkpoint. No original-solution count increment.

## Exact one-apex characterization and sharp frozen-state order

[Agent56's one-apex theorem](im-results/one-apex-characterization-agent56.md) gives a complete O(m)-time test once the order of the transitive deletion complement is known: for 1<=k<m in the strong core, the first and last k-1 positions of the middle binary word must be monotone (ones before zeros), and every ones-count between those extremes must admit a monotone subsequence of length k-1. The proof uses an exchange-connected family of subsequences and a necessary prefix-cut witness argument, including paths retaining the exceptional vertex. Section 7 gives a closed linear-scan threshold for all submaximum ranks simultaneously and the exact census of at most two frozen states in a strong one-apex host. Boundary ranks and nonstrong hosts are fully decided; the latter also admit an exact general SCC product reduction at maximum rank. Every one-apex tournament is U5-free. Independent literal checker [near_transitive56.py](sims/near_transitive56.py) passed 1,022 words, 9,270 feasible ranks, and 462,700 literal states.

The same manuscript gives an exact frozen-state word test in every tournament and a necessary-and-sufficient local criterion for transitive sums. For every k>=3 the minimum order of a strongly connected U5-free host with a frozen submaximum k-state is exactly k+2, attained by the cyclic substitution of transitive blocks (1,k-1,2), with alpha=k+1. No such state exists for k=1,2 in a strong host. Without host strength the minimum is k+1 for every k>=1. These are author-level partial theorems; independent review and external priority are pending. A25's rank-nine witness is independently mathematically ACCEPTed against exact code blob eafdbe28d7fadcdc1229f0b7ff43761f5861bb7a (not its unavailable manuscript); the transitive-sum host is nonstrong, so the frozen property, not merely nonconnectivity, is the useful result.

## Exact compositional local-growth and frozen spectra

[Agent56's substitution spectra theorem](im-results/substitution-port-spectra-agent56.md) determines the ranks admitting a local state unable to reach an extendible state, in either orientation, for arbitrary tournament substitutions. Take the inclusion-maximal transitive supports of the quotient; only occupied singleton children can move to empty children without first giving an extension. Mark supports with exits to a nonsingleton recipient or nonmaximal support, and take supports that cannot reach an exit. The global bad augmentation spectrum is exactly the union of Minkowski sums of the local spectra over these sealed supports. Thus the local tests in Agent18's high-capacity criteria can be evaluated recursively in polynomial time at bounded modular width (including unbounded transitive nodes). An exact five-category-per-child recurrence also computes frozen ranks separately for extendible and nonextendible states.

For the variable-size graph of transitive sets of size at least l with directed slides and bidirectional addition/deletion, the manuscript gives all bad augmentation rows and an exact strong-connectivity criterion under transitive sums. The two-level hybrid strong condition is equivalent to the full upper interval condition. This partially resolves the remaining hybrid recursion; arbitrary cyclic/prime interval nodes remain open. [Literal regression](sims/port_spectra56.py) passed 600 oriented substitutions, 289,262 transitive states and 1,706 interval rows locally. Author-level; independent review and external priority pending.

## Remaining questions

1. Extend the sharp frozen-order theorem beyond equality cases: the minimum-order hosts are now exactly the strong one-apex tournaments whose binary middle word is nonmonotone (equivalently, the full word contains 0011); the exact one- or two-frozen-state census is in Section 7. Seek analogous structure at higher excess order.
2. The exact frozen-state and fixed-rank augmentation spectra now extend to arbitrary substitutions; seek polynomial variable-size interval recurrences at cyclic/prime nodes and determine when local module anchors are necessary and sufficient.
3. Extend the exact weighted blocker criterion beyond high capacities to arbitrary-capacity and prime U5-free tournaments. The high-capacity quotient problem is now decided for all k; the arbitrary-capacity C3 case and k<=3 count reduction are also decided at author level.
4. Compare the obstruction with the paper's G(n,r) family and the prime T5'-free/U5-free subclass; establish novelty and any prior containment before promoting the result.
5. Obtain independent mathematical reviews and a source/novelty assessment.

## Evidence status

- Exact finite witness: established by the displayed construction.
- U5-freeness of H and P: checked by the explicit five-vertex invariants and the primeness of U5; the checker also exhausts all five-subsets of P.
- Frozen rank-nine state and existence of a second state: proved directly; exact exhaustive check reports 95 transitive 9-sets and alpha(P)=11.
- A25 witness: one scoped independent mathematical ACCEPT against its exact code data; manuscript review and priority pending. The one-apex criterion and sharp minimum-order theorem are author-level; unrestricted classification remains open.
