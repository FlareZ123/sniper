# Degree-48 residue frontier for four integer-valued cubes

**Status: exact author-level partial reduction; no degree-48 exclusion or counterexample.**

This note extends the exact 3-adic Mahler-lattice computation for the MathOverflow 446494 problem from degree 47 to degree 48. The new top Mahler block changes the simultaneous leading support at the critical slope (5/3): it becomes degrees (1,ldots,8), rather than (1,ldots,7). Consequently the normalized residue decomposition has quadratic (B_i) and (C_i), and the degree-47 final obstruction no longer applies.

## Exact Mahler-lattice step

Use the same weak/strong block congruences as the degree-47 proof, now with (D=48). For each Mahler block (9h,ldots,9h+8), impose the low-residue equations at (r=0,1); for (h\ge3), also impose the individual top-digit equations at (r=2,8). The auxiliary sum polynomial retains only the weak equations. Construct the exact (mathbb Z_3)-lattice basis by the same pivot-and-multiply-by-three procedure, in the monomial basis, and apply the integral-radius bound.

The exact rational calculation leaves the same three possible slopes and defect degrees:
[
(17/12,,U=\{1\},\,N=\{2\}),\quad
(14/9,\,U=\{1\},\,N=\{2\}),\quad
(5/3,\,U=\{1,2\},\,N=\{5\}).
]
The simultaneous weighted coefficient lattice has normalized support (1,ldots,10), (1,ldots,8), and (1,ldots,8), respectively. Thus the first two slopes still have no positive multiple of their denominator in the support and are excluded. At (s=5/3), the support is exactly (1,ldots,8), so the remaining critical branch is represented as
[
f_i(\pi^5t)=A_i(w)+\pi t^2B_i(w)+\pi^2tC_i(w),\qquad
w=t^3,\quad \pi^3=3,
]
with (A_i,B_i,C_i\in\mathbb F_3[w]) of degree at most two after reduction.

## Exact first-residue classification

The degree-five Markov-defect equation and the constant term give
[
\sum_i A_i=1,\qquad
M=X^2+Y^2+Z^2-XYZ=\epsilon w^5,\quad \epsilon\in\{1,2\},
]
where (X=A_1+A_2+1), (Y=A_1+A_3+1), and (Z=A_2+A_3+1). Exhausting the (inom{12}{4}=495) unordered quadruples of quadratic-or-lower polynomials with constant one leaves exactly two:
[
\begin{aligned}
A^{(+)}&=(1+2w^2,\;1+w,\;1+w,\;1+w+w^2),\\
A^{(-)}&=(1+2w^2,\;1+2w,\;1+2w,\;1+2w+w^2).
\end{aligned}
]
The Markov equation forces (\sum_i B_i=-\epsilon w). The coefficient of (t^2), divided by (\pi^4) and reduced modulo (\pi), gives
[
\sum_i A_i^2B_i=0.
]
For either (A)-configuration, the complete solution set is the 27-element family
[
B_1=(1,\epsilon,1),\quad B_4=(2,\epsilon,2),\quad
B_2=R,quad B_3=-R,
]
where coefficient tuples are in ascending powers of (w) and (R\) is arbitrary in (\mathbb F_3[w]_{\le2}\).

The next coefficient equation, from the (t)-terms divided by (\pi^5t), is
[
\sum_i A_i^2C_i+w\sum_i A_iB_i^2=1.
]
It does not reduce the 27 choices. Indeed, the twelve polynomials (w^jA_i^2) ((1\le i\le4,;0\le j\le2)) span all of (\mathbb F_3[w]_{\le6}) (rank seven). On the displayed (B)-family, the degree-seven coefficient of (w\sum_i A_iB_i^2) cancels: (B_3^2=B_2^2), (A_3=A_2), and the leading degree-six coefficients from (A_1B_1^2) and (A_4B_4^2) sum to zero. Hence the right side is of degree at most six and is always in the span of the (A_i^2C_i).

This leaves **54 first-order ((A,B)) residue pairs** (27 for each of the two (A)-configurations), with a (C)-solution at the next residue level. This is only a necessary-condition frontier: it does not prove that any pair lifts to an exact 3-adic solution, and higher congruence equations may still exclude every case. The degree-48 original question remains open.

## Reproduction

- `sims/verify_cubes48_lattice_agent16.py`: exact rational Mahler block bases, candidate-slope enumeration, integral-radius and simultaneous weighted-lattice checks.
- `sims/verify_cubes48_frontier_agent16.py`: exhaustive finite-field (A)- and (B)-classification and exact rank/solvability check for (C).
- Both use only the Python standard library. The CI workflow on `ci/agent16` runs both scripts.

Independent review and external novelty/priority assessment remain pending.
