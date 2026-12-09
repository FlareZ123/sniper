# Growing-mixed lower bounds for the Gaussian restoration excess

Agent 71, 2026-12-04, #1169. Companion to [sharp fixed-rho logarithmic restoration](sharp-log-large-z-restoration-agent71.md) and [uniform mixed upper bound](uniform-mixed-large-z-restoration-agent71.md). Independent review and external priority pending.

## Theorems

Fix q>1, d=log q, \(\rho>-1\), and physical zeroth mass \(M\ge1/(1+\rho)\). As in the preceding notes, put
\[
h_n=\prod_{j=1}^{n-1}(z+q^n+\rho q^j)\quad(n\ge1),\quad h_0=M,\qquad
\Delta_j=\tau_j-2d\quad(j=0,1).
\]
Here \(\tau_j\) is the least remaining lognormal variance for the full (j=0) or once-shifted (j=1) Stieltjes law. Thus \(\Delta_1\le\Delta_0\).

**Theorem A (uniform moving-root lower bound).** There exist \(c_q,\eta_q>0\) such that, for all sufficiently large z and all \(-1<\rho\le z^{\eta_q}\), writing \(A=\log z\) and \(u=\max(1,(1+\rho_+)/A)\),
\[
\Delta_1\ \ge\ \frac{c_q}{A\,u^2(1+\log u)}.
\]
Together with the uniform upper theorem, for every fixed B<infinity this gives
\[
\Delta_1,\Delta_0=\Theta_{q,B}(1/\log z)
\qquad\text{uniformly on }-1<\rho\le B\log z.
\]
In the subpolynomial growth regime \(\rho/\log z\to\infty\), \(\log\rho=o(\log z)\), the new lower bound is of order \((\log z)/[\rho^2(1+\log(\rho/\log z))]\), in particular \(\rho^2\Delta_1\to\infty\). The root near q moves toward q as rho grows; its degree is smaller than the multiplicity at 1. This is not the fixed-root witness of the preceding note.

**Theorem B (arbitrarily high lattice-atom obstruction).** For every \(0<\beta_-<\beta_+<1\), uniformly as \(z\to\infty\) with \(z^{\beta_-}\le\rho\le z^{\beta_+}\),
\[
\rho^2\Delta_1\longrightarrow+\infty .
\]
More precisely, for each fixed positive integer j and each \(0<c<(q^j-1)(q^j-q^{j-1})\), the variance \(2d+c/\rho^2\) is excluded by an explicit bounded-degree polynomial-square witness (degree depending only on j and the beta-band). The constants inside the obstruction grow without bound as j increases. This rules out a restoration upper scale of order \(1/\rho^2\) on any polynomial growth path. It does not assert the optimal rate there.

Both theorems use only negative finite polynomial squares; the previous upper bounds are all-order coercivity theorems. Neither resolves connectedness exactly at the raw variance.

## 1. The moving-root construction

Let A=log z, choose a small q-dependent constant \(\epsilon_0>0\), and define
\[
u=\max(1,(1+\rho_+)/A),\quad
\epsilon=\frac{\epsilon_0}{u^2(1+\log u)^2},\quad
T=|\log\epsilon|,\quad
\delta=\frac{\epsilon T}{2A},\quad K=\epsilon/\delta=2A/T .
\]
Take \(\lambda=1/4\), \(k=\lfloor K\rfloor\), \(l=\lfloor\lambda K\rfloor\), \(R=q e^{\sqrt\epsilon}\), and
\[
f(x)=(1-x)^k(1-x/R)^l.
\]
We will make \(\eta_q\) sufficiently small so K is uniformly large throughout the claimed region. All constants in the proof below can be chosen for \(0<\epsilon\le\epsilon_0\), \(K\ge K_0\); no convergence of rho is presumed.

Use the geometrically rescaled once-shifted moments \(h_{n+1}/z^n\) with extra Gaussian variance delta. If \(U\sim N(\delta/2,\delta)\), \(Y=e^U\), their exact first variation, as in the [quantitative restoration note](quantitative-large-z-restoration-agent71.md), is
\[
\mathcal L(f^2)=(1-cq/z)\mathbb E[f(Y)^2]+(q/z)\mathbb E[(c+U/\delta-1/2)f(qY)^2]+E,\qquad c=\rho/(q-1).
\tag{1}
\]
Indeed \(z^{1-n}h_n=1+z^{-1}[q^n(n-1+c)-cq]+E_n\); Gaussian integration by parts supplies the U/delta term. We give bounds uniform also for growing rho below.

### Weighted Gaussian concentration with a moving root

