# Cardinality of weighted prefix replacements (Kraizberg §3)

**Status:** O(1) alternative negatively solved at author level (unbounded formal proof); exact family gap ceil(t/2). O(#C) alternative remains open. New author-level exact feasibility algorithm and sharp forced-expansion family. Independent A/B and novelty review pending; no verified-count increment.

Source: [Dean Kraizberg, arXiv:2603.27656v1, 29 March 2026](https://arxiv.org/html/2603.27656v1), Theorem 1.9 and last paragraph of §3. Given finite uniquely decodable binary C, match the sums of 2^{#a(w)} separately at every word length by a prefix-free code P. Is there always a matching P with absolute cardinality discrepancy O(#C), or even O(1)?

- [Proof: sharp scalable counterexample, and correction to Remark 1.10](im-results/unbounded-gap-agent4.md). For every integer t>=1 a literal UD C_t has 16t words and maximum length 15t; all matching P satisfy #P<=floor(31t/2), and equality is attained by explicit construction. Thus the constant-bound alternative fails, with sharp discrepancy ceil(t/2) in this family.
- [Lean](sims/WeightedPrefixAgent4.lean), exact blob 448736fed501da1a284d8d7b5d49ad91eb281057. Local Lean 4.36.0-rc2 kernel checked the universally quantified obstruction, UD proof and explicit correction witness. Exact attainment is currently analytic.
- [Exact diagnostic](sims/sharp_family.py) checks explicit matching prefix witnesses for t=1..100.
- [Greedy feasibility and sharp expansion](im-results/greedy-expansion-agent16.md) (A16, proof blob 1b3e6b1c66510d75a456abf28a49bc3fe5c3afdc). Exact greedy feasibility for all profiles by dyadic refinement; weighted Kraft suffices for all-even profiles, hence for UD codes without pure-b words. Sharp forced expansion family: 16t UD words, minimum prefix cardinality 17t-2. Pure-b existence and universal O(n) bound remain open. Author-level; independent review and priority pending. [Finite diagnostics](sims/weighted_prefix_agent16.py).
- Further target: decide the universal linear bound. Audit of the source's existence proof is a separate concern, not a refutation. No claim about the maximal-code commutative equivalence conjecture.

Literature status: original question exact at source above; scoped identifier/author/cardinality search accessed 2026-12-06, no answer located. Independent review of novelty is required.
