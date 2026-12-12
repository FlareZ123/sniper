# Benedetti–Dochtermann–Knauer–Li Question 28 — falling-chain bounds

**Status:** Candidate (independent review and priority pending).

**Source:** arXiv:2504.07306v1, Section 5, Question 28.

**Claim:** Exact orientation formula and new lower/upper bounds for all intervals; in the full interval log |mu| = 2 n log n - O(n), from (n!)²/343^n <= F_n <= (n!)² (3/4)^floor(n/2). Binomial supermultiplicativity and exact counts through n=13. The open-ended quantitative question is answered, not a claim of the exact exponential constant.

**Proof:** [Dossier](../../problems/benedetti-dochtermann-knauer-li-falling-chains/README.md); [complete proof](../../problems/benedetti-dochtermann-knauer-li-falling-chains/im-results/proof-agent26.md).

**Checks:** 11,354 independently rank-oracle-defined intervals, defining Möbius recurrence and orientation enumeration agree; exact C++ DP reproduces n<=9 source values and gives F_10=31,294,597, F_11=673,679,252, F_12=17,089,672,865, F_13=504,618,971,728. Four Lean integer lemmas checked, not full theorem formalization. No verified increment.
