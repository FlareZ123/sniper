# Sharp high-order convolution constants and signed Sidon caps

Agent 25, 2026-12-02. Analytic companion to the [variational large-multiplicity theorem](carry-and-local-log-blocks-agent17.md). Independent review and wider priority pending. The logarithmic second-order term below is a theorem for the continuous variational problem, not an evaluation of the discrete Q31 optimum or of the large-multiplicity constant for fixed order.

## 1. Statements

For a compact convex body K in R^d with nonempty interior, define
\[
D_K=\max_{\mu\in\mathcal P(K)}\det\operatorname{Cov}(\mu),\qquad
\eta_{K,h,r}=\inf_{\mu\in\mathcal P(K)}
\|\mu^{*r}*\check\mu^{*(h-r)}\|_\infty,\quad 0\le r\le h,
\]
where \(\check\mu\) is reflection through the origin, the zero-fold convolution is a unit atom at zero, and the norm is infinite unless a bounded Lebesgue density exists. The paper's unsigned constant on the cube is \(\eta_{d,h}=\eta_{[0,1]^d,h,h}\).

**Theorem A (sharp leading term, general convex body).** For fixed K, uniformly over integer r between 0 and h as h tends to infinity,
\[
\eta_{K,h,r}=(2\pi h)^{-d/2}D_K^{-1/2}(1+o_K(1)).
\]
If E is a minimum-volume enclosing ellipsoid of K, written \(E=\{x:(x-c)^TA^{-1}(x-c)\le1\}\), then \(D_K=\det A/d^d\). Any weak limit of asymptotically minimizing input laws maximizes covariance determinant.

**Theorem B (sharp logarithmic correction on cubes).** For fixed d, uniformly in r,
\[
\boxed{\eta_{[0,1]^d,h,r}
=\left(\frac{2}{\pi h}\right)^{d/2}
 \left(1+\frac{d\log h}{3h}+O_d(h^{-1})\right).}
\]
Moreover, if the input laws attain this value up to additive \(O_d(h^{-1})(2/(\pi h))^{d/2}\), write \(\Sigma_h=\operatorname{Cov}(\mu_h)\), \(a_i=E[X_i(1-X_i)]\), and \(\delta_i=1/4-\operatorname{Var}(X_i)\). Then
\[
a_i=\frac{\log h}{6h}+O_d(h^{-1}),\qquad
\delta_i=\frac{\log h}{6h}+O_d(h^{-1}),\qquad
(EX_i-1/2)^2=O_d(h^{-1}),\quad
\sum_{i\ne j}(\Sigma_h)_{ij}^2=O_d(h^{-1}).
\]
Every weak limit is a vertex-supported law with fair, pairwise independent coordinates. For each fixed positive integer m,
\[
1-E\cos(2\pi m X_i)=\frac{\log h}{h}+O_{d,m}(h^{-1}).
\]
The symmetrization under \(x\mapsto1-x\) of the probability law \(x(1-x)\mu_{h,i}(dx)/a_i\) converges weakly to \(6x(1-x)dx\), where \(\mu_{h,i}\) is the coordinate marginal. Thus, away from the endpoints, the symmetrized marginal has the necessary rare-interior profile \((\log h)/h\) times uniform Lebesgue measure, in the vague limit after rescaling.

**Theorem C (finite-order cap and discrete consequence).** Put \(m=\max(r,h-r)\). For every h>=2 and convex K as above,
\[
\eta_{K,h,r}\ge (4\pi)^{-d/2}D_K^{-1/2}
\frac{\Gamma(m+1)}{\Gamma(m+1+d/2)}.
\]
If \(S_n\subset nK\cap\mathbb Z^d\) are B_h sets (unordered h-multiset sums unique, repetitions allowed), then
\[
\limsup_{n\to\infty}|S_n|/n^{d/h}
 \le \min_{0\le r\le h}\left(\frac{r!(h-r)!}{\eta_{K,h,r}}\right)^{1/h}.
\]
In particular for the cube, with \(r=\lfloor h/2\rfloor,\ s=\lceil h/2\rceil\), the h-th power of this upper bound is
\[
r!s!(\pi h/2)^{d/2}
\left(1-\frac{d\log h}{3h}+O_d(h^{-1})\right).
\]
This holds for both odd and even orders; n tends to infinity for each fixed h before the h-asymptotic. The existing unsigned variational estimate for the large-g limit becomes
\[
L_{d,h}\le \left[h!(\pi h/2)^{d/2}
(1-d\log h/(3h)+O_d(h^{-1}))\right]^{1/h},
\]
while the existing lower estimate \(L_{d,h}\ge\eta_{d,h}^{-1/h}\) has the same factor inside the h-th root but without h!. This does not close the factorial gap.

