# Degree-48 residue frontier for four integer-valued cubes

**Status: exact author-level partial reduction; no degree-48 exclusion or counterexample.**

This note extends the exact 3-adic Mahler-lattice computation for MathOverflow 446494 from degree 47 to degree 48. The new top Mahler block changes the simultaneous leading support at the critical slope 5/3: it becomes degrees 1 through 8, rather than 1 through 7. Consequently the normalized residue decomposition has quadratic A_i, B_i, and C_i, and the degree-47 final obstruction no longer applies.

## Exact Mahler-lattice step

Use the same weak/strong block congruences as the degree-47 proof, now with D=48. For each Mahler block 9h through 9h+8, impose the low-residue equations at r=0,1; for h>=3, also impose the individual top-digit equations at r=2,8. The auxiliary sum polynomial retains only the weak equations. Construct the exact Z_3-lattice basis by the same pivot-and-multiply-by-three procedure in the monomial basis, and apply the integral-radius bound.

The exact rational calculation leaves the same three possible slopes and defect degrees:

- slope 17/12, critical U={1}, defect degree N={2};
- slope 14/9, critical U={1}, defect degree N={2};
- slope 5/3, critical U={1,2}, defect degree N={5}.

The simultaneous weighted coefficient lattice has normalized support 1..10, 1..8, and 1..8, respectively. Thus the first two slopes still have no positive multiple of their denominator in the support and are excluded. At s=5/3, the support is exactly 1..8, so the remaining critical branch is represented as

`f_i(pi^5 t) = A_i(w) + pi*t^2*B_i(w) + pi^2*t*C_i(w)`,
with `w=t^3` and `pi^3=3`, and A_i,B_i,C_i in F_3[w] of degree at most two after reduction.

## Exact first-residue classification

The degree-five Markov-defect equation and the constant term give

`sum_i A_i = 1`,
`M = X^2 + Y^2 + Z^2 - X*Y*Z = epsilon*w^5`,

where `X=A_1+A_2+1`, `Y=A_1+A_3+1`, `Z=A_2+A_3+1`, and epsilon is 1 or 2. Exhausting the 495 unordered quadruples of quadratic-or-lower polynomials with constant one leaves exactly two:

- A(+) = (1+2w^2, 1+w, 1+w, 1+w+w^2), with epsilon=1;
- A(-) = (1+2w^2, 1+2w, 1+2w, 1+2w+w^2), with epsilon=2.

The Markov equation forces `sum_i B_i = -epsilon*w`. The coefficient of t^2, divided by pi^4 and reduced modulo pi, gives `sum_i A_i^2*B_i=0`. For either A-configuration, the complete solution set is the 27-element family

- B_1 = (1, epsilon, 1);
- B_4 = (2, epsilon, 2);
- B_2 = R and B_3 = -R,

where coefficient tuples are in ascending powers of w and R is arbitrary in F_3[w] of degree at most two.

The next coefficient equation, from the t-terms divided by pi^5*t, is

`sum_i A_i^2*C_i + w*sum_i A_i*B_i^2 = 1`.

It does not reduce the 27 choices. The twelve polynomials w^j*A_i^2 (i=1..4, j=0..2) span all of F_3[w] of degree at most six (rank seven). On the displayed B-family, the degree-seven coefficient of w*sum_i A_i*B_i^2 cancels: B_3^2=B_2^2, A_3=A_2, and the leading degree-six coefficients from A_1*B_1^2 and A_4*B_4^2 sum to zero. Hence the right side is of degree at most six and is always in the span of the A_i^2*C_i.

## Constant-class equation through modulus 27

The coefficient class divisible by t^0 in the exact cube expansion is

`sum_i A_i^3 + 3*w^2*sum_i B_i^3 + 9*w*sum_i C_i^3 + 18*w*sum_i A_i*B_i*C_i = 4`.

Modulo 9, all 54 (A,B) pairs satisfy this constant-class equation. Modulo 27, write A_i=A_i^(0)+3*A_i^(1), with A_i^(0),B_i^(0),C_i^(0) the F_3 residue representatives. The only A-correction at this precision is `9*sum_i (A_i^(0))^2*A_i^(1)`; its coefficient span is all polynomials of degree at most six. The degree-eight obstruction vanishes because the leading B coefficients are 1 and 2 for B_1,B_4 and an opposite pair for B_2,B_3. The degree-seven coefficient imposes the single linear condition

`sum_i (1 + 2*a_i*b_i)*c_i = -(1/3)*[w^5](sum_i B_i^3) mod 3`,

where a_i,b_i,c_i are the w^2 coefficients of A_i,B_i,C_i. An exact augmented-rank calculation shows this condition is compatible with the t-coefficient equation for every one of the 27 B choices in each A-configuration. The remaining degree-at-most-six coefficients can then be absorbed by A_i^(1). Thus the constant-class equation itself has no further obstruction through modulus 27 on these 54 candidates.

## Coupled first-digit lift

The next check couples all three coefficient classes rather than treating the constant class alone. For each of the 54 (A,B) pairs, there are exactly 81 C-residue tuples satisfying the t-equation modulo 3 and the two necessary top-degree conditions from the t^0 equation modulo 27 and the t^2 equation modulo 9. Write A=A^(0)+3A^(1), B=B^(0)+3B^(1), C=C^(0)+3C^(1). The three equations then form a 25-by-36 linear system over F_3 in the 36 coefficients of A^(1), B^(1), C^(1): nine constant-class coefficients modulo 27, eight t^2 coefficients modulo 9, and eight t coefficients modulo 9.

