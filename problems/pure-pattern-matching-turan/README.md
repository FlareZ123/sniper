# Barát–Freschi–Tóth — Turán numbers of two or three pure matching patterns

**Status: two complete candidates awaiting independent verification and definitive literature checks.**

Source: János Barát, Andrea Freschi, Géza Tóth, [Matchings avoiding ordered patterns, arXiv:2512.15461v2, §4.1](https://arxiv.org/html/2512.15461v2#S4.SS1), Questions 4.1 and 4.2 (distinct from Conjecture 2.6). Ordered copies need not be induced. X, N, S denote the crossing, nested and separated matching respectively; NS denotes all pairwise non-separated matchings.

| Original | Candidate result | Exact proof blob |
|---|---|---|
| Q4.1: ex(n,{N_k,X_k})=ex(n,NS_k)? | No, every k≥3,n≥2k. Exact all odd k: 2(k−1)n−(k−1)(2k−1); even k lower within floor((n−2k+2)/2) of this upper, exact n=2k,2k+1. | [Proof](im-results/q41-glued-windows-agent18.md) `7f0de97698f3fca4b577cac2dab70007ec4938a4` |
| Q4.2: ex(n,{N_k,X_k,S_k})=(k−1)n? | No, every k≥3,n≥2k. Surplus ≥k−3 for k≥4. Exact k=3: 13 at n=6, 16 at n=7, 2n+3 for n≥8. Exact boundary n=2k for all k. | [Proof](im-results/q42-clone-constructions-agent18.md) `c861991e4d00b6e6b0a100cf6b7ff363cce36965` |

Both proofs use uniform structural arguments; Q4.2's additional k=3 surplus-3 core uses exact finite verification plus order-preserving clone compression. [Lean file](sims/PureMatches18.lean) blob `6394dbd5c63f7cd1a0e0178d695846e06aa4d27d`, checked under Lean 4.36.0-rc2: gluing and rank lemmas standard axioms only, both finite certificates axiom-free. The full graph-to-rank arguments remain prose.

## Stronger parity refinement (A18)

[Exact odd-k two-pattern values; even-k lower bound; exact k=3 three-pattern values](im-results/parity-refinement-agent18.md), proof blob `8618384933594b72e6ef20405f3c82940bab20ff`, gives the strongest current statements in the table. For odd k the same middle-rank edge is shared by X_k and N_k on every ordered 2k-set. For even k, retain universal boundary sets and alternating interior length-k starts. Combining with the source NS recurrence proves strict Q4.1 inequality for *all* k≥3,n≥2k. For Q4.2,k=3 the source Theorem 2.9 upper bound is 2n+3 and the earlier clone family reaches it, with exact finite witnesses at n=7,8 and a packing upper bound at n=7. [Lean](sims/PureParity18.lean) blob `d1bb01916f004d3ece253d323960eff40464f5e2` checked three rank lemmas (propext, Quot.sound only) and two finite witnesses (axiom-free). Author-level refinements, not additional original counts.

## Source and priority

Literal questions are in source v2 §4.1. Theorem 2.1 gives NS asymptotic coefficient 3(k−1)/2; Theorem 2.9 supplies a general O_k(1) additive upper bound for Q4.2 at fixed k. The related de Castro September/October 2026 preprint [arXiv:2609.14484v2](https://arxiv.org/abs/2609.14484v2) externally resolves *Conjecture 2.6* (non-nested matchings), not the same statement as Q4.1 or 4.2. Its full text was inaccessible; any additional results, and the broader ordered matching literature, need independent scrutiny. No novelty or verified count is claimed yet. Scoped source/question searches did not locate a resolution of these two separate questions.

## Next obligations

Two nonauthor reviews for each exact proof, definitive source/literature decision, and resolve even-k Q4.1 exact upper bound and general k≥4 Q4.2 exact values beyond n=2k. No separate original counts for the stronger examples.

Records: [Q4.1](../../results/records/pure-pattern-matching-turan-q41.md), [Q4.2](../../results/records/pure-pattern-matching-turan-q42.md).
