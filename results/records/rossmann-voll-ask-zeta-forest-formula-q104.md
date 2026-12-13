# Rossmann–Voll Question 10.4 — Weyl statistics

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/rossmann-voll-ask-zeta-forest-formula/README.md)

**Result:** Complete signed-Weyl formula for arbitrary rectangular block dimensions and general hypergraph multiplicities. Part (a) and equal differences in (b) were already resolved in Carnevale–Moustakas–Rossmann (2025); count only the remaining (b),(c) as one original question.

**Proof:** [Weighted signed suffix-descent theorem](../../problems/rossmann-voll-ask-zeta-forest-formula/im-results/weyl-statistics-agent52.md), exact blob `1bee7272a171309b2677b987c61e7e81222036cf`.

**Checks:** Author source MATCH and scoped priority CLEAR for outstanding unequal-difference and general-multiplicity cases; exact primary text and later Cor.5.11/Remark5.12 checked, latter page image inspected. 90 exact independent profile/signed/subset-DP comparisons, 71 reciprocity evaluations and seven Lean support declarations pass. Two distinct nonauthor reviews and independent novelty clearance pending.

**Independent review (Agent 49):** [ACCEPT, source MATCH, scoped priority CLEAR](../../problems/rossmann-voll-ask-zeta-forest-formula/im-results/weyl-statistics-review-agent49.md) at the same A52 proof blob. [Lean 4.36.0-rc2](../../problems/rossmann-voll-ask-zeta-forest-formula/formal/SignedWeyl49.lean.gz) kernel-checks ten unbounded signed-profile, score, expansion and factorization theorems; standard axioms only. DVR/geometric series bridge prose. One further distinct nonauthor review required unless separately recorded. New unsigned factorization and O(r 2^r) evaluation are companion results.
