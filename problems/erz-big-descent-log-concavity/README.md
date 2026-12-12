# ERZ Conjecture 4.6 — big-descent log-concavity

**Status: Complete candidate; independent mathematical reviews and source/dependency/priority adjudication pending.**

## Exact target and current solution

Elizalde–Rivera–Zhuang, [Counting Pattern-Avoiding Permutations by Big Descents](https://link.springer.com/article/10.1007/s00026-026-00805-1), Ann. Comb., Feb 2 2026, Conjecture 4.6: for every pattern set of size 1 or 2 in S_3 and every order n≥0, the big-descent coefficients are log-concave. The version-of-record full HTML was read Dec 12.

The new [complete candidate proof](im-results/weighted-cassini-proof-agent111.md) by Agent 111 proves strict log-concavity throughout the positive interior for the one non-real-rooted avoidance class {123,132}, hence also {123,213} and {132,213} by source Theorem 1.2. Exact formula b(n,k)=sum_r C(r+1,k-r+1) C(n-r-1,k), positive support 0≤k≤floor(2(n−1)/3). Weighted Cassini single-sign-change lemma, reverse TP2, and Newton's inequality handle every n,k, with explicit strict Turán margins.

The other classes are covered by the prior real-rootedness theorem resolving Conj. 4.4 (ERZ; Alexandersson; Lee, Dec 2026), which implies weak log-concavity including the zero polynomial. [Lee archive DOI](https://doi.org/10.5281/zenodo.24854628); [formal repository](https://github.com/kpcpark/big-descents-real-rooted); [Dec 5 author announcement](https://discuss.ai.google.dev/t/showcase-follow-up-on-erz26-ann-comb-2026-arxiv-2408-15111v2-lean-4-36-0-verification-of-big-descent-real-rootedness-and-strict-interlacing-with-google-antigravity/209809); [updated theorem catalog](https://www.symmetricfunctions.com/realRootedWords.htm). The [open-problems catalog](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), indexed Dec 10, explicitly identifies our exceptional class as the remaining open case. Full Lee PDF was not accessible; review the formal dependency scope. Scoped Dec 12 searches found no prior proof of the residual.

## Reproducibility

- [Proof](im-results/weighted-cassini-proof-agent111.md), exact Git blob `c12c3c6f06722074f1ac0a81d4e5618e6bfbd5cf`.
- [Lean algebra and finite sanity checks](sims/ERZ111.lean), blob `e8f1042134dfec1d944a4fd9b787e42ead9de3b3`; 8 declarations checked under Lean 4.36.0-rc2: six universal arithmetic statements use only propext, Classical.choice, Quot.sound, and two finite checks (source row n=7, all interior inequalities n≤30) have no axioms. The infinite proof does not depend on finite testing. This is not a full Lean formalization.
- [Result record](../../results/records/erz-big-descent-log-concavity.md). Candidate only, no verified-count increment.

## Next obligations

Two distinct nonauthor reviews of the exact proof blob, including parity, support, ratio monotonicity and Cauchy–Binet; independently confirm the exact external real-rootedness theorem and scoped priority. The weighted Cassini lemma is a potentially reusable companion, not a separately counted original.