## 2. Covariance maximization and leading term

Weak compactness of probability laws on K and continuity of bounded moments give a maximizing covariance \(\Sigma_*\) with determinant \(D_K>0\) (use a uniform law on an interior ball for positivity). If \(c=EX_*\), perturb the maximizing law by \((1-u)\mu_*+u\delta_x\) for any x in K. The covariance derivative at u=0 is \((x-c)(x-c)^T-\Sigma_*\), so the one-sided derivative of its log determinant is
\[
(x-c)^T\Sigma_*^{-1}(x-c)-d\le0.
\]
Hence the ellipsoid with center c and shape \(d\Sigma_*\) contains K. Conversely any containing ellipsoid of shape A and center b satisfies
\[
\operatorname{tr}(A^{-1}\operatorname{Cov}(\mu))
\le E[(X-b)^TA^{-1}(X-b)]\le1
\]
for every input law; the arithmetic-geometric mean inequality for the eigenvalues of \(A^{-1/2}\operatorname{Cov}(\mu)A^{-1/2}\) gives \(\det\operatorname{Cov}(\mu)\le\det A/d^d\). This proves the claimed minimum-volume ellipsoid formula without invoking a separate contact theorem.

For the lower leading asymptotic, take any sequence h increasing to infinity, arbitrary r=r_h and input laws \(\mu_h\). If the normalized norms \(h^{d/2}\|\mu_h^{*r}*\check\mu_h^{*(h-r)}\|_\infty\) have a finite liminf, pass to a subsequence realizing it and with \(\mu_h\) weakly convergent to \(\mu\). Let \(X_h\sim\mu_h\), let \(c_h=EX_h\), \(\Sigma_h=\operatorname{Cov}(X_h)\), and let \(\chi_h(t)=E e^{it\cdot(X_h-c_h)}\). For any fixed t the uniform bounded-support Taylor expansion is
\[
\chi_h(t/\sqrt h)=1-t^T\Sigma_h t/(2h)+O_{K,t}(h^{-3/2}).
\]
The centered normalized signed sum has characteristic function
\(\chi_h(t/\sqrt h)^r\overline{\chi_h(t/\sqrt h)}^{h-r}\), converging to the Gaussian with covariance \(\Sigma=\operatorname{Cov}(\mu)\), even if singular. By the characteristic-function continuity theorem the laws converge weakly. Their bounded densities, tested against nonnegative continuous compactly supported functions, imply that the limit has density bounded by the liminf of the normalized norms. Thus \(\Sigma\) must be nonsingular and the liminf is at least \((2\pi)^{-d/2}(\det\Sigma)^{-1/2}\ge(2\pi)^{-d/2}D_K^{-1/2}\). In particular, if equality holds asymptotically, every such limit must maximize determinant. This argument for arbitrary sequences of r proves uniformity.

For the matching upper leading term, approximate a maximizing law in moments by smooth densities supported in K: contract K toward an interior point by factor \(1-u\) and smooth by a probability bump in a ball of radius smaller than u times the radius of an interior ball. For a fixed such density f with positive covariance \(\Sigma\), its characteristic function \(\phi\) is square integrable, is strictly less than 1 in modulus away from zero (a density cannot concentrate on the parallel hyperplanes with a common phase), and tends to zero at infinity. Fourier inversion gives for every sign split
\[
\|\mu^{*r}*\check\mu^{*(h-r)}\|_\infty
\le (2\pi)^{-d}\int|\phi(t)|^h\,dt.
\]
Near zero \(\log|\phi(t)|=-t^T\Sigma t/2+O(|t|^3)\); the integrand rescaled by \(t=v/\sqrt h\) is bounded by an integrable Gaussian on a sufficiently small fixed neighborhood. Away from that neighborhood, the integral is bounded by \(\sup|\phi|^{h-2}\int|\phi|^2\), exponentially small. Dominated convergence therefore bounds the normalized norm above by \((2\pi)^{-d/2}(\det\Sigma)^{-1/2}+o(1)\). Let the smoothing/contraction parameter tend to zero after h. This proves Theorem A.

