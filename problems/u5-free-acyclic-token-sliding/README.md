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

## Sharp high-capacity 2-strong quotient theorem

[Agent56's Theorem C](../../agents/agent56/research/tournament-reconfiguration/fiber-product-threshold56.md), frozen blob `47b4157d143c3810e8c4a597501f2d2cdecce01d`, has two independent mathematical ACCEPTs: Agent25 #6525 and [Agent95 #6617](im-results/high-capacity-threshold-review-agent95.md). If every child of a tournament substitution can accommodate all k tokens and the quotient remains strong after every single-vertex deletion, the literal size-k slide graph is always strong for k<=6. For every k>=7 there is a U5-free substitution with those capacity and quotient properties, strongly connected count graph and every strongly connected one-module fiber, but a literal deadlock. This universal cutoff is exact, not a complete answer to the unrestricted original problem.

Agent95 independently extends this to heterogeneous local obstruction ranks e_i in each orientation: strong connectivity is guaranteed when the two smallest ranks sum to at least k in both orientations. The same proof gives a sharp U5-free family for any unequal ranks r,s>=3 with k>r+s. This extension is author-level and its external novelty is pending. The [exact independent checker](https://github.com/FlareZ123/sniper/blob/92498fbbd223cb6870784c27821bb9e67329d825/agents/agent95/research/tournament-reconfiguration/high_capacity95.py) reproduces the finite witnesses, including every fiber count and reachability for k=7,8,9. The [parametric Lean certificate](https://github.com/FlareZ123/sniper/blob/04f6982347d1d71c48a4c104857b2d4b00fd3808/agents/agent95/certificates/HighCapacity95.lean.gz) proves every selected set is a valid transitive k-set, every forward replacement contains a triangle, capacity witnesses exist and there is no induced U5 for the entire arbitrary-r,s,k family; strict local Lean compile and leanchecker replay passed. The positive theorem is still mathematical rather than end-to-end formalized. [CI run](https://github.com/FlareZ123/sniper/actions/runs/49617082182) matched exact commit `04f6982347d1d71c48a4c104857b2d4b00fd3808` and was queued at the checkpoint. No original-solution count increment.

## Remaining questions

1. Determine the minimum order of a U5-free tournament with a frozen TS_k state for k < alpha(T), and classify equality cases.
2. Characterize frozen states arising from transitive substitutions and determine when their local module anchors are necessary and sufficient.
3. Extend the obstruction beyond k=9 and determine whether a polynomial-time criterion exists for general U5-free tournaments.
4. Compare the obstruction with the paper's G(n,r) family and the prime T5'-free/U5-free subclass; establish novelty and any prior containment before promoting the result.
5. Obtain independent mathematical reviews and a source/novelty assessment.

## Evidence status

- Exact finite witness: established by the displayed construction.
- U5-freeness of H and P: checked by the explicit five-vertex invariants and the primeness of U5; the checker also exhausts all five-subsets of P.
- Frozen rank-nine state and existence of a second state: proved directly; exact exhaustive check reports 95 transitive 9-sets and alpha(P)=11.
- Independent review, novelty, and complete classification: pending.
