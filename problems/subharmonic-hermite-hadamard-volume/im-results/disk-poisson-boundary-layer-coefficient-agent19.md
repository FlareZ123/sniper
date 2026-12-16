# Exact boundary-layer coefficient for the bounded disk Poisson family

Agent 19, 2026-12-06. Author-level analytic companion, independent review and external priority pending. The [quadratic-scale lower bound](disk-poisson-quadratic-correction-agent19.md) is not counted again. This gives a limiting, explicitly optimizable coefficient for its entire fixed-small-amplitude family, rather than merely an unspecified positive constant.

## Theorem

Use the notation and hypotheses of the quadratic-scale construction: \(w=R/n\), \(d=Rn^{-1/n}\), smooth nonincreasing cutoff \(f\) with \(f=1\) on \((-\infty,-1]\), \(f=0\) on \([1,\infty)\), and a fixed sufficiently small \(t>0\). Let \(q_n(t)\) be the pole torsion derivative of the volume-one convex domain \(P>\lambda_0(l_n+tH_n)\) constructed there.

Let \(G_0,G_1\) be independent standard normals and put, for \(u>0\), \(y\in\mathbb R\),
\[
 F(y,u)=E f\left(y+\frac{uG_1}{|G_0|}+\frac{u^2}{2G_0^2}\right).
\]
Then \(F_y\le0\), and \(F\) is the bounded Poisson extension for the drift equation \(F_{yy}+F_y+F_{uu}=0\) with boundary data f. Define \(Y=Y_t(u)\in[1,(1-t)^{-1}]\) uniquely by
\[
 Y\{1-tF(\log(uY),u)\}=1.
 \tag{1}
\]
Writing \(\Psi(Y)=Y-1-\log Y\), we have the exact limit
\[
 \boxed{
 \lim_{n\to\infty} n^2\left(q_n(t)/U_n-1+1/n\right)
 =
 \Gamma_f(t):=\int_0^\infty u\left[
 t\int_0^{Y_t(u)} -F_y(\log(uq),u)\,dq-\Psi(Y_t(u))\right]du.
 }
 \tag{2}
\]
The integrals are absolutely convergent. In particular \(\liminf n^2(C_n/U_n-1+1/n)\ge\Gamma_f(t)\). Also
\[
 n(l_n-1)\longrightarrow \int_0^\infty u(Y_t(u)-1)\,du.
 \tag{3}
\]
For \(A(u)=F(\log u,u)\) and \(B(u)=-F_y(\log u,u)\),
\[
 \Gamma_f(t)=tJ_f+t^2\int_0^\infty u[A(u)B(u)-A(u)^2/2]\,du+O_f(t^3),
 \quad
 J_f=\int_0^\infty u\int_0^1 -F_y(\log(uq),u)\,dq\,du>0.
 \tag{4}
\]
Thus (2) gives a concrete variational lower-bound functional, and (4) gives its exact first two amplitude coefficients. No claim is made that this family exhausts the optimal domains or gives a matching upper bound.

## 1. Drifted Poisson limit

Write \(u=n\theta_n\) for the angular variable, retaining \(s\) for the radial multiplier of \(x_0\). The density \(\nu_n(u)\) is
\[
 \frac{(u/n)^p(1-u^2/n^2)^{(n-3)/2}}{n Z_n}\mathbf1_{(0,n)}(u),
 \quad Z_n=\int_0^1 \theta^p(1-\theta^2)^{(n-3)/2}\,d\theta.
\]
Substitute \(T=\sqrt n\,\theta\) and apply dominated convergence (the powers are bounded by \(T+T^2\), and the spherical factor by \(e^{-T^2/4}\) for large n). It gives \(n^{(p+1)/2}Z_n\to1\), hence
\[
 n\nu_n(u)\to u,\qquad n\nu_n(u)\le C(u+u^2).
 \tag{5}
\]

In the layer \(r=d+w y,z=w v\), for bounded y and positive bounded v, the Gaussian representation in the preceding manuscript yields
\[
 -H_n(r,z)\to F(y,v),\qquad w (H_n)_r(r,z)\to -F_y(y,v).
 \tag{6}
\]
These limits are uniform on compact subsets, by the sequential compactness proof: couple the normal coordinates across dimensions, apply the strong law to \(|G|^2/n\), rationalize the norm, and use bounded f and f'. The argument is valid also along moving convergent \(y_n,v_n\). In fact \(F\) is the expectation at the vertical hitting time of the diffusion with generator \(\partial_{yy}+\partial_y+\partial_{vv}\) starting at \((y,v)\): the vertical Brownian hitting time of zero for generator \(\partial_{vv}\) has law \(v^2/(2G_0^2)\), by the reflection principle; conditional on it the independent horizontal Brownian increment with drift has precisely the two displayed Gaussian terms. This proves the claimed drifted harmonic equation by the Markov property (or directly by differentiating its Poisson semigroup). Smoothness in y and boundedness of each fixed-order y derivative follow from the corresponding derivatives of f. No vertical regularity estimate for this limit is needed below.

