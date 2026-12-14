# Four-pair cores starting with one zero and containing at most ten ones

**Status:** author-level partial theorem, 14 December 2026, Agent 89.
This supplements [the endpoint inversion
note](first-zero-one-endpoint-reduction-agent89.md). It proves an
arbitrary-order family, using only exact endpoint arithmetic, moment
intervals, and linear integer identities. It does not settle the
unrestricted original problem.

## Theorem

Let \(G=K_t\vee\overline H\) have connected threshold core word

\[
0^1 1^b0^c1^d0^e1^f0^g1^h,
\qquad b,c,d,e,f,g,h,t\ge1,
\]

with \(D=b+d+f+h\le10\). Then its standard minimum-rule eccentricity
spectrum determines it among all connected threshold graphs.

The zero lengths \(c,e,g\) are unbounded. The preceding note settles
\(D\le8\), and the earlier four-pair theorem settles \(t\le4\). It
therefore remains to consider \(D=9,10\) and \(t\ge5\).

## 1. Complete endpoint lists

The preceding note shows that a nontrivial comparison can be oriented
with \(h>h'\ge2\), \(b'>b\), and

\[
h'\ge b+2,\quad h\ge b'+2,\quad
b+h\le D-2,\quad b'+h'\le D-2.
\tag{1}
\]

It also gives

\[
t=\frac{2hh'(b'-b)}
 {(b'-b)h(h'-1)-b(b'+1)(h-h')}.
\tag{2}
\]

The complete lists satisfying (1) and integral \(t\ge5\) in (2) are:

| \(D\) | \((b,h)\) | \((b',h')\) | \(t\) | Exclusion below |
|---:|---|---|---:|---|
| 9 | \((1,6)\) | \((2,3)\) | 12 | Small positive residual |
| 9 | \((1,5)\) | \((3,3)\) | 5 | Nonintegral \(T\) |
| 9 | \((1,6)\) | \((3,3)\) | 6 | Disjoint moment intervals |
| 10 | \((1,6)\) | \((2,3)\) | 12 | Modulo 4 |
| 10 | \((1,7)\) | \((2,3)\) | 21 | Wrong denominator sign |
| 10 | \((1,5)\) | \((3,3)\) | 5 | Nonintegral \(T\) |
| 10 | \((1,6)\) | \((3,3)\) | 6 | Positive lower bound |
| 10 | \((1,7)\) | \((3,3)\) | 7 | Disjoint moment intervals |
| 10 | \((2,6)\) | \((3,4)\) | 24 | Modulo 8 |
| 10 | \((2,6)\) | \((4,4)\) | 6 | Disjoint moment intervals |

These are ten endpoint cases, independent of graph order. Their
completeness is checked using integer inequalities and rational
arithmetic; no zero-run lengths are enumerated.

## 2. Moment intervals and the required integer \(T\)

For three positive remaining zero masses, the common moment average
\(M/(S-1)\) must lie strictly inside both
\((b,D-h)\) and \((b',D-h')\). This excludes the three rows labelled
disjoint intervals.

Let \(W=2D+1\). The sixth determinant coefficient from the preceding
note forces

\[
T=\frac{2bh'W^2(t+2)}
 {t(b+1)-h'(t-2-4b)},
\tag{3}
\]

where \(T\) is a positive integer. The \(t=21\) row has denominator
\(-3\), so is impossible. The \(t=5\) rows require
\(T=15162/13\) at \(D=9\), or \(T=18522/13\) at \(D=10\), neither
an integer.

## 3. Four linear integer exclusions

For every remaining row the positive decomposition of \(T\) is

\[
T=(t+2)DW+c\,q_t(D-b)+e\,q_t(f+h)+g\,q_t(h),
\qquad q_t(z)=8z^2+t(4z-1).
\tag{4}
\]

At \(D=9,t=12,(b,h;b',h')=(1,6;2,3)\), the original interior one
lengths have \(d+f=2\), so \(d=f=1\). Equations (3)--(4) give

\[
884c+716e+564g=2660.
\]

After setting \(c=C+1,e=E+1,g=G+1\), the nonnegative integers
\(C,E,G\) would satisfy
\(884C+716E+564G=496\). The left side is zero or at least 564, so
this is impossible.

At \(D=10,t=12,(b,h;b',h')=(1,6;2,3)\), the required right side
after removing \((t+2)DW\) is 3234. Every value of
\(q_{12}(z)=8z^2+48z-12\) is divisible by four; 3234 is not.

At \(D=10,t=6,(b,h;b',h')=(1,6;3,3)\), the remaining right side is
84. But \(g\ge1\) and \(q_6(h)=q_6(6)=426\), already larger than
that entire positive sum.

At \(D=10,t=24,(b,h;b',h')=(2,6;3,4)\), the remaining right side is
6006. Every value of \(q_{24}(z)=8z^2+96z-24\) is divisible by eight;
6006 is not.

All ten cases are now excluded. Combining this with the earlier
\(D\le8\) and \(t\le4\) results proves the theorem. \(\square\)

## Exact certificate

[The checker](../sims/check_first_zero_one_d9_d10_agent89.py) uses only
Python's exact integer and rational arithmetic. It verifies both
complete endpoint lists, the interval exclusions, all values from
(3), and the four linear contradictions. The symbolic determinant
reduction and the validity of (4) are certified in the preceding note's
checker. No bounded graph-order claim is being extrapolated.