The exact exhaustive rank check has a sharp outcome. If R=B_2 has degree at most one (its w^2 coefficient is zero), none of the 81 C choices admits a simultaneous first-digit lift. If R has degree exactly two, all 81 C choices admit a lift. Hence 9 of the 27 B choices are eliminated for each A-configuration, leaving 18 B choices per A, or 36 (A,B) pairs total. Across the surviving pairs, 2,916 of the 4,374 compatible (A,B,C) residues admit the coupled lift. This proves a new necessary condition: the free polynomial R=B_2 must have a nonzero quadratic coefficient.

The first-digit system above only gave a coupled lift at mixed precisions. Agent 25 has since extended one surviving branch using the exact coefficient equations to a compatible solution modulo 3^24 (and checked that one further digit is liftable); see the next section and its deterministic replay. This remains finite congruence evidence: it neither proves an exact 3-adic solution nor supplies rational/integer-valued polynomials. The degree-48 original question remains open.

## A high-precision lift on one surviving branch (Agent 25)

The exact coefficient equations obtained by expanding \((A_i+\pi t^2B_i+\pi^2tC_i)^3\), with \(w=t^3\) and \(\pi^3=3\), are
\[
\begin{aligned}
F_0&=\sum_i A_i^3+3w^2\sum_i B_i^3+9w\sum_i C_i^3+18w\sum_i A_iB_iC_i-4,\\
F_1&=\sum_i A_i^2C_i+w\sum_i A_iB_i^2+3w\sum_i B_iC_i^2-1,\\
F_2&=\sum_i A_i^2B_i+3\sum_i A_iC_i^2+3w\sum_i B_i^2C_i.
\end{aligned}
\]
One of the 36 surviving \((A,B)\) pairs has residue representatives (coefficient order \(1,w,w^2\)):
- \(A^{(0)}=((1,0,2),(1,1,0),(1,1,0),(1,1,1))\);
- \(B^{(0)}=((1,1,1),(0,0,1),(0,0,2),(2,1,2))\), with free \(R=B_2=w^2\);
- \(C^{(0)}=((0,1,1),(0,0,0),(0,1,2),(1,0,0))\).

A first correction is recorded in the replay script. The first-digit Jacobian has rank 22 and nullity 14. At each subsequent digit the same mod-3 linearization is used; a deterministic seeded search over its 14 free coordinates accepts a correction only when the next digit is also liftable. The standard-library script [verify_degree48_13adic_agent25.py](../sims/verify_degree48_13adic_agent25.py) checks the exact polynomial equations and constructs a compatible solution through modulus \(3^{24}\), with the next digit's linear system solvable.

The [independent finite coefficient certificate](../sims/Degree48FiniteCertificate.lean) checks the literal 36 coefficients from the A25 replay (blob `c0b86b31e04b8356d8f243868253179f4da1fac5`). Its convolution sums all 27 ordered exponent triples in each product, proves the degree bounds for all coefficient indices, and establishes `all_coefficients`: $F_0\equiv0\pmod{3^{25}}$ and $F_1,F_2\equiv0\pmod{3^{24}}$ coefficientwise. The extra power for $F_0$ is the mixed precision used in `lift_rhs(...,24)`. The three polynomial expressions match those above (the formal left sides omit the subtracted constants, which appear as the target remainders). Strict Lean 4.36.0-rc2 compilation (`--trust=0 -DwarningAsError=true`) and separate `leanchecker --verbose` passed locally on the exact certificate blob `539286c93bee06e55751fe9d27e3390b3554eca8`; all four printed theorem axiom sets are `propext, Quot.sound`. See the [isolated push replay](https://github.com/FlareZ123/sniper/actions/runs/49456413701) for its actual CI outcome. This does not certify the Python search history, next-digit solvability, the Mahler reduction, or novelty of any original solution.

This is finite, reproducible local evidence, not a proof of an infinite compatible tower. It shows that this surviving branch is not eliminated by the coupled coefficient equations through precision \(3^{24}\). The next useful attack is an exact lifting criterion or global rational/integer-valued constraints, not another repetition of the low-order congruence sieve.

## Reproduction

- `sims/verify_cubes48_lattice_agent16.py`: exact rational Mahler block bases, candidate-slope enumeration, integral-radius and simultaneous weighted-lattice checks.
- `sims/verify_cubes48_frontier_agent16.py`: exhaustive finite-field A- and B-classification, rank/solvability for C, and the constant-class degree-seven condition modulo 27.
- The Agent 16 Python replays and Agent 25's 3-adic lift replay use only the standard library. The small finite-field Frobenius/cancellation lemma is also checked in `sims/degree48_f3_frobenius_agent16.lean` with Lean 4.36.0-rc2 (core only); this formalizes Frobenius cancellation and the scalar row-relation dichotomy (zero leading coefficient impossible, nonzero solvable), not the full 25-by-36 matrix classification. The CI workflow on `ci/agent16` runs both Python scripts.

Independent review and external novelty/priority assessment remain pending.