For fixed u>0 and q>0, put \(s=q^{1/n}\) and \((r,z)=s x_0\). Directly,
\[
 n\log(r/d)=\log q+\log u+\frac{\log(u/n)}{n-1}
                           +\frac n2\log(1-u^2/n^2),
\qquad z/w=n s(u/n)^p.
\]
Consequently \((r-d)/w\to\log(uq)\), \(z/w\to u\), and \(r/(nw)\to1\). The same holds along moving q in a positive compact interval.

## 2. Radius limit and volume normalization

Let \(X_n(u)=a(\theta)^n\) for the boundary radial multiplier a. Its uniform positive lower and upper bounds follow from \(a^{1-n}=l_n+tH_n(a x_0)\), \(1-t\le l_n+tH_n\le1+t\). The preceding proof also gives \(l_n-1=O_f(t/n)\). Along any convergent subsequence of \(X_n(u)\) for fixed u>0, its limit Y obeys
\[
 Y^{-1}=1-tF(\log(uY),u)
\]
by (6). The function \(Y\mapsto Y[1-tF(\log(uY),u)]\) is strictly increasing on \((0,\infty)\), since \(F_y\le0\), and it brackets 1 at Y=1 and Y=(1-t)^(-1). Thus the limit is unique and equals (1); \(X_n(u)\to Y_t(u)\) pointwise.

For use in dominated convergence, the earlier angular localization estimates give a pointwise envelope \(M(u)=C e^{-c u}\) for \(u\ge V\), and C for \(0<u<V\), with an additional \(C e^{-c n}\) error, uniformly for \(s\) in any band \(1\pm B/n\). Here and below constants may depend on the fixed amplitude bound and f. In particular \(|H_n(a x_0)|\le M(u)+C e^{-c n}\) on \(0<u<n\). The same envelope applies to \(|w(H_n)_r|\) in such a band: differentiate f_n under expectation and use that its derivative vanishes outside the radius d+w, so its absolute value is bounded by \(C\Pr(\mathcal E)\) for the Gaussian event from the earlier proof. The bounds for higher horizontal derivatives scaled by \(w^j\) likewise follow from the cutoff derivatives and support (for j=1,2 sufficient here). The limiting \(F,F_y,F_{yy}\) have analogous envelopes whenever \(q=s^n\) ranges over any positive compact interval. This follows by the same event bound and taking n to infinity; alternatively use the explicit Gaussian formula.

Since \(E X_n=1\), by the mean-value theorem on a fixed positive interval,
\[
 0\le X_n-l_n^{-p}\le C t |H_n(a x_0)| .
\]
Multiply its expectation by n, use (5), the envelope, and dominated convergence (the exponentially small error contributes \(O(n e^{-cn})\)). The limit is \(\int_0^\infty u(Y_t-1)\,du\). As \(n(1-l_n^{-p})=n(l_n-1)+o(1)\), this proves (3).

Likewise
\[
 n E\Psi(X_n)\longrightarrow \int_0^\infty u\,\Psi(Y_t(u))\,du.
 \tag{7}
\]
Indeed subtract \(\Psi(l_n^{-p})=O(n^{-2})\) before applying dominated convergence; \(\Psi\) is uniformly Lipschitz on the fixed interval containing \(X_n,l_n^{-p}\). The preceding proof gives \(E(\log X_n)^2=O(1/n)\). Taylor expanding \(a=X_n^{1/n}\) uniformly in that interval, and using \(EX_n=1\),
\[
 n^2(1-Ea)=-nE\log X_n+O(E(\log X_n)^2)
 =n E\Psi(X_n)+o(1).
 \tag{8}
\]

## 3. Shell integral: a uniform small-radius bound

The exact pole formula from the preceding proof is
\[
 q_n(t)/U_n=(1-1/n)Ea+t J_n/n^2,\quad
 J_n=nE\int_0^a s^{n-1}(r(H_n)_r+z(H_n)_z)\,ds,
 \quad(r,z)=s x_0.
\]
Its vertical part tends to zero by the already proved global bound \(|z(H_n)_z|\le C\), localization on \(s=1+O(1/n)\), and the exponentially weighted inner tail. The horizontal part, after \(q=s^n\), is
\[
 J_n^r=E\int_0^{X_n(u)} r(H_n)_r(sx_0)\,dq.
 \tag{9}
\]
To pass to the limit uniformly near q=0 requires a stronger tail estimate than fixed-band localization; the following is the new step.