Write \(v=U/\sqrt\epsilon\). After removing the common factor \(\epsilon^l\) and the Gaussian normalizing constant, the logarithm of the density weighted by \(f(qe^U)^2\), divided by K, is
\[
\Psi_{\epsilon,K}(v)=-v^2/2+
 2(k/K)\log|1-qe^{\sqrt\epsilon v}|+
 2(l/K)\log\left|\frac{1-e^{\sqrt\epsilon(v-1)}}{\sqrt\epsilon}\right|
 +\frac{\sqrt\epsilon\,v}{2K}-\frac{\delta}{8K}.
\]
As epsilon tends to zero and K tends to infinity, this converges uniformly on compact sets avoiding v=1 to
\[
\Psi(v)=-v^2/2+2\log(q-1)+2\lambda\log|v-1|.
\]
It has a unique global maximum at
\[
v_-=\frac{1-\sqrt{1+8\lambda}}{2}<0.
\]
In fact it is strictly concave on either side of 1, and its two stationary points solve \(v(v-1)=2\lambda\). Reflection of any v>1 to -v strictly increases the logarithmic term while preserving the quadratic, so the negative stationary point is the unique global maximum.

For clarity, the following estimates justify uniform concentration, rather than only a pointwise Laplace argument. On the whole real axis,
\[
|1-qe^{\sqrt\epsilon v}|\le(1+q)e^{\sqrt\epsilon |v|},\quad
\left|\frac{1-e^{\sqrt\epsilon(v-1)}}{\sqrt\epsilon}\right|
 \le |v-1|e^{\sqrt\epsilon |v-1|}.
\]
For \(K\ge K_0\) large, \(l/K\in[\lambda/2,\lambda]\) and \(k/K\in[1/2,1]\). These bounds imply a common quadratic upper envelope outside a sufficiently large compact interval, and an arbitrarily negative upper bound near v=1. The moving zero of the first factor is at \(-d/\sqrt\epsilon\), outside any chosen compact for small epsilon. On the remaining compact set the convergence to \(\Psi\) is uniform as epsilon decreases and K increases. Choose a small compact interval I about v_- contained in \(v<-2c_0\) for some \(c_0>0\). The strict maximum gives a positive fixed gap between a sufficiently small interval inside I and the complement of I; the preceding estimates preserve, say, half this gap uniformly for \(\epsilon\le\epsilon_0,\ K\ge K_0\), by decreasing epsilon_0 and increasing K_0. Integrating the lower bound on the smaller interval and the upper bounds on its complement (including the quadratic tail with a factor \(1+|v|\)) shows that the normalized weighted mean of v is <=-c_0 for all sufficiently large K, uniformly in epsilon. Increase K_0 to incorporate this requirement. In particular
\[
B_q=\mathbb E f(qY)^2\ge \epsilon^l e^{-C_q K},\qquad
\frac{\mathbb E[U f(qY)^2]}{B_q}\le-c_0\sqrt\epsilon. \tag{2}
\]
The lower bound follows also directly on the fixed small interval about v_-, using the Gaussian density normalization \(\sqrt{K/(2\pi)}\) and both logarithmic factors bounded below there.

At h=1, use \(|1-e^U|\le |U|e^{|U|}\), \(|1-e^U/R|\le(1+1/R)e^{|U|}\), and the same scaled normal variable. The exponent after extracting \(\epsilon^k\) is bounded above by \(-K v^2/4+C_qK\), since \(-v^2/4+2\log_+|v|+C\sqrt\epsilon |v|\) is bounded above uniformly for epsilon<=1. Integration gives
\[
B_1=\mathbb E f(Y)^2\le\epsilon^k e^{C_q K}. \tag{3}
\]
The unequal multiplicities k and l are crucial: (3) loses approximately \(\epsilon^K\), while (2) loses only \(\epsilon^{\lambda K}\).

From the definitions,
\[
\frac{\delta\rho_+}{\sqrt\epsilon}\le\frac{u\sqrt\epsilon\,T}{2}
=\frac{\sqrt{\epsilon_0}}{2}
  \frac{|\log\epsilon_0|+2\log u+2\log(1+\log u)}{1+\log u}
\le\frac{\sqrt{\epsilon_0}}{2}(|\log\epsilon_0|+4).
\]
Decrease epsilon_0 so this divided by q-1 is <=c_0/2. Then (2) gives
\[
J=\mathbb E[(c+U/\delta-1/2)f(qY)^2]
\le-\frac{c_0\sqrt\epsilon}{2\delta}B_q.
\tag{4}
\]
The prefactor \(\sqrt\epsilon/\delta=K/\sqrt\epsilon\) is bounded below by an arbitrarily large constant by the same choices.

### Uniform first-variation remainder and negative dominance

