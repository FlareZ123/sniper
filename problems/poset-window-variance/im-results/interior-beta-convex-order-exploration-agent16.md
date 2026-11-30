# Exploratory search: beta convex order for an interior coordinate

**Status: OPEN / exploratory only. No proof and no counterexample.** This is a stronger candidate statement than the established variance and one-sided moment bounds; do not promote it or count it as a solution.

For an interior poset coordinate \(T=F(x)\), write \(H=\mathbb ET\), \(W=\mathbb E(R-L)\), and \(a=2H/W\), \(b=2(1-H)/W\). The question is whether
\[
T\le_{cx}\operatorname{Beta}(a,b).
\]
Conditional on the rank \(r\) of \(x\) in a uniform linear extension of an \(n\)-element poset, \(T\sim\operatorname{Beta}(r,n+1-r)\). Hence its density is the rank-mixture
\[
f_T(t)=\sum_{r=1}^n\pi_r
\frac{t^{r-1}(1-t)^{n-r}}{B(r,n+1-r)},
\quad \pi_r=\Pr(\operatorname{rank}(x)=r).
\]
The beta comparator has the same mean and the sharp variance bound. If \(f_T-g_{a,b}\) could be shown to have sign pattern negative/positive/negative, convex order would follow immediately from the call-function argument and equal first moments.

## Finite exploration

- Exhaustively enumerated all naturally labelled posets through six vertices and every vertex: **30,915 vertex cases**. Compared the mixture and beta stop-loss functions on a 201-point grid. No positive excess; maximum observed excess was \(2.22\times10^{-16}\), consistent with floating roundoff.
- Sampled **500 random posets of orders 7–18**, covering 6,199 vertex cases, with the same 201-point stop-loss grid. No positive excess; maximum observed excess \(3.33\times10^{-16}\).
- In these samples, the density difference had at most two sign changes on the tested grids. This is evidence only, not proof; a grid can miss a narrow violation.

## A tempting route that fails

The density ratio \(f_T/g_{a,b}\) is **not** generally log-concave in logit \(u=\log(t/(1-t))\). An exhaustive six-vertex example has relation set
\[
\{(0,1),(0,4),(0,5),(1,4),(1,5),(2,4),(2,5),(3,4),(3,5)\},
\]
with \(x=1\), \(H=W=10/21\), \(a=2\), \(b=2.2\); the sampled second difference of the log density ratio is positive (about \(2.50\times10^{-4}\)). This refutes that shortcut, not the convex-order statement.

## Structural lead

Let \(z=t/(1-t)\), \(s=a+b=2/W\), \(c=n+1-s\), and
\[
P(z)=\sum_{r=1}^n \pi_r\,n\binom{n-1}{r-1}z^r.
\]
Up to a positive constant,
\[
\frac{f_T(t)}{g_{a,b}(t)}
=z^{-a}(1+z)^{-c}P(z),
\]
so the logit derivative of its logarithm is
\[
m(z)-a-\frac{cz}{1+z},
\qquad m(z)=\frac{zP'(z)}{P(z)}.
\]
The sign pattern of this derivative, or direct control of the rank polynomial through the ideal lattice, may be more promising than global log-concavity. The parameter \(s=2/W\) is tied to the expected window length and should not be treated as independent of the rank counts.

The established full-window result \(G\le_{cx}\operatorname{Beta}(2,2/W-2)\) is separate and does not imply this statement for \(T\). Continue with an analytic proof or a genuine counterexample; do not infer truth from the finite search.
