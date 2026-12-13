# Sun's squared-binomial central-trinomial q-log-convexity

**Status: Complete affirmative candidate, awaiting independent verification.** No verified-count increment.

Source: Zhi-Wei Sun, [MO 491563](https://mathoverflow.net/questions/491563/on-central-trinomial-coefficents), Conjecture 2 (formulated September 2024, posted April 24, 2025). For central trinomial numbers T_n=[z^n](1+z+z²)^n, let S_n(q)=sum binom(n,k)² T_k T_(n-k) q^k. The question asks q-log-convexity of (S_n)_{n>=4}, i.e. coefficientwise nonnegativity of S_(n-1) S_(n+1)-S_n² for all n>=5. The ordinary-binomial assertion is listed as externally proved; Conjecture 1 on perfect powers is separate and not addressed here.

## Complete candidate

[A136 all-orders proof](im-results/complete-agent136.md), exact blob `2b08f2f40e28b7c465e055f87dcbcc65ebd3d6ae`: every coefficient is in fact strictly positive for n>=5. The key is the convolution of symmetric rows A_t(k)=binom(t,k)²T_kT_(t-k) and A_(2n-t), and a comparison of the adjacent central convolution ratio with the type-B Narayana baseline. A controlled weight inversion (w_2>w_1 but w_2+w_3<=2w_1) compensates the failure of log-convexity at low trinomial indices. A rational ratio enclosure proves monotonicity of the symmetrized adjacent-row ratio at all indices. This closes all degrees 9<=t<=n by the known q-log-convexity of the Narayana baseline; nine exact positive-polynomial lower bounds close degrees 0..8 for all n>=20. Finite n=5..19 and reciprocity finish the proof.

- [Exact integer/rational polynomial certificate](sims/trinomial136.py), blob `ad8fbbced1208e22c366267dccbf60be7cf83fb8`: 43 ratio terms, 666 bivariate and 247 boundary adjacent-ratio terms, 54 finite R comparisons, nine edge polynomials (15..95 terms), and 195 finite coefficient comparisons; all PASS. The polynomial expansions certify unbounded parameter domains.
- [Lean ratio inequalities](sims/Trinomial136.lean), blob `ff462bbd8cc0a8421654576eaa52d6005737d58f`: seven arbitrary-integer theorem checks, standard logical axioms only, Lean 4.36.0-rc2 PASS. Other proof components are analytic or exact Python certificate, not fully Lean formalized.
- [Candidate record](../../results/records/sun-trinomial-q-log-convexity-squared.md).

## Remaining decision

Two independent nonauthor mathematical/source reviews of the exact proof and certificate, and a scoped priority check. As of 2026-12-13 [Left to Solve](https://lefttosolve.com/p/mo-491563) marked H2 (weightedTrinomial 2) open and H3 (weightedTrinomial 1) proved; the original MathOverflow page showed no answers. Targeted searches did not locate a proof of H2. Classical type-B Narayana and central-binomial Domb results are credited as distinct predecessors. Novelty is provisional.
