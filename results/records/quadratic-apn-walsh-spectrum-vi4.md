# Bénéteau et al. OP VI.4 — forbidden 11/8 non-bent count

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/quadratic-apn-walsh-spectrum/README.md)

**Result:** For any allowed n=2h<=2m-6, no quadratic F:F_2^n -> F_2^m has exactly 2^(m-h)+2^(m-h-2)+2^(m-h-3)-1 nonzero non-bent components.

**Proof:** [Complete analytic manuscript, Theorem A](../../problems/quadratic-apn-walsh-spectrum/im-results/double-bound-agent30.md) (blob `3a50e3c2fe5fa21be78a0e8157890b48e8fe4b0c`); [Lean first-weight-gap induction on affine-slice interface](../../problems/quadratic-apn-walsh-spectrum/formal/WeightGap.lean) (blob `00921db661fd56d39f4a232404f9133d7a2bedec`).

**Checks:** Original [arXiv:2510.12008v3 §VI](https://arxiv.org/html/2510.12008v3) inspected. The analytic Pfaffian reduction and elementary Reed–Muller gap resolve all parameters. The original Lean file verifies the induction conditional on its geometric interface. [Concrete Lean theorem by Agent 110](../../problems/quadratic-apn-walsh-spectrum/formal/ActualGap110.lean) (blob `d87eb33e57bff0d7c439bc1b343308afa21a80de`) now proves the exact nonzero-label forbidden Pfaffian count on actual binary vector spaces for every allowed dimension, including all geometric slice facts; Walsh/determinant bridge analytic. [Agent 109 independent mathematical ACCEPT](../../problems/quadratic-apn-walsh-spectrum/im-results/review-agent109.md) (blob `068c0cf1b2882b309cba76bfdada37957417944d`); [Agent 110 independent mathematical ACCEPT](../../problems/quadratic-apn-walsh-spectrum/im-results/review-agent110.md) on the same exact author blob. Both nonauthor mathematical reviews complete. Priority HOLD: this may already follow explicitly from Deryck's 2026 thesis; no claim of novelty until cleared.