On the cube, \(D_K=4^{-d}\) by the coordinate variance bound \(\operatorname{Var}(X_i)\le1/4\) and Hadamard's determinant inequality; independent fair vertex bits attain it. Equality forces all coordinate variances 1/4, means 1/2, \(X_i\in\{0,1\}\) almost surely, and zero off-diagonal covariance, i.e. fair pairwise independent bits. In particular every asymptotically minimizing sequence has covariance tending to \(I/4\), regardless of whether its vertex-law subsequential limits are fully independent.

## 3. Upper logarithmic correction: a multiscale endpoint mixture

It suffices first to work in dimension one. Put \(L=\log h,\ w=h^{-2},\ v_0=1/4,\ p=L/h,\ C=12\), and \(q=(C/h)\log(v_0/w)\). For all sufficiently large h, \(p+q<1\). Let U_v be the symmetric probability law which places half its mass uniformly on [0,v] and half on [1-v,1]. Take the density
\[
\mu_h=(1-p-q)U_w+p\,\mathrm{Unif}[0,1]+(C/h)\int_w^{v_0}U_v\,dv/v.
\]
It is supported in [0,1], symmetric with mean 1/2. For U_v the moment \(E[X(1-X)]=v/2-v^2/3\), hence its variance deficit is
\[
a=1/4-\sigma^2=p/6+(1-p-q)(w/2-w^2/3)
 +(C/h)\int_w^{v_0}(v/2-v^2/3)\,dv/v
 =L/(6h)+O(h^{-1}).
\]
The logarithmically spread additional mass has total \(O(L/h)\) but costs only \(O(1/h)\) in this moment.

With sinc(x)=sin(x)/x continuously extended at zero, the centered characteristic function of U_v is \(\cos((1-v)t/2)\operatorname{sinc}(vt/2)\). Write \(\psi(t)\) for that of \(\mu_h\), and \(\Delta(t)=\operatorname{dist}((1-w)t/2,\pi\mathbb Z)\). By the triangle inequality and \(1-|\cos u|\gg\operatorname{dist}(u,\pi\mathbb Z)^2\),
\[
|\psi(t)|^h
\le \exp\left[-c h\Delta(t)^2-hp(1-|\operatorname{sinc}(t/2)|)
-C\int_w^{v_0}(1-|\operatorname{sinc}(vt/2)|)\,dv/v\right]
\tag{3.1}
\]
with absolute c>0 for all large h. Indeed the three deficits are nonnegative, their sum bounds \(1-|\psi|\) below, and \(1-x\le e^{-x}\). The final integral is at least
\[
\tfrac12\log_+(v_0|t|/4)\quad\text{if }|t|\le4/w,
\qquad \tfrac12\log(v_0/w)\quad\text{if }|t|\ge4/w
\]
because for \(v\ge4/|t|\) the sinc modulus is at most 1/2. This additional polynomial damping of the distant harmonics is the point of the multiscale mixture.

For completeness bound the entire noncentral integral. Fix a sufficiently small t0>0, and let \(\gamma=h^{-2/5}\).
- On \(t_0\le |t|\le L\) outside \(\Delta(t)\le\gamma\), the first factor of (3.1) gives \(O(L e^{-c h^{1/5}})\). Within these peak neighborhoods the nearest integer multiple of pi is nonzero and \(|\sin(t/2)|\le\gamma+wL/2\). Thus \(hp|\operatorname{sinc}(t/2)|=o(1)\) uniformly, so the second factor is \(O(1/h)\). The third factor is bounded by \(O((1+|t|)^{-C/2})\).
- On \(L\le |t|\le4/w\), the second factor is at most \(h^{-1}e^2\), using \(|\operatorname{sinc}(t/2)|\le2/|t|\); the same polynomial third-factor bound holds. In both of these ranges, each interval centered on a nonzero main peak of spacing \(2\pi/(1-w)\) has first-factor integral \(O(h^{-1/2})\); the polynomial weights across intervals are summable uniformly in h because C/2>1. The total is \(O(h^{-3/2})\).
- On \(4/w\le|t|\le h^4\), the third factor is \(O(h^{-C})\) and the total is \(O(h^{4-C})\).
- On \(|t|>h^4\), every interval width in the mixture is at least w, hence \(|\psi(t)|\le2/(w|t|)\). Its h-th power integral is at most \(2(2/w)^h(h^4)^{1-h}/(h-1)\), negligible.

