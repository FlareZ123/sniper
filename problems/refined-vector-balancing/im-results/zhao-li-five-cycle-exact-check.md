# Exact audit of Zhao–Li §4 five-cycle algebra

**Classification:** Reproducible finite algebraic verification; not a verification of the full proof.

The script at sims/audit_zhao_li_five_cycle.py uses only Python's standard library and exact integer/Fraction arithmetic. It independently constructs the six-axis sign matrix $\Sigma$ described in Proposition 3.1 and checks:

1. $\Sigma^2=5I$ and $(I+\Sigma)(\Sigma-I)=4I$.
2. The ten polar/belt supports have consistent pairwise sign patterns.
3. Every vector $(\Sigma-I)e_j$ and $(\Sigma-I)f_T$ is a six-coordinate sign vector of squared norm 6.
4. Up to global negation, those sixteen vectors are exactly the sixteen odd-parity sign vectors in six coordinates.
5. Every degree-2 and degree-4 monomial has the same mean over that parity class as over six independent fair signs.
6. The Rademacher matrix identity (4) holds by exact enumeration for deterministic symmetric integer matrices of dimensions 1 through 6 and integer thresholds.

Execution output:
- PASS: $\Sigma^2=5I$ and $(I+\Sigma)(\Sigma-I)=4I$.
- PASS: ten support sign patterns and all 16 odd-parity classes up to global sign.
- PASS: degree-2 and degree-4 moments match independent Rademacher signs.
- PASS: Rademacher matrix identity (4), dimensions 1 through 6.

These checks support the algebraic setup of Lemma 4.1 and the moment identity, but do not verify the derivation of the icosahedral support classification in Proposition 3.1, the convex decomposition (10) in full generality, or the eigenvalue/Ky Fan argument of Lemma 4.2.