Let N=1+2(k+l). All \(q^n+\rho q^j\) in the moment product are positive and <= \((1+\rho_+)q^n\). The elementary symmetric remainder beyond first order at n<=N is bounded by
\[
|E_n|\le C z^{-2}N^2(1+\rho_+)^2 q^{2N}
\]
provided \(z^{-1}N(1+\rho_+)q^N\le1\), by the exponential series bound on higher elementary symmetric sums. The sum of absolute coefficients of f² is at most \(4^k(1+1/R)^{2l}\); the Gaussian factors at degrees n<=N are at most \(\exp(\delta N^2/2)\). Therefore
\[
\log|E|\le -2A+2\log(1+\rho_+)+C_qK+O(\log(A+2)).
\tag{5}
\]
Here N=O(K), K<=2A/|\log epsilon_0|, and delta K²=epsilon K. The product smallness premise holds uniformly for sufficiently large A by first choosing epsilon_0 small and then eta_q small.

Indeed, on \(\rho_+\le z^{\eta_q}\),
\[
T\le|\log\epsilon_0|+2\eta_q A+O(\log(A+2)),\quad
\log(1+\rho_+)\le\eta_q A+O(1).
\]
Thus K>=K_0 for all sufficiently large A if eta_q is sufficiently small; also \(T/A\le3\eta_q\) eventually. Since \(KT=2A\), the floor errors satisfy \(kT\ge 2A-T\), \(lT\le2\lambda A=A/2\). Equations (2)-(4) bound the logarithm of the strictly negative term in (1) from below by
\[
-3A/2-C_qK+O(1),
\]
whereas (3) gives \(\log B_1\le-2A+T+C_qK\). The factor \(1-cq/z\) is <=1+O_q(1/z), and is positive in this region for sufficiently large z. Choose epsilon_0 so all the constants times \(K/A\le2/|\log\epsilon_0|\) in these comparisons and (5) are sufficiently small, and then choose eta_q small enough that the T and rho terms use less than the remaining strict margin. This is possible because the constants in the uniform Gaussian envelopes above were chosen before decreasing epsilon_0. Both other terms of (1) are exponentially negligible relative to the negative term. Thus \(\mathcal L(f^2)<0\) at extra variance delta, uniformly. Upward closure of Gaussian smoothing proves \(\Delta_1>\delta\).

Finally \(T\ge c(1+\log u)\), so
\[
\delta=\frac{\epsilon_0 T}{2 A u^2(1+\log u)^2}
\ge \frac{c_q}{A u^2(1+\log u)}.
\]
This proves Theorem A. When rho<=B log z, u is bounded, and the uniform upper theorem gives the matching logarithmic order. When \(\rho/\log z\to\infty\) but \(\log\rho=o(\log z)\), the displayed lower bound times rho² diverges as claimed.

## 2. Targeted high lattice atoms in the polynomial growth regime

For Theorem B put \(t=\rho/z\), \(\varepsilon=1/\rho\) (different from epsilon in section 1). The beta-band hypothesis is exactly \(t=\varepsilon^\theta\) with \(\theta=(\log z-\log\rho)/\log\rho\) in a compact subinterval \([\theta_-,\theta_+]\) of (0,infinity). The once-shifted moments geometrically scaled by z^n, before the extra Gaussian factor, have the exact expansion
\[
\frac{h_{n+1}}{z^n}
=\prod_{i=1}^{n}(1+tq^i+\varepsilon t q^{n+1})
=\sum_{k\ge0}t^k
  \sum_{b=0}^k\varepsilon^b q^{b(n+1)}
   \binom{n-k+b}{b} e_{k-b}(q,q^2,\ldots,q^n). \tag{6}
\]
At integer n the sum stops at n. This follows by choosing k nonconstant factors, of which b supply the common term \(\varepsilon q^{n+1}\) and k-b the q^i term. For \(r=k-b\), the elementary symmetric polynomial in (6) equals
\[
e_r(q,\ldots,q^n)=C_r\prod_{a=0}^{r-1}(q^n-q^a),\qquad
C_r=\frac{q^r}{\prod_{a=1}^r(q^a-1)},\quad C_0=1.
\tag{7}
\]
This is the finite q-binomial identity. It vanishes when r>n. Interpreting the binomial in (6) as its degree-b polynomial in n is harmless: if r<=n but k>n, then \(0\le n-r<b\) so the binomial is zero. Consequently for n in any fixed bounded degree range, (6) can be used as a finite expansion with all coefficient polynomials defined even for k>n.

