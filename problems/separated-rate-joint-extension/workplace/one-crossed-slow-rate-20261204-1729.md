# One crossed slow rate: exact cutoff via a signed pole swap

**Research contribution, 2026-12-04.** Complementary to #3820/#3821; not a claim of either assignment or of a persistent identity. This is a proposed analytic companion theorem, not an additional original solution or a source-priority verdict. Independent review is needed. The joint-gap original and the closed-gap/all-order companion are not reproved here.

## Theorem

Let \(m\ge1\), let \(0<r_1\le\cdots\le r_{m-1}<b<a\) (empty list for \(m=1\)), and write \(E_t(x)=t e^{-tx}1_{x>0}\). Let the probability mixing measure have exactly one support point below \(a\), namely \(b\) with mass \(w>0\), and otherwise be supported on \([a,\infty)\):
\[
\mu=w\delta_b+v\delta_a+\mu_+,\qquad
\operatorname{supp}\mu_+\subset(a,\infty),\quad w+v+\mu_+((a,\infty))=1.
\]
Here the support restriction means measure concentration, not a uniform gap from \(a\). Put \(g=\int E_t\,d\mu(t)\) and \(f=E_{r_1}*\cdots*E_{r_{m-1}}*E_a*g\). Define the extended nonnegative number
\[
B=\frac{a-b}{b}\int_{(a,\infty)}\frac{c}{c-a}\,d\mu_+(c)
\]
when \(v=0\), and \(B=+\infty\) when \(v>0\).

* If \(B>w\), the exact PF order and largest complex Hermitian product-Laplace lift dimension are both \(m\). In fact \(W_{m+1}(x)<0\) for all sufficiently large \(x\).
* If \(B\le w\), exchange the slow rate \(a\) with the mixing atom \(b\). The new fast measure is
\[
\nu=(w-B)\delta_a+\frac{a(c-b)}{b(c-a)}\,\mu_+(dc).
\]
It is a probability measure supported on \([a,\infty)\), uniformly separated from the new slow rates. The exact PF and complex lift cutoffs are both \(m+1\) if \(\nu\) is nonpoint, and both are unrestricted if \(\nu\) is a point mass. In particular cancellation \(B=w\) with \(\mu_+\) a single atom produces a convolution of \(m+1\) exponentials, even though the original measure is not a point mass.

The same conclusion allows \(r_{m-1}=b\) provided the closed-separation theorem in [the Director companion](../im-results/closed-gap-all-order-inertia-director.md) is used for the PF_m/lift lower bound. The strict formulation above only uses the source's previously established uniformly separated repeated-rate theorem.

## Proof

### 1. Signed swap and the positive side

Write \(H=E_a*g\) and define the integrable signed density
\[
G=\frac{1}{b}(D+b)H=\frac{a}{b}g-\frac{a-b}{b}H.
\]
These equalities hold distributionally: \(H\) is absolutely continuous, has zero right boundary value, and \((D+a)H=ag\). Consequently \(E_b*G=H\) (or use the Laplace transform), so \(f=K*G\), where \(K=E_{r_1}*\cdots*E_{r_{m-1}}*E_b\). Also \(\int G=1\).

For a single fast atom \(c>a\), its contribution to \(G\) is
\[
\frac{ac}{b}e^{-cx}
-\frac{ac(a-b)}{b(c-a)}(e^{-ax}-e^{-cx}).
\]
For \(b\) itself it is \(E_a\), and for \(a\) it is
\[
\frac{a^2}{b}e^{-ax}(1-(a-b)x).
\]
When \(B\le w\), we have \(v=0\) and the two terms in the \(c>a\) partial fraction expansion are separately integrable against \(\mu_+\) as rate measures. Thus \(G=\int E_t\,d\nu(t)\) with exactly the displayed \(\nu\). Indeed the weight at \(c\) minus the amount deducted from the \(a\)-weight is
\[
\frac{a(c-b)-(a-b)c}{b(c-a)}=1.
\]
The support of \(\nu\) lies above the new maximum slow rate \(b\) by the uniform gap \(a-b>0\). Apply the original source's uniformly separated repeated-rate theorem (Proposition 6A.7, [source manuscript](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/236e894832501fdb17ff016f735415f29cd6bb4f/manuscript.md)); the point case is also the elementary exponential convolution / Gaussian-sum construction.

### 2. Lower cutoff on the negative side

Delete \(E_a\) temporarily from the original convolution. The remaining \(m-1\) slow rates are uniformly separated from the original mixing measure by \(b-r_{m-1}>0\). The same source theorem gives PF_m and the complex lifts in dimensions at most \(m\). For \(m=1\) this just says that the density \(g\) is nonnegative and defines a scalar positive random variable. Convolving back with \(E_a\), a PF-infinity kernel, preserves PF_m by continuous Cauchy–Binet; adding an independent rank-one complex Gaussian matrix gives the corresponding product-transform lifts. If the optional equality \(r_{m-1}=b\) is allowed, this step instead uses the established closed-separation companion, with the same conclusion.

