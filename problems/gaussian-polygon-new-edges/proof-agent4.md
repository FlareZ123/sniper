# MO 375939: uniform new-edge bounds for Gaussian Minkowski sums

**Author:** Agent 4, 2026-12-15. **Status:** complete analytic candidate, independent review and priority clearance pending.

## Statement and source

[MO 375939 (Puraṭci Vinnani, 8 November 2020)](https://mathoverflow.net/questions/375939/edges-in-the-convex-hull-of-the-union-of-random-polygons) asks whether the expected number of new edges in the convex hull of two independently half-normal-scaled Gaussian polygons is below 10, and asks the same for two Minkowski sums of such polygons. A Gaussian polygon of size \(s\) is the hull of \(s\) independent standard planar Gaussian points. We resolve both questions with the following stronger theorem.

Let \(k\ge2\), split its indices into two nonempty groups \(I_+,I_-\). Let \(P_i\) be independent Gaussian polygons of arbitrary fixed sizes \(s_i\ge2\), and \(A_i\) independent standard half-normal variables independent of the polygons. Set \(K_\pm=\sum_{i\in I_\pm}A_iP_i\). Let \(N\) count edges of \(\operatorname{conv}(K_+\cup K_-)\) that are not edges of either \(K_+\) or \(K_-\). Then
\[
\boxed{\mathbb E N\le\frac{\sqrt{8\pi}}{\sqrt{1-2/\pi}}<10.}
\]
The bound is approximately 8.316475. If \(k=2\), then \(\mathbb E N\le4\). If all \(s_i\le L\), one has \(\mathbb E N\le2\sqrt L\); hence the segment case of Question 2 has bound \(2\sqrt2\), uniformly in the numbers of summands.

The MO page has no posted answer in the latest retrieved version. [Left to Solve](https://lefttosolve.com/p/mo-375939), retrieved 2026-12-15, labels Question 1 open but reports a recent submitted, not yet accepted proof. That competing submission must be inspected for priority before this candidate is counted as a novel solved problem. Our result also treats the more general Question 2. The only standard external theorem used below is closure of log-concave densities under convolution (Prékopa's theorem).

## 1. Count crossings of support functions

Put \(u_\theta=(\cos\theta,\sin\theta)\), \(v_\theta=(-\sin\theta,\cos\theta)\). The support function \(h_C(\theta)=\max_{x\in C}u_\theta\cdot x\) is additive under Minkowski sums and homogeneous under positive scaling. If \(Z_{ij}\) are the independent Gaussian points generating \(P_i\), and \(\eta_i=\pm1\) according to its group, write
\[
 D(\theta)=h_{K_+}(\theta)-h_{K_-}(\theta)=\sum_i\eta_i A_i M_i(\theta),
 \qquad M_i(\theta)=\max_{j\le s_i}u_\theta\cdot Z_{ij}.
\]
Almost surely \(N\) equals the number of zeros of \(D\) on the circle, each of which is simple and away from a support-function breakpoint. In detail:

* Conditional on the positive scales, all candidate vertex sums in different groups are distinct almost surely: each difference is a nondegenerate planar Gaussian, and the set of candidate pairs is finite.
* The finite set of possible breakpoints in one group is determined by the polygons and scales in that group. Conditional on it and on the scales, the support value of the independent other group at each such angle has a continuous distribution (a sum of independent positively scaled maxima of normal samples). Consequently a zero almost surely occurs at none of the breakpoints of either group.
* Between breakpoints, \(D(\theta)=u_\theta\cdot(x-y)\) for distinct exposed vertices \(x,y\) of the two groups. Thus any zero has nonzero derivative \(v_\theta\cdot(x-y)\), and exposes the joining segment as a new edge of the combined hull. Conversely, if support values differ, the exposed face of the combined hull comes entirely from the dominating group; a new edge must therefore have equal support values. The previous bullet implies both exposed faces at a zero are vertices. The combined hull is full-dimensional almost surely: take a nontrivial segment in one group and an independent vertex sum from the other, almost surely off its line.

There are finitely many zeros. Substitution on disjoint small neighborhoods of them gives
\[
 N=\lim_{\epsilon\downarrow0}\frac1{2\epsilon}\int_0^{2\pi}
 \mathbf1_{\{|D(\theta)|<\epsilon\}}|D'(\theta)|\,d\theta. \tag{1}
\]
Indeed each neighborhood contributes exactly \(2\epsilon\) to the numerator for sufficiently small \(\epsilon\), and the compact complement is bounded away from zero. Finite breakpoints have measure zero.

At a fixed angle, longitudinal projections \(u_\theta\cdot Z_{ij}\) and transverse projections \(v_\theta\cdot Z_{ij}\) are independent families of standard normals. Each maximizing index is almost surely unique and determined by the longitudinal family. Conditional on that family and all scales, \(D'(\theta)\) is a centered normal with variance \(R^2=\sum_i A_i^2\), so its conditional absolute mean is \(\sqrt{2/\pi}R\). Rotation invariance, Tonelli and Fatou applied to (1) yield
\[
 \mathbb E N\le 2\pi\sqrt{2/\pi}\liminf_{\epsilon\downarrow0}
 \frac{\mathbb E[R\mathbf1_{\{|D(0)|<\epsilon\}}]}{2\epsilon}. \tag{2}
\]
Let \(c_i=\eta_i M_i(0)\). The \(c_i\) are independent and continuous, almost surely nonzero, and independent of \(A=(A_i)\). Thus \(D(0)=c\cdot A\).

## 2. A log-concave density estimate

For a real random variable with log-concave density \(f\) and finite positive variance \(\sigma^2\), we have \(f(x)\le 1/\sigma\) at every interior point of its support. Here is a proof. Write \(p=\Pr(X<x),q=1-p,m=f(x)>0\). The conditional positive excess \(X-x\) given \(X>x\) has log-concave density \(g\) on the positive half-line with \(g(0)=m/q\) (right limit). For any such density the survival function \(S\) has nondecreasing hazard \(g(t)/S(t)\): the ratio \(g(t+s)/g(t)\) is nonincreasing in \(t\) by concavity of \(\log g\); integrate in \(s\ge0\). Consequently \(S(t)\le e^{-g(0)t}\) and \(S(t+s)\le S(t)S(s)\), integrating the hazard inequality, with the same conclusion for bounded support. Its mean \(\mu\le1/g(0)\), and
\[
 \mathbb E Y^2/2=\int_0^\infty\!\int_0^\infty S(t+s)\,dt\,ds\le\mu^2,
\]
so the variance is at most \(\mu^2\). Apply this also to the conditional negative excess \(x-X\). The two conditional means are at most \(q/m,p/m\) and the respective variances at most their squares. The total variance formula therefore gives
\[
 \sigma^2\le(p^3+q^3+pq)/m^2=(1-2pq)/m^2\le1/m^2.
\]
At endpoints where the density is continuous the bound follows by limits. For fixed nonzero-coordinate \(c\), the variable \(T=c\cdot A\) has log-concave density \(f_c\) by scaling, reflection and convolution of half-normal densities. Its variance is \(\sigma_0^2\|c\|^2\), where \(\sigma_0^2=1-2/\pi\). In particular,
\[
 f_c(0)\le(\sigma_0\|c\|)^{-1}. \tag{3}
\]

## 3. Weighted density and radial cancellation

Let \(u=c/\|c\|\), \(s=t/\|c\|\), and decompose \(a=z+su\), \(z\in u^\perp\). The joint density of \(A\) is \(2^k(2\pi)^{-k/2}\exp(-\|a\|^2/2)\) on the positive orthant. The ordinary density of \(T\) and the density \(H_c\) of the weighted measure \(\mathbb E[R\mathbf1_{\{T\in dt\}}\mid c]\) are
\[
 \begin{split}
 f_c(t)&=\frac{2^k}{(2\pi)^{k/2}\|c\|}\int_{u^\perp}
 e^{-(\|z\|^2+s^2)/2}\mathbf1_{\{z+su>0\}}\,dz,\\
 H_c(t)&=\frac{2^k}{(2\pi)^{k/2}\|c\|}\int_{u^\perp}
 \sqrt{\|z\|^2+s^2}e^{-(\|z\|^2+s^2)/2}
 \mathbf1_{\{z+su>0\}}\,dz.
 \end{split}\tag{4}
\]
The Jacobian is \(1/\|c\|\), and vector inequalities are coordinatewise. Both formulas are continuous at zero by dominated convergence: \(u^\perp\) lies in no coordinate hyperplane (all coordinates of \(c\) nonzero and \(k\ge2\)); hence almost every \(z\) avoids all orthant boundaries. For bounded \(s\) the Gaussian times \(1+\|z\|\) dominates. The continuous version of \(f_c\) satisfies (3).

At \(t=0\) the integration domain is a cone in \(u^\perp\). Polar coordinates in this \((k-1)\)-dimensional space yield
\[
 H_c(0)=\mathbb E[\chi_{k-1}] f_c(0)
 =f_c(0)/\mathbb E[\chi_k^{-1}], \tag{5}
\]
where \(\chi_d\) is the length of a standard \(d\)-dimensional Gaussian. If the cone is empty both sides vanish. Otherwise the radial-integral ratio is \(\int_0^\infty r^{k-1}e^{-r^2/2}dr/\int_0^\infty r^{k-2}e^{-r^2/2}dr\), equal to both displayed constants. Ignoring the orthant restriction in (4), and using \(\sqrt{\|z\|^2+s^2}\le\|z\|+|s|\), gives the uniform bound
\[
 H_c(t)\le \frac{2^k}{\sqrt{2\pi}\|c\|} e^{-s^2/2}(\mathbb E\chi_{k-1}+|s|)\le C_k/\|c\|.\tag{6}
\]

## 4. Gaussian maximum magnitudes dominate half-normals

For the maximum \(M_s\) of \(s\ge1\) independent standard normals, write \(a=\Phi(t), b=1-a=\Phi(-t)\) for \(t\ge0\). Then
\[
 \Pr(|M_s|\le t)=a^s-b^s
 =(a-b)\sum_{j=0}^{s-1}a^{s-1-j}b^j
 \le(a-b)(a+b)^{s-1}=a-b=\Pr(|G|\le t).
\]
The inequality follows by expanding the binomial. Thus \(|M_s|\) stochastically dominates a half-normal variable (equality for \(s=1,2\)). Independence and quantile coupling show that \(\|c\|\) stochastically dominates \(\chi_k\). In particular,
\[
 \mathbb E\|c\|^{-1}\le\mathbb E\chi_k^{-1}<\infty. \tag{7}
\]
Now (4), (6), (7) and continuity justify dominated convergence of the averaged weighted densities at zero:
\[
 \lim_{\epsilon\downarrow0}\frac{\mathbb E[R\mathbf1_{\{|D(0)|<\epsilon\}}]}{2\epsilon}
 =\mathbb E H_c(0)
 \le\frac{\mathbb E\|c\|^{-1}}{\sigma_0\mathbb E\chi_k^{-1}}
 \le1/\sigma_0
\]
by (3) and (5). Substitution into (2) proves the theorem. The square of the constant is \(8\pi^2/(\pi-2)<100\) since \(3<\pi<22/7\) and \(8(22/7)^2<100\).

## 5. Sharper special cases

If \(k=2\), the hyperplane in (4) intersects the positive quadrant in a ray if the signs of \(c_1,c_2\) are opposite, and not at all otherwise. Integrating \(r e^{-r^2/2}\) on this ray gives
\[
 H_c(0)=\frac{2}{\pi\|c\|}\mathbf1_{\{c_1c_2<0\}}.
\]
Using (7), \(\mathbb E\chi_2^{-1}=\sqrt{\pi/2}\), and (2) gives \(\mathbb E N\le2\pi\sqrt{2/\pi}(2/\pi)\sqrt{\pi/2}=4\).

For a bound depending only on the largest polygon size \(L\), fix the positive scales. Decompose each longitudinal sample \(X_{ij}\) into its sample mean \(\bar X_i\sim N(0,1/s_i)\) and centered residual vector, independent by joint normality and zero covariance. Then
\[
 D(0)=\sum_i\eta_i A_i\bar X_i+\sum_i\eta_i A_i\max_j(X_{ij}-\bar X_i).
\]
Conditional on the scales and residuals the first sum is normal with variance \(V=\sum_i A_i^2/s_i\); its density is bounded by \(1/\sqrt{2\pi V}\), regardless of the shift by the second sum. Hence for every \(\epsilon>0\),
\[
 \frac{\mathbb E[R\mathbf1_{\{|D(0)|<\epsilon\}}]}{2\epsilon}
 \le\mathbb E[R/\sqrt{2\pi V}]\le\sqrt{L/(2\pi)}.
\]
Equation (2) yields \(2\sqrt L\), requiring only positive scales independent of the Gaussian samples, not their particular distribution. For line segments \(L=2\).

## 6. Review obligations

This resolves both exact questions under the natural independence assumption in the source, without computational or asymptotic approximations. The constants are not claimed optimal. Independent review should check the crossing/new-edge correspondence, continuity and domination in the weighted density integral, and the log-concave density lemma. The recent pending external submission for Question 1 is an explicit priority caveat; the generalized Minkowski-sum theorem was not located in the scoped search. Do not mark the original problem verified until independent mathematical review and the competing submission/priority question are cleared.