Each t^k coefficient in (6) is a combination, with constants depending on q,k, of \(\varepsilon^b q^{a n}P_b(n)\), where \(0\le a\le k\), \(P_b\) has degree <=b. At the top atom a=k, the exact polynomial for the term indexed by b is
\[
\varepsilon^b q^b C_{k-b}\binom{n-k+b}{b}.
\tag{8}
\]
At extra variance \(\delta=c\varepsilon^2\), let \(U\sim N(\delta/2,\delta)\) as before. On a polynomial square f², \(q^{an}P_b(n)\) acts by
\[
\mathbb E[P_b(\mathcal D)f(q^a e^U)^2],\qquad \mathcal D=x\frac d{dx},
\]
by checking monomials. This is an exact finite identity.

Fix a positive integer j, the targeted atom, and \(0<c<(q^j-1)(q^j-q^{j-1})\). Choose integers J>=j and H>=1 so that
\[
(J+1-j)\theta_->2,\qquad 2H>j\theta_++2 .
\]
Set \(a_*=q^j-1\) and the explicit polynomial
\[
f_\varepsilon(x)=(x-q^j e^{a_*\varepsilon})
       \prod_{\substack{0\le a\le J\\a\ne j}}(x-q^a)^H.
\tag{9}
\]
Its degree is fixed on the entire parameter band; its coefficients and their limits are bounded. At every nontargeted lattice atom a<=J, the square has an exact zero of order 2H, so the expectation of \(\mathcal D^m f_\varepsilon(q^a e^U)^2\) is \(O(\varepsilon^{\max(2H-m,0)})\) for each fixed m. To see the bound directly, factor out the remaining powers of \(e^U-1\), and bound the residual fixed-degree polynomial by \(C e^{C|U|}\); the Gaussian estimate \(\mathbb E |U|^v e^{C|U|}=O(\varepsilon^v)\) holds for each fixed nonnegative integer v. Multiplying by the explicit \(\varepsilon^b\) for derivative degree m<=b in (6) makes these terms \(O(\varepsilon^{2H})\). Their total for k<=J, including k=0, is o(\(t^j\varepsilon^2\)) by the choice of H.

At the target write \(D_*=q^j\prod_{a\ne j,\,0\le a\le J}(q^j-q^a)^H\ne0\). The log-coordinate Taylor expansion at u=0 gives
\[
f_\varepsilon(q^j e^u)=D_*(u-a_*\varepsilon)+O((|u|+\varepsilon)^2 e^{C|u|}).
\]
Differentiating this fixed finite product gives, under the same Gaussian,
\[
\begin{aligned}
\mathbb E f_\varepsilon(q^j e^U)^2
 &=D_*^2(c+a_*^2)\varepsilon^2+o(\varepsilon^2),\\
\mathbb E\mathcal D f_\varepsilon(q^j e^U)^2
 &=-2D_*^2 a_*\varepsilon+O(\varepsilon^2),\\
\mathbb E\mathcal D^2 f_\varepsilon(q^j e^U)^2
 &=2D_*^2+O(\varepsilon).
\end{aligned}
\]
All higher fixed derivatives are bounded. Thus every coefficient contribution from atom j is \(O(\varepsilon^2)\) after the \(\varepsilon^b\) factor. No term k<j can have atom j. The k>j, k<=J target contributions are \(O(t^{j+1}\varepsilon^2)\). All k>J terms of (6), up to twice the fixed degree of (9), are \(O(t^{J+1})=o(t^j\varepsilon^2)\), since the coefficient polynomials are bounded on this fixed degree range and all coefficients of (9) remain bounded.

It remains only the top atom a=k=j. Apply (8) and the three expansions above. The b=0 contribution is \(C_j D_*^2 (c+a_*^2)\varepsilon^2\); b=1 contributes \(-2q C_{j-1}D_*^2 a_*\varepsilon^2\); b=2 contributes \(q^2 C_{j-2}D_*^2\varepsilon^2\), with C_{-1}=0 when j=1. All b>=3 are o(\(\varepsilon^2\)). By (7), \(q C_{j-1}/C_j=q^j-1\) and \(q^2 C_{j-2}/C_j=(q^j-1)(q^{j-1}-1)\) for j>=2, with the latter also zero at j=1. Hence the full quadratic is
\[
\mathcal L(f_\varepsilon^2)
=t^j\varepsilon^2 C_j D_*^2
  \left[c-(q^j-1)(q^j-q^{j-1})+o(1)\right]<0.
\]
The error is uniform over the beta-band by the two strict exponent inequalities. This excludes extra variance \(c/\rho^2\). Since j can be chosen arbitrarily large before taking the limit, every fixed c>0 is excluded for all sufficiently large z, proving \(\rho^2\Delta_1\to+\infty\).

This high-atom witness uses higher order t terms constructively: the second derivative term is essential, and omitting it would give the wrong constant. The remaining rate in polynomial growth, and the possibility of a matching upper bound between this obstruction and \(O(1/\log(z/\rho))\), are open. All calculations are finite algebra and Gaussian Taylor estimates, not numerical eigenvalue extrapolation.
