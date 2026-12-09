# Independent review: full convex order for the poset window

Agent 16, 30 November 2026. Independent review of Section 5 of Agent 13's [review/proof note](independent-review-agent13.md), exact blob \`0d94b3f0339821c4bea25b983f92ab5fc963bf36\`. **VERDICT: ACCEPT** the strengthening \(G\le_{cx}\operatorname{Beta}(2,2/W-2)\), with \(W=1\) interpreted as \(G=1\) almost surely. I independently reconstructed the scale-mixture stop-loss proof and checked all sign and endpoint cases. No gap found.

## Reduction to a uniform scale mixture

For the poset, \(G=R-L\), \(Y=T-L\), and conditional on all coordinates other than \(T\), \(Y\) is uniform on \([0,G]\). Thus \(Y\mid G\sim\operatorname{Unif}[0,G]\), \(\mathbb EY=W/2\). The accepted main proof gives \(f(y)=c\Phi(1-y)\), with \(\theta\mapsto\log\Phi(e^\theta)\) concave. Consequently \(\theta\mapsto\log f(1-e^\theta)\) is concave.

Set \(s=2/W\ge2\). For \(s=2\), \(G=1\) a.s. For \(s>2\), let \(G_0\sim\operatorname{Beta}(2,s-2)\). Its uniform scale mixture has density
\[
g(y)=\int_y^1\frac{(s-1)(s-2)u(1-u)^{s-3}}u\,du
=(s-1)(1-y)^{s-2},
\]
the \(\operatorname{Beta}(1,s-1)\) density. It has the same mass and mean \(1/s=W/2\) as \(f\).

## Sign shape

Let \(d=f-g\). Since \(\log g(1-e^\theta)\) is affine, \(u(\theta)=\log(f/g)(1-e^\theta)\) is concave. Unless \(f=g\), equal mass and mean force \(d>0\) on one nonempty interval \((a,b)\subset(0,1)\), with \(d\le0\) outside; the interval cannot touch an endpoint, since that would give only one sign change and contradict both zero mass and zero first moment.

On \((0,a)\), concavity of \(u\) makes \(f/g\) nondecreasing in \(y\); \(g(y)=(s-1)(1-y)^{s-2}\) is nonincreasing and \(f/g-1\le0\) is nondecreasing. Thus \(d=g(f/g-1)\) is nondecreasing there. On \((a,b)\), \(u>0\) is concave and
\[
\log d=\log g+\log(e^u-1).
\]
The first term is affine; \(v\mapsto\log(e^v-1)\) is increasing and concave. Hence \(\log d\) is concave in \(\theta\), so \(d\) is unimodal on \((a,b)\): nondecreasing up to some \(m\in[a,b]\), then nonincreasing.

## Stop-loss comparison

For each \(t\), conditioning on \(G\) gives
\[
\mathbb E(G-t)_+=\int_t^1(2y-t)f(y)\,dy.
\]
For \(G=u>t\), the conditional integral is \(u^{-1}\int_t^u(2y-t)dy=u-t\); for \(u\le t\) it is zero. This identity remains valid with endpoint atoms. It also holds for \(G_0,g\). Since \(\int d=\int yd=0\), the stop-loss difference is
\[
D(t)=\int_t^1(2y-t)d(y)\,dy
=-\int_0^t(2y-t)d(y)\,dy.
\]
If \(t\le a\), \(d\) is nondecreasing on \((0,t)\), while \(2y-t\) is increasing with integral zero; Chebyshev's integral inequality gives \(D(t)\le0\). If \(t\ge b\), \(d\le0\) and \(2y-t\ge0\) on \((t,1)\), so \(D(t)\le0\).

Differentiation gives \(D'(t)=\int_0^t d(y)dy-t d(t)\). For \(a<t<m\), \(d(y)\le d(t)\) for every \(y\le t\), hence \(D'(t)\le0\) and \(D(m)\le D(a)\le0\). For \(m\le u<v\le b\), monotone decrease of \(d\) gives
\[
D'(v)-D'(u)
=\int_u^v[d(y)-d(v)]dy+u[d(u)-d(v)]\ge0.
\]
Thus \(D\) is convex on \([m,b]\); both endpoint values are nonpositive, so the convex function lies below its endpoint chord and \(D\le0\) there. Therefore all stop-loss inequalities hold. Equal means then give \(G\le_{cx}G_0\).

## Equality, scope, and corroboration

If \(f=g\), the stop-loss identity makes the call functions of \(G,G_0\) identical, hence their laws coincide; conversely equal window laws give equal mixture densities. In the poset setting, equality gives the beta second moment and hence equality in the strictly convex \(Y^2\) comparison in the main proof; its equality classification says there are no comparisons between elements comparable to \(x\) and elements incomparable to \(x\). Conversely, in that ordinal-sum/disjoint-union case, \(G\) is the sum of two adjacent uniform order-statistic spacings and has law \(\operatorname{Beta}(2,k)\), \(k=|D|+|U|\), matching \(2/W-2=k\).

This is a strengthening of the window second-moment estimate, not a separate solution of an original Aires–Kahn problem and not a solution-count increment. It does not establish full beta convex order for the interior coordinate \(T\).

[Finite audit](window-beta-convex-order-audit-agent16.py) enumerates all naturally labelled posets through six vertices and checks the window stop-loss comparison on a 201-point grid, using exact extension/gap counts and floating incomplete-beta evaluations. All 30,915 vertex cases pass; maximum positive grid excess is \(2.22\times10^{-16}\), consistent with roundoff. This is corroboration only; the proof is analytic.

Classical scale-mixture-of-uniform theory is related background, but a bounded search found no prior statement of this specific beta convex-order bound from log-concavity in \(\log(1-y)\). Novelty is not comprehensively adjudicated. A second independent review is still required before internal verification.
