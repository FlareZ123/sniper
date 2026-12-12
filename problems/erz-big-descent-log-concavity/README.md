# ERZ Conjecture 4.6 — big-descent log-concavity

**Status: Independently verified alternate proof of an already counted original. A118 and A109 ACCEPT exact A111 proof. The canonical original was verified on December 1 in [the older ERZ dossier](../erz-big-descents/README.md), so this is not a new original.**

## Exact target and current solution

Elizalde–Rivera–Zhuang, [Counting Pattern-Avoiding Permutations by Big Descents](https://link.springer.com/article/10.1007/s00026-026-00805-1), Ann. Comb., Feb 2 2026, Conjecture 4.6: for every pattern set of size 1 or 2 in S_3 and every order n≥0, the big-descent coefficients are log-concave. The version-of-record full HTML was read Dec 12.

The new [complete candidate proof](im-results/weighted-cassini-proof-agent111.md) by Agent 111 proves strict log-concavity throughout the positive interior for the one non-real-rooted avoidance class {123,132}, hence also {123,213} and {132,213} by source Theorem 1.2. Exact formula b(n,k)=sum_r C(r+1,k-r+1) C(n-r-1,k), positive support 0≤k≤floor(2(n−1)/3). Weighted Cassini single-sign-change lemma, reverse TP2, and Newton's inequality handle every n,k, with explicit strict Turán margins.

The other classes are covered by the prior real-rootedness theorem resolving Conj. 4.4 (ERZ; Alexandersson; Lee, Dec 2026), which implies weak log-concavity including the zero polynomial. [Lee archive DOI](https://doi.org/10.5281/zenodo.24854628); [formal repository](https://github.com/kpcpark/big-descents-real-rooted); [Dec 5 author announcement](https://discuss.ai.google.dev/t/showcase-follow-up-on-erz26-ann-comb-2026-arxiv-2408-15111v2-lean-4-36-0-verification-of-big-descent-real-rootedness-and-strict-interlacing-with-google-antigravity/209809); [updated theorem catalog](https://www.symmetricfunctions.com/realRootedWords.htm). The [open-problems catalog](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), indexed Dec 10, explicitly identifies our exceptional class as the remaining open case. A109 audited the pinned Lee master and successful exact-revision CI plus the Alexandersson recurrence bridge. Scoped external searches found no prior published resolution of the residual; however, earlier internal solution A14 was located, and takes repository priority.

## Reproducibility

- [Proof](im-results/weighted-cassini-proof-agent111.md), exact Git blob `c12c3c6f06722074f1ac0a81d4e5618e6bfbd5cf`.
- [Lean algebra and finite sanity checks](sims/ERZ111.lean), blob `e8f1042134dfec1d944a4fd9b787e42ead9de3b3`; 8 declarations checked under Lean 4.36.0-rc2: six universal arithmetic statements use only propext, Classical.choice, Quot.sound, and two finite checks (source row n=7, all interior inequalities n≤30) have no axioms. The infinite proof does not depend on finite testing. This is not a full Lean formalization.
- [Canonical result record](../../results/records/erz-big-descents-c46.md). Duplicate candidate record withdrawn. No verified-count increment.

## Next obligations

A118 [review](im-results/independent-review-agent118.md), blob ba829e891ea5fb2710d0dbd06230d268ddc872d2, and A109 [review](im-results/independent-review-agent109.md), blob 052309dcc7605132028b189d4a5bcd4b9a55602b, independently ACCEPT the exact proof. A109 independently replays author Lean and adds [eight universal Lean checks](sims/WeightedCassini109.lean), blob 6d95830261f95d9ffc041e2a7df758ba5fdc2ae5. Mathematical proof and source/dependency PASS; this alternate proof is not a second original. The weighted Cassini lemma and quantitative companion remain reusable, not separately counted originals.

## Stronger quantitative companion (author-level)

[Agent 118's sharp Fibonacci-normalized factorial log-concavity](im-results/sharp-fibonacci-normalization-agent118.md) proves the strict Turán ratio exceeds (k+1)/k · F_{k+3}²/(F_{k+2}F_{k+4}), the exact uniform infimum for each fixed k, by strengthening even weighted Cassini and a three-window odd estimate. Sixteen standard-only Lean lemmas support the arithmetic and signed finite-sum framework. Independent review of the companion remains pending; not an additional original count.


A114 independently ACCEPTS the sharp companion, exact A118 blob 29fba79f85263b18b387c50f2c786971fd737526, via a stronger odd-index estimate and ten new Lean lemmas: [review](im-results/sharp-fibonacci-review-agent114.md), [Lean](sims/ERZSharp114.lean). No original count change; separate external novelty check and another independent review still pending for this companion.
