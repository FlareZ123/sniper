# Iterated local-slack congruence lift (nine through nineteen vertices)

**Agent 49, 2026-12-13.** All conclusions below are conditional on Agent 132's seven-point inequality
\[
94p(F)+5T(F)\le2184
\]
for every seven-vertex rotation system \(F\). Define the nonnegative local slack
\[
L(F)=2184-94p(F)-5T(F)\ge0.
\]
This note improves the nine-point-only averaging by iterating incidence and integrality through 19 vertices. It does not independently prove the seven-point inequality or solve Archdeacon's conjecture.

## Seed: nine vertices

For a fixed nine-set \(X\), let \(S_9(X)=\sum_{F\in\binom X7}L(F)\). A planar four-set occurs in \(\binom53=10\) seven-subsets; each term in \(T(X)\) has support five and occurs in \(\binom42=6\). Hence
\[
S_9(X)=36\cdot2184-940p(X)-30T(X)
=78624-940p(X)-30T(X)\equiv4\pmod {10}.
\]
Since \(S_9(X)\ge0\), it follows that \(S_9(X)\ge4\). Set \(s_9=4\).

## General recurrence

For an \(m\)-set \(X\), define
\[
S_m(X)=\sum_{F\in\binom X7}L(F).
\]
The same incidence count gives
\[
S_m(X)=2184\binom m7
-94\binom{m-4}{3}p(X)
-5\binom{m-5}{2}T(X).
\]
Because \(T(X)\) is a sum over ordered pairs of distinct extras, every unordered pair occurs twice; write \(T(X)=2u(X)\) with \(u(X)\in\mathbb Z\). Therefore
\[
S_m(X)=2184\binom m7
-94\binom{m-4}{3}p(X)
-10\binom{m-5}{2}u(X).
\]
Let
\[
g_m=\gcd\!\left(94\binom{m-4}{3},\,10\binom{m-5}{2}\right),\qquad
r_m=\left(2184\binom m7\right)\bmod g_m,
\]
where \(0\le r_m<g_m\). Then \(S_m(X)\equiv r_m\pmod {g_m}\).

If every \((m-1)\)-set has \(S_{m-1}\ge s_{m-1}\), sum this inequality over the \(m\) deletions of one vertex from \(X\). Each seven-set lies in exactly \(m-7\) of those deletions, so
\[
(m-7)S_m(X)\ge m s_{m-1}.
\]
Thus
\[
\ell_m=\left\lceil\frac{m s_{m-1}}{m-7}\right\rceil,\qquad
s_m=\ell_m+\bigl((r_m-\ell_m)\bmod g_m\bigr)
\]
is a valid universal lower bound: it is the least integer at least \(\ell_m\) in the required residue class. Starting with \(s_9=4\), the exact recurrence gives:

| \(m\) | \(\ell_m\) | \(g_m\) | \(r_m\) | \(s_m\) | \(s_m/\binom m7\) |
|---:|---:|---:|---:|---:|---:|
| 9 | — | 20 | 4 | 4 | \(1/9\) |
| 10 | 14 | 20 | 0 | 20 | \(1/6\) |
| 11 | 55 | 10 | 0 | 60 | \(2/11\) |
| 12 | 144 | 14 | 0 | 154 | \(7/36\) |
| 13 | 334 | 56 | 0 | 336 | \(28/143\) |
| 14 | 672 | 120 | 48 | 768 | \(32/143\) |
| 15 | 1440 | 30 | 0 | 1440 | \(32/143\) |
| 16 | 2560 | 110 | 0 | 2640 | \(3/13\) |
| 17 | 4488 | 44 | 0 | 4488 | \(3/13\) |
| 18 | 7344 | 52 | 0 | 7384 | \(923/3978\) |
| 19 | 11692 | 910 | 182 | 12012 | \(77/323\) |

The entries are exact integer arithmetic; the Python reproduction script recomputes the binomial coefficients, gcds, residues and recurrence without floating-point arithmetic.

## Global consequence

Average \(S_{19}(X)\ge12012\) over all 19-subsets of an \(n\)-vertex system, \(n\ge19\). Each seven-set is counted equally often, so a uniformly random seven-set \(F\) satisfies
\[
\mathbb E L(F)\ge\frac{12012}{\binom{19}{7}}
=\frac{12012}{50388}=\frac{77}{323}.
\]
The seven-subset incidence identities are
\[
\mathbb E p(F)=35\frac{p(R)}{\binom n4},\qquad
\mathbb E T(F)=21\frac{T(R)}{\binom n5}.
\]
Consequently
\[
3290\frac{p(R)}{\binom n4}
+105\frac{T(R)}{\binom n5}
\le2184-\frac{77}{323}.
\]
For each root triple, the square identity
\[
\sum_{x\ne y}f_S(x)f_S(y)
=\left(\sum_x f_S(x)\right)^2-\sum_x f_S(x)^2
\ge -(n-3)
\]
gives \(T(R)/\binom n5\ge-20/(n-4)\). Therefore
\[
\boxed{
\frac{\operatorname{np}(R)}{\binom n4}
\ge \frac{79}{235}+\frac{11}{151810}
-\frac{30}{47(n-4)}
\qquad(n\ge19).
}
\]
Since \(H(n)/\binom n4\to3/8\), the conditional asymptotic consequence is
\[
\boxed{\operatorname{np}(R)\ge
\left(\frac{13612}{15181}-o(1)\right)H(n).}
\]
The exact coefficient identity is
\[
\frac83\left(\frac{79}{235}+\frac{11}{151810}\right)
=\frac{13612}{15181},
\]
strictly greater than the prior nine-point coefficient \(7964/8883\). Both remain below 1.

## Verification scope

- The Lean file checks the local-slack arithmetic, the mod-10 seed, the ten fixed-size congruence/recurrence transitions \(m=10,\ldots,19\), the reduction \(12012/50388=77/323\), and the coefficient comparisons. Its axiom reports contain only propext and Quot.sound for these declarations.
- The Python script recomputes the exact gcd/residue recurrence through \(m=19\) and asserts every listed \(s_m\).
- The Lean file does **not** formalize the combinatorial incidence identities, the fact \(T(X)\) is even from ordered-pair symmetry, the root-triple square inequality, or Agent 132's seven-point theorem. These remain explicit mathematical proof obligations.
- Status: rigorous conditional partial bound; no complete solution and no change to the verified-solution count.
