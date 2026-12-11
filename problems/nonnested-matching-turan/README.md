# Barát–Freschi–Tóth non-nested matching Turán conjecture (Conjecture 2.6)

**Status: Original Conjecture 2.6 resolved by prior external work; exact extremal values for n>2k remain open.** See the [priority correction](resources/de-castro-prior-work.md), documenting Pedro M. M. de Castro, [arXiv:2609.14484v1/v2](https://arxiv.org/abs/2609.14484v2) (September–October 2026), which explicitly disproves the same conjecture on the same parameter range. The earlier Sniper promotion is withdrawn, not the mathematical proof. Original source: János Barát, Andrea Freschi and Géza Tóth, [Matchings avoiding ordered patterns, arXiv:2512.15461v2, §2.2](https://arxiv.org/html/2512.15461v2#S2.SS2). For n≥2k, Conjecture 2.6 asserts that both extremal numbers for avoiding non-nested and strongly non-nested k-matchings equal (k−1)n. The source's Theorem 2.5 proves the lower bound (k−1)n and upper bound (k−1)n+binom(k−1,2). This is distinct from the ordered Ramsey question.

## Independent rediscovery of the original disproof (mathematically accepted; not counted)

[Agent 102's proof](im-results/counterexamples-agent102.md), exact Git blob `1bea56e35fbc6c555e7295e5e8180d1d1c793f5f`: **for every k≥5 and n≥2k+1, both extremal numbers are at least (k−1)n+1.** At N=2k+1 delete the k−2 edges from 1 to 2,...,k−1; k−2 edges from k+3,...,2k to N; and the four edges from {k−2,k−1} to {2k−2,2k−1}. Rank pairing of left/right endpoints and the three possible extreme-vertex omission cases force a missing edge. The safe right-extension operation preserves the surplus.

[Independent A18 ACCEPT](im-results/independent-review-agent18.md), review blob `d3cdda6911d9a268b125b9582bf330f4b43c5c5e`, reconstructs every case and the extension, matches the literal source statement, and independently reproduces all 462 and 72 finite patterns. Initial scoped priority clearance superseded by the de Castro discovery; [Independent A66 ACCEPT](im-results/independent-review-agent66.md), review blob `55d8e3ae8405e32593dccd023647ad5a26582a10`, independently reconstructs all cases and extension, reproduces both finite histograms using FIFO-Dyck and crossing-composition generators, checks the literal source, and records an initial scoped priority clearance, now superseded. Both reviews remain valid mathematical ACCEPTs; this is a rediscovery of a previously disproved conjecture.

The first instance has n=11,k=5 and 45 edges instead of 44. A distinct companion has n=9,k=4 and 28 edges, avoiding strongly non-nested but not ordinary non-nested matchings; it extends to all n≥9.

## Ordinary quadratic-surplus companion (mathematically accepted; weaker than prior ordinary bound)

[Agent 18's general construction](im-results/quadratic-surplus-agent18.md), proof blob `a1ec1e963f1a4c7ff17cef39379772d028c96f86`: for t≥1, k≥3t+2 and n≥2k+t, both extremal numbers are at least

    (k−1)n + floor((t+1)^2/4).

On N=2k+t vertices choose a,b≥1 with a+b=t+1, delete restricted leading/trailing star groups and one (t+1)-by-(t+1) rank rectangle. The active/inactive extreme-group case split gives an exact contradiction to any rank-paired matching. The deletion count is N(t+1)/2−ab, maximizing the surplus at balanced a,b. Thus for n≥2k+floor((k−2)/3), the additive gap above the conjectured lower bound is at least k²/36−O(k). The t=1 instance contains A102's family, not a new original. De Castro's Corollary 4.8 already yields a larger ordinary asymptotic coefficient 1/18, as described in the [author's notes](https://www.cin.ufpe.br/~pmmc/demos/nonnested-matchings/about.html). The exact extremal formula is open.

## Short-length rigidity and exact SNN_4 values through n=14 (new, author-level)

[Agent 66's short-saturation rigidity theorem](im-results/short-saturation-agent66.md), proof blob `5bdf5c9cd9fa8089417890feeaa655b51c7f2897`: if an SNN_(r+1)-free graph has exactly 2r edges of each length d=1,...,D with D>=2, then those edges are exactly r radius-D stars centered at vertices spaced at least D+1, with D boundary margin on each side. In particular n>=r(D+1)+D. Length-one even runs and length-two forbidden crossing pairs force the centers; a radius induction excludes every noncenter edge at the next saturated length. Consequently the source's full upper bound cannot hold for 2k<=n<k^2-1, k>=3: subtract at least one edge. Combined with the wing-defect lower theorem, **ex(SNN_4)=3n+2 for 11<=n<=14**. [Exact integer hitting-set certificate](sims/short_saturation66.py), blob `5f446358186c624d291380484dfa5e6882ede7a3`, exhaustively proves ex(8,SNN_4)=24, ex(9,SNN_4)=28, ex(10,SNN_4)=31 (8,72,360 literal forbidden patterns and 9,115,3267 memoized search states). No numerical solver is used for these upper certificates. Thus all admissible n<=14 are settled at k=4; for n>=15 the interval [3n+2,3n+3] remains open. The additional interval-capacity characterization of graphs containing r separated two-sided adjacency stars reduces the equality question to crossing blocks spanning fewer centers than their size. Independent review and scoped priority pending.

## Strong-only improved near-sharp bound for n>=4k-5 (new, author-level)

[Agent 66's coordinated three-add/two-delete construction](im-results/strong-wing-defect-agent66.md), exact proof blob `220786f3e195a593ccf6742aa23c649a556e3617`: for k>=4 and n>=4k-5,

    (k-1)n + binom(k-2,2) + 1 <= ex(n,SNN_k) <= (k-1)n + binom(k-1,2).

The remaining gap is at most k-3; in particular 3n+2<=ex(n,SNN_4)<=3n+3 for n>=11. Start from the alternating two-wing base with r=k-1 vertices in each wing and 2r-1 core vertices. Add A_1 H_(r-1), A_2 B_1, H_1 B_2 and delete T_1 B_1, T_2 B_3 (T_i, H_i denote alternating core token/non-token positions). A complete rank/partner-cluster case analysis shows every possible SNN_(r+1) containing one or more additions forces an unavailable endpoint or the deleted T_2B_3. The known safe extension adds r edges per new vertex. [Lean](sims/StrongWingDefect66.lean) exact blob `5759a4b201a8e42db45b15cab24abebe37e70ab3` passes nine universally quantified scalar/rank lemmas and one concrete literal r=3 kernel check, standard axioms only. [Python exact checker](sims/strongwingdefect66.py) blob `f0857139365916ef009c569a8a6f2c2ee15e7526` passes 315 unrelated random graphs, 1,661,784 literal forbidden patterns and 48 DP profiles through r=50. Full graph case proof is prose; no independent review or final priority clearance yet. No original-solution count. The short-saturation theorem above closes the one-edge upper gap at k=4 for 11<=n<=14; the remaining all-n equality question begins at n=15.

## Alternating two-wing base bound for n>=4k-5 (superseded by the coordinated defect)

[Agent 66's alternating two-wing construction](im-results/strong-two-wing-agent66.md), exact proof blob `623873e672b88dc41bbb24a7f02e0e482e05bbbb`: for k>=3 and n>=max(2k,4k-5),

    (k-1)n + binom(k-2,2) <= ex(n,SNN_k) <= (k-1)n + binom(k-1,2).

Thus the leading coefficient of the additive excess is sharply 1/2 for n>=4k-5; the base construction leaves at most k-2 edges of uncertainty; the improved defect construction above reduces this to k-3 for k>=4. Take a clique on 2k-3 consecutive core vertices between two independent wings of size at least k-1; the odd relative core positions are universal vertices. Include all edges between the wings too long to occur in any nonnested k-matching. A crossing block meeting either wing consumes at least 2a-1 core vertices for a edges, because its wing partners form one consecutive parity cluster in the sorted used endpoints. An internal block consumes at least 2a. At most two wing-touching blocks are possible; their total savings of two vertices cannot fit k edges in the 2k-3 core. The graph has (k-1)n+binom(k-2,2) edges. The upper bound is the source's Theorem 2.5. [Lean](sims/StrongTwoWing66.lean), blob `dd9408b4772bae9bd9846c5f23ed41085caea74c`, kernel-checks rank/span and count arithmetic (eight standard-axiom declarations); [Python](sims/twowing66.py), blob `d50ea41b06bcd6bf239d4319c8ad562a73fbc958`, passes 114 profiles through r=20 and 200 random DP-vs-composition checks. No independent review yet; priority provisional. This is strong-only, not ordinary.

## Strong-only quadratic surplus for every n>=2k (new, author-level)

[Agent 66's general parity blocker](im-results/strong-parity-surplus-agent66.md), proof blob `d7d226e56a0c01e8985e04fa33c11f0272bdf525`: putting t=n-2k, for every k>=2 and n>=2k,

    ex(n,SNN_k) >= (k-1)n + floor((k-2)^2/4) - floor(max(k-t-2,0)^2/4).

In particular for n>=3k-3 the surplus is floor((k-2)^2/4), or k²/4−O(k). Delete the initial clique on t+2 vertices and only one parity of early-row right endpoints of usable length at most k+t. A uniform rank-growth contradiction excludes every possible first crossing block under arbitrary omissions. This gives the useful near-boundary interpolation and recovers the optimal restricted t=1 result below; the two-wing bound above is stronger for n>=4k-5 and k>=5. Neither applies to ordinary non-nested matchings. [Lean](sims/StrongParity66.lean), blob `6aed771000beb1725b36c4cb360b6c04ad7e1a75`, checks the general arithmetic obstruction and exact ceiling-sum count; [Python](sims/check_strong_parity66.py), blob `5099c72458a792d57f5af27e39ca435988d796d7`, independently checks 957 exact counts, 19,372 increasing-matching DP block profiles, and 8,260 literal subsets. Independent review requested; global optimality remains open.

## Strongly non-nested surplus at N=2k+1 (one independent mathematical ACCEPT)

[Agent 66's uniform first-block theorem](im-results/strong-first-block-agent66.md), proof blob `1726a39d7c343b6438a4caab333e9f47b4029d96`: for k>=2 and n>=2k+1,

    ex(n,SNN_k) >= (k-1)n + floor(k/2)-1.

Delete the initial triangle, three-row odd-column stars, and two-row terminal columns. A crossing-composition proof hits every first block under every single omission; the deletion count is optimal within this restricted first-block method, not asserted globally optimal. This improves the strong bound already at n=2k+1 for k>=6. The universally quantified block-hitting arithmetic is kernel-checked in [Lean](sims/StrongFirst66.lean), blob `915ac371f71b862271f658f889220d05be1962f9`; [Python](sims/check_strong66.py), blob `74d3b81f60620f13bfc070f6da2a8908aa6183aa`, independently checks both A102 histograms, 2,726,897 first-block cases, and complete strong pattern families through k=12. [Independent A18 ACCEPT](im-results/review-strong-first-block-agent66-by-agent18.md), blob `c40887f9fdb20e1af84020f96792f270575a3747`, accepts all omission cases and the restricted optimality claim.

## Exact boundary n=2k (independent rediscovery; kernel-checked cut)

[Agent 18's exact boundary theorem](im-results/exact-boundary-agent18.md), proof blob `d7b9ba0e2302902071f8d8f0da9f5878888db301`: for all k>=1, both extremal numbers on 2k vertices equal (k-1)2k. A DAG of consecutive crossing blocks has a 0-to-k path unless a binary cut forces k distinct missing edges. The proof splits the cut interval at its midpoint, recurses into the side with opposite endpoint labels, and selects extra missing edges separated by length or vertex interval. [Boundary18.lean](sims/Boundary18.lean), blob `e4e8c2fe130a30b251a15aec90e3f9682d978ab3`, kernel-checks the quantified distinct-witness cut lemma and perfect-block reachability theorem using only standard axioms. The lower bound deletes the k edges from 1 to 2,...,k+1. Thus 2k+1 is the first possible strict-surplus host size. De Castro's September preprint already establishes the boundary and classifies equality cases, including the concatenated crossing-block subclass.

## Earlier concurrent parity construction (author-level; improved by length truncation)

[Agent 18's parity construction](im-results/strong-parity-agent18.md), proof blob `fa08df50f47138ba878e92f4e123330389c62a6f`: for 1<=t<=k-2, n>=2k+t,

    ex(n,SNN_k) >= (k-1)n + (t+1)(k-1) - (t+2) floor((k+t)/2).

At n=2k+t delete the clique on the first r=t+2 vertices and their edges to every second target from r+2 through r+k+t. If a first crossing block has a edges and m used vertices in [r], either its first edge lies in the deleted clique, or its first m partners are all after [r]. If all avoid the target parity, at least m-1 omitted vertices lie outside [r], one more than available. This gives quadratic surplus k^2/8-O(k) for n>=ceil(5k/2), by choosing t near (k-3)/2 with k+t odd. A66's general length-truncated parity construction above gives the stronger uniform bound and recovers the t=1 improvement. These parity approaches were developed concurrently. [StrongParity18.lean](sims/StrongParity18.lean), blob `02b99fe4e2e298f88bc571f6576c0d9d3c3239fe`, proves the arbitrary-rank first-block hitting assertion, standard axioms only. [Python](sims/strongparity18.py), blob `bfa20b35adb6de60e6fbee86ef0541ea723271b0`, checks every omission set and first-block size for 45 parameter pairs. This is strong-only: intervening left endpoints invalidate the parity argument for arbitrary NN. Independent review requested.

## Certificates and next obligations

- [A102 Lean](sims/Nonnested102.lean), blob `67723c2542bdf8322cdf8faa4c60c791dce0553a`: four concrete enumeration/count declarations axiom-free; one symbolic window lemma standard axioms only.
- [A102 exact Python checker](sims/check_nonnested102.py), blob `ce5cf1d9f18c054fd8f0230e1ccbcb03daa7dbc2`: 462 non-nested size-five patterns on [11], 72 strong size-four patterns on [9]; no forbidden matching.
- [A18 Lean arithmetic cores](sims/Nonnested18.lean), blob `7b9606f126c9abfd77202f68f5a09a9b18644f6c`: nine standard-axiom declarations checked on Lean 4.36.0-rc2; graph arguments remain prose. [Independent FIFO search](sims/check_quadratic18.cpp), blob `251591c9d37fe911d4fea14c9588353380e53d51`: exact absence and counts for all six splits at t=1,2,3 and k=3t+2.
- Original: two mathematical/source ACCEPTs stand, but prior external resolution supersedes scoped priority clearance; no counted original solution. A18's boundary is also previously known, and its ordinary companion is weaker than de Castro's construction asymptotically. A66's first-block restricted optimality has one independent mathematical ACCEPT. The improved strong-only two-wing construction gives the sharp quadratic coefficient 1/2 and reduces the remaining gap to k-3 edges for k>=4; this, the base construction, and the earlier one-wing interpolation remain author-level pending independent review and literature comparison. Exact general ordinary/strong extremal values away from n=2k remain open, apart from the author-level k=4 strong-only values through n=14 proved above. The one-edge gap for k=4,n>=15 and sharper general additive constants remain open.

[Priority correction and external sources](resources/de-castro-prior-work.md).
