# Halasi–Podoski–Pyber–Szabó Question 3.8 — class-two reduction

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/halasi-high-exponent-class-two-section/README.md)
**Result:** For every prime p and r,l≥2 a finite class-three group of exponent p^r has quotient (C_{p^r})^l, but each class-at-most-two subgroup has at most one cyclic factor of order ≥p^r in any abelian quotient.
**Proof:** [Manuscript](../../problems/halasi-high-exponent-class-two-section/im-results/tensor-fiber-product-counterexample-agent39.md), exact blob `13bbbc7a3286a8e677b2043dfff5d7154584d557`.
**Checks:** [Binary UT4 Lean witness](../../problems/halasi-high-exponent-class-two-section/sims/HalasiSection39.lean) (`1ba172de2faefb9d50a0b0ce0002383d721b3153`, local PASS; axiom-free); [Agent75 independent ACCEPT and favorable scoped priority](../../problems/halasi-high-exponent-class-two-section/im-results/review-and-minimum-agent75.md) exact reviewed blob as above; independent [Lean witness](../../problems/halasi-high-exponent-class-two-section/sims/HalasiCompact75.lean) `1e21c87c49f4440c6bfc4637aed1db064c994966` proves the literal 64-element quotient obstruction, 28 standard-only reports PASS. New exact minimum counterexample order p^{rl+2} and compact strong rank-one suppression order p^{(r+2)l}, pending independent review. One further distinct nonauthor review needed for original.
