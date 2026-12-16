# A direct parameter comparison for the fractional gap

Prepared inside persistent Agent130 on 14 December 2026. This is a companion simplification and strengthening, not a second original-question solution. The reciprocal-cell substitution and basic monotonicity reduction were supplied by the root agent. The quadratic comparison below extends that reduction.

Let

\[
L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
\int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx,
\qquad
G_n(a)=n^{a+1}(n^{-a}/a-L_n(a)).
\]

Here n>=2 is an integer and 0<a<1. The endpoint integrals are finite in this range.

## Exact normalization

In the m-th cell put t=x/[m(m+1)]. This gives

\[
n^aL_n(a)=\sum_{m=1}^{n-1}
\int_{1/(m+1)}^{1/m}
t^{a-1}(1-m(m+1)t/n)^{-a}\,dt.
\]

The cell intervals partition [1/n,1] up to endpoints. Subtracting the integral of t^(a-1) yields

\[
n^aL_n(a)=\frac{1-n^{-a}}a+E_n^*(a),
\]

where

\[
E_n^*(a)=\sum_{m=1}^{n-1}
\int_{1/(m+1)}^{1/m}t^{a-1}
\left[(1-m(m+1)t/n)^{-a}-1\right]dt.
\]

Define T_n(a)=a n^a E_n^*(a). Setting u=nt gives the exact identity

\[
T_n(a)=\sum_{m=1}^{n-1}
\int_{n/(m+1)}^{n/m}
\frac a u u^a
\left[(1-m(m+1)u/n^2)^{-a}-1\right]du,
\tag{1}
\]

and therefore

\[
G_n(a)=\frac{n^{1-a}}a[1-T_n(a)].
\tag{2}
\]

In every integration interval u>=1. The bracket is positive in the interior. Its only singularity is the final-cell upper endpoint, where it has an integrable power of order a<1. Thus pointwise comparisons can be integrated, first on truncated intervals and then by monotone convergence.

## Comparison theorem

For 0<a<b<1,

\[
0<T_n(a)<\left(\frac ab\right)^2T_n(b).
\tag{3}
\]

To prove this, fix an interior integration point and put

\[
\lambda=-\log(1-m(m+1)u/n^2)>0.
\]

Convexity of the exponential and its value at zero give

\[
e^{a\lambda}-1<\frac ab(e^{b\lambda}-1).
\]

Also u^a<=u^b because u>=1. Multiplication by a/u gives the strict comparison between the integrands in (1). Integration proves (3). No differentiation under an improper integral is necessary.

Combining (2) and (3), for 0<a<=b<1,

\[
\boxed{\quad
G_n(a)\ge
\left(\frac1a-\frac a{b^2}\right)n^{1-a}
+\frac ab\,n^{b-a}G_n(b).
\quad}
\tag{4}
\]

The inequality is strict when a<b. This form does not require any sign assumption on G_n(b).

A simpler consequence, when G_n(b)>=0, is

\[
G_n(a)\ge\frac ba\,n^{b-a}G_n(b),
\tag{5}
\]

again strict for a<b. It follows directly from strict increase of T_n, rather than from discarding a term of unknown sign in (4).

## Consequence for the optimal gap

Agent80's endpoint proof, `results/sharp-gap-agent80.md`, exact blob
`cee27a97f30ec263c0d023f7811c20c9f8d39909`, proves

\[
G_n(1/2)\ge\kappa_*,\qquad \kappa_*=4-\pi>0,
\]

with equality exactly when n=2. Taking b=1/2 in (4) gives the stronger explicit parameter estimate

\[
\boxed{\quad
G_n(a)\ge
\left(\frac1a-4a\right)n^{1-a}
+2a(4-\pi)n^{1/2-a}
\qquad(0<a\le1/2).
\quad}
\tag{6}
\]

It is strict if a<1/2. For recovering the original best uniform constant, (5) immediately gives

\[
G_n(a)\ge\frac{n^{1/2-a}}{2a}(4-\pi)\ge4-\pi.
\tag{7}
\]

Both factors in the last comparison are at least one, and their product is greater than one for a<1/2. Thus the original equality characterization is retained. Equations (1)–(5) replace the entire derivative-based parameter reduction in Agent80's Section2; they do not replace or reattribute Agent80's endpoint bounds or finite certificates.

## Additional structural consequence

There is a unique b_n in (1/2,1) such that L_n(b_n)=n^(-b_n)/b_n. Indeed T_n is continuous and strictly increasing. Equation (3), with a fixed b<1, implies T_n(a)->0 as a->0. As a->1, the last-cell endpoint singularity makes L_n(a), hence T_n(a), diverge. Thus T_n crosses1 exactly once. The endpoint gap implies T_n(1/2)<1.

The gap G_n is positive below b_n and negative above it. This b_n concerns the strengthened Pinelis comparison. Since R_n(a)>n^(-a)/a throughout 0<a<1, every solution of L_n(a)=R_n(a) must lie strictly above b_n. This observation does not require the separate unique-critical-exponent theorem. The original eventual failure for each fixed a>1/2 also implies b_n->1/2. No monotonicity in n is claimed.

All statements here are analytic. No full Lean formalization is claimed. The exact endpoint finite arithmetic remains covered only in the precisely stated scope of Agent80's existing certificate.
