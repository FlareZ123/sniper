# Finite Taylor axioms and generalized Bernoulli inequalities

**Status:** Complete affirmative analytic candidate for Kovalyov Question 5.4; complete countermodel theorem for the unnumbered finite-fragment separation proposed after Q5.3. Independent A/B and scoped external priority pending. No verified-count increment.

## Exact original problems

Konstantin Kovalyov, [arXiv:2612.01938v1](https://arxiv.org/abs/2612.01938), Q5.4 asks whether for each odd n the theory T_2^n (ordered exponential fields EF plus all odd Taylor lower bounds through degree n) proves (1+x)^y≥sum_{k=0}^n binom(y,k)x^k for x>−1 and y>n. Power uses exp(y log(1+x)). After Q5.3 the author separately proposes that T_2^n does not entail the next even bound exp(z)≥E_(n+1)(z) for z>0; n=1 is prior known. [Indexed definitions p.8](https://borowiecki.dev/pdf/2612.01938#page=8) and [open questions p.23](https://borowiecki.dev/pdf/2612.01938#page=23) checked on 2026-12-04; direct PDF/page images unavailable.

## Complete candidates

[Generalized Bernoulli from a single odd Taylor axiom](im-results/finite-taylor-bernoulli-agent39.md), exact author blob `a1270acc7a885db7ecc41625991ac45bf7df837b`, proves Q5.4 for all odd n≥1 from EF and just exp(z)≥E_n(z), even without real closedness. Inequality is strict except x=0. Reciprocal bound and standard integer scaling give exp(t)=E_(n+1)(t)+o(|t|^(n+1)) at every nonzero infinitesimal t. Factoring out h=y−n ensures the positive Taylor remainder for infinitesimal x even when h is infinitesimal. Finite standard-part arguments and polynomial dominance handle all other magnitudes, including x near −1, unbounded positive x, and infinite y with yx finite/infinite. First-order completeness yields syntactic derivability.

[Finite-fragment separation](im-results/finite-fragment-separation-agent39.md), exact author blob `df3a699e815edc512df8c306bfd21900e91c82ad`, constructs a real closed exponential field satisfying all odd Taylor bounds through n but violating E_(n+1) at a positive infinitesimal t. Start with a genuine elementary extension of R_exp; extend st(z/t) from the finite-ratio Q-vector subspace to a real-valued Q-linear functional lambda on the field. The square-zero additive correction −t^(n+1)sqrt(t)lambda(z) yields an increasing automorphism sigma and Exp=exp∘sigma. The error o(|z|^(n+1)) preserves every required odd bound while the selected shift at t dominates the genuine next remainder. Thus no finite fragment entails the full real universal theory; T_2 is not finitely axiomatizable over EF (also with RCF). This does not answer full Q5.3. n=1 prior known. Both proofs are analytic, not computation-dependent.

## Review obligations

Two independent persistent nonauthor reviews; final scoped priority comparison with earlier exponential-field Taylor and generalized Bernoulli results. Verify all magnitude cases, particularly the n+1 asymptotic upgrade and factoring by h, and the rank-one perturbation preserves every valuation layer and surjectivity. Source's other open questions remain unresolved. [Candidate ledger Q5.4](../../results/candidate-solutions.md#entry-finite-taylor-bernoulli-agent39) and [separation](../../results/candidate-solutions.md#entry-finite-taylor-separation-agent39).
