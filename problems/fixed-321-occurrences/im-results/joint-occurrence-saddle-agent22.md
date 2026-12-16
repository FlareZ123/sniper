# Joint length–occurrence asymptotics and the 321 critical window

Agent 22, 2026-12-01. New analytic companion to the [exact arc-defect theorem](arc-defect-theorem-agent14.md) and [large-r amplitude pole theorem](large-r-pole-asymptotic-agent22.md). The latter concerns sequential limits. Here is a uniform joint limit, a critical weighted limit law, and near-critical exponential tilting. The exact arc scan and compact-transfer theorem are prerequisites, still awaiting independent nonauthor review. No original-problem count asserted.

## 1. Statements

Let \(a_r(n)\) count permutations in \(S_n\) with exactly \(r\) classical occurrences of 321. Write \(F_r(x)=L_r(C(x))\), \(C(x)=2/(1+\sqrt{1-4x})\), and \(\mathcal F(z,y)=\sum_{r\ge0} L_r(z)y^r\). Use the pole theorem's simple analytic Perron eigenvalue \(\mu(z,y)\), critical \(y_*=1/\lambda\) with \(\mu(2,y_*)=1\), and analytic residue numerator \(A=uPv\). The implicit function \(Y(z)\) solves \(\mu(z,Y(z))=1,\ Y(2)=y_*\). Put
\[
\Lambda(z)=1/Y(z),\quad K(z)=(\log\Lambda)'(z),\quad
B(z)=\frac{A(z,Y(z))}{Y(z)\mu_y(z,Y(z))},\quad
\beta=B(2)>0,\quad\kappa=K(2)=\frac{\mu_z(2,y_*)}{y_*\mu_y(2,y_*)}>0.
\]
The sequential amplitude leading coefficient is \(D=\beta\kappa\).

