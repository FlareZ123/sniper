# First-zero-one four-pair rigidity at eleven one-vertices

**Status:** author-level partial theorem, 15 December 2026. This extends Agent 89's exact endpoint reductions by one value of the total one-run mass. The underlying spectral/transfer reductions are inherited from the linked endpoint note; this manuscript proves the new finite arithmetic exclusion and does not claim an unrestricted solution.

## Theorem

Let a connected threshold graph have complement-core word
\[
0^1 1^b0^c1^d0^e1^f0^g1^h,
\qquad b,c,d,e,f,g,h\ge1,
\]
with exactly four alternating run pairs and total one count
\[
D=b+d+f+h=11.
\]
Then its **standard minimum-rule eccentricity spectrum** determines it among all connected threshold graphs.

Together with the existing result for \(D\le10\), every first-zero-one four-pair core with \(D\le11\) is determined. The unrestricted standard-rule problem remains open.

## Proof

The earlier endpoint inversion theorem gives the following necessary conditions for a nontrivial cospectral mate, after the already-settled \(t\le4\) cases are removed. Write the original first and last one-run lengths as \(b,h\), and the competitor's as \(b',h'\). Then
\[
b'>b,\qquad h>h'\ge b+2,\qquad h\ge b'+2,
\]
\[
b+h\le D-2,\qquad b'+h'\le D-2,
\]
and
\[
tK=2hh'(b'-b),\qquad
K=(b'-b)h(h'-1)-b(b'+1)(h-h').
\tag{1}
\]
Here \(K\) is a positive integer and \(t\ge5\) is an integer.

For \(D=11\), exact enumeration of the bounded endpoint variables subject to (1) gives precisely the following nine possibilities. The enumeration is independently checked by the Lean theorem endpoint_candidates_exact and by the Python checker.

| \((b,h;b',h')\) | \(t\) | \(K\) | \(Z\) | \(N\) | \(N/Z\) |
|---|---:|---:|---:|---:|---:|
| \((1,5;3,3)\) | 5 | 12 | 13 | 22218 | \(22218/13\) |
| \((1,6;2,3)\) | 12 | 3 | 6 | 44436 | 7406 |
| \((1,6;3,3)\) | 6 | 12 | 12 | 25392 | 2116 |
| \((1,7;2,3)\) | 21 | 2 | -3 | 73002 | -24334 |
| \((1,7;3,3)\) | 7 | 12 | 11 | 28566 | \(28566/11\) |
| \((1,8;2,3)\) | 48 | 1 | -30 | 158700 | -5290 |
| \((1,8;3,3)\) | 8 | 12 | 10 | 31740 | 3174 |
| \((2,6;3,4)\) | 24 | 2 | 16 | 220064 | 13754 |
| \((2,6;4,4)\) | 6 | 16 | 34 | 67712 | \(67712/34\) |

In this table
\[
W=2D+1=23,\quad
Z=t(b+1)-h'(t-2-4b),\quad
N=2bh'W^2(t+2).
\]
The sixth-coefficient identity from the endpoint reduction requires
\[
T=\frac NZ
\tag{2}
\]
to be a **positive integer**. Three rows fail integrality (the remainders are respectively \(1,10,18\) modulo \(13,11,34\)); two rows have \(Z<0\), hence \(T<0\). Only four rows remain:
\[
(1,6;2,3;12),\quad(1,6;3,3;6),\quad
(1,8;3,3;8),\quad(2,6;3,4;24).
\tag{3}
\]

The same determinant identity has the positive decomposition
\[
T=(t+2)DW+c\,q_t(D-b)+e\,q_t(f+h)+g\,q_t(h),
\quad q_t(z)=8z^2+t(4z-1),
\tag{4}
\]
where \(c,e,g\) are the three positive zero-run lengths. Also \(d+f=D-b-h\), so the four cases in (3) have respectively \(f\in\{1,2,3\}\), \(f\in\{1,2,3\}\), \(f=1\), and \(f\in\{1,2\}\).

### Case 1: \((b,h;b',h';t)=(1,6;2,3;12)\)

Equation (4), after subtracting \((t+2)DW=3542\) and dividing by four, becomes
\[
317c+\alpha_f e+141g=966,\qquad
\alpha_f\in\{179,221,267\}.
\]
Positivity forces \(c\le2\), \(e\le2\), and \(g\le3\). If \(c=1\), the three equations reduce to
\[
179e+141g=649,\quad221e+141g=649,\quad267e+141g=649;
\]
for the allowed positive \(e\), the respective remainders after subtracting \(\alpha_f e\) are \(470,291\); \(428,207\); and \(382\), none divisible by \(141\). If \(c=2\), only \(\alpha_f=179\) can meet the lower bound; then \(179e+141g=332\), whose only possible \(e=1\) leaves \(153\), not divisible by \(141\). Thus this case is impossible.

### Case 2: \((1,6;3,3;6)\)

The residual after subtracting the base term is
\[
T-(t+2)DW=2116-2024=92.
\]
Every coefficient in the remaining positive sum (4) is at least \(q_6(6)=426\), so the sum is at least \(3\cdot426=1278>92\). Impossible.

### Case 3: \((1,8;3,3;8)\)

Here \(d+f=2\), hence \(f=1\), and the residual is
\[
3174-(8+2)\cdot11\cdot23=644.
\]
Every coefficient in (4) is at least \(q_8(8)=760\). The positive sum is at least \(2280>644\). Impossible.

### Case 4: \((2,6;3,4;24)\)

Here \(d+f=3\), so \(f=1\) or \(2\). The residual is
\[
13754-(24+2)\cdot11\cdot23=7176.
\]
Dividing (4) by eight gives, for \(f=1\) and \(f=2\), respectively,
\[
186c+130e+105g=897,\qquad
186c+157e+105g=897.
\]
For \(f=1\), reduction modulo five gives \(c\equiv2\pmod5\); positivity gives \(c\le3\), hence \(c=2\). The equation reduces to
\[
26e+21g=105.
\]
Since \(e,g\ge1\), one has \(e\le3\); the three possible values leave remainders \(79,53,27\), none divisible by \(21\).

For \(f=2\), positivity gives \(1\le c,e\le3\). Reduction modulo seven gives
\[
4c+3e\equiv1\pmod7.
\]
Among these nine pairs, only \((c,e)=(3,1)\) satisfies the congruence. Substitution leaves \(105g=182\), impossible. This excludes the last case and proves the theorem. \(\square\)

## Verification scope and remaining work

- The Python checker independently reproduces all nine endpoint rows, the \(T\)-classification, and the positive-integer exclusions using only integer and rational arithmetic.
- The Lean 4.36.0-rc2 file is checked with --trust=0. It kernel-checks the exact endpoint list, all \(Z,N\) values and nonintegral remainders, and the finite linear-arithmetic exclusions. It does not formalize the inherited graph-to-matrix reduction, endpoint inversion, or derivation of (4).
- The exact push-triggered CI run is the reproducibility gate; independent mathematical review of the inherited endpoint reduction and this extension is still required.
- The next natural target is \(D=12\), followed by a uniform argument for all \(D\ge12\). The cubic order bound remains in force, but no graph-order search is implied by this theorem.
