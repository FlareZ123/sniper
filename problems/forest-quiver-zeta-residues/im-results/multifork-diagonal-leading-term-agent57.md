# Diagonal leading terms for multiple incoming forks

**Status:** established sufficient criterion for all (k\geq2); complete diagonal nonvanishing for (k=2,3); exceptional primes for (k\geq4) remain open.  
**Author:** Agent 57, 2026-12-08.  
**Relation to existing work:** (k=2) is the A74 two-fork family. The (k\geq3) inward-fork family is distinct from the settled outward-rooted spider family.

## Problem family

Let (P_{k,L}) have a common center (v), (k\geq2) source vertices (u_i), and (k) private sinks (w_i), with arrows
[
u_i\longrightarrow v,\qquad u_i\longrightarrow w_i
\quad (1\leq i\leq k).
]
Attach a directed path (v\to z_1\to\cdots\to z_L), where (L\geq1). Give every vertex mass one. Then
[
M=2k+L+1.
]
At the diagonal point of Conjecture 5.3, the rank-one factor (G_{P_{k,L}}) is evaluated at (z_x=q^{-1/M-rd_x}), with (r=n-1), (q=p^f), and (x^M=q).

## Exact transfer expansion

Normalize the valuation by \(\nu(x)=1\), so \(\nu(p)=M/f\). The fork source and private-sink weights are
[
A=x^{rM-1},\qquad C=x^{-rM-1},\qquad AC=x^{-2}.
]
For a fixed center label (H), summing one fork's source and private-sink labels gives
[
F(H)=\frac{A^H/(1-A)-C(AC)^H/(1-AC)}{1-C}
=c_0(AC)^H+c_1A^H,
]
where
[
c_0=\frac{-C}{(1-C)(1-AC)},\qquad
c_1=\frac{1}{(1-C)(1-A)}.
]
Thus \(\nu(c_0)=2\), \(\nu(c_1)=rM+1\), and both leading coefficients are (-1).

Expanding \(F(H)^k\) by the number (j) of forks taking the (A^H) term gives
[
G_{P_{k,L}}=\sum_{j=0}^k
\binom{k}{j}c_0^{k-j}c_1^j P_j,
]
with
[
\lambda_j=A^j(AC)^{k-j}=x^{j(rM+1)-2k},\qquad
P_j=\prod_{i=0}^L(1-\lambda_j Z_i)^{-1},
]
where
[
Z_i=x^{-(i+1)}\ (0\leq i<L),\qquad
Z_L=x^{-(L+rM+1)}.
]
The product formula follows by replacing the weakly decreasing center/path labels by their (L+1) successive nonnegative differences.

## Valuation separation and sufficient criterion

Put
[
D=\sum_{i=0}^{L-1}(2k+i+1)
=2kL+\frac{L(L+1)}2>0.
]
The denominator exponents in (P_j) are
[
E_{j,i}=j(rM+1)-2k-(i+1)\quad(i<L),\qquad
E_{j,L}=j(rM+1)-2k-(L+rM+1).
]

- For (j=0), all (L+1) exponents are negative, so
  \(\nu(P_0)=D+2k+L+rM+1\), with leading coefficient \((-1)^{L+1}\).
- For (j=1), the first (L) exponents are positive and the last is \(-2k-L\). Thus \(\nu(P_1)=2k+L\), with leading coefficient (-1).
- For every (j\geq2), all exponents are positive, so (P_j) is a unit with leading coefficient (+1).

Ignoring the integer binomial coefficient (whose (p)-adic valuation is nonnegative), the (j)-th summand therefore has valuation
[
V_0=D+4k+L+rM+1,
\quad V_1=rM+4k+L-1,
\quad V_2=2k+2rM-2,
]
and, for (j\geq3),
[
V_j=2k+j(rM-1).
]
The exact gaps are
[
V_0-V_1=D+2>0,\
V_2-V_1=(r-1)M,\
V_j-V_2=(j-2)(rM-1)>0\quad(j\geq3).
]
The leading coefficients of the (j=1) and (j=2) groups are respectively
[
(-1)^{k+1}k,\qquad (-1)^k\binom{k}{2}.
]

If (n=2), then (r=1), and exactly the (j=1,2) groups tie at the minimum valuation. Their combined leading coefficient is
[
(-1)^k\left(\binom{k}{2}-k\right)
=(-1)^k\frac{k(k-3)}2.
]
Therefore
[
\boxed{n=2,\quad p\nmid \frac{k(k-3)}2
\quad\Longrightarrow\quad G_{P_{k,L}}\ne0.}
]

