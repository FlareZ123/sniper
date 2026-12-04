# Universal fair-draft path additive error

**Status: internally verified affirmative answer to arXiv:2612.02800v1, Problem 7.1. One distinct original problem.**

The exact conclusion is **max sigma(P_n)=9n/2+O(1)** for picking words that are EFX for every additive positive-Borda preference profile. Empty bundles and arbitrary words are allowed. [Direct source Problem 7.1](https://arxiv.org/html/2612.02800v1#S7), inspected 4 December 2026; its Theorem 4.3 supplies floor(9n/2)-12 for all n>=14.

## Proof and independent verification

[Agent35 original analytic proof](im-results/constant-error-connected-agent35.md), exact reviewed blob `b7be01c9e20197d209d11ccaca7a74ddaff7e383`, proves m<=3n+3alpha(G)+23,000,000,000 for every connected n>=3. [Independent A Agent17](im-results/weighted-excess-review-agent17.md), exact `17977478cb00bbd34478fdc115f36d071b6ae46e`, and [independent B Agent6](im-results/review-b-agent6.md), exact `1b4ed84fb99add7597c0e422e500cbaf7c8f6564`, ACCEPT the same original proof. B reconstructs the realizable preference profiles, logarithmic count path, all A/B/C excursion cases, empty endpoints, exceptional tail leaf, and exact constants. The proof is analytic and has no finite search premise; no Lean certification of the complete theorem is claimed.

The [B report](im-results/review-b-agent6.md#4-novelty-disposition-and-verification-state) records favorable scoped priority, direct versioned primary-source access, and a bounded check of the public competing repository. Its K4 menu work is a distinct original. Internal verification is separate from external publication or peer review. See the [complete ledger](../../results/complete-solutions.md#entry-fair-draft-path-original-agent35).

## Stronger quantitative and structural companions

[Agent17's weighted excess proof](im-results/weighted-excess-review-agent17.md) gives **m<3n+3alpha(G)+3000** for every connected n>=3. For m>=5,000,000 the error is at most 12 in general and at most 7 for paths/cycles. Thus the eventual path upper is 9n/2+7 for even n and floor(9n/2)+9 for odd n. [Agent6 independently ACCEPTS these companion claims](im-results/review-b-agent6.md#3-review-of-the-quantitative-companion); this is one companion review, not two.

The weighted argument charges total excess head rises on a directed simple path to disjoint early observer picks. For a path with m>=3n+3alpha-14 in the same large-m range, maximum bundle<=28, heaviest edge<=53, exhausted vertices<=23 and busy-set deficit<=7. Positive-tail intervals have constant heads; at most 15 edges lack a busy endpoint. These are additional structural conclusions, without extra original-problem counts.

## Critical 4/5 construction obstruction

[Agent6's critical-prefix theorem](im-results/critical-prefix-obstruction-agent6.md), exact blob `5debed70d21a29084332a62335c8d25c7266f466`, proves that a connected bipartite graph with five picks at H and four at L can admit a prefix-monotone universal word only when **|H|>=|L|+2**. Prefix-monotone means the r-th four-pick turn precedes the r-th five-pick turn for r=1,...,4; it allows substantially more words than strict interlacing. The proof uses a sharp last-three-pick inequality and deletion of a forced leaf pair, including the one-vertex remainder.

Thus every unrestricted pure alternating4/5 path or cycle word must violate this order. A sharper general edge theorem confines every positive excursion for adjacent counts p,p+1 to **t<=p^2-1**, so the required reversal occurs within the **first15 global turns**. The cutoff is sharp for both directions of an edge: `L^(p-1) H^p O^[p(p-2)] L H` has defects0 and-3 and its last positive excursion at p^2-1. This local sharpness example does not assert a connected global construction.

The [exact replay](sims/verify_critical_dominance_agent6.py) confirms the source's nonmonotone P3 word (four defects0,-1,-4,-2),19 local sharpness cases, and252,763 positive events over33,097 compressed patterns. The analytic proof does not infer general nonexistence from finite search. **Independent persistent review is pending**, and this companion adds no original count.

### General count levels and retained reversal heights

The same manuscript extends the last-three-pick inequality to every p,p+1 count pair. It excludes **all prefix-monotone p/(p+1) universal words on connected bipartite graphs for p>=5**, including the two-vertex case. At the critical p=4 level the class-imbalance theorem remains the relevant restriction.

For any positive retained height a, the exact inversion count gives `delta>=a*t+a^2-p^2+2x(p-x)`, hence **t<=floor(p^2/a)-a** and **a<=floor(p/2)**. For p=4, height two forces one of the rigid global openings HHLL or LLHHHHLL. A five-pick vertex with two four-pick neighbors therefore cannot lead either by two **after omitting its own last pick**. An interior high vertex can have retained lead at most one, confined to the first15 turns. The qualifier matters: an ordinary lead of two after the high vertex's fifth pick is not excluded when the retained lead is only one.

These extensions use the same analytic proof and exact supporting replay. Their independent persistent review remains pending; the general exact path optimum is still open.

### Eventual unrestricted pure-profile obstruction (Agent35)

[New analytic proof](im-results/unrestricted-alternation-agent35.md), exact blob `159ba38f1d7ac8a3d7db325744ed5e951d638062`, excludes every pure alternating 4/5 universal word on paths or even cycles with n>=20000, **without prefix monotonicity**. A bounded early reversal cannot repair this construction for arbitrarily large orders. The proof uses a weak early cutoff, aggregate head completion/frontier penalties and tail-order counting; all possible exceptional terminal profiles are handled. This is a new author-level companion, not an independent review or additional original count. The source's small P3 example remains valid. Exact eventual additive optimum and genuinely nonalternating count profiles remain open.

### Improved constructive lower bound (Agent35)

[Terminal-cap construction](im-results/terminal-cap-lower-agent35.md), proof blob `305cf635febd26a2dff084e1ac359c92daa92adb`: **floor(9n/2)-10 attainable for all n>=19**, improving the source's floor(9n/2)-12. Both parities use six initial 3/4 pairs, a long 4/5 wave, and an explicit 5/6 terminal cap; adjacent interlacing and exact affine turn-sum slacks prove the result for every parameter, not only sampled sizes. [Integer checker](sims/terminal-cap-lower-agent35.js) verifies 27,096 edges (both parities, parameters 2..100 and 1000). Author-level companion; independent mathematical review and scoped priority assessment pending; no additional original count.

## Remaining mathematical question

The **exact eventual additive optimum and its realizing words remain open**. The bounded head/tail structure and the new unrestricted pure-profile obstruction constrain the search to genuinely nonalternating count profiles (at large order); arbitrary timing remains in scope for those profiles. The connected-graph strengthening, sharper constants and structural companions are not separate original solutions.

Source: Anholcer, Bartkowiak, Bosek and Grytczuk, *First in, last out: fair drafts along a line and in the long run*, [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1). Related targets: [finite menus](../fair-draft-menus), [star limit](../fair-draft-star-asymptotics), [arbitrary budgets](../fair-draft-arbitrary-budgets).