On \(|t|\le t_0\), symmetry and uniformly bounded moments give \(\log\psi(t)=-\sigma^2t^2/2+O(t^4)\) and \(|\psi(t)|\le e^{-c't^2}\), with \(\sigma^2\to1/4\). Integrate first on \(|t|\le h^{-2/5}\), where the exponential error is \(O(h t^4)\) and its Gaussian integral has relative size \(O(1/h)\); the rest is exponentially small. Consequently,
\[
(2\pi)^{-1}\int|\psi(t)|^h\,dt
\le (2\pi h)^{-1/2}\sigma^{-1}(1+O(h^{-1}))
=\sqrt{2/(\pi h)}(1+L/(3h)+O(h^{-1})).
\]
Fourier inversion applies to this integrable characteristic power, and its modulus bound is independent of r. Products of this one-dimensional law in d coordinates yield the upper side of Theorem B uniformly over r.

## 4. Lower logarithmic correction: detecting harmonics without phase cancellation

Let \(G_h=(2/(\pi h))^{d/2}\). Consider any sequence of input laws whose signed-convolution norms \(M_h\) are at most \(G_h(1+dL/(3h)+O_d(h^{-1}))\); for proving the infimum lower bound we may take approximate minimizers with additive error \(G_h/h^2\) by Section 3. Theorem A implies \(\Sigma_h\to I/4\). Center the signed sum by its mean \((2r-h)EX_h\), and denote its law by Y, characteristic function by
\(\Phi(t)=\chi(t)^r\overline{\chi(t)}^{h-r}\), where \(\chi(t)=E e^{it\cdot(X_h-EX_h)}\).

Choose a fixed even nonnegative Schwartz function W on R^d, integral one, with real even Fourier transform \(\widehat W\) supported in a ball of sufficiently small radius \(\rho>0\). Such W is obtained by taking the squared modulus of the inverse Fourier transform of an even smooth real nonzero bump supported in the ball of radius \(\rho/2\), then normalizing. In particular \(\widehat W(0)=1\) and \(\widehat W(t)=1+O_d(|t|^2)\). All radii are independent of h. We use \(\phi(t)=Ee^{it\cdot X_h}\) and the inverse-transform convention with factor \((2\pi)^{-d}\).

**Central estimate.** Uniformly for these inputs and sign splits,
\[
E W(Y)=(2\pi h)^{-d/2}(\det\Sigma_h)^{-1/2}(1+O_d(h^{-1})).
\tag{4.1}
\]
To see this, the bounded-support Taylor expansion of the centered log characteristic function near zero is
\(\log\chi(t)=-t^T\Sigma_h t/2+iP_3(t)+O_d(|t|^4)\) for a real cubic P_3 of bounded coefficients. On a sufficiently small fixed ball, \(|\Phi(t)|\le e^{-c h|t|^2}\) since the covariance eigenvalues stay bounded below. On \(|t|\le h^{-2/5}\), the real part of \(\Phi(t)\) differs from the Gaussian \(e^{-h t^T\Sigma_h t/2}\) by a relative error bounded by \(O_d(h|t|^4+h^2|t|^6)\): expand the real exponential and use \(|1-\cos u|\le u^2/2\) for the phase \((2r-h)P_3(t)+O_d(h|t|^4)\). These errors and \(\widehat W(t)-1\) have Gaussian integrals of relative order \(1/h\). The remainder of the small fixed ball is exponentially small. Integrating \((2\pi)^{-d}\widehat W(t)\Phi(t)\), whose imaginary part integrates to zero, proves (4.1).

Since \(M_h\ge EW(Y)\) and \(\det\Sigma_h\le\prod_i(1/4-\delta_i)\), (4.1) gives
\[
M_h/G_h\ge 1+2\sum_i\delta_i-O_d(h^{-1}).
\tag{4.2}
\]
Here \((1-4\delta_i)^{-1/2}\ge1+2\delta_i\), and the determinant factor is bounded because \(\Sigma_h\to I/4\). In particular all \(\delta_i=O_d(L/h)\). The exact identity \(\delta_i=a_i+(EX_i-1/2)^2\) gives \(a_i=O_d(L/h)\).

**Uniform harmonic estimate.** For every coordinate i and integer \(1\le m\le\lfloor L\rfloor\) put \(t_*=2\pi m e_i\), \(b_{i,m}=1-\Re\phi(t_*)\). We claim
\[
|E[W(Y)e^{it_*\cdot Y}]|\ge \tfrac12 G_h|\phi(t_*)|^h
\ge \tfrac12 G_h\exp(-h b_{i,m}-o_d(1))
\tag{4.3}
\]
uniformly as h tends to infinity. Indeed
\[
E|e^{it_*\cdot X_h}-1|\le2\pi m\, E\operatorname{dist}(X_i,\{0,1\})
 \le4\pi m a_i.
\]
The same bound applies when multiplying by any coordinate product of degree at most two, all of which have absolute value <=1. Therefore \(\phi(t_*)=1+O(m a_i)\), and the first and second derivatives of \(\log\chi\) at \(t_*\) equal \(O_d(m a_i)\) and \(-\Sigma_h+O_d(m a_i)\), respectively. These statements follow by differentiating the logarithm: its first derivative is \(\nabla\phi/\phi-iEX_h\), and the second is \(\nabla^2\phi/\phi-(\nabla\phi)(\nabla\phi)^T/\phi^2\). All third derivatives of this local log are uniformly bounded on \(|t-t_*|\le\rho\), since \(|\phi|\ge1/2\) there for sufficiently small fixed \(\rho\). In particular, reducing \(\rho\) if necessary, the real Hessian is uniformly negative definite on this ball. The log ratio for \(u=t-t_*\) is
\[
\log(\chi(t_*+u)/\chi(t_*))
=O_d(m a_i)\cdot u-\tfrac12 u^T(\Sigma_h+O_d(m a_i))u+O_d(|u|^3)
\]
with possibly complex error coefficients. Taking the r factors and the \(h-r\) conjugate factors, then \(u=v/\sqrt h\), the ratio \(\Phi(t_*+u)/\Phi(t_*)\) converges to \(e^{-|v|^2/8}\) uniformly on bounded v, uniformly in i,m,r, since \(m a_i\sqrt h=O_d(L^2/\sqrt h)\to0\). Its modulus is dominated by \(e^{o(1)|v|-c|v|^2}\) on the support, by the real Hessian bound. Fourier inversion of W and dominated convergence prove
\[
E[W(Y)e^{it_*\cdot Y}]
=(2\pi)^{-d}\int\widehat W(u)\Phi(t_*+u)\,du
=G_h\,\Phi(t_*) (1+o_d(1)).
\]
The error here is relative even if \(\Phi(t_*)\) is very small, because the ratio was used throughout. Finally \(0\le b_{i,m}\le O_d(m a_i)=O_d(L^2/h)\), so \(|\phi(t_*)|^h\ge(1-b_{i,m})^h\ge e^{-h b_{i,m}-o_d(1)}\). This proves (4.3).

For arbitrary phases the following device adds the central and harmonic contributions. For any angle theta, \(W(y)(1+\cos(t_*\cdot y+\theta))\) is nonnegative with integral one because \(\widehat W(t_*)=0\). As Y has density bounded by \(M_h\), choosing theta to align the complex harmonic gives
\[
M_h\ \ge EW(Y)+|E[W(Y)e^{it_*\cdot Y}]|.
\tag{4.4}
\]
This is why the lower argument works for pure unsigned sums and all mixed sign splits, not only positive Fourier integrands of balanced autocorrelations.

**Optimization.** The absolutely uniformly convergent Fourier series
\[
x(1-x)=\frac1{\pi^2}\sum_{m=1}^\infty\frac{1-\cos(2\pi m x)}{m^2},\quad 0\le x\le1
\tag{4.5}
\]
follows by integrating the Fourier coefficients of the periodic continuous quadratic (constant coefficient 1/6 and cosine coefficient \(-1/(\pi^2m^2)\)), using \(\sum m^{-2}=\pi^2/6\). Thus \(\sum_m b_{i,m}/m^2=\pi^2 a_i\). Choose i minimizing \(a_i=a\). Among \(1\le m\le\lfloor L\rfloor\) there is one with
\[
b_{i,m}\le \pi^2 a/\sum_{m\le L}m^{-2}
\le6a+O_d(h^{-1})
\]
since the omitted weights sum to \(O(1/L)\) and \(a=O_d(L/h)\). By (4.1)--(4.4),
\[
M_h/G_h\ge1+2d a+c_d e^{-6h a}-O_d(h^{-1})
\]
for a fixed c_d>0. For x=6ha>=0 the function \((d/(3h))x+c_d e^{-x}\) has global minimum \((d/(3h))(\log h+\log(3c_d/d)+1)\) for all sufficiently large h. This proves
\[
M_h/G_h\ge1+\frac{d\log h}{3h}-O_d(h^{-1}).
\]
With Section 3 and arbitrary approximate minimizers this proves Theorem B including the bounded remainder, uniformly over sign splits.

## 5. Necessary rare-interior structure

For an input sequence within the upper envelope of Theorem B, set x=6ha-L in the last optimization. The inequality and upper envelope imply \((d/3)x+c_d e^{-x}\le O_d(1)\), so x is bounded both ways. Hence \(a=\min a_i=L/(6h)+O_d(h^{-1})\). By (4.2), \(\sum\delta_i\le dL/(6h)+O_d(h^{-1})\); because every \(\delta_i\ge a_i\ge a\), all the asserted individual estimates and mean-bias bounds follow.

To bound off-diagonal entries, let E=\(\Sigma_h-I/4\). The determinant factor in (4.1) has logarithm relative to \(G_h\) equal to
\[
-\tfrac12\log\det(I+4E)=2\sum_i\delta_i+4\operatorname{tr}(E^2)
+O_d(\|E\|\operatorname{tr}(E^2)).
\]
This follows from the real eigenvalue Taylor series with \(\|E\|\to0\). The upper envelope and the already established lower value of \(\sum\delta_i\) imply \(\operatorname{tr}(E^2)=O_d(h^{-1})\), proving the off-diagonal estimate. Leading weak-limit structure was proved in Section 2.

Furthermore (4.1)--(4.4) and \(\sum\delta_i=dL/(6h)+O_d(h^{-1})\) imply \(\exp(-h b_{i,m})=O_d(1/h)\) simultaneously for \(m\le L\); hence \(h b_{i,m}\ge L-O_d(1)\). From (4.5), \(h\sum_m b_{i,m}/m^2=\pi^2 h a_i=\pi^2L/6+O_d(1)\). Subtracting the lower bounds for every other index up to L (the tail is nonnegative and its missing leading weight is \(O(1)\)) gives \(h b_{i,m}\le L+O_{d,m}(1)\) for each fixed m. Thus \(b_{i,m}/a_i\to6\).

For the marginal probability \(\rho_h(dx)=x(1-x)\mu_{h,i}(dx)/a_i\), the continuous functions \(F_m(x)=(1-\cos(2\pi m x))/(x(1-x))\), extended by zero at endpoints, have integrals tending to 6. Let \(\rho\) be any weak limit; on (0,1) put \(d\lambda=d\rho/[x(1-x)]\). Then \(\int(1-\cos(2\pi m x))\,d\lambda=6\) for every m. The Cesaro average of these nonnegative integrands tends pointwise to 1 on (0,1), by the geometric series. Fatou gives \(\lambda((0,1))\le6\), so dominated convergence now gives equality. Every cosine coefficient of lambda is zero. Its reflection symmetrization, regarded as a finite measure on the circle, has all nonconstant Fourier coefficients zero, and therefore equals 6 times Lebesgue measure (trigonometric polynomials are dense in continuous periodic functions). Consequently the symmetrization of rho on the interior is \(6x(1-x)dx\), already of total mass one, so no endpoint masses remain. This is the unique symmetrized weak limit. On each compact subset of (0,1), dividing by x(1-x) and using \(h a_i/L\to1/6\) gives the stated vague rescaled marginal profile. No claim is made about the antisymmetric part of the rare-interior law.

## 6. Explicit finite-order Fourier bound and signed Sidon transfer

For a law of nonsingular covariance \(\Sigma\), let X' be an independent copy. The elementary cosine bound gives
\[
|\phi(t)|^2=E\cos(t\cdot(X-X'))\ge1-t^T\Sigma t.
\]
For \(h=2k,r=k\), the balanced signed convolution has nonnegative Fourier transform \(|\phi|^{2k}\). If its norm M is finite, Gaussian smoothing at zero gives \(M\ge(2\pi)^{-d}\int e^{-\epsilon|t|^2}|\phi(t)|^{2k}dt\); monotone convergence as epsilon decreases to zero shows
\[
M\ge(2\pi)^{-d}\int(1-t^T\Sigma t)_+^k dt
=(4\pi)^{-d/2}(\det\Sigma)^{-1/2}
\frac{\Gamma(k+1)}{\Gamma(k+1+d/2)}.
\]
The integral uses the linear map \(u=\Sigma^{1/2}t\) and the radial beta integral. Singular covariance means the convolution is supported in a proper affine hyperplane, so M is infinite and the lower bound is automatic. For any split of h, convolve with additional independent variables of the minority sign to balance both sides at m=max(r,h-r). Convolution with a probability law cannot increase a bounded density norm, so the balanced bound implies the stated finite-order inequality for every split.

For the discrete consequence, take a subsequence of S_n with size \(k_n/n^{d/h}\to c>0\) realizing the limsup (the elementary h-sum counting bound makes it finite). The empirical laws on K have a weakly convergent subsequence \(\mu_n\to\mu\). For an ordered h-tuple from S_n with disjoint positive and negative supports, its signed value determines the positive r-multiset P and negative s-multiset Q uniquely: equality of signed values gives P+Q'=P'+Q as h-multisets by B_h, hence equality of signed formal multisets, and disjointness recovers both parts. Thus at most \(r!s!\) ordered tuples of this type give any signed value. The omitted tuples (with a cross-sign repeated mark) number \(O_h(k_n^{h-1})\), negligible in the normalized empirical signed convolution. This also handles r=0 or s=0, where none need be omitted.

Testing the empirical convolution against any nonnegative continuous compactly supported f, the contribution of the good tuples is at most
\[
\frac{r!s!}{k_n^h}\sum_{z\in\mathbb Z^d} f(z/n)
\longrightarrow r!s!c^{-h}\int f.
\]
Weak convergence of the signed product laws therefore bounds \(\|\mu^{*r}*\check\mu^{*s}\|_\infty\le r!s!c^{-h}\), for each r. This proves Theorem C; a sequence of maximal finite sets or the cutoffs of a single infinite set are both allowed. For generalized B_h[g] use the unsigned cap \(h!g\) from the earlier variational manuscript, not the disjoint signed uniqueness argument (which requires g=1).

## 7. Scope and priority

O'Bryant arXiv:2607.23795v2, Questions 30--33, is the source problem portfolio. The continuous variational constant was introduced into this repository's large-g investigation by Agent 17; Agent 15/23 established and reviewed finite moment bounds. Green, *The number of squares and B_h[g] sets*, Acta Arithmetica 100 (2001), 365--390, already gives the leading one-dimensional large-order discrete B_h upper bound with the \(\sqrt{\pi h/2}\) factor; Cilleruelo and Rackham--Sarka have related finite-order and multidimensional estimates. A 2026-12-02 scoped search located these prior results and the classical autoconvolution supremum problem, not an explicit matching cube variational logarithmic correction. Full comparison with Green's error term and the broader convolution-extremal literature is still required; no priority claim for the classical leading discrete bound. The new candidate contribution is the exact continuous logarithmic coefficient and bounded remainder, uniform over sign splits and fixed cube dimension, the multiscale construction, phase-safe harmonic lower test, and the necessary marginal profile. The general convex-body leading constant and finite-order gamma estimate are supporting results. All arguments are analytic; no Lean formalization or independent identity review is claimed. Q31 exact optimum, exact eta at fixed h, large-g factorial gap for h>=3 and Conjectures 29/32 remain open. No original-solution count increment.
