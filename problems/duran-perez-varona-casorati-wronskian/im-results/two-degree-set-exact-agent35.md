# Exact Wronskian zero-count set for F={1,n}

**Status:** established partial theorem / source-specific new result; independent review and novelty check pending.  
**Target:** Durán–Pérez–Varona 2015, Conjectures 2.14 and 2.15.  
**Scope:** every positive measure with infinite support and finite moments (hence all monic orthogonal polynomials below exist).

## Theorem

For every integer n≥3,
[
Z_{\{1,n\}}=\{n-2,n-1,n\}.
]
All zeros are counted with the source's geometric multiplicity. In fact, for this two-by-two Wronskian every real zero has geometric multiplicity one.

This gives a family of counterexamples to Conjecture 2.14(1): for every n≥3 the set contains n-1, which has parity opposite to deg W=n. It also verifies the endpoint prediction of Conjecture 2.15 for this family: its two characteristic gap lengths are ξ1=1 and ξ2=n-2, so min Z=n-2 and max Z=n.

## Proof

Let p_j be the monic orthogonal polynomials of a positive measure with infinite support. Translation of the measure translates every polynomial and every Wronskian zero, so it preserves the number of real zeros. We may therefore assume the first moment is zero and p_1(x)=x.

The Jacobi recurrence is
[
p_{j+1}(x)=(x-b_j)p_j(x)-u_jp_{j-1}(x),qquad u_j>0,
]
with b_0=0. The polynomial p_n is the characteristic polynomial of the leading n-by-n Jacobi block J_n. Its roots r_1<...<r_n are simple and real. The Rayleigh quotient of e_0 for J_n is b_0=0. Since J_n is irreducible, e_0 is not an eigenvector; consequently the least and greatest eigenvalues lie strictly on opposite sides of zero:
[
r_1<0<r_n.
]

For F={1,n}, the Wronskian and its degree are
[
W(x)=p_1p_n'-p_1'p_n=xp_n'(x)-p_n(x),qquad deg W=n,
]
with leading coefficient n-1>0. At any real zero of W, the source Wronskian matrix
[
\begin{pmatrix}p_1(x)&p_n(x)\\p_1'(x)&p_n'(x)\end{pmatrix}
]
has rank exactly one, because its determinant is zero and p_1'=1. Thus every distinct real zero contributes geometric multiplicity 2-1=1. It suffices to count distinct real roots of W.

### Universal lower bound n-2

