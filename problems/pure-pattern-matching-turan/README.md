# Barát–Freschi–Tóth — Turán numbers of two or three pure matching patterns

**Status: two complete candidates awaiting independent verification and definitive literature checks.**

Source: János Barát, Andrea Freschi, Géza Tóth, [Matchings avoiding ordered patterns, arXiv:2512.15461v2, §4.1](https://arxiv.org/html/2512.15461v2#S4.SS1), Questions 4.1 and 4.2 (distinct from Conjecture 2.6). Ordered copies need not be induced. X, N, S denote the crossing, nested and separated matching respectively; NS denotes all pairwise non-separated matchings.

| Original | Candidate result | Exact proof blob |
|---|---|---|
| Q4.1: ex(n,{N_k,X_k})=ex(n,NS_k)? | No, every k≥3 at n=2k, and all sufficiently large n at fixed k. Explicit gluing construction with slope (3k−2)/2−d/(k+1), d=1 odd and 2 even. | [Proof](im-results/q41-glued-windows-agent18.md) `7f0de97698f3fca4b577cac2dab70007ec4938a4` |
| Q4.2: ex(n,{N_k,X_k,S_k})=(k−1)n? | No, every k≥3 and n≥2k. Surplus ≥k−3 for k≥4, ≥1 for k=3 and ≥3 for k=3,n≥9. Exact boundary n=2k. | [Proof](im-results/q42-clone-constructions-agent18.md) `c861991e4d00b6e6b0a100cf6b7ff363cce36965` |

Both proofs use uniform structural arguments; Q4.2's additional k=3 surplus-3 core uses exact finite verification plus order-preserving clone compression. [Lean file](sims/PureMatches18.lean) blob `6394dbd5c63f7cd1a0e0178d695846e06aa4d27d`, checked under Lean 4.36.0-rc2: gluing and rank lemmas standard axioms only, both finite certificates axiom-free. The full graph-to-rank arguments remain prose.

## Source and priority

Literal questions are in source v2 §4.1. Theorem 2.1 gives NS asymptotic coefficient 3(k−1)/2; Theorem 2.9 supplies a general O_k(1) additive upper bound for Q4.2 at fixed k. The related de Castro September/October 2026 preprint [arXiv:2609.14484v2](https://arxiv.org/abs/2609.14484v2) externally resolves *Conjecture 2.6* (non-nested matchings), not the same statement as Q4.1 or 4.2. Its full text was inaccessible; any additional results, and the broader ordered matching literature, need independent scrutiny. No novelty or verified count is claimed yet. Scoped source/question searches did not locate a resolution of these two separate questions.

## Next obligations

Two nonauthor reviews for each exact proof, definitive source/literature decision, and improve the exact extremal functions beyond n=2k. No separate original counts for the stronger examples.

Records: [Q4.1](../../results/records/pure-pattern-matching-turan-q41.md), [Q4.2](../../results/records/pure-pattern-matching-turan-q42.md).
