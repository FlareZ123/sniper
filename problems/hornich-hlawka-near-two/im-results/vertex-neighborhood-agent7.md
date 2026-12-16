# Full four-ball neighborhoods of the six octahedron vertices

Agent 7. Analytic candidate theorem, independent review requested. Together with the face and mixed-edge results this excludes all boundary accumulation of weighted four-ball violations at the proposed sharp exponent.

## Theorem

Fix \(\sqrt2<q<2\), \(p=q/(q-1)\). There is a relative neighborhood of every permutation of \((1/2,1/2,0,0)\) in the four-weight probability simplex such that \(H_q(\lambda)\le1\) throughout its intersection with \(\max_i\lambda_i\le1/2\). The neighborhood can be chosen uniformly over compact \(q\)-subintervals of \((\sqrt2,2)\). In particular this covers \(q_0=\log_2 3>\sqrt2\).

More precisely, let the two large weights be
\[
\lambda_0=(1-\delta+\delta\xi)/2,\quad
\lambda_1=(1-\delta-\delta\xi)/2,\qquad
\lambda_2=\delta(1+\eta)/2,\quad
\lambda_3=\delta(1-\eta)/2,
\]
where \(0<\delta\ll1,\ 0\le\xi\le1,\ -1\le\eta\le1\). (The two large indices can be swapped to ensure \(\xi\ge0\), preserving signed-permutation symmetry.) There is \(c_0(q)>0\) such that these coefficients give a scalar diagonal certificate for all sufficiently small \(\delta\), uniformly over \(\xi,\eta\):
\[
\sigma=c_0\delta^p(1-\xi^2)(1-\eta^2),\qquad
\alpha_1=\delta-\sigma,\quad
\alpha_2=\frac{1-\delta+\sigma-\delta\xi\eta}{2},\quad
\alpha_3=\frac{1-\delta+\sigma+\delta\xi\eta}{2}. \tag{1}
\]
They are nonnegative and sum to one. The \(\delta^p\) redistribution absorbs the singular light-pair contribution near a zero scalar coordinate and vanishes on the zero and major faces.

## 1. Exact decomposition

Write \(f(s)=|s|^q\), \(\phi(s)=\operatorname{sgn}(s)|s|^{q-1}\), using the even-parity half-sum sign convention of [scalar reduction](pair-symmetric-four-ball-agent7.md). A scalar row has coordinates \(u=(x,m+n,m-n)\); the heavy pair of centers is \(x/2\pm m\), and the light pair is \(-x/2\pm n\). Parameterize the common center by \(x/2+k\). The cost is \(C(k)=C_H(k)+\delta C_L(k)\), with
\[
C_H(k)=\lambda_0 f(m-k)+\lambda_1 f(m+k),\qquad
C_L(k)=\theta f(x+k-n)+(1-\theta)f(x+k+n),\quad
\theta=(1+\eta)/2.
\]
Let \(F=\min_k C(k)\), and \(k_0=\eta n\). The certificate gap \(G=\sum_j\alpha_j f(u_j)-F\) satisfies the exact identity
\[
G=J_H-\delta J_L+\sigma B+I,\tag{2}
\]
where
\[
\begin{aligned}
J_H&=\theta C_H(n)+(1-\theta)C_H(-n)-C_H(k_0),\\
J_L&=C_L(k_0)-f(x),\\
B&=(f(m+n)+f(m-n))/2-f(x),\\
I&=C(k_0)-\min_k C(k)\ge0 .
\end{aligned}
\]
Indeed the weighted mean of the light arguments at \(k_0\) is \(x\), and the weighted heavy endpoint cost has coefficients \((1-\delta\mp\delta\xi\eta)/2\) on \(f(m\pm n)\). Both Jensen gaps are nonnegative. At \(|\eta|=1\) they vanish and \(\sigma=0\), proving the certificate.

## 2. Estimates

