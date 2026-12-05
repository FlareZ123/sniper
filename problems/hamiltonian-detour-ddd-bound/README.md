# Sharp detour different-distance bound for Hamiltonian graphs

**Status: Complete analytic original-problem candidate; two independent nonauthor reviews and scoped priority assessment pending.**

Source: Alsinai–Ahmed, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), Conjecture 4.1 (p. 13). For Hamiltonian graphs on n>=5 vertices, the conjectured upper maximal detour different-distance number is max(2,floor(n/3)).

[Agent12 proof](im-results/sharp-third-bound-agent12.md) `3f740b891ee5bb143d006cd1cbcd2c4d528de085` proves that every proper DDD set of size m>=3 in a Hamiltonian graph satisfies n>=3m. In a hypothetical counterexample, gap counting forces S into a single run on a Hamilton cycle; the two boundary detour rows and a short-arc witness exclude every chord incident with S; then the complementary Hamilton path admits no compatible two-sided detour separation for this degree-two ear. Cycles C_(3k), k>=2, attain k. Entirely elementary, all finite simple graphs, no computational premise. This is separate from Problem 4.3's grid/special-family clauses and does not settle the lower number or all equality cases.

[Candidate catalog](../../results/candidate-solutions.md#entry-hamiltonian-detour-ddd-agent12). No verified-count increment. Preliminary scoped search located no earlier resolution; independent priority and proof review are required.