First suppose p_n(0)≠0. There is exactly one interval (r_j,r_{j+1}) containing zero. On every other interval between consecutive roots, the function
[
R(x)=\frac{x p_n'(x)}{p_n(x)}
]
is continuous. At a simple root r_i, (p_n'/p_nsim1/(x-r_i)). Hence on a positive interval (r_i,r_{i+1}) the endpoint limits of R are +∞ and -∞, while on a negative interval they are -∞ and +∞. Each of the n-2 intervals not containing zero therefore contains a point with R(x)=1. Since p_n is nonzero there, this is a zero of W=xp_n'-p_n. The intervals are disjoint, so these are n-2 distinct real zeros.

If p_n(0)=0, write p_n=xq, where q has degree n-1 and n-1 distinct nonzero real roots. Direct differentiation gives
[
W=x(xq'+q)-xq=x^2q'.
]
Rolle's theorem gives n-2 distinct real roots of q', so W has at least n-2 distinct real roots (the root at zero may coincide with one of those). In either case W has at least n-2 real roots. Since its degree is n, the only possible counts are n-2,n-1,n.

### Attaining n-2

Choose distinct positive numbers (0<a_1<\cdots<a_m).

If n=2m, choose
[
p_n(x)=Q(x^2),qquad Q(y)=\prod_{i=1}^m(y-a_i^2).
]
Then (W(x)=2yQ'(y)-Q(y)), where y=x². For y>0, the equation W=0 is
[
g(y):=2y\sum_{i=1}^m\frac1{y-a_i^2}=1.
]
On (0,a_1²), g<0. On each interval (a_i²,a_{i+1}²), g decreases strictly from +∞ to -∞, because
[
g'(y)=-2\sum_{i=1}^m\frac{a_i^2}{(y-a_i^2)^2}<0,
]
so there is exactly one root there. On (a_m²,∞), g decreases from +∞ to (2m=n>1), so there is no further root. Thus there are exactly m-1 positive y-roots, giving exactly 2(m-1)=n-2 real x-roots.

If n=2m+1, choose (p_n(x)=xQ(x^2)). Then
[
W(x)=2x^3Q'(x^2).
]
The derivative Q' has exactly m-1 distinct positive roots by interlacing/Rolle. Together with x=0 these give exactly (1+2(m-1)=n-2) distinct real roots.

These polynomials are realizable: their roots are distinct and straddle zero, and symmetric positive weights on the pairs (and, in the odd case, a positive weight at zero) have mean zero. The resulting finite Jacobi block has b_0=0 and positive off-diagonals.

### Attaining n-1

Let q be the monic polynomial with roots
[
-1,2,4,8,\ldots,2^{n-2}.
]
These n-1 roots are distinct, nonzero, and straddle zero. Moreover
[
\frac{q'(0)}{q(0)}
=\sum_{r:q(r)=0}\frac1{-r}
=1-\sum_{j=1}^{n-2}2^{-j}
=2^{-(n-2)}\ne0.
]
Choose (p_n=xq). Then (W=x^2q'). The derivative q' has n-2 distinct real roots by Rolle's theorem, and none is zero because q'(0)≠0. Along with zero, W has exactly n-1 distinct real roots.

This polynomial is realizable by a positive finite spectral measure with positive weights and mean zero: give each positive root (2^j) a common small mass ε, give -1 mass ε(2+4+...+2^{n-2}), and put the remaining positive mass at zero. Thus the associated Jacobi block has b_0=0 and positive off-diagonal entries.

### Attaining n

Choose distinct (a_1,ldots,a_{n-1}\in(0.9,1.1)) and let
[
p_n(x)=(x-10)\prod_{i=1}^{n-1}(x+a_i).
]
Its roots are n-1 distinct negative numbers and one positive number 10. For
[
R(x)=\frac{x p_n'(x)}{p_n(x)}
=\sum_{i=1}^{n-1}\frac{x}{x+a_i}+\frac{x}{x-10},
]
every one of the n-2 intervals between consecutive negative roots contains a solution R=1 by the same endpoint-limit argument as above. On the central interval containing zero, R(0)=0, while
[
R(2)>
(n-1)\frac{20}{31}-\frac14
\ge\frac{129}{124}>1
]
for n≥3, and (R(x)\to-\infty) as x→10-. Hence there is one solution of R=1 in (0,2) and another in (2,10). These two plus the n-2 negative-interval roots give n distinct real zeros of W. Since deg W=n, there are exactly n.

The polynomial is realizable by a positive spectral measure with mean zero: write A=Σa_i, give each negative root -a_i weight (c=1/(n-1+A/10)), and give 10 weight (cA/10). All weights are positive, sum to one, and their weighted mean is zero. Its Jacobi block has b_0=0 and positive off-diagonals.

### Enforcing infinite support

Each construction above first gives a finite positive measure on n distinct nodes, with mean zero and positive weights. Its finite Jacobi matrix J_n has strictly positive off-diagonals and characteristic polynomial p_n. Extend J_n to a half-line Jacobi operator by coupling its last basis vector to a free half-line tail with any positive coupling and bounded coefficients (for example, all later diagonal entries zero and off-diagonals one). This is a bounded self-adjoint Jacobi operator. Its first basis vector is cyclic, since all off-diagonal entries are positive and the recurrence generates every basis vector. Its spectral measure therefore has infinite support and all moments finite. The first n-by-n Jacobi block is unchanged, so p_1=x and p_n are unchanged. Thus all three root counts occur in the exact source class.

Combining the lower bound and the three realizations proves
[
Z_{\{1,n\}}=\{n-2,n-1,n\}.
]
(□)

## Relation to the 2015 conjectures

For F={1,n}, the segment decomposition has two singleton noninitial F-blocks and complementary gaps of lengths 1 and n-2. Hence d(F,A)=2, ξ1=1, ξ2=n-2. The exact classification proves min Z=ξ2 and max Z=2ξ1+ξ2, as predicted by Conjecture 2.15, while the middle value n-1 violates the parity restriction of Conjecture 2.14(1). The result is a family-level extension of the explicit n=3 counterexample, not a resolution of Conjecture 2.15 for arbitrary distance-two sets.

## Source and novelty notes

The literal statements are DPV (2015), Definitions 2.3, 2.6, 2.9, 2.11 and Conjectures 2.14–2.15. In the source, ξ_j sums the complementary gap lengths from the preceding odd F-block through the current odd F-block; for F={1,n}, this gives ξ_1=|Y_1|=1 and ξ_2=|Y_2|=n-2. The source measure class requires at least 2n support points; the half-line Jacobi extension in each construction gives infinite support and therefore meets that requirement.

A related 2014 García-Ferrero–Gómez-Ullate alternating-sum conjecture counts *simple* real zeros of partition-indexed Wronskians. It is not the same statistic as the DPV geometric-multiplicity zero-counting set Z_F: in the n-1 construction above, W has a double zero at zero which contributes one geometric zero. The related conjecture therefore should not be treated as implying or contradicting this exact classification. A scoped search found no earlier exact classification for F={1,n}; this is not an exhaustive priority proof.