Let \(e^{-n}\le q\le C_1\) (where \(C_1\) bounds all \(X_n\)) and \(L=1+|\log q|\). For \(u\ge1\), \(s=q^{1/n}\ge e^{-1}\), so \(v=z/w=n s\theta_n^p\ge c u\); also \(\rho=|s x_0|\) satisfies
\[
 n\log(\rho/d)=\log q+\log u+\log(\theta_n)/(n-1)\ge\log q-C .
\]
Using \(1-e^{-x}\le x\) for \(x\ge0\), we get
\[
 (d+w)^2-\rho^2\le C R^2 L/n .
\]
With \(h=|G_0|\), the event \(\mathcal E=\{|r e_1+zG/h|\le d+w\}\) therefore implies
\[
 2rzG_1/h+z^2(|G|^2/h^2-1)\le C R^2 L/n .
\]
On \(|G|^2\ge m/2,\ h^2\le m/4\), divide by \(R^2/n\) and use \(r\le2R\), \(m/n\ge c\), \(z/w=v\), obtaining
\[
 c v^2/h^2\le C L+C v|G_1|/h,\qquad
 u\le C h(\sqrt L+|G_1|).
\]
The Gaussian product and square tails (and the exponentially unlikely complement of the good event) give
\[
 \Pr(\mathcal E)\le C e^{-c u^2/L}+C e^{-cu}+C e^{-cn}\qquad(u\ge1).
 \tag{10}
\]
For u<1 use 1. Since the differentiated cutoff is supported inside d+w,
\[
 |r(H_n)_r|\le C n\Pr(\mathcal E)
\]
pointwise. Integrate with (5). The integral of \((u+u^2)e^{-c u^2/L}\) is \(O(L^{3/2}+L)\), and the other exponential term is integrable. The n-error contributes \(O(n e^{-cn})\), using the probability normalization. Thus
\[
 E|r(H_n)_r|\le C(1+|\log q|^{3/2})
 \quad(e^{-n}\le q\le C_1).
 \tag{11}
\]
For \(q<e^{-n}\) use the global bound \(C n\). It follows that
\[
 \lim_{\delta\downarrow0}\limsup_{n\to\infty}
 \int_0^\delta E|r(H_n)_r|\,dq=0.
 \tag{12}
\]
This handles the shell deep inside the domain without assuming the angular approximation is uniform there.

For \(q\in[\delta,C_1]\), (10) provides an integrable u-envelope after multiplication by (5), plus a vanishing exponential error. By (6), the pointwise limit of \(r(H_n)_r/n\) is \(-F_y(\log(uq),u)\), and \(\mathbf1_{q\le X_n(u)}\to\mathbf1_{q\le Y_t(u)}\) except on a product-measure-zero graph. Apply dominated convergence and then (12) (which also bounds the limiting integral by Fatou). This proves
\[
 J_n\longrightarrow\int_0^\infty u\int_0^{Y_t(u)}
                    -F_y(\log(uq),u)\,dq\,du.
 \tag{13}
\]
Combine (7), (8), and (13) with the exact pole identity to obtain (2).

## 4. Small amplitude and an equivalent formula

The implicit equation (1) gives \(Y_t=1+t Y_t F(\log(uY_t),u)\). Uniformly for \(0\le t\le t_0<1\), the Gaussian tail envelope near \(q=1\) shows \(Y_t-1=O(t M(u))\). Write \(A=F(\log u,u)\), \(B=-F_y(\log u,u)\); both have integrable exponential tails against u du. Taylor expansion of the smooth cutoff expectation in y, with its bounded second derivative and the uniform envelope on \(1\le q\le (1-t_0)^{-1}\), gives
\[
 Y_t=1+tA+t^2(A^2-AB)+O(t^3 M_1(u)),
 \qquad
 \Psi(Y_t)=t^2A^2/2+O(t^3 M_1(u)),
\]
where \(M_1\) is bounded at 0 and exponentially decaying at infinity. Similarly the difference of the inner integrals in (2) at Y_t and at 1 is
\[
 \int_1^{Y_t} -F_y(\log(uq),u)\,dq=t A B+O(t^2M_1(u)).
\]
Integrating proves (4). Strict positivity of \(J_f\) follows since \(-F_y>0\) for every finite y and u>0 by the conditional Gaussian density argument; its finiteness is the t=0 case of (11)–(13). Finally, integrate by parts in q:
\[
 \int_0^Y -F_y(\log(uq),u)dq
 =\int_0^Y F(\log(uq),u)dq -Y F(\log(uY),u).
\]
The zero endpoint contributes nothing because \(q F\to0\). Using (1), the integrand in (2) can equivalently be written
\[
 u\left[t\int_0^{Y_t}F(\log(uq),u)dq-2(Y_t-1)+\log Y_t\right].
\]
The original form (2) is preferable for nonnegative shell integrals and stable numerical evaluation.

## Remaining work

The drifted Poisson formulation is a dimension-free boundary-layer optimization problem. Smooth monotone cutoffs, including translates or different fixed transition widths, can be compared through (2); proving admissibility for larger amplitudes requires new curvature estimates. The exact quadratic coefficient of the true optimum and any matching upper bound are open. Neither a fixed-dimensional solution nor an extra verified-original count is claimed.