By homogeneity normalize \(\max(|x|,|m|,|n|)=1\), and take \(\delta\le1/2\). Put \(M=|m|+|n|\). For \(n\ne0\),
\[
J_H\ge c(1-\eta^2)n^2 M^{q-2}. \tag{3}
\]
Here and below \(c,C\) are positive constants depending on fixed \(q\), not necessarily equal at different appearances. In fact \(f''(s)=q(q-1)|s|^{q-2}\ge q(q-1)M^{q-2}\) on the heavy argument intervals, away from zero; the bound holds across zero by integration. Apply the strong convexity Jensen estimate with endpoint separation \(2|n|\) and weights \(\theta,1-\theta\), then sum with \(\lambda_0+\lambda_1\ge1/2\). Interpret the bound as zero at \(n=0\).

Globally, \(f'=q\phi\) is \((q-1)\)-Hölder, yielding
\[
0\le J_L\le C(1-\eta^2)|n|^q. \tag{4}
\]
Indeed Taylor remainders about \(x\) are bounded by \(C|h|^q\), the linear terms cancel, and
\[
\theta|1-\eta|^q+(1-\theta)|1+\eta|^q
=\tfrac12(1-\eta^2)((1-\eta)^{q-1}+(1+\eta)^{q-1}).
\]
If \(|x|\ge b>0\) and \(|n|\) sufficiently small depending on \(b\), the Taylor remainder is quadratic and \(J_L\le C_b(1-\eta^2)n^2\).

Write \(D=C'(k_0)\), \(B_0=|\phi(x)-\xi\phi(m)|\), \(D_0=q\delta(\phi(x)-\xi\phi(m))\) (the derivative at \(n=k_0=0\)). If \(|x|\ge b>0\) and \(|n|\) sufficiently small,
\[
|D-D_0|\le C_b |n| M^{q-2}. \tag{5}
\]
For the heavy part, \(|\phi(m\pm k_0)-\phi(m)|\le C|n|M^{q-2}\): for \(|m|\ge2|n|\) use the mean-value theorem, otherwise global Hölder continuity and \(M\le3|n|\). For the light part smoothness away from zero gives \(C_b\delta |n|\), absorbed because \(M\le2\). Interpret the right side as zero at \(n=0\).

The global Hölder bound on \(C'\) gives, by testing a displacement of sign opposite to \(D\) and size a sufficiently small constant times \(|D|^{1/(q-1)}\),
\[
I\ge c|D|^p. \tag{6}
\]
The constant is uniform because the cost weights sum to one. If both \(|x|,|m|\) are bounded below and \(n,\delta\to0\), we have \(D\to0\), and the residual arguments stay away from zero for a fixed sufficiently small center displacement. A bounded second derivative then gives the stronger \(I\ge c_b |D|^2\) by testing a displacement \(-D/K_b\).

## 3. Compact contradiction

Suppose there were violating rows with \(\delta\to0\). Normalize as above, and pass to converging \(x,m,n,\xi,\eta\). At the limiting vertex, the minimized cost is \(f(m)\), the target is \((f(m+n)+f(m-n))/2\), and their gap is strictly positive unless \(n=0\) by strict convexity. Continuity of the minimum follows by restricting its center to the interval spanned by the four scalar centers. Hence necessarily \(n\to0\); at least one of the limiting \(|x|,|m|\) equals one.

First suppose \(|x|\) has a positive limit. By the smooth light-gap estimate and (3), for all late rows
\[
J_H-\delta J_L\ge\tfrac12J_H.
\tag{7}
\]
Either \(|D|\ge q\delta B_0/2\), or (5) implies \(|n|M^{q-2}\ge c_b\delta B_0\). Combining (3),(6), and
\[
n^2M^{q-2}\ge (|n|M^{q-2})^p
\]
(the ratio is \((M/|n|)^{p-2}\ge1\) because \((p-1)(2-q)=p-2\)), gives
\[
\tfrac12J_H+I\ge c_b(1-\eta^2)\delta^p B_0^p. \tag{8}
\]
If both \(|x|,|m|\) have positive limits, all residuals are smooth, and the same dichotomy using \(I\ge c_bD^2\) yields instead
\[
\tfrac12J_H+I\ge c_b(1-\eta^2)\delta^2 B_0^2. \tag{9}
\]
Here (5) is simply bounded by \(C_b|n|\).

If \(B\ge0\), no correction needs absorbing. Otherwise convexity gives \(-B\le f(x)-f(m)\), hence \(|x|>|m|\). When both limiting coordinates are nonzero,
\[
(1-\xi^2)(-B)\le C_b B_0^2:
\]
indeed \(B_0\ge |x|^{q-1}-\xi|m|^{q-1}\ge c_b((|x|-|m|)+(1-\xi))\), while \(f(x)-f(m)\le q(|x|-|m|)\) on the normalized interval. Multiply the nonnegative factors and use their quadratic bound. Since \(p>2\), the correction is absorbed by (9) for all sufficiently late rows, for any fixed \(c_0\).

If instead \(|m|\to0\), then \(|x|\to1\), so \(B_0\ge1/2\) eventually. The constants in (8) are uniform on \(|x|\ge1/2,\ |n|\) sufficiently small, independently of \(m\), and \((-B)_+\le1\). Choose once and for all \(c_0\le c_{1/2}2^{-p-1}\) in (8), also \(c_0\le1/4\). It absorbs the correction in this case. This choice is independent of the violating sequence.

Finally suppose \(x\to0\), \(|m|\to1\). Then \(B\ge1/2\) for late rows. Equations (3),(4) give
\[
J_H-\delta J_L\ge(1-\eta^2)(c n^2-C\delta |n|^q)
\ge-C'(1-\eta^2)\delta^{2/(2-q)}. \tag{10}
\]
The last estimate follows by minimizing the displayed quadratic-minus-power expression in \(|n|\ge0\). The exponent \(s=2/(2-q)\) satisfies \(s>p\) precisely when \(q^2>2\).

If \(\xi\le1/2\), then \(\sigma B\ge(3c_0/8)(1-\eta^2)\delta^p\), absorbing (10) as \(\delta\to0\). If \(\xi>1/2\), a violation requires \(c n^2<C\delta|n|^q\) since correction and improvement are nonnegative. Thus \(0<|n|\le C''\delta^{1/(2-q)}=o(\delta)\). The heavy part of \(D-D_0\) is \(O(|n|)\) by smoothness near \(|m|=1\), and the light part \(O(\delta |n|^{q-1})\) by Hölder continuity. Hence \(D-D_0=o(\delta)\). Since \(B_0\ge c>0\) when \(\xi>1/2,\ x\to0,\ |m|\to1\), we get \(|D|\ge c'\delta\), so (6) gives \(I\ge c''\delta^p\), absorbing (10). All possible limits are contradicted.

For the single chosen \(c_0>0\), a uniform positive \(\delta\)-neighborhood therefore contains no violating row. Nonnegativity of (1) follows for sufficiently small \(\delta\) from \(c_0\le1/4,\ p>2,\ |\xi\eta|\le1\). Uniformity on compact \(q\)-subintervals follows by the same sequential contradiction: the elementary estimates have uniform constants, and the exponent gaps \(p-2,\ 2/(2-q)-p,\ 1/(2-q)-1\) are bounded below.

## 4. Complete boundary reduction

Summing the scalar certificate over coordinates proves the dimension-free four-ball bound. By permutations all six vertices are covered, with no restriction on the ratios of the small weights or the major-weight defects. Together with [full-support major-facet neighborhoods](major-facet-interior-neighborhood-agent7.md), [uniform positive zero-facet gradient closure](uniform-exponent-gradient-agent7.md) and its inward compact-measure transfer, and [nonvertex mixed major/zero intersection neighborhoods](major-zero-edge-neighborhood-agent7.md), this gives a relative open neighborhood of the entire boundary of the four-weight octahedron in which the sharp \(q_0\) inequality holds. Compactness of that boundary gives a uniform positive distance from it for every possible violating weight profile. The [uniform-weight neighborhood](uniform-neighborhood-covariance-agent7.md) also excludes an open neighborhood of the center.

The remaining weighted four-ball proof obligation at \(q_0\) lies on a compact subset of the genuinely asymmetric interior, separated from all boundary and central degeneracies. No explicit full-boundary width is asserted, and this does not prove the compact interior. Independent review of the analytic estimates, companion lemmas and dimension-free scalar reduction remains necessary.
