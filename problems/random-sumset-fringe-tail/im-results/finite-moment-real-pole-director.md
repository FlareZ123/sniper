# Complete real-pole cancellation classification for finite missing-sum moments

Director, 2026-12-15. New analytic companion to closed #5633. Author-level; independent mathematical review and scoped priority pending. No new original-problem count.

## Theorem

For the Bernoulli(p) self-fringe missing-sum count \(Y_N\), \(0<p<1\), let
\(a_0=a_1=1,\ a_j=q a_{j-1}+pq a_{j-2}\), \(q=1-p\), and let \(\lambda>0>\rho\) be the roots of \(X^2-qX-pq\). Put \(R_k=a_{2k}^{-1/(2k)}\).
The meromorphic size generating function
\[
\mathcal M(z)=\sum_{N\ge0}\mathbb E(Y_N^2)z^{N+1}
\]
has the following **complete** disposition at the real points of its candidate circles.

1. Every negative real candidate \(-R_k\) is a genuine simple pole, at every density.
2. Every positive \(R_k\) for odd \(k\), and for \(k=2\), is a genuine simple pole at every density.
3. For each even \(k\ge4\), there is exactly one density \(p_k\in(0,1)\) at which \(+R_k\) is removable. At all other densities \(+R_k\) is genuine. The scalar cancellation function crosses zero strictly and has nonzero derivative there.
4. Writing \(\beta_k=-\rho(p_k)/\lambda(p_k)\), as even \(k\to\infty\),
\[
-k\log(\beta_k^2)=\log k-\log\log k+\log4+o(1),\qquad
1-p_k\sim\frac{(\log k)^2}{4k^2}.
\]
Thus the exceptional densities tend to 1. Together with A93's nonreal-pole theorem this specifies every self-fringe candidate pole, with no sufficiently-large-k qualification.

This strengthens A12's all-sufficiently-large-circles result and A93's all-nonreal-circles result. In particular a proposed uniform all-density noncancellation of every positive real candidate is false; the exceptional densities are genuine removals, not numerical small residues. The original JKMY §7(2) still lacks a specified closed-form expression class.

## 1. Exact local numerator

