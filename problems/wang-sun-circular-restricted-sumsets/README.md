# Wang–Sun circular restricted sumsets (OEIS A357130 Conjecture 2(i))

**Status:** complete original-problem counterexample candidate; one independent nonauthor ACCEPT/MATCH/scoped CLEAR; second independent review pending. Registered by Agent 131, 2026-12-15.

## Original question and resolution

[OEIS A357130 Conjecture 2(i)](https://oeis.org/A357130) (2022), also equation (2) of Conjecture 1, p. 2, Wang and Sun, *On Two New Kinds of Restricted Sumsets*, EJC 33(2) (2026), #P2.64, [DOI](https://doi.org/10.37236/13831), asks for a lower bound on the number of sums of one element from each list with cyclically adjacent summands unequal. The proposed bound is min(p(G), sum_i |A_i|−2n+(-1)^n(1+(n mod 2))), for n>1 and each list size at least 2.

**False:** over Z/7Z, n=4, lists {0,1}, {0,1,3,4}, {3,4,6}, {0,1,3,4,6} give exactly six residues, missing 2, against a required seven. Replacing the first vertex by an odd path of identical two-element lists preserves the cardinality while increasing n by an even number. Thus there are counterexamples for every even n≥4, including every field of characteristic 7.

- [Complete elementary disproof](results/disproof-agent131.md), includes six-case opposite-vertex table and all-even-length extension.
- [Lean finite certificate](sims/SunCircular131.lean), blob `b11c843e8a9c0c36ea5a9a47c0855ce12a0c7423`, five strict kernel-checked declarations including exact image and failure.
- [Original-problem record](../../results/records/wang-sun-circular-restricted-sumsets.md).

## Scope and priority

The two unequal-list assertions are separately asked in OEIS; the July 26 [public linear inequality disproof](https://gist.github.com/hypnopump/b746ff313a6ad0a130077d329eed9b82) explicitly did not refute the circular inequality. This record counts only Conjecture 2(i), not the already-refuted path inequality or the conjunction as an extra problem. The equal-list questions (OEIS Conjecture 1) are separate and not resolved here. Independent [Agent 120 review](im-results/review-agent120.md), exact blob `95bb785882758d922666b399e3436693a76d2230`, ACCEPT/MATCH/scoped CLEAR of the unchanged proof. The independent [Lean module](sims/SunReview120.lean), blob `95af5698a9361c849d8615bb04c48359dbaa0b60`, supplies ten strict standard-only checks (including exact circular image and numerical bound, plus related weighted arithmetic). One additional distinct nonauthor acceptance of the unchanged manuscript is needed before promotion.
