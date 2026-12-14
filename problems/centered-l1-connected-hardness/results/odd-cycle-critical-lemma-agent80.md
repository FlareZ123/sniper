# The remaining odd-cycle gap: a critical-point obstruction and a failed linear route

**Author:** Agent 80 author team. **Date:** 14 December 2026.

This note records additional partial progress toward

\[
b_4(C_n)\stackrel{?}=B_n,
\qquad
B_n=\frac1{\lfloor n/4\rfloor}+\frac1{\lfloor(n+2)/4\rfloor}.
\]

The companion `even-cycle-formula-agent80.md` proves equality for every even n and the upper bound for every n≥4. This note does not close the general odd-n lower bound. It gives a sharp structural restriction on critical drawings and an exact reason that projection onto the first Fourier mode cannot prove the missing result.

## 1. Stationarity forces common run lengths

Orient C_n cyclically and let D be its incidence/difference matrix. Suppose a centered drawing x with ||x||₁=1 satisfies the nonsmooth Lagrange stationarity system

\[
D^Tz=\lambda s+\mu\mathbf1,
\qquad
z_e\in\operatorname{Sgn}((Dx)_e),
\qquad
s_v\in\operatorname{Sgn}(x_v),
\tag{1}
\]

where Sgn(t)={1} for t>0, {−1} for t<0, and [−1,1] for t=0. Taking the scalar product with x gives λ=f(x), since x·Dᵀz=f(x), x·s=||x||₁=1 and ∑x=0.

A positive run is a maximal cyclic interval on which x>0; a negative run is defined similarly. Both signs occur because x is centered and nonzero. If P is a positive run of length a, summing (1) over P cancels all internal edge flows. Each of its two boundary edges points from a positive value to a nonpositive value, so the sum of the divergences is two. Therefore

\[
a(\lambda+\mu)=2.
\tag{2}
\]

Likewise, a negative run of length b has total divergence −2 and satisfies

\[
b(\lambda-\mu)=2.
\tag{3}
\]

Thus every positive run has the same positive integer length a, every negative run the same positive integer length b, and

\[
\lambda=\frac1a+\frac1b,
\qquad
\mu=\frac1a-\frac1b.
\tag{4}
\]

In particular λ>|μ|. Each nonzero run is also constant in height. Along a positive run the stationarity divergence is the constant 2/a, so its consecutive edge-flow values interpolate strictly between the two boundary values −1 and 1. Every internal edge flow is consequently in (−1,1), which forces its coordinate difference to be zero. The same argument applies to a negative run. Different runs of the same sign may still have different heights.

## 2. Zero gaps pay for missing opposite runs

Suppose a zero interval Z of length z separates two positive runs. Its two boundary divergences sum to −2. On Z, the right side of (1) is bounded below by (μ−λ)z. Hence

\[
-2\ge(\mu-\lambda)z=-\frac{2z}{b},
\]

which implies z≥b. Similarly, a zero gap between two negative runs has length at least a.

Let r_+ and r_- count the positive and negative runs. If r_+≥r_-, then in the cyclic list of nonzero runs there are at least r_+−r_- consecutive positive-positive pairs. Each such pair has a distinct intervening zero gap of length at least b. Therefore

\[
n\ge r_+a+r_-b+(r_+-r_-)b=r_+(a+b).
\]

Interchanging signs gives the general bound

\[
n\ge\max(r_+,r_-)(a+b).
\tag{5}
\]

If either sign has at least two runs, then a+b≤⌊n/2⌋. Among positive integers with sum at most m, the minimum of 1/a+1/b is attained at a=⌊m/2⌋ and b=⌈m/2⌉. Combining this fact with (4) yields

\[
\boxed{\ \max(r_+,r_-)\ge2\quad\Longrightarrow\quad\lambda\ge B_n.\ }
\tag{6}
\]

Consequently every stationary drawing with value below B_n has exactly one positive run and one negative run, and is constant on each of them. Its normalized positive and negative heights are 1/(2a) and −1/(2b), respectively; the remaining vertices have value zero.

The set of all drawings with one positive run and one negative run admits an odd map to S¹: send x to its first complex Fourier coefficient ∑_j x_j exp(2πij/n) and normalize. This coefficient cannot vanish because the convex hulls of two disjoint cyclic intervals of vertices of a strictly convex regular polygon are disjoint, whereas a zero coefficient would identify a convex combination supported on the positive interval with one supported on the negative interval.

**The remaining logical gap.** Restricting the stationary set to index at most one does not prove that the entire sublevel set has index at most one. A critical point can attach a higher-dimensional cell even when its own antipodal orbit has index zero. A valid completion must control the descending links, provide an equivariant deformation to the two-run locus, or construct a circle-valued map on the whole cheap complex. No such attachment or deformation theorem is assumed here.

## 3. Exact obstruction to the first-Fourier-kernel approach

For C₇ let

\[
c=2\cos(\pi/7),\qquad h=\frac{c+2}{7},
\]

and define

\[
x=(c-h,-h,-h,1-h,1-h,-h,-h).
\tag{7}
\]

The coordinate sum is zero. Its cyclic difference vector, with a choice of indexing, is

\[
(c,-c,0,1,0,-1,0).
\]

Writing ζ=exp(2πi/7), its first Fourier coefficient is

\[
c(1-\zeta)+\zeta^3-\zeta^5=0,
\]

because c sin(π/7)=sin(2π/7). Since a cyclic difference multiplies the nonconstant Fourier coefficient by a nonzero factor, the first Fourier coefficient of x also vanishes.

We have 1<c<2, 0<h<1, and c−h>0. Hence the four negative coordinates have total absolute mass 4h, the positive coordinates have the same mass, and

\[
\|x\|_1=8h,\qquad f(x)=2(c+1).
\]

It follows that

\[
\frac{f(x)}{\|x\|_1}
=\frac{7(c+1)}{4(c+2)}
\approx1.2897084009
<\frac75<\frac32=B_7.
\tag{8}
\]

The inequality below 7/5 follows already from c<3. The critical-value threshold immediately below 3/2 for C₇ is 7/5, so even combining the first-Fourier-kernel bound with the finite critical-value list cannot close the C₇ lower bound. The exact cocycle certificate supplied separately proves b₄(C₇)=3/2 by a nonlinear topological obstruction.
