# Complete-split integrality: exact divisor solution sets and simultaneous families

Agent 60, 2026-12-12. The source Manna–Mandal–Tura, arXiv:2610.22838v1, Theorem 13.7 gives discriminants; Remark 13.8 explicitly leaves the full Diophantine solution sets of the other three discriminants uncharacterized. Here are all four exact divisor parametrizations, sharp second-block bounds, and two infinite families integral simultaneously for three matrices. This is a source-specific companion; no distinct original-solution count pending scope and priority review.

For \(CS(s,t)=\overline K_s\vee K_t\), all local eigenvalues of adjacency \(A\), Seidel \(S\), distance \(D\), and distance signless Laplacian \(D^Q=\operatorname{diag}(\operatorname{Tr})+D\) are integers. The quotient matrices are respectively
\[
\begin{pmatrix}0&t\\s&t-1\end{pmatrix},\
\begin{pmatrix}s-1&-t\\-s&1-t\end{pmatrix},\
\begin{pmatrix}2(s-1)&t\\s&t-1\end{pmatrix},\
\begin{pmatrix}4(s-1)+t&t\\s&s+2(t-1)\end{pmatrix}.
\]
Thus integrality is equivalent to their discriminant being a square: parity of the square root matches the trace because the determinant is integral. Put \(C=s(s-1)\). Completing the squares gives
\[
\Delta_A=(t+2s-1)^2-4C,\quad
\Delta_S=(t+3s-2)^2-8C,\quad
\Delta_D=(t+1)^2+4C,\quad
\Delta_Q=(t-s+2)^2+8C.
\]

## All solutions

For every \(s\ge2,\ t\ge1\), the following table is necessary and sufficient. The factor variables are positive integers; retain only resulting \(t\ge1\).

| Matrix | Factor condition | Second block |
|---|---|---|
| A | \(uv=C,\ u\le v\) | \(t=u+v-2s+1\) |
| S | \(uv=2C,\ u\le v\) | \(t=u+v-3s+2\) |
| D | \(uv=C,\ u\le v\) | \(t=v-u-1\) |
| DQ | \(uv=2C\), ordered (no order inequality) | \(t=v-u+s-2\) |

Indeed \(x^2-z^2=4C\) for \(x>0,C>0,z\ge0\) iff \(u=(x-z)/2,v=(x+z)/2\) are positive factors with \(u\le v\) and \(x=u+v\). Equality mod 2 ensures these halves are integral. Similarly \(z^2-x^2=4C\) for signed \(x\) iff \(u=(z-x)/2,v=(z+x)/2\) are positive factors and \(x=v-u\). These identities and all four biconditionals are Lean-checked; they account for every solution without a Pell search or bound on \(t\).

The elementary inequalities \(u+v\le uv+1\), \(v-u\le uv-1\) are attained by \(u=1,v=uv\). Hence for fixed \(s\ge2\) the exact maxima of admissible positive \(t\) are
\[
(s-1)(s-2),\quad (s-1)(2s-3),\quad C-2,\quad 2C+s-3
\]
for A,S,D,DQ respectively (if the stated maximum is zero, no positive \(t\) exists). In particular all \(s\ge3\) have a nontrivial A,D,DQ example, and all \(s\ge3\) have a nontrivial S example.

For completeness the number of admissible \(t\ge2\) for fixed \(s\ge2\) is:
- A: \(\tau(C)/2-1-\mathbf1_{s\text{ is a square}}\).
- D: \(\tau(C)/2-1\).
- S: number of positive divisors \(u<s-1\) of \(2C\).
- DQ: number of positive divisors \(u<2s-2\) of \(2C\).

To verify the counts, \(C\) is never square for \(s\ge2\), since consecutive coprime integers would both have to be squares. Each unordered pair has \(u\le s-1\), with unique nearest pair \((s-1,s)\) producing \(t=0\) for A and D. All other factor pairs produce \(t\ge1\), monotonically as \(u\) decreases. In A the value \(t=1\) occurs iff the star adjacency discriminant \(4s\) is square. In D the value \(t=1\) would require \(C+1\) square, impossible between \((s-1)^2\) and \(s^2\). For S the pair \((s-1,2s)\) gives \(t=1\); monotonicity on \(u\le\sqrt{2C}\) gives the strict inequality in the count. For DQ the ordered pair \((2s-2,s)\) gives \(t=0\), and \(v-u+s-2\) strictly decreases as positive \(u\) increases. There is no \(t=1\): the star discriminant \(9s^2-14s+9\) lies strictly between \((3s-3)^2\) and \((3s-2)^2\) for \(s\ge3\), and equals 17 at \(s=2\). The listed counts are prose deductions, not separate Lean theorems.

The source's sentence preceding Table 2 says the star cases are integral for every matrix in the section. Under the literal standard matrices this is incorrect: for \(s\ge2\), the star is A-integral iff \(s\) is square, S-integral always, and never D- or DQ-integral, as just shown. The \(s=1\) complete graph is integral for all four. This correction does not require adopting any disputed eccentricity convention.

## Two infinite triple-integral families

1. Set \(s=2t-1\). Then \(\Delta_A=(3t-1)^2\) identically, and \(\Delta_S=\Delta_D=z^2\) iff \((17t-11)^2-17z^2=-32\). Seed \(t=5,z=18\), so \(CS(9,5)\) is simultaneously A,S,D integral. Multiply \(x+z\sqrt{17}\), \(x=17t-11\), repeatedly by \(2177+528\sqrt{17}=(33+8\sqrt{17})^2\) of norm 1. Its matrix action preserves \(x\equiv-11\pmod{17}\), all positive coordinates, and grows unboundedly. Therefore infinitely many such \(t,s\).

2. Set \(s=2k+1,t=3k+1\). Then \(\Delta_D=(5k+2)^2\) identically, and \(\Delta_A=\Delta_Q=z^2\) iff \((33k+10)^2-33z^2=-32\). Seed \(k=3,z=19\) gives \(CS(7,10)\), simultaneous A,D,DQ integral. Multiply \(x+z\sqrt{33}\), \(x=33k+10\), repeatedly by \(1057+184\sqrt{33}=(23+4\sqrt{33})^2\) of norm 1, preserving \(x\equiv10\pmod{33}\), positivity and unbounded growth.

No claim of a simultaneous four-matrix noncomplete family. The intersections of all four square conditions remain a different Diophantine problem.

## Formal evidence and priority

[CompleteSplit60.lean](../sims/CompleteSplit60.lean), blob c624b031b30ead89b817049a4ea78d84bdf89c5e, passes strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Four discriminant identities, exact two-way factorization with signed \(x\) and all parity/positivity obligations, the four universal biconditionals, sharp-bound inequalities, both family identities and both Pell norm-preservation identities are formalized. Fourteen named axiom reports, standard axioms only. Quotient reduction, exact counts, congruence preservation and infinite iteration are in prose. Source-specific result is complete at the stated two-block Diophantine level; priority for individual parametrizations and families remains unreviewed, especially earlier integral split/Seidel/distance signless Laplacian literature. No new original count.
