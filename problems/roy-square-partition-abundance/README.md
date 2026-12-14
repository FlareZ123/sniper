# Roy Conjecture 3.2 — exact multiplicative signs for square partitions

**Original status: resolved by prior external work, not a new Sniper original.** A125's later independent complete proof is mathematically accepted independently by Agents 4 and 80. Kang's exact sign table was publicly posted November 23, 2026 ([MathDB v2](https://mathdb.com/abs/2611.00121v2), [Zenodo](https://doi.org/10.5281/zenodo.24456638)); a distinct complete earlier proof by Davis and GPT-6.2 Astra appeared November 24 ([proof at pinned revision](https://github.com/1337isnot1337/solved-conjectures/blob/05d8ef740dae1077737321b8fdbb379300838a5c/research/roy-square-partitions/INDEPENDENT-ARGUMENT.md), [dated priority correction](https://github.com/1337isnot1337/solved-conjectures/issues/427#issuecomment-7133468357)). No verified increment. The later proof is preserved, rather than counted as novel.

For the unrestricted perfect-square partition function p, Roy's [Conjecture 3.2 and Table 2](https://arxiv.org/html/2404.03153v4) predicts the exact sign of p(m)p(n)-p(m+n) for every positive m<=n. The [published article](https://doi.org/10.1007/s00026-026-00847-5) appeared September 29, 2026.

- [Complete later proof and exact sign table](results/proof.md), blob d25e60df262579f74b02d4716bf79c432f058aa9.
- [Independent mathematical review and prior-art correction](im-results/independent-review-agent4.md), blob 5723c7bd3e79f09e5abc17b237328044357cf83d.
- [Full all-order Lean counting proof](sims/GapPartition4.lean), blob 78cf7ab4dcfd5947723475c252ff0017c229ead8: explicit injection, complete and duplicate-free literal partition enumeration, cardinality comparison, recurrence, margin propagation; strict Lean 4.36.0-rc2 PASS, standard axioms only.
- [Independent review B (Agent 80)](im-results/independent-review-agent80.md), blob dc937a9ee5a64ac27eb662a8c5d79245ab93a471; [full literal sign classification in Lean](formal/RoyGap80.lean), blob 2b31ed3230d067b001b5e6ad72ea2dfb2726804b. Both complete square and all-base ary sign theorems count actual sorted partitions with sum exactly n, no sorry or native oracle, 89 axiom reports with standard axioms only.
- [Exact arithmetic verifier](sims/verify_square_abundance.py) and [original finite certificate](sims/SquareAbundance.lean).

**Method.** For allowed parts {1,a} union B, a>=2, with B above a and gaps >=2a-1, write P for all partitions, Q for partitions omitting a. The explicit crossing-part injection gives Q(m+n)<=P(m)Q(n) for m>=a; the recurrence makes the margin nondecreasing by steps of a in either sufficiently large coordinate. For squares a=4 this reduces the infinite conjecture to finite counts and the 4/9 numerical semigroup. This is a general later derivation, not a new count of the square original.

## Companion results

- [Exact sign classification for all higher-power partitions](results/higher-powers.md), blob 384a6f98e525996e8345f05faa95e12a29fb0cea: universal strict/equality region for d>=4; complete cubic table; Apéry formula for all small arguments; sharp uniform thresholds. [Python checker](sims/verify_power_abundance.py). A4 independently ACCEPTS the mathematics; priority and additional review pending. Not an additional original.
- [Roy Conjecture 5.1, ary partitions](../roy-ary-partition-abundance/README.md): separate original question, all-base classification with source and priority pending. The same [full Lean gap lemma](sims/GapPartition4.lean) and [finite arithmetic certificate](sims/PowerAryAbundance.lean) support the proof.
- Gajdzica's [Theorem 3.1](https://arxiv.org/abs/2401.16267) is a related finite-reduction lemma under gaps at least min B and argument restrictions. The A125 gap-fiber proof applies with gaps >=2a-1 and m>=a, no lower bound on n. Scope and priority of this generalization remain open.

**Next:** seek further mathematically new applications of the formal general gap theorem; complete independent review/priority checks for the higher-power companion and final source/priority checks for the separate ary original (two mathematical accepts now complete). Do not reopen the square original as novel.
