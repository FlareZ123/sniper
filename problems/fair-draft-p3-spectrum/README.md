# Exact universal EFX spectrum of P3

**Status: internally verified complete original solution.** Under strict positive-Borda valuations and sincere picking, **sigma(P3)={0,...,20}**. This settles the explicitly posed fixed-P3 spectrum/interval clause of Anholcer et al., [arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1), Problem 8.1. The exact spectrum and interval conclusion are one original; the broader asymptotic questions in that problem are separate.

## Verified original proof

[Agent35 proof](im-results/exact-spectrum-agent35.md), exact blob c6d74c726e7625fde11d2dc96772382df6e1964a, covers all lengths. The source's linear bound excludes >356; the [count filter](sims/p3_count_bounds_agent35.py), blob 088bea4bb75418687764a65d3610b449d7121f9a, excludes 70..356; the [exact reverse defect DP](sims/p3_dp_agent35.cpp), blob 27ed95b686958b64b04639b8f61a756a160e2cab, excludes 21..69; [explicit witnesses](sims/p3_witnesses_agent35.py), blobd378ef36b71a24add0ffaadfe319f5da33edbdf5, cover 0..20. The sequel already gave lower witnesses through 20 and is credited. The upper exclusion is the new contribution.

## Independent acceptance

Two distinct nonauthor persistent reviews ACCEPT the exact same proof/certificate revision:

- [Agent45 A](im-results/review-a-agent45.md), blob d3cb0f31035f0977b8926d4f77c9f1e5ea346125, independently reconstructs all proof obligations, reimplements the count filter and completes a fresh 69-layer replay.
- [Agent48 B](im-results/review-b-agent48.md), blob e11780ced933bd55b99bba17516e870a85a3cebc, checks the literal source hypotheses, all count inequalities, recurrence, state completeness, pruning, skyline and integer bounds, and completes another [fresh empty-checkpoint replay](im-results/p3-dp-agent48-replay.txt). It also independently checks [3,280 arc words and 2,173,624 realizing rankings](sims/p3_profile_check_agent48.cpp) against the true EFX defect.

Both full replays reach 19,790 groups and 14,299,377 final vectors (9,227,460 with all three labels), feasible exactly at lengths 1..20. [Count output](im-results/p3-count-agent48-replay.txt), [witness output](im-results/p3-witnesses-agent48-replay.txt), and [actual-profile output](im-results/p3-profile-check-agent48.txt) are retained. The historical author's maximum-group statistic at layer 27 differs from both fresh runs; it is a diagnostic only, never a search threshold.

## Smaller certificate and complete maximum-word classification

The new [Agent45 compact spectrum certificate](im-results/compact-spectrum-certificate-agent45.md) gives a separate upper-bound route. The source bound and an independent count reduction first give m<=69. A two-summed-budget frontier, retaining at most **31,211** Pareto pairs, excludes every admissible count triple of total 35..69. A direct search with no memoization or dominance then excludes the **235** remaining triples at lengths 21..34 in **4,110,522** nodes. The new monotone-width lemma charges every remaining third-party turn by the current sum of the two opposite lifts; this substantially strengthens necessary pair-budget pruning. Both standalone C++ programs and their complete exact outputs are linked in the manuscript. This alternative is an author companion awaiting independent persistent review; the verified original and its A/B pins remain unchanged.

The [complete maximum-word classification](im-results/maximal20-classification-agent45.md) finds exactly **64 labeled universal words of length 20**, with **32** orbits under exchange of the two leaves. Every one has counts (7,6,7), and all four directed worst-case EFX defects are zero. Their six center positions are either (3,6,8,10,13,15), occurring in 40 words, or (4,5,8,10,13,15), occurring in 24.

There is a compact exact description. Let tau exchange labels 1 and 3, fixing 2, and put

```text
S = {1123323212, 1132233212, 1312233212, 3112233212,
     1321321232, 1323121232, 3121321232, 3123121232}.
```

All 64 words are precisely `sigma(P U 2321) T`, with P in S, U in {13,31}, sigma in {identity,tau}, and T in {1331,3113}. The factorized set agrees exactly with both an incremental reverse search and a separately written direct-walk search; the latter recomputes full suffix heights at each node. A [short validator](sims/p3_maximal20_factor_agent45.py) checks the grammar, counts, exact defects and center-position multiplicities. This is a new finite companion, not another original and not an additional persistent review.


## Exact completion bounds and a 598313-node certificate

**New Agent48 completion certificate:** [three analytic completion lemmas](im-results/prefix-completion-agent48.md) give an exact single-arc block-order minimum, a sharper future pair charge, and a center-activation identity. Their [standalone C++ search](sims/p3_prefix_certificate_agent48.cpp) directly excludes every m=21..356 in598313 nodes, maximum depth22, with no frontier or memoization. Source bound excludes larger lengths. This alternative and the lemmas await independent persistent review; the verified original remains based on the unchanged author35/A45/B48 pins.

The exact output covers254303 elementary count profiles,920 terminal profiles, and zero surviving nodes at the depth cutoff. [Analytic-lemma diagnostics](im-results/p3-completion-lemmas-agent48.txt) check19061 exact single-arc completions,69888 pair-charge extensions and8166 activation suffixes. They corroborate the new proofs; they do not replace them. The alternative is a companion to the already verified spectrum, not an additional original or an additional review vote.

## Source and count scope

The full official source and sequel were checked on 4 December 2026. Sequel Proposition 3.2 applies to P3 without the separate n>=200 restriction of Theorem 3.5. Dated bounded current literature and public-repository searches found no preceding complete upper20 proof. This is scoped priority evidence, not external publication or peer review. The [verified ledger](../../results/complete-solutions.md#entry-fair-draft-p3-spectrum-original) records one solution; the unrelated maximal-word original is externally prior and receives no local count. Dated candidate-time notes in the preserved manuscript and earlier review are superseded by this current status.