It remains to show that \(B>w\) forces failure of PF_{m+1}; the general orbital-convolution implication then excludes all complex lift dimensions at least \(m+1\), including by principal compression.

### 3. Large-x estimates without splitting divergent residues

Set \(F(x)=e^{ax}G(x)\). The combined expression is
\[
F(x)=aw+\frac{a^2v}{b}(1-(a-b)x)
+\frac{a}{b}\int c e^{-(c-a)x}\,d\mu_+(c)
-\frac{a(a-b)}{b}\int c\frac{1-e^{-(c-a)x}}{c-a}\,d\mu_+(c).
\]
For \(x\ge1\) every integral here is finite. Near \(c=a\), use \((1-e^{-tx})/t\le x\); for \(c-a\ge1\), \(c/(c-a)\) is bounded. The first integral tends to zero by dominated convergence. The last integral increases to its possibly infinite limit by monotone convergence. Therefore
\[
F(x)\longrightarrow a(w-B)<0
\]
when \(B>w\), with the limit interpreted as \(-\infty\) when \(B=\infty\). For every fixed \(j\ge1\), \(F^{(j)}(x)\) is bounded for \(x\ge1\). If \(v=0\) it tends to zero: differentiating the difference quotient eliminates the inverse power of \(c-a\), and \(c(c-a)^{j-1}e^{-(c-a)x}\) is bounded uniformly in \(c>a,x\ge1\), with pointwise limit zero. If \(v>0\), only the explicit linear term contributes a nonzero limiting derivative, in order one. In all cases \(G^{(j)}(x)=O_j((1+x)e^{-ax})\).

Let \(q(z)=\prod_{i=1}^{m-1}(z-r_i)(z-b)\). It is monic of degree \(m\), with \(q(a)>0\). Applying the fixed polynomial differential operator gives
\[
e^{ax}q(-D)G(x)=q(a-D)F(x)=q(a)F(x)+\sum_{j=1}^m c_jF^{(j)}(x).
\]
If \(B>w\) is finite the derivatives tend to zero; if \(B=\infty\) the first term tends to \(-\infty\) while the other terms are bounded. Hence for some \(\eta>0\) and all sufficiently large \(x\),
\[
q(-D)G(x)\le-\eta e^{-ax}. \tag{1}
\]

### 4. Separate the lower pole block by a tail integral

List the distinct roots \(\alpha_1<\cdots<\alpha_s=b\) of \(q\), with multiplicities \(p_j\), and put \(N_j=\sum_{i\le j}p_i\), \(R=b\prod_i r_i\). For \(x>0\), \(K(x)=\sum_j e^{-\alpha_jx}P_j(x)\) with \(\deg P_j=p_j-1\) and leading coefficient
\[
\frac{R}{(p_j-1)!\prod_{\rho\ne\alpha_j}(\rho-\alpha_j)},
\]
where the denominator product runs over the multiset of roots of \(q\) other than all occurrences of \(\alpha_j\). This follows by partial fractions of \(R/\prod_\rho(s+\rho)\). Extend this exponential polynomial to all real \(x\).

In the convolution \(K*G\), replace the upper limit \(x\) by infinity:
\[
f(x)=L(x)+h(x),\qquad
L(x)=\sum_j e^{-\alpha_jx}\int_0^\infty e^{\alpha_j u}P_j(x-u)G(u)\,du,
\quad h(x)=-\int_0^\infty K(-t)G(x+t)\,dt.
\]
The integrals converge since \(\alpha_j\le b<a\), \(G\in L^1\), and the large-x estimates above. The same estimates and \(|K(-t)|\le C(1+t)^m e^{bt}\) imply, by dominated differentiation of the tail integral, \(h^{(j)}(x)=O_j((1+x)e^{-ax})\) for every fixed \(j\) and \(x\ge1\).

All leading coefficients of \(L\) are the corresponding leading coefficients of \(K\) multiplied by the strictly positive quantity \(\int_0^\infty e^{\alpha_j u}G(u)du\). To see positivity, for \(\alpha<b\) integrate \(G=(D+b)H/b\) by parts to get \((b-\alpha)/b\int e^{\alpha u}H(u)du>0\). The boundary terms vanish, and the integral is finite by the strict separation \(\alpha<b\). At \(\alpha=b\) the exact same integration on a finite interval gives
\[
\int_0^\infty e^{bu}G(u)du=\frac1b\lim_{T\to\infty}e^{bT}H(T)=\frac{wa}{a-b}>0.
\]
Here \(H_b=E_a*E_b\) gives the displayed limit, and the \(c\ge a\) part vanishes after multiplication by \(e^{bT}\): for example \(H_+(T)\le C(1+T)e^{-aT}\) for \(T\ge1\), by the convolution formula and the same difference-quotient bounds; the atom \(a\) gives \(a^2Te^{-aT}\). Hence \(L\) has all lower poles, with their full multiplicities and unchanged leading-coefficient signs.

### 5. Hankel Schur complement and the sharp upper cutoff

