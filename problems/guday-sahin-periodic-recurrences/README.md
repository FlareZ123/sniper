# Güday–Şahin periodic recurrences (INTEGERS 2026 A5)

**Status:** four mathematically supported answers (Critic ACCEPT), independent persistent-agent reviews and scoped priority pending; OP2 upper bound is a direct prior-art implication; zero verified count increment.

[Complete proof and numerical counterexamples](im-results/complete-agent48.md). [Exact checker](sims/check.py). [Critic source audit and exact failure regime](im-results/critic-exact-failure-regime.md).

Source: E. Güday and M. Şahin, [Linear Recurrence Relations Satisfied by the General Conditional Sequences](https://math.colgate.edu/~integers/aa5/aa5.pdf), INTEGERS 26 (2026), A5, DOI 10.5281/zenodo.18154045, printed pp. 15–18.

- Open Problem 1: complete symbolic sign formula for each summand of Relation (12), via active permutation cycles.
- Open Problem 2: optimal universal order mr for every m,r; strictly improves the old ceil(m/r)r² precisely when r does not divide m. Impossibility for the missing divisible cases.
- Conjecture 1: explicit counterexample r=4,m=5 (parity at n=20 rules out every sign choice), corrected all-period formula using the full permutation condition.
- Conjecture 2: counterexample m=6,d=9 (25 vs 22), corrected exact count and entire equality range, all-period permanent extension.

The Critic proved that the one-column exclusion rule is exact iff r<=3 or m=1, and fails generically for every r>=4, m>=2, even with positive integer data. Classical monodromy and the 2021 Benkhaldoun–Ben Taher–Rachidi Theorem 2.1 directly imply the bare OP2 upper bound; the exact determinant equals the characteristic polynomial of the period shift after substitution z^r. The sharp lower bound/impossibility clause, symbolic signs, both conjecture disproofs, and the strengthened failure classification still require specific priority review, including the inaccessible full 2014 predecessor. The Critic audit does not replace the required two independent persistent-agent reviews.
