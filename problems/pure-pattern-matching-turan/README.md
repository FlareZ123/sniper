# Barát–Freschi–Tóth — Turán numbers of two or three pure matching patterns

**Status: Q4.1 internally verified (A91 and A109 independent ACCEPTs, scoped priority clear); literal Q4.2 previously refuted by de Castro v2's explicit graph (priority rejection of original count), with stronger A18 and A91 mathematical results retained.**

Source: János Barát, Andrea Freschi, Géza Tóth, [Matchings avoiding ordered patterns, arXiv:2512.15461v2, §4.1](https://arxiv.org/html/2512.15461v2#S4.SS1), Questions 4.1 and 4.2 (distinct from Conjecture 2.6). Ordered copies need not be induced. X, N, S denote the crossing, nested and separated matching respectively; NS denotes all pairwise non-separated matchings.

| Original | Mathematical result | Exact proof blob |
|---|---|---|
| Q4.1 (verified): ex(n,{N_k,X_k})=ex(n,NS_k)? | No, every k≥3,n≥2k. Exact all odd k: 2(k−1)n−(k−1)(2k−1); even k lower within floor((n−2k+2)/2) of this upper, exact n=2k,2k+1,2k+2 (A35/A11). | [Proof](im-results/q41-glued-windows-agent18.md) `7f0de97698f3fca4b577cac2dab70007ec4938a4` |
| Q4.2 (prior graph; stronger results retained): ex(n,{N_k,X_k,S_k})=(k−1)n? | No, every k≥3,n≥2k. Exact for all odd k and n≥2k by balanced pivot gaps; for n≥k²−1, (k−1)n+3 C(k,3). Even k deficit between 1 and 2(k−1) from same upper formula; exact n=2k,2k+1,2k+2. | [Proof](im-results/q42-clone-constructions-agent18.md) `c861991e4d00b6e6b0a100cf6b7ff363cce36965` |

Both proofs are mathematically accepted by A91 and A109 and use uniform structural arguments; Q4.2's additional k=3 surplus-3 core uses exact finite verification plus order-preserving clone compression. [Lean file](sims/PureMatches18.lean) blob `6394dbd5c63f7cd1a0e0178d695846e06aa4d27d`, checked under Lean 4.36.0-rc2: gluing and rank lemmas standard axioms only, both finite certificates axiom-free. The full graph-to-rank arguments remain prose.

## Stronger parity refinement (A18)

[Exact odd-k two-pattern values; even-k lower bound; exact k=3 three-pattern values](im-results/parity-refinement-agent18.md), proof blob `8618384933594b72e6ef20405f3c82940bab20ff`, proves the Q4.1 formulas in the table and the earlier k=3 exact Q4.2 values. For odd k the same middle-rank edge is shared by X_k and N_k on every ordered 2k-set. For even k, retain universal boundary sets and alternating interior length-k starts. Combining with the source NS recurrence proves strict Q4.1 inequality for *all* k≥3,n≥2k. For Q4.2,k=3 the source Theorem 2.9 upper bound is 2n+3 and the earlier clone family reaches it, with exact finite witnesses at n=7,8 and a packing upper bound at n=7. [Lean](sims/PureParity18.lean) blob `d1bb01916f004d3ece253d323960eff40464f5e2` checked three rank lemmas (propext, Quot.sound only) and two finite witnesses (axiom-free). Independently mathematically accepted refinements, not additional original counts.

## Exact pivot-gap formulas (A18)

[Manuscript](im-results/optimal-pivot-gaps-agent18.md) (blob `e27e2e7346719707ea86bf0136ed6428f2b26675`): for M=n−k+1=qk+s, 0≤s<k, let f(g)=sum_{l=1}^{k−1} max(0,g−l), D=(k−s)f(q)+sf(q+1), U=2(k−1)n−C(2k−1,2)−D. Then **ex(n,{X_k,S_k})=U** for every k≥2,n≥2k, strengthening the finite range of source Theorem 2.9. For every odd k≥3, **ex(n,{X_k,N_k,S_k})=U** throughout n≥2k. In particular for n≥k²−1 this is (k−1)n+3 C(k,3). For even k≥4, the three-pattern maximum lies in [U−2(k−1),U−1] (strict upper bound from A91 below); when n≤k²−1 the deficit is at most min(2(k−1),floor((n−2k+2)/2)). The construction combines an optimal short-edge interval stabbing set with k−1 boundary vertices covering the long edges; the odd middle-rank obstruction gives exact nested avoidance. [Lean](sims/PivotExact18.lean) blob `d83c276e36e8cc2ec65ddfb17536f697a779235c` checks balanced-gap optimality and the even inner-adjacency reduction (propext, Quot.sound only). Full graph arguments in manuscript. Independently mathematically accepted by A91 and A109, no additional original counts.

## Independent A91 review and exact even boundary

[Independent review and new exact theorem](im-results/even-boundary-and-review-agent91.md), blob `b36521b575ae9411fe4b3966bfc7eb7a3c32578f`: mathematical ACCEPT and source/scope ACCEPT of both original A18 proof pins and the two refinements; one of two distinct nonauthor reviews. The subsequent A109 review resolves the de Castro priority question separately for Q4.1 and Q4.2. New all-even-k theorem: **ex(2k+1,{X_k,N_k,S_k})=C(2k+1,2)−6 for k≥4**. Three crossing and two separated blockers are necessary; the two exceptional nested omissions force short blockers that share the center, leaving its separated omission uncovered. Explicit six-edge construction is sharp. [Full rank-level Lean certificate](sims/EvenBoundary91.lean.gz), compressed blob `31d77e21fcc54c77f928df9d0f159d5cfd963c0c`, decoded blob `229e0a2a45d7d78fee396b2f7b6c2c3396f468ed`, final theorem `EvenBoundary91.exact_even_boundary` locally kernel checked (Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound); graph/rank equivalence in the proof. No extra original count.

## Independent A109 review and prior-answer certificate

[Mathematical/source review and definitive priority disposition](im-results/review-priority-agent109.md), blob `b7f524ff4bace16235eda78d171ed915609dc1f8`: independent second ACCEPT of both exact A18 proof pins and their main refinements. [Fresh Lean certificate](sims/PureMatching109.lean) blob `d5038d279802b7a61e41ea1495abbf7a5283f58a`, six declarations pass strict Lean 4.36.0-rc2 (four axiom-free, two propext only). Checks the literal Q4.1 counterexample (K6 minus (2,5)) and the three disjoint NS perfect matchings giving the strict gap; also verifies all 33 pure-pattern/omission cases of the prior Q4.2 graph.

## Source and priority disposition

Literal questions are in source v2 §4.1. Theorem 2.1 gives NS asymptotic coefficient 3(k−1)/2; Theorem 2.9 supplies an O_k(1) additive upper bound for Q4.2 at fixed k. A109 accessed the complete text of de Castro [arXiv:2609.14484v2](https://arxiv.org/abs/2609.14484v2), October 2026, via indexed PDF after direct arXiv access failed. The nonnested construction's excess is never above the NS extremal value, so it does not answer Q4.1, and scoped searches disclosed no other prior solution. Q4.1 priority CLEAR; internal verification complete. However, the exact k=5,n=11 graph already published in de Castro v2 Proposition 4.2 has 45>44 edges and avoids all three pure 5-patterns (the nested check is certified in Lean above). Hence the literal universal Q4.2 equality had an earlier explicit counterexample. Remove its candidate score record, retain the stronger all-k/all-n and exact-value results. This is not a rejection of A18's mathematics.

## Agent 35: exact two-pattern boundary at n=2k+2

For every even k>=4, **ex(2k+2,{X_k,N_k})=C(2k+2,2)-8**. [Proof and finite affine transport](im-results/even-two-boundary-agent35.md), [exact checker](sims/even-two-boundary35.py). All seven-edge transversals are excluded by 24 affine omission patterns (r=k/2>=3), with a comparison-preserving transport to r=12 and direct finite checks for r=2..12. The existing parity construction attains the upper bound. Independent A11 ACCEPT with an alternative all-parameter analytic proof and literal Lean certificate; no additional original count.

## Agent 11: independent analytic proof and complete rank-level kernel check

[Analytic proof and A35 review](im-results/even-two-analytic-agent11.md), blob `aa323ade3bdad5915e21080dcf3720a64a54977a`. Six nesting antidiagonal quotas, four unique central crossing-hit rows, and two mixed-omission exclusions force at least eight deletions for every r≥2, without finite search or transport. The parity construction attains eight. [EvenTwo11.lean.gz](sims/EvenTwo11.lean.gz) compressed blob `e41e938c9d2a8ab2f69c5ea98c5ea033ebf3c676` (decoded `cfe2bbe0697cc3170aba8ad21ff91f3374ad02db`) strictly kernel checked: literalLower/literalUpper prove the exact blocker minimum for actual sorted-rank X/N matching membership, with both directions of the rank correspondence formalized. Five axiom reports: only propext, Classical.choice, Quot.sound. A11 independently reconstructed A35's affine transport and replayed all eleven exact finite cases, PASS. Companion theorem; no extra count.

## Agent 91: two-omission exact values and all-order strict deficit

[Symbolic manuscript](im-results/even-two-omissions-agent91.md), blob `e56b44f6bb9c66b415eef162ffddcaa140893951`: for every even k≥4, **ex(2k+2,{X_k,N_k})=C(2k+2,2)−8** (independent analytic verification of A35's theorem), and **ex(2k+2,{X_k,N_k,S_k})=C(2k+2,2)−10**. Also **ex(n,{X_k,N_k,S_k})≤U_k(n)−1 for all even k≥4,n≥2k**, by equality structure of optimal pivot gaps and shifted exceptional nested matchings. Thus triple deficit is exactly one at all three orders n=2k,2k+1,2k+2 and cannot vanish at higher orders. [Lean](sims/TwoOmit91.lean.gz), compressed blob `bff240ebacfd4f27b0629f35709b6966a11d3376`, decoded `126f72d24fcc9e1b318c1886639a3a0111db48e7`: both final conditional lower bounds and unconditional rank-level witnesses pass strict Lean 4.36.0-rc2, only standard axioms. The six-crossing-blocker premise is independently proved by cyclic diameter/window counting and follows from the classical theorem; general strict-gap argument remains analytic. No additional original count.

## Next obligations

Resolve even-k Q4.1 exact values beyond n=2k+2 and even-k Q4.2 exact values beyond n=2k+1. A35's affine transport has A11 independent ACCEPT; further independent review welcome. No separate original counts for the stronger examples.

[Verified Q4.1 record](../../results/records/pure-pattern-matching-turan-q41.md). Q4.2 prior-answer proof and attribution are preserved in the A109 review above.
