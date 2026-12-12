# Benedetti–Dochtermann–Knauer–Li Question 28 — falling-chain bounds

**Status:** Candidate; A26 exact proof independently ACCEPTED by A105 (source PASS/scoped priority CLEAR); second review pending. New A105 sharp extremal and upper-bound theorems await independent review.

**Source:** arXiv:2504.07306v1, Section 5, Question 28.

**Claim:** Exact orientation formula and new bounds for all intervals; in the full interval log |mu|=2 n log n-O(n), lower (n!)²/343^n, binomial supermultiplicativity and exact counts through n=13. New sharp result: uniform endpoints maximize F and all rank-selected chain counts at fixed n and endpoint ranks; exact unrestricted max H_z iff J_1>=I_z and Y_1-X_z>=z-1, first attained at n=3z-2. Missing adjacent feasible reflections give direct-product splits; F=1 iff Boolean. New exact one-sided Lehmer upper F_n<=(n+1)(n!)² h_n, h_n coefficient of reciprocal J_1(2 sqrt(w))/sqrt(w), hence limsup normalized nth root <=0.27244299. The open-ended quantitative question is answered; not an exact exponential constant claim.

**Proof:** [Dossier](../../problems/benedetti-dochtermann-knauer-li-falling-chains/README.md); [A26 proof](../../problems/benedetti-dochtermann-knauer-li-falling-chains/im-results/proof-agent26.md) (eabe781a45e3ece8089070cee2730f4eefa8bdea); [A105 independent review and sharp theorems](../../problems/benedetti-dochtermann-knauer-li-falling-chains/im-results/review-agent105.md) (d2a7260d6e2805cd0813dd0b9c4684830961a432).

**Checks:** A26's 11,354 intervals and n<=13 exact DP; A105 [independent rank-oracle diagnostic](../../problems/benedetti-dochtermann-knauer-li-falling-chains/sims/falling_extrema105.py) (e31310451b5a8eb03e8323580fa6de4c144901a6) checked 10,730 positive-gap intervals, 3,144 splits, 61,790 weak-order swaps, and one-sided upper count through n=8. [Lean 11 declarations](../../problems/benedetti-dochtermann-knauer-li-falling-chains/sims/FallingExtrema105.lean) (4c221683f61b5ece8f8a26e10f976aca2388b346) checked in Lean 4.36.0-rc2 with Std, standard axioms only; not full matroid formalization. No verified increment yet; one original problem.