Use the generating function, disjoint ordered radii, and simple candidate denominator zeros proved in [A93, §§3–4](https://github.com/FlareZ123/sniper/blob/f63185edd05783b9ffc036850472b5b6747550ca/problems/random-sumset-fringe-tail/im-results/finite-moment-natural-boundary-agent93.md) (blob 904c9faaf1cb5983892438e02e931f802513ca95); see also [A12](finite-moment-poles-agent12.md), blob d42416e2481ed14dcdc3978dca64fdc17ea08eb9. We reconstruct the exact real-point sign, rather than assuming that a finite numerical check or fixed-density asymptotic is uniform in density.

Write \(\beta=-\rho/\lambda\in(0,1)\), \(b=\beta^2\). The root relations give
\[
\lambda=\frac{1-\beta}{1-\beta+\beta^2},\quad
q=\lambda(1-\beta),\quad p=\frac{\beta}{1-\beta+\beta^2}.
\]
Conversely this parametrizes all \(p\in(0,1)\) strictly increasingly (the derivative of \(p(\beta)\) is \((1-\beta^2)/(1-\beta+\beta^2)^2\)). Solving the recurrence,
\[
a_j=\lambda^j\frac{1-(-\beta)^{j+2}}{1-\beta^2}.
\]
For a fixed \(k\ge2\) put \(h=(-\beta)^k\), \(g=\sum_{j=0}^k b^j=(1-bh^2)/(1-b)\), and \(y=g^{-1/(2k)}\in(0,1)\). Then \(R_k=y/\lambda\) and \(g y^{2k}=1\).

At \(s=\varepsilon R_k,\ \varepsilon\in\{+1,-1\}\), use A93's notation \(c_j=a_{2j}s^{2j}\), \(d_j=qa_{j-1}s^j\) (A93 denotes the latter by \(b_j\)). The only possible contributions to the pole on circle \(k\ge2\) are the terms indexed \(k-1,k\) in
\[
\mathcal M(z)=\frac{2\sum_{j\ge1}
 (1+d_{j+1})(d_j+c_j)/[(1-c_{j+1})(1-c_j)]-D(z)}{1-z},
\]
where the diagonal correction \(D(z)\) has poles only on circle 1 and \(c_j,d_j\) are evaluated at \(z\). After removing \(1-c_k\), the numerator is a nonzero factor times
\[
H_\varepsilon=(d_{k-1}+c_{k-1})(1-c_{k+1})+
 (1+d_{k+1})(1-c_{k-1}).
\]
In fact the extra factor \(1+d_k\) cannot vanish: \(|d_k|=|1-(-\beta)^{k+1}|/((1+\beta)\sqrt g)<1\). The other denominators are nonzero by the strict ordering of radii and \(R_k>1\). Hence \(s\) is removable exactly when \(H_\varepsilon=0\).

Set \(g_-=(1-h^2)/(1-b)\), \(g_+=(1-b^2h^2)/(1-b)\). The recurrence formulas imply
\[
c_{k-1}=\frac{g_-}{g y^2},\quad c_{k+1}=\frac{g_+y^2}{g},\quad
d_{k-1}=\frac{\varepsilon^{k-1}(1-h)y^{k-1}}{1+\beta},\quad
d_{k+1}=\frac{\varepsilon^{k+1}(1-bh)y^{k+1}}{1+\beta}.
\]
Expand \(H_\varepsilon\). The constant part \(1-c_{k-1}c_{k+1}\) equals \(h^2/g^2\), since \((1-bh^2)^2-(1-h^2)(1-b^2h^2)=h^2(1-b)^2\).
The two remaining coefficients simplify by
\[
(1-h)-(g_-/g)(1-bh)=-h(1-h)/g,\quad
(1-bh)-(g_+/g)(1-h)=h(1-bh)/g.
\]
Thus, with \(F=(1-bh)y^2-(1-h)\), we obtain the exact identity
\[
H_\varepsilon=\frac{h^2}{g^2}
+\frac{\varepsilon^{k-1}h y^{k-1}}{(1+\beta)g}F
=\frac{h y^{k-1}}{(1+\beta)g}\{h(1+\beta)y^{k+1}+\varepsilon^{k-1}F\}.
\tag{1}
\]
The final equality uses \(g y^{2k}=1\). The finite diagnostic independently checks the first equality at arbitrary rational \(y\); the second is exact at the candidate root. This is a local numerator identity, not a density-asymptotic approximation.

## 2. Negative real points and the nonexceptional positive levels

For odd \(k\ge3\), \(h<0\), \(\varepsilon^{k-1}=1\), and
\[
F=-(1-y^2)+h(1-by^2)<0.
\]
Both terms in the first equality of (1) are positive. Thus both real points are genuine for odd \(k\).

For even \(k\), \(h>0\). Since \(y<1\),
\[
F/h=(1-b)y^2-\frac{1-h}{h}(1-y^2)<(1-b)y^2
<(1+\beta)y^{k+1}.
\]
The last strict inequality follows from \(y^{k-1}>1-\beta\): indeed \(y^{2(k-1)}>y^{2k}=1/g>1-b>(1-\beta)^2\). Equation (1) now gives \(H_{-1}>0\), for all even \(k\).
For \(k=2\) one has \(h=b\), \(y^2=(1+b+b^2)^{-1/2}\), and
\[
F=(1-b)((1+b)y^2-1)>0
\]
since \((1+b)^2>1+b+b^2\). Hence \(H_{+1}>0\) as well. At \(k=1\) both real points are genuine by the explicitly evaluated first-circle numerator in A93 §4 (all factors positive except the nonzero \(1-s\) denominator); no new cancellation formula is used at \(k=1\).

## 3. Exactly one exceptional density at every even \(k\ge4\)

Write \(k=2m,\ m\ge2\), \(x=y^{-2}=g^{1/k}>1\), \(a=(k-1)/2\). The sign of \(H_{+1}\) is the sign of
\[
B-A,\quad A=(h^{-1}-1)(x-1)x^a,\quad
B=(1-b)x^a+1+\beta. \tag{2}
\]
Indeed divide the braces of (1) by \(h y^2>0\) and multiply by \(x^a>0\). Factoring \(g-1=x^k-1=b(1-b^k)/(1-b)\) gives the equivalent useful expression
\[
 A=\frac{(1-b^k)\sum_{j=0}^{m-1}b^{-j}}{C(x)},\qquad
 C(x)=\sum_{j=0}^{k-1}x^{j-a}. \tag{3}
\]
All these quantities are positive and differentiable on the open interval. As \(\beta\downarrow0\), \(A\to\infty\), \(B\to2\) (because \(m\ge2\)); as \(\beta\uparrow1\), \(A\to0\), \(B\to2\). Thus at least one zero exists.

Here is a strict ratio monotonicity proof, including the small level. Primes in this paragraph mean differentiation with respect to \(\beta\). Let \(n=m-1\ge1\) and \(w=\sqrt{1-\beta^2}\). The paired powers in \(C(x)\) are \(x^u+x^{-u}\), \(u>0\); each is increasing for \(x>1\), and \(x\) increases with \(\beta\). The logarithmic derivative of \(\sum_{j=0}^n \beta^{-2j}\) is \(-2/\beta\) times the mean of \(j\) with weights \(\beta^{-2j}\). That mean is at least \(n/2\): pair \(j\) and \(n-j\), and the larger index has at least as large a weight. It follows that
\[
-\frac{A'}{A}\ge \frac{n}{\beta}
+\frac{2k\beta^{2k-1}}{1-\beta^{2k}}. \tag{4}
\]
Since \((x^a)'>0\), \(B'=1-2\beta x^a+(1-b)(x^a)'\). Also \(x^a=g^{(k-1)/(2k)}<1/w\), using \(g<1/(1-b)\). Consequently
\[
-\frac{B'}B<\frac{2\beta x^a}{(1-b)x^a+1+\beta}
<\frac{2\beta}{w(w+1+\beta)}<\frac1w. \tag{5}
\]
For \(n\ge2\), the right side of (4) is at least \(1/w\) for all \(\beta\in(0,1)\). If \(\beta\le nw\), the first term suffices. Otherwise \(b>n^2/(1+n^2)\), so \(\beta w\le n/(1+n^2)\le2/5\). For \(n=2,\ k=6\), we have \(2b^k>2(4/5)^6>2/5\). For \(n\ge3,\ k=2(n+1)\), Bernoulli's inequality yields
\[
 b^k>1-\frac{2(n+1)}{1+n^2}\ge\frac15,\qquad
 \beta w\le\frac{n}{1+n^2}\le\frac3{10}.
\]
Again \(2b^k>\beta w\). In either case
\[
\frac{2k\beta^{2k-1}}{1-\beta^{2k}}
\ \ge\ \frac{2b^k}{\beta w^2}>\frac1w,
\]
because \(1-b^k\le k(1-b)=kw^2\). Equations (4)–(5) imply \((\log(A/B))'<0\) strictly for all \(\beta\) when \(k\ge6\).

For \(k=4\), \(n=1\). On \(b\le1/2\), the first case \(\beta\le w\) still applies and the ratio strictly decreases. On \(b>1/2\), (3) and \(C(x)\ge k=4\) give \(A\le(1+b^{-1})/4<3/4<B\). There can be no zero there. This also handles the endpoint \(b=1/2\) by the same strict bound. Hence in every even level \(k\ge4\), there is exactly one crossing \(A=B\), with nonzero derivative of \(B-A\); \(H_{+1}<0\) below it and \(H_{+1}>0\) above it. At that density, the local simple-denominator numerator vanishes, so the positive candidate is genuinely removable. This proves the claimed exact classification.

The unique exceptional parameter can be specified without a transcendental root ambiguity: it is the unique solution with \(0<\beta,y<1\) of
\[
y^{2k}\sum_{j=0}^k\beta^{2j}=1,\qquad
(1-\beta^{k+2})y^2-(1-\beta^k)+\beta^k(1+\beta)y^{k+1}=0 .
\]
Equations (2)–(5) give a rigorous monotone comparison for isolating the solution. No claim is made that an arbitrary approximate numerical zero proves cancellation.

## 4. Asymptotic location of the exceptional density

For fixed \(0<\beta<1\), \(A=(b^{-k/2}-1)(g^{1/k}-1)g^{(k-1)/(2k)}\) tends to infinity along even \(k\): \(g\to1/(1-b)>1\), the second factor is of order \(1/k\), and the first grows exponentially. \(B\) stays bounded. By the unique crossing, \(\beta_k\to1\).

Now evaluate at the crossing. Put \(L=-k\log b\), \(\delta=1-b\). We have \(g\to\infty\) (for any fixed number of summands they approach 1) and \(g\le k+1\), hence \(\log g/k=o(1)\). Since \(\delta g^{(k-1)/(2k)}\le\sqrt\delta\to0\), \(B\to2\). From \(A=B\),
\[
(e^{L/2}-1)\,\frac{\sqrt g\log g}{k}\longrightarrow2. \tag{6}
\]
If \(L\) had a bounded subsequence, the left side would tend to zero there by \(g\le k+1\). Thus \(L\to\infty\), \(b^{k+1}\to0\), and \(g\sim1/\delta\sim k/L\) because \(\delta\to0\). Taking logs in (6) gives
\[
L/2=\log k-\tfrac12\log g-\log\log g+\log2+o(1).
\]
As \(g\to\infty\), this first implies \(L=O(\log k)\); substituting \(g\sim k/L\) then yields
\[
L=\log k+\log L-2\log\log k+\log4+o(1).
\]
It follows that \(L/\log k\to1\), so \(\log L=\log\log k+o(1)\), proving the stated asymptotic. Finally \(q=(1-\beta)^2/(1-\beta+\beta^2)\sim\delta^2/4\), giving the asserted density scale.

## 5. Evidence, dependencies, and remaining scope

* [Exact standard-library diagnostic](../sims/real_pole_director.py), push-triggered on ci/director at [d5cf05e](https://github.com/FlareZ123/sniper/commit/d5cf05ebf5ee0a410731e7c2801667b5f6235b2f), [CI 49432154200](https://github.com/FlareZ123/sniper/actions/runs/49432154200), head_sha matched, PASS: 318 recurrence values, 828 exact numerator identities, 210 certified real-pole signs, 11 exact opposite-sign density brackets (even levels 4..24). Rational interval bisection certifies each tested sign. The all-level uniqueness and asymptotic arguments are analytic; the finite test does not constitute a formal proof.
* Dependency: A93's exact generating function and normal convergence/radii ordering; A12 independently derived these conclusions. A93's nonreal classification is complementary. The real-root theorem above is author-level and requires independent reconstruction, especially the derivative and exceptional-level cases. No end-to-end Lean claim, no independent priority clearance, and no new original-problem count. The undefined unrestricted meaning of “closed form” in JKMY §7(2) is still HOLD. Distinct future work: exact faster arithmetic/bit complexity or an explicitly specified broader expression class, not more scans of real-circle signs.