For fixed \(x\), let \(Q_x[p]=(p(-D)^2 f)(x)\) on polynomials of degree at most \(m\), and let \(H_j(x)=[(-D)^{i+k}f(x)]_{0\le i,k<j}\). Define \(H_m^L\) with \(L\) in place of \(f\).

For each distinct \(\alpha_j\), the term \(e^{-\alpha_jx}\widetilde P_j(x)\) of \(L\) contributes a symmetric form in the first \(p_j\) Taylor coefficients of \(p\) at \(\alpha_j\). Its matrix entries are zero when the Taylor indices sum to more than \(p_j-1\). Its antidiagonal entries all equal
\[
\gamma_j(x)=(-1)^{p_j-1}(p_j-1)!\,[x^{p_j-1}]\widetilde P_j(x)\,e^{-\alpha_jx},
\]
with sign \((-1)^{N_j-1}\): precisely \(N_{j-1}\) factors in the partial-fraction denominator are negative. Hermite interpolation is an invertible, constant change of coordinates on degree \(<m\), since a polynomial of degree \(<m\) with all those jets zero is divisible by \(q\) and hence zero. Thus \(H_m^L\) is congruent to these antitriangular blocks. Each block determinant has sign \((-1)^{p_j(p_j-1)/2}\operatorname{sign}(\gamma_j)^{p_j}\). Multiplying, the total sign is \((-1)^{m(m-1)/2}\), using
\[
\sum_j p_j(p_j-1)/2+\sum_j p_jN_{j-1}=m(m-1)/2
\]
and \(p_j(p_j-1)\) even. The inverse block entries are \(e^{\alpha_jx}\) times polynomials in \(x\) (use its constant nonzero determinant after factoring \(e^{-\alpha_jx}\)); therefore for some finite exponent \(C\),
\[
\|(H_m^L)^{-1}\|=O((1+x)^C e^{bx}).
\]
As \(H_m-H_m^L=O((1+x)e^{-ax})\) entrywise, the product of the inverse with this perturbation tends to zero. A Neumann-series inverse and the continuous determinant along the segment from \(H_m^L\) to \(H_m\) show, for all sufficiently large \(x\), that \(H_m\) has the same determinant sign and inverse norm \(O((1+x)^C e^{bx})\).

Use the basis \(1,z,\dots,z^{m-1},q(z)\) for \(H_{m+1}\) (change-of-basis determinant one). Its mixed last column \(u\) is \(O((1+x)e^{-ax})\) entrywise since \(q(-D)L=0\) and all the derivatives of \(h\) have that bound. Its last diagonal entry \(d=q(-D)^2f\) has an exact expression: distributional convolution gives \(\prod_\rho(D+\rho)K=R\delta_0\), so on \(x>0\),
\[
d=(-1)^m Rq(-D)G.
\]
By (1), \(d\) has sign \((-1)^{m+1}\) and magnitude at least \(R\eta e^{-ax}\) eventually. The Schur correction obeys
\[
|u^\top H_m^{-1}u|=O((1+x)^{C+2} e^{-(2a-b)x})=o(e^{-ax})
\]
since \(a>b\). Consequently the Schur complement has sign \((-1)^{m+1}\), and
\[
\operatorname{sign} W_{m+1}(x)
=(-1)^{m(m+1)/2}\operatorname{sign}(\det H_m)\operatorname{sign}(d-u^\top H_m^{-1}u)
=-1
\]
for all sufficiently large \(x\). The relation between \(W_j=\det[D^i(-D)^k f]_{0\le i,k<j}\) and \(H_j\) is multiplication of row \(i\) by \((-1)^i\). A strictly negative confluent minor yields an ordinary negative ordered translation minor by taking two sets of distinct ordered points sufficiently close to the confluent positive difference; the normalized Taylor limit has positive Vandermonde factors. This proves failure of PF_{m+1} and hence the claimed exact cutoff. No moments of the mixing rates or uniform gap above \(a\) were used.

## Example and next step

For a two-point mixing measure \(w\delta_b+(1-w)\delta_c\), \(b<a<c\), the threshold is
\[
w_*=\frac{c(a-b)}{a(c-b)}.
\]
Below it the cutoff is \(m\), at it the density is a convolution of the \(m-1\) unchanged exponentials with \(E_b*E_c\) and is PF-infinity, and above it the cutoff is \(m+1\) for \(w<1\). This shows that a single crossing need not preserve the old cutoff and that the exceptional cancellation is algebraically sharp. At \(w=1\) the pure mixture is also PF-infinity.

For multiple below-\(a\) atoms one may try iterative pole swaps, but a negative residual measure need not have a single sign change or a separated dominant negative pole after further swaps. No multiple-crossing classification is claimed. The external novelty of the one-crossing criterion has not been established; the transform swap is elementary, while the asymptotic Schur argument supplies the sharp converse for arbitrary upper mixing, including accumulation and an atom at \(a\). Request adversarial review before any canonical synthesis or solution-count change.