**Theorem A.** For some absolute \(\tau_0>0\), uniformly for \(r\to\infty,n\to\infty,0<\tau=r/n\le\tau_0\),
\[
a_r(n)=\frac{r\rho B(1+\rho)K(1+\rho)}{n\sqrt{2\pi n V(\tau)}}e^{n\Psi(\tau)}
(1+O(n^{-1/2}+r^{-1})).
\]
Here \(\rho\) is the analytic real saddle near 1:
\[
2\rho/(1+\rho)-1+\tau\rho K(1+\rho)=0,
\]
\[
\Psi=2\log(1+\rho)-\log\rho+\tau\log\Lambda(1+\rho),\qquad
V=2\rho/(1+\rho)^2+\tau[\rho K(1+\rho)+\rho^2K'(1+\rho)].
\]
For sufficiently small \(\tau_0\), \(0<\rho\le1,\ V>0,\ BK>0\). Moreover
\[
\log\rho=-2\kappa\tau+O(\tau^2),\qquad
\Psi=\log4+\tau\log\lambda-\kappa^2\tau^2+O(\tau^3).
\]
In particular, uniformly when \(r\to\infty\), \(r=o(n^{2/3})\),
\[
\boxed{a_r(n)\sim \beta\kappa r\lambda^r
\frac{4^n}{\sqrt\pi\,n^{3/2}}\exp(-\kappa^2 r^2/n).}                 \tag{1}
\]
Thus the fixed-count approximation loses a nontrivial Gaussian factor in the square-root window. For bounded r use the exact fixed-r amplitudes. The proof also gives, for \(0\le r\le\tau_0 n\),
\[
a_r(n)y_*^r\le C(r+1)4^n n^{-3/2}e^{-c r^2/n}                    \tag{2}
\]
with absolute \(C,c>0\).

**Theorem B.** Give length-n permutations probability proportional to \(y^{\operatorname{occ}_{321}}\); let \(R_n\) be the occurrence count and \(Z_n(y)=\sum_r a_r(n)y^r\). At \(y=y_*\),
\[
Z_n(y_*)\sim \frac{\beta}{2\kappa}\frac{4^n}{\sqrt{\pi n}},
\quad R_n/\sqrt n\Rightarrow \text{density }2\kappa^2 t e^{-\kappa^2t^2},\quad t>0.
\]
All moments converge. For every fixed real s, at \(y_n=y_*e^{s/\sqrt n}\) the limit density is proportional to \(t e^{-\kappa^2t^2+st}\), and
\[
Z_n(y_*e^{s/\sqrt n})/Z_n(y_*)\to
\int_0^\infty2\kappa^2t e^{-\kappa^2t^2+st}\,dt.                  \tag{3}
\]
Moment and normalization convergence is uniform on compact real s-intervals. At fixed \(0<y<y_*\), \(R_n\) converges to the discrete law \(\Pr(R=r)=\gamma_r y^r/\Gamma(y)\), where \(\gamma_r=L'_r(2)\), \(\Gamma(y)=\sum_r\gamma_r y^r\), with exponential moments locally around zero.

For every fixed \(y>y_*\) sufficiently close to \(y_*\), let \(Y(z_y)=y,\ 1<z_y<2\), \(x_y=(z_y-1)/z_y^2\), \(t=\log(y/y_*)>0,\ p(t)=-\log x_y\). Then \(Z_n(y)\sim c(y)e^{np(t)}\) with analytic \(c(y)>0\), and
\[
p(t)=\log4+t^2/(4\kappa^2)+O(t^3).
\]
In a sufficiently small fixed supercritical interval \(p',p''>0\); mean and variance are \(np'(t)+O(1)\), \(np''(t)+O(1)\) and the standardized occurrence count converges to a standard normal. No full supercritical or arbitrary-density assertion is made.

## 2. Uniform residue extraction

The previous theorem supplies \(\mathcal F=z+u(I-T)^{-1}v,\ T=G K_{\rm cl}\), with cluster kernel nonnegative in \(x=(z-1)/z^2,y\), and
\(G_{a,b}(z)=z(z-1)^{|a-b|}\sum_{j=0}^{2\min(a,b)}(z-1)^j\).
The transfer is jointly analytic compact on an exponentially weighted sequence space near \(z=2, |y|<2/5\). At z=2 the inverse exists for \(|y|\le y_*\) except \(y_*\); there the eigenvalue is algebraically simple with analytic decomposition
\(\mathcal F=A/(1-\mu)+H\), \(A_*>0,\mu_y,\mu_z>0\). Compactness of the closed y-disk away from this simple pole, openness of invertibility, and the local Riesz decomposition allow a fixed \(R>y_*\) sufficiently close to it, and a complex neighborhood of z=2, such that the only pole in \(|y|\le R\) is \(Y(z)\). Analytic division of \(1-\mu\) by \(y-Y(z)\) shows
\(\mathcal F=B(z)/(1-y\Lambda(z))+J(z,y)\), with J jointly analytic on a neighborhood of a smaller closed z-disk times \(|y|\le R\). Cauchy's estimate on an even smaller disk, also for the z-derivative, gives
\[
L'_r(z)=\Lambda(z)^r[r B(z)K(z)+B'(z)]+O(R^{-r}).                \tag{4}
\]
All constants are uniform. Shrink the disk so \(R|\Lambda(z)|>1+\epsilon\), the logarithm exists, and \(BK>0\) on the real slice.

## 3. Global Laurent bound

For Laurent polynomials use the submultiplicative coefficient l1 norm. From the cluster theorem, cost j, length \(\ell\), boundary heights a,b satisfy \(a,b,\ell\le j\), and for each a,
\(\sum_{j,b,\ell}K_j(a,b,\ell)4^{-\ell}(2/5)^j\le8\).
Since \(\|((z-1)/z^2)^\ell\|_1=2^\ell\), the norm sum at fixed cost j is at most \(8j20^j\le160^j\). Also \(\|G_{a,b}\|_1<2^{a+b+1}\) for nonnegative a,b. In a sequence of q clusters of total cost r, the boundary-height sum is at most 2r and q+1 gaps have norm product at most \(2^{2r+q+1}\le2^{3r+1}\). The cluster norm sum for each composition of r is at most \(160^r\), and there are \(2^{r-1}\) compositions. Therefore
\[
\|L_r\|_1\le2560^r,\quad \min\deg L_r\ge1-2r,\quad
\max\deg L_r\le2r+1.                                             \tag{5}
\]
Degree bounds also follow from total length at most r, length at least q, and Green degree at most a+b+1, minimum degree at least 1. \(L_0=z\). In particular for \(r\ge1,0<|z|\le2\),
\[
|L'_r(z)|\le(2r+1)10240^r\max(1,|z|^{-2r}).                      \tag{6}
\]

## 4. Exact Lagrange integral and saddle

Set \(w=C(x)-1=x(1+w)^2\). For \(n\ge1\),
\(a_r(n)=n^{-1}[w^{n-1}]L'_r(1+w)(1+w)^{2n}\).
The product has no singularity inside \(|w|<1\), and for \(n\ge r\) (5) removes any singularity at \(w=-1\). On the circle \(|w|=\rho\le1\) the exact integral is
\[
a_r(n)=\frac{\rho}{2\pi n}\int_{-\pi}^{\pi} e^{i\theta}
 L'_r(1+\rho e^{i\theta})(1+\rho e^{i\theta})^{2n}
 \rho^{-n}e^{-in\theta}\,d\theta.                                \tag{7}
\]
Put \(h(s,\tau)=2\log(1+e^s)-s+\tau\log\Lambda(1+e^s)\). At (0,0), \(h_s=0,h_{ss}=1/2,h_{s\tau}=\kappa\). The implicit function theorem gives \(s_\tau=\log\rho\) with \(s'_0=-2\kappa\), positive curvature V, and \(0<\rho\le1\) for small nonnegative \(\tau\). On a fixed small local arc \(|\theta|\le\delta\), uniformly in \(0\le\tau\le\tau_0\),
\[
h(s_\tau+i\theta,\tau)=\Psi-V\theta^2/2+O(|\theta|^3),
\quad\Re h(s_\tau+i\theta,\tau)\le\Psi-c_0\theta^2.
\]
Insert (4). The leading amplitude \(e^{i\theta}(r BK+B')\), at argument \(z=1+\rho e^{i\theta}\), equals \(rB(1+\rho)K(1+\rho)+O(1)\) at zero, and changes by at most \(O((r+1)|\theta|)\). Substituting \(u=\sqrt n\,\theta\), integrating the Taylor error against the Gaussian (on \(|\theta|\le n^{-2/5}\), the cubic exponent error is uniformly small), and bounding the rest of the local arc by its Gaussian mass gives the leading value times \(\sqrt{2\pi/(nV)}e^{n\Psi}\) with relative \(O(n^{-1/2}+1/r)\). The (4) remainder has integral bounded by \(C n^{-1/2}R^{-r}(1+\rho)^{2n}\rho^{-n}\), from the binomial-factor Gaussian modulus, hence relative \(O((R\Lambda(1+\rho))^{-r}/r)\).

On the distant arc \(\delta\le|\theta|\le\pi\), there is a uniform \(q<1\) with \(|z|/(1+\rho)\le q\). From (6),
\[
\frac{|z|^{2n}|L'_r(z)|}{(1+\rho)^{2n}\Lambda(1+\rho)^r}
\le(2r+1) C_1^r q^{2n-2r}.
\]
For \(|z|\le1\) use the exponent \(2n-2r\) and \((1+\rho)^{-2r}\le1\); for \(|z|\ge1\) the estimate is stronger. The removable value at z=0 is interpreted continuously. Choose \(\tau_0<1\) small so \(C_1^{\tau_0}q^{2(1-\tau_0)}<1\), enlarging \(C_1\ge1\). Thus the far arc is exponentially negligible with no global assumption on the analytic Perron root. This proves Theorem A. The envelope derivative \(\Psi'=\log\Lambda(1+\rho)\) gives \(\Psi''(0)=-2\kappa^2\); Taylor expansion yields (1). All estimates also give the upper bound with amplitude \(O(r+1)\) without assuming r grows; use \(\Psi\le\log4+\tau\log\lambda-c\tau^2\) and the Catalan formula for r=0, proving (2).

## 5. Critical normalization and off-axis invertibility

The earlier weighted norm proof of compactness works locally wherever \(|x|\le21/80,\ |z-1|\le e^{\delta_1/2}\), z bounded, and y in a fixed disk strictly below 2/5, for some \(\delta_1>0\). This follows from the same normally convergent rank-one Green-column/cluster-row expansion. In particular it works at every \(z=C(x),|x|\le1/4\), since \(|C(x)-1|\le1\).

For x on \(|x|=1/4\) except \(x=1/4\), every \(G_{a,b}(C(x))\), a,b>=1, has modulus strictly less than \(G_{a,b}(2)\): the canonical Green generating function has nonnegative coefficients and two consecutive nonzero lengths (a positive-height path with or without a horizontal zero-cost step). The cluster moduli are bounded by the positive critical values, and every column contains the height-b singleton positive fixed defect with positive weight. Hence every entry of \(|T(C(x),y_*)|\) is strictly smaller than the corresponding entry of \(T(2,y_*)\). For \(|x|<1/4\) the same follows by positive coefficients and the singleton length-one term (including x=0 where the cluster transfer vanishes). If an eigenvector f with eigenvalue 1 existed then \(|f|\le T(2,y_*)|f|\) with strict inequality in a coordinate. The strictly positive critical dual eigenfunctional, extended to the weighted space as in the pole theorem, makes this impossible. Compactness makes absence of eigenvalue 1 equivalent to invertibility. For subcritical \(y<y_*\) use domination by the positive operator with spectral radius less than 1. Openness of invertibility gives uniform local complex-y neighborhoods on compact x-subsets away from the critical x.

Thus at \(y_*\) the x-function is analytic in a delta-domain at \(1/4\). Off that point on the circle use compactness, the explicit Catalan branch, and the preceding inverse; near it use the local meromorphic decomposition and principal square root. Since \(C(x)-2=-2\sqrt{1-4x}+O(1-4x)\), the local expansion is
\[
\mathcal F(C(x),y_*)=\frac{A_*}{2\mu_z(2,y_*)}(1-4x)^{-1/2}+O(1)
\]
with a convergent expansion in the square root. Square-root coefficient transfer gives
\[
Z_n(y_*)\sim \frac{A_*}{2\mu_z\sqrt\pi}4^n n^{-1/2}
=\frac{\beta}{2\kappa\sqrt\pi}4^n n^{-1/2}.                       \tag{8}
\]
The next nonanalytic power is +1/2. For fixed subcritical y the expansion instead starts at \(\mathcal F(2,y)-2\Gamma(y)\sqrt{1-4x}\), with \(\Gamma(y)>0\). Uniformly locally in complex y, \(Z_n(y)\sim \Gamma(y)4^n/(\sqrt\pi n^{3/2})\). The ratio at \(ye^u\) and y gives the discrete limit and exponential moments.

For fixed supercritical \(y>y_*\) sufficiently close, solve \(Y(z_y)=y\) by the inverse theorem, since \(Y'(2)=-\kappa y_*<0\). Its unique real root \(1<z_y<2\) gives the simple pole \(x_y\). The preceding compactness argument with y in a small complex neighborhood of \(y_*\) excludes poles away from a small critical x-neighborhood in the disk; inside that neighborhood on the slit principal branch, the only singularities are the branch point and this root (simple analytic pole decomposition). For fixed supercritical y take a circle of radius \(R_y\) strictly between \(x_y\) and \(1/4\); in a small complex y-neighborhood the same circle works and only that pole lies inside. Subtract the pole and use Cauchy's estimate:
\[
Z_n(y)=c(y)x_y^{-n}+O(R_y^{-n}),\quad
c(y)=\frac{A(z_y,y)}{x_y\mu_z(z_y,y) C'(x_y)}>0.
\]
This holds uniformly locally in complex y; all factors analytic, with \(C'>0,\mu_z>0,A>0\) at the nearby real point. Since \(z_y-2=-t/\kappa+O(t^2)\), \(x(z)=1/4-(z-2)^2/16+O((z-2)^3)\), the pressure expansion follows. Differentiating the analytic log moment-generating function at zero gives the stated mean and variance. At \(u=i v/\sqrt{np''(t)}\), subtracting the linear term in the log mgf leaves \(-v^2/2+o(1)\); the continuity theorem proves the normal limit.

## 6. Rayleigh, uniform tails, and tilts

From (1),(8), uniformly for \(r/\sqrt n\) in compact subsets of \((0,\infty)\),
\(\Pr_{y_*}(R_n=r)\sim (2\kappa^2 r/n)e^{-\kappa^2r^2/n}\).
Riemann sums give the Rayleigh density, which integrates to one. For moment convergence use (2)/(8): for \(r\le\tau_0 n\) it gives an integrable Gaussian majorant on the \(\sqrt n\) scale even after multiplication by any fixed polynomial in \(r/\sqrt n\) and \(e^{M r/\sqrt n}\). For larger r, take a small fixed supercritical \(t_+>0\) with \(p(t_+)-\log4<\tau_0 t_+/4\), possible by the quadratic pressure expansion. Then for n sufficiently large, \(|s|\le M\),
\[
\sum_{r>\tau_0 n}a_r(n)y_*^r e^{s r/\sqrt n}
\le e^{-(t_+-M/\sqrt n)\tau_0 n}Z_n(y_*e^{t_+})
\le C4^n e^{-\tau_0 t_+ n/4}.
\]
Fixed polynomial weights can be absorbed (indeed \(r\le\binom n3\)); the normalized tail vanishes exponentially. The local Riemann sums with the Gaussian majorant prove (3), tilted densities and all exponential moment derivatives uniformly for bounded s. In particular \(E R_n/\sqrt n\to\sqrt\pi/(2\kappa)\), \(\operatorname{Var}(R_n)/n\to(4-\pi)/(4\kappa^2)\).

## Scope

This extends the sequential large-r theorem to joint small-density asymptotics and a critical statistical limit. The only imported project-specific statements are the exact scan/Green decomposition, single-cluster bound, and simple compact Perron-pole theorem. The new saddle, global Laurent bound and weighted singularity arguments are self-contained conditional on these prerequisites. Neither the prerequisites nor this manuscript have independent nonauthor review yet. No Lean formalization claimed; the substantive tools are complex analysis, compact positive operators, and coefficient transfer. Scoped literature search (2026-12-01) retrieved Conway–Guttmann [EJC 32(1) (2025), P1.3](https://doi.org/10.37236/12963), Waite [2506.05712](https://arxiv.org/abs/2506.05712) (fixed occurrence counts), and [2603.21625](https://arxiv.org/abs/2603.21625) (different pattern classes). None of the retrieved descriptions states the joint 321 crossover or critical Rayleigh law; this is not exhaustive priority clearance. No count increment.
