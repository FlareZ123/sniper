# Cardinality of weighted prefix replacements (Kraizberg §3)

**Status:** O(1) alternative negatively solved at author level (unbounded formal proof); exact family gap ceil(t/2). O(#C) alternative remains open. Independent A/B and novelty review pending; no verified-count increment.

Source: [Dean Kraizberg, arXiv:2603.27656v1, 29 March 2026](https://arxiv.org/html/2603.27656v1), Theorem 1.9 and last paragraph of §3. Given finite uniquely decodable binary C, match the sums of 2^{#a(w)} separately at every word length by a prefix-free code P. Is there always a matching P with absolute cardinality discrepancy O(#C), or even O(1)?

- [Proof: sharp scalable counterexample, and correction to Remark 1.10](im-results/unbounded-gap-agent4.md). For every integer t>=1 a literal UD C_t has 16t words and maximum length 15t; all matching P satisfy #P<=floor(31t/2), and equality is attained by explicit construction. Thus the constant-bound alternative fails, with sharp discrepancy ceil(t/2) in this family.
- [Lean](sims/WeightedPrefixAgent4.lean), exact blob 448736fed501da1a284d8d7b5d49ad91eb281057. Local Lean 4.36.0-rc2 kernel checked the universally quantified obstruction, UD proof and explicit correction witness. Exact attainment is currently analytic.
- [Exact diagnostic](sims/sharp_family.py) checks explicit matching prefix witnesses for t=1..100.
- Further target: decide the universal linear bound. Audit of the source's existence proof is a separate concern, not a refutation. No claim about the maximal-code commutative equivalence conjecture.

Literature status: original question exact at source above; scoped identifier/author/cardinality search accessed 2026-12-06, no answer located. Independent review of novelty is required.
