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