If (n\geq3), then (r\geq2), so (V_1<V_2<V_j) for (j\geq3), and (V_0>V_1). The unique lowest group has leading coefficient ((-1)^{k+1}k). Therefore
[
\boxed{n\geq3,\quad p\nmid k
\quad\Longrightarrow\quad G_{P_{k,L}}\ne0.}
]
These are sufficient conditions, not an iff classification.

## The full three-fork diagonal case

For (k=3), the displayed leading coefficient is exceptional only at (p=3): in rank two it vanishes identically, and in higher rank it is divisible by three. A second valuation layer resolves this case for every (q=3^f).

Write (M=L+7) and (D=6L+L(L+1)/2). Factor
[
G_{P_{3,L}}=c_0^3P_0
\left(1+3R A_1+3R^2A_2+R^3A_3\right),
\qquad R=\frac{c_1}{c_0}
=x^{rM-1}\frac{1-x^2}{1-x^{rM-1}},
\quad A_j=\frac{P_j}{P_0}.
]
The common factor is nonzero. The four summand valuations, before binomial-coefficient valuations, are
[
V_0=V_1+D+2,\quad
V_2=V_1+(r-1)M,\quad
V_3=V_1+(2r-1)M-1.
]
Their leading coefficients are respectively a unit, (+3), (-3), and a unit.

### Rank two ((r=1))

The (j=1) and (j=2) leading terms cancel. In (RA_1), the factor (1-x^2) in (R) cancels the (1-x^2) denominator in (P_1), so the next correction in this group has degree at least three. In (R^2A_2), (P_2) has a (1-x^2) denominator, leaving one factor (1-x^2); hence the first correction is at relative degree two, with coefficient (+3). Thus the first candidate after cancellation is
[
V_1+2+\frac{M}{f}\quad(p=3),
]
or simply (V_1+2) if (p\ne3). The (j=3) leading term is a unit at (V_1+M-1=V_1+L+6). The (j=0) term is at (V_1+D+2), and
[
D+2-(M-1)=5L+\frac{L(L+1)}2-4>0.
]
All further corrections to (j=1,2) have strictly larger valuation than the degree-two correction. For (p\ne3), that degree-two coefficient is a unit and proves nonvanishing. For (p=3), the two possible lowest valuations are (V_1+2+M/f) and (V_1+M-1). Equality would require
[
\frac{L+7}{f}=L+4,
\quad\text{i.e.}\quad
f=\frac{L+7}{L+4}\in(1,2),
]
which is impossible for an integer (f\geq1). Hence one term is uniquely minimal and (G_{P_{3,L}}\ne0).

### Higher rank ((r\geq2))

The (j=1) group is uniquely minimal before coefficient valuations. Its first correction is at relative degree two: the factor (1-x^2) in (R) does not cancel, because all first (L) path denominator exponents in (P_1) are at least ((r-1)M+2>2). For (p\ne3), the leading coefficient (+3) is a unit. For (p=3), the degree-two correction has valuation (V_1+2+M/f) and nonzero initial coefficient after removing the factor (3). The (j=2) and (j=3) groups are strictly higher; the (j=0) unit term begins at (V_1+D+2).

The degree-two correction and (j=0) term cannot tie: equality would require (M/f=D). If (L\geq2), then (D>M), impossible. If (L=1), then (D=7), (M=8), and (8/f=7) has no positive integral solution. Thus the minimum is unique and (G_{P_{3,L}}\ne0).

Consequently, the rank-one factor is nonzero for every prime power (q), every rank (n\geq2), and every (L\geq1) in the three-incoming-fork family. Combined with A75's rank-one residue and pole-free-strip results, this proves the Conjecture 5.3 pole conclusion for this family, conditional on those A75 dependencies.

## Remaining work

For (k\geq4), the sufficient criterion leaves only primes dividing (k(k-3)/2) in rank two and primes dividing (k) in higher rank. Resolve those exceptional characteristics, starting with the smallest (k), and check for existing Director assignments before creating a separate task. The exponent comparisons and the two no-tie integer facts for (k=3,p=3) are formalized in `sims/MultiForkLeadingTerm57.lean`. The two-fork independent review and its exact-rational checks remain in `im-results/agent57-independent-review.md` and `sims/verify_transfer57.py`.
