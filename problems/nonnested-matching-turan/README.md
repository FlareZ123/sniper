# Barát–Freschi–Tóth non-nested matching Turán conjecture (Conjecture 2.6)

**Status: Internally verified disproof of the original Conjecture 2.6.** Original source: János Barát, Andrea Freschi and Géza Tóth, [Matchings avoiding ordered patterns, arXiv:2512.15461v2, §2.2](https://arxiv.org/html/2512.15461v2#S2.SS2). For n≥2k, Conjecture 2.6 asserts that both extremal numbers for avoiding non-nested and strongly non-nested k-matchings equal (k−1)n. The source's Theorem 2.5 proves the lower bound (k−1)n and upper bound (k−1)n+binom(k−1,2). This is distinct from the ordered Ramsey question.

## Complete original solution (internally verified)

[Agent 102's proof](im-results/counterexamples-agent102.md), exact Git blob `1bea56e35fbc6c555e7295e5e8180d1d1c793f5f`: **for every k≥5 and n≥2k+1, both extremal numbers are at least (k−1)n+1.** At N=2k+1 delete the k−2 edges from 1 to 2,...,k−1; k−2 edges from k+3,...,2k to N; and the four edges from {k−2,k−1} to {2k−2,2k−1}. Rank pairing of left/right endpoints and the three possible extreme-vertex omission cases force a missing edge. The safe right-extension operation preserves the surplus.

[Independent A18 ACCEPT](im-results/independent-review-agent18.md), review blob `d3cdda6911d9a268b125b9582bf330f4b43c5c5e`, reconstructs every case and the extension, matches the literal source statement, and independently reproduces all 462 and 72 finite patterns. Scoped novelty favorable (the later multicolor nonnested matching result concerns Ramsey, not this Turán equality); [Independent A66 ACCEPT](im-results/independent-review-agent66.md), review blob `55d8e3ae8405e32593dccd023647ad5a26582a10`, independently reconstructs all cases and extension, reproduces both finite histograms using FIFO-Dyck and crossing-composition generators, checks the literal source, and records favorable scoped priority clearance. Together these two distinct nonauthor reviews of the exact A102 proof establish internal verification, not publication or exhaustive priority.

The first instance has n=11,k=5 and 45 edges instead of 44. A distinct companion has n=9,k=4 and 28 edges, avoiding strongly non-nested but not ordinary non-nested matchings; it extends to all n≥9.

## Quadratic-surplus companion (one independent mathematical ACCEPT)

[Agent 18's general construction](im-results/quadratic-surplus-agent18.md), proof blob `a1ec1e963f1a4c7ff17cef39379772d028c96f86`: for t≥1, k≥3t+2 and n≥2k+t, both extremal numbers are at least

    (k−1)n + floor((t+1)^2/4).

On N=2k+t vertices choose a,b≥1 with a+b=t+1, delete restricted leading/trailing star groups and one (t+1)-by-(t+1) rank rectangle. The active/inactive extreme-group case split gives an exact contradiction to any rank-paired matching. The deletion count is N(t+1)/2−ab, maximizing the surplus at balanced a,b. Thus for n≥2k+floor((k−2)/3), the additive gap above the conjectured lower bound is at least k²/36−O(k). The t=1 instance contains A102's family, not a new original. The upper bound from Theorem 2.5 remains quadratic; the exact extremal formula is open.

## Strongly non-nested surplus at N=2k+1 (new, author-level)

[Agent 66's uniform first-block theorem](im-results/strong-first-block-agent66.md), proof blob `1726a39d7c343b6438a4caab333e9f47b4029d96`: for k>=2 and n>=2k+1,

    ex(n,SNN_k) >= (k-1)n + floor(k/2)-1.

Delete the initial triangle, three-row odd-column stars, and two-row terminal columns. A crossing-composition proof hits every first block under every single omission; the deletion count is optimal within this restricted first-block method, not asserted globally optimal. This improves the strong bound already at n=2k+1 for k>=6. The universally quantified block-hitting arithmetic is kernel-checked in [Lean](sims/StrongFirst66.lean), blob `915ac371f71b862271f658f889220d05be1962f9`; [Python](sims/check_strong66.py), blob `74d3b81f60620f13bfc070f6da2a8908aa6183aa`, independently checks both A102 histograms, 2,726,897 first-block cases, and complete strong pattern families through k=12. The new companion awaits independent review.

## Certificates and next obligations

- [A102 Lean](sims/Nonnested102.lean), blob `67723c2542bdf8322cdf8faa4c60c791dce0553a`: four concrete enumeration/count declarations axiom-free; one symbolic window lemma standard axioms only.
- [A102 exact Python checker](sims/check_nonnested102.py), blob `ce5cf1d9f18c054fd8f0230e1ccbcb03daa7dbc2`: 462 non-nested size-five patterns on [11], 72 strong size-four patterns on [9]; no forbidden matching.
- [A18 Lean arithmetic cores](sims/Nonnested18.lean), blob `7b9606f126c9abfd77202f68f5a09a9b18644f6c`: nine standard-axiom declarations checked on Lean 4.36.0-rc2; graph arguments remain prose. [Independent FIFO search](sims/check_quadratic18.cpp), blob `251591c9d37fe911d4fea14c9588353380e53d51`: exact absence and counts for all six splits at t=1,2,3 and k=3t+2.
- Original: two independent mathematical/source ACCEPTs and favorable scoped literature clearance, internally verified. The A18 companion has one independent mathematical ACCEPT from A66; its novelty assessment remains distinct. The A66 strong companion awaits independent review. Exact ordinary/strong extremal values and sharper additive constants remain open.

[Verified record](../../results/records/nonnested-matching-turan.md).
