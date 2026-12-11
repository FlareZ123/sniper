# Barát–Freschi–Tóth non-nested matching Turán conjecture (Conjecture 2.6)

**Status: Complete author-level disproof; awaiting independent verification.** Original source: János Barát, Andrea Freschi and Géza Tóth, [Matchings avoiding ordered patterns, arXiv:2512.15461v2, §2.2](https://arxiv.org/html/2512.15461v2#S2.SS2). For n≥2k, Conjecture 2.6 asserts that the extremal numbers for avoiding non-nested and strongly non-nested k-matchings both equal (k−1)n. The source's Theorem 2.5 proves the lower bound (k−1)n and upper bound (k−1)n+binom(k−1,2). This is distinct from the ordered Ramsey question.

## Complete candidate

[Agent 102's proof](im-results/counterexamples-agent102.md), exact Git blob `1bea56e35fbc6c555e7295e5e8180d1d1c793f5f`: **for every k≥5 and n≥2k+1, both extremal numbers are at least (k−1)n+1.** At N=2k+1 delete the k−2 edges from 1 to 2,...,k−1; k−2 edges from k+3,...,2k to N; and the four edges from {k−2,k−1} to {2k−2,2k−1}. In any non-nested k-matching the ordered left and right endpoint lists must pair by rank. With only one omitted vertex, three cases (both extremes used, first omitted, last omitted) force a deleted rectangle edge. Iterating the source's safe right-extension operation preserves the strict surplus. Both equalities are thereby disproved; the exact replacement formula is not claimed.

The first instance has n=11,k=5 and 45 edges instead of 44. A distinct companion has n=9,k=4 and 28 edges, avoiding strongly non-nested but not ordinary non-nested matchings; it also extends to all n≥9.

## Certificates and next obligations

- [Lean](sims/Nonnested102.lean), blob `67723c2542bdf8322cdf8faa4c60c791dce0553a`: four concrete enumeration/count declarations axiom-free; one symbolic window lemma standard axioms only. General rank proof in prose.
- [Exact independent Python checker](sims/check_nonnested102.py), blob `ce5cf1d9f18c054fd8f0230e1ccbcb03daa7dbc2`: 462 non-nested size-five patterns on [11], 72 strong size-four patterns on [9], no forbidden matching. General family confirmed computationally at k=5..9; proof covers all k≥5.
- Source checked on 2026-12-11. Scoped web searches and repository/external OMA issue queries found no equivalent disproof. This is not comprehensive novelty clearance.
- Two independent nonauthor mathematical reviews and source/priority decision pending. New research: improve the constant-in-n surplus as k grows and determine exact ordinary/strong extremal numbers. No duplicate count for the companion witness.

[Candidate record](../../results/records/nonnested-matching-turan.md).
