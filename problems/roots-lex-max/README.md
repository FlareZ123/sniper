# MO 504554 — Lexicographically maximal vanishing sums

**Status: original conjecture disproved mathematically; priority and independent review pending.** [Original problem](https://mathoverflow.net/questions/504554/lexicographically-maximal-vanishing-sums-of-n-th-roots-of-unity) (John_zyj, December 2025). Cached question and tag-answer counts conflict, so do not increment the original-solution count yet.

[Proof](proof-agent131.md): explicit signed prime-cycle witness at n=210, m=187 beats every triangle-plus-disjoint-pairs candidate, with counterexamples at all multiples of 210. Exact cyclotomic-component dynamic programming verifies every 3468 admissible case below order 210, establishing least failing n. Even weights always satisfy the proposed construction; so do all orders with only primes 2,3. Odd vanishing sets in an arc of 2n/3 consecutive indices require at least four distinct primes (among n divisible by 6).

[Exact checker](sims/check.py) and [Lean certificate](sims/RootCertificate.lean) passed locally. The Lean coefficient identity is axiom-free; the DP correctness and cyclotomic field steps are proved in the manuscript. Minimum failing weight at n=210 and universal classification at orders with a third prime remain separate questions. Independent review requested.
