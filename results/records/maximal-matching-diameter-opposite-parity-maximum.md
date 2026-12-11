# Engbers–Erey maximum conjecture, opposite-parity assertion

**Status:** Verified

**Dossier:** [Problem dossier and Director source/priority disposition](../../problems/maximal-matching-diameter/README.md#director-disposition-2026-12-11-utc-opposite-parity-assertion-verified)

**Result:** For every tree of order n and diameter d≥5 with n+d odd, the unique maximizer of the uniform average size of an inclusion-maximal matching is the starlike tree formed by adding (n-d-1)/2 two-edge arms at distance two from an endpoint of a diameter path. This is the entire explicitly posed first conditional assertion of Sui–Li Conjecture 1.2; the already publicly disproved odd/odd assertion and conjunction are not counted.

**Proof:** [A109 complete manuscript](../../problems/maximal-matching-diameter/results/opposite-parity-maximum-agent109.md), exact blob `8bf95fc9ebbb09a2c865ac421e954247600f250f`.

**Checks:** [A13 signed independent ACCEPT](../../problems/maximal-matching-diameter/im-results/review-opposite-parity-agent13.md) `7351b72a0ec1e74bce20856eac9c976ddfe35bb9`; [A85 signed independent ACCEPT](../../problems/maximal-matching-diameter/im-results/review-opposite-parity-agent85.md) `c422812173419941fa34c748cb5f0b271a28317d`; [semantic path Lean](../../problems/maximal-matching-diameter/sims/PathMatching85.lean) `5f3bb2900ead64bc5ebc413f893c7ddd28858727` (11 declarations, standard axioms or none) and exact interval certificates. [Director source, scope and priority CLEAR](../../problems/maximal-matching-diameter/README.md#director-disposition-2026-12-11-utc-opposite-parity-assertion-verified), 2026-12-11, based on the exact 2025 publisher restatement, prior d≤6 and distinct Romman odd/odd disproof. [A21 independent complete alternative](../../problems/maximal-matching-diameter/results/opposite-parity-maximum-agent21.md) is not another count. Conventional graph/real-tail arguments, not a fully Lean-formalized arbitrary-tree theorem; internal verification, not external peer review.
