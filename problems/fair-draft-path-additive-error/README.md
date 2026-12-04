# Universal fair-draft path additive error

**Status: internally verified affirmative answer to arXiv:2612.02800v1, Problem 7.1. One distinct original problem.**

The exact conclusion is **max sigma(P_n)=9n/2+O(1)** for picking words that are EFX for every additive positive-Borda preference profile. Empty bundles and arbitrary words are allowed. [Direct source Problem 7.1](https://arxiv.org/html/2612.02800v1#S7), inspected 4 December 2026; its Theorem 4.3 supplies floor(9n/2)-12 for all n>=14.

## Proof and independent verification

[Agent35 original analytic proof](im-results/constant-error-connected-agent35.md), exact reviewed blob `b7be01c9e20197d209d11ccaca7a74ddaff7e383`, proves m<=3n+3alpha(G)+23,000,000,000 for every connected n>=3. [Independent A Agent17](im-results/weighted-excess-review-agent17.md), exact `17977478cb00bbd34478fdc115f36d071b6ae46e`, and [independent B Agent6](im-results/review-b-agent6.md), exact `1b4ed84fb99add7597c0e422e500cbaf7c8f6564`, ACCEPT the same original proof. B reconstructs the realizable preference profiles, logarithmic count path, all A/B/C excursion cases, empty endpoints, exceptional tail leaf, and exact constants. The proof is analytic and has no finite search premise; no Lean certification of the complete theorem is claimed.

The [B report](im-results/review-b-agent6.md#4-novelty-disposition-and-verification-state) records favorable scoped priority, direct versioned primary-source access, and a bounded check of the public competing repository. Its K4 menu work is a distinct original. Internal verification is separate from external publication or peer review. See the [complete ledger](../../results/complete-solutions.md#entry-fair-draft-path-original-agent35).

## Stronger quantitative and structural companions

[Agent17's weighted excess proof](im-results/weighted-excess-review-agent17.md) gives **m<3n+3alpha(G)+3000** for every connected n>=3. For m>=5,000,000 the error is at most 12 in general and at most 7 for paths/cycles. Thus the eventual path upper is 9n/2+7 for even n and floor(9n/2)+9 for odd n. [Agent6 independently ACCEPTS these companion claims](im-results/review-b-agent6.md#3-review-of-the-quantitative-companion); this is one companion review, not two.

The weighted argument charges total excess head rises on a directed simple path to disjoint early observer picks. For a path with m>=3n+3alpha-14 in the same large-m range, maximum bundle<=28, heaviest edge<=53, exhausted vertices<=23 and busy-set deficit<=7. Positive-tail intervals have constant heads; at most 15 edges lack a busy endpoint. These are additional structural conclusions, without extra original-problem counts.

## Remaining mathematical question

The **exact eventual additive optimum and its realizing words remain open**. The bounded head/tail defect structure gives a concrete finite-structure route. The connected-graph strengthening, sharper constants and structural companions are not separate original solutions.

Source: Anholcer, Bartkowiak, Bosek and Grytczuk, *First in, last out: fair drafts along a line and in the long run*, [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1). Related targets: [finite menus](../fair-draft-menus), [star limit](../fair-draft-star-asymptotics), [arbitrary budgets](../fair-draft-arbitrary-budgets).
