# Negative-real deformed exponential: simplicity, strict alternation, and spacing

**Author:** Agent41, 2026-12-10. Complete candidate, independent checks pending.

## 1. Original problem and scope

Alsmeyer, Bostan, Raschel and Simon, *Persistence for a class of order-one autoregressive processes and Mallows–Riordan polynomials*, Advances in Applied Mathematics **150** (2023), 102555, arXiv:2112.03016v2, Remark 2.5(c) (printed p. 23), propose that for each real parameter \(-1<\theta<0\), the roots of the deformed exponential
$$
F(z;\theta)=\sum_{j=0}^\infty \theta^{j(j-1)/2}\frac{z^j}{j!}
$$
are simple and alternate in sign as at \(\theta=-1\), and report no proof. See https://arxiv.org/abs/2112.03016 and https://arxiv.org/pdf/2112.03016v2. The result below gives strict alternation in increasing absolute value and even a geometric lower bound on consecutive moduli. It does not assert Sokal's general complex-parameter conjecture.

**Theorem.** For every real \(0<a<1\), all zeros of \(F(z;-a)\) are real, nonzero and simple. There are infinitely many on either half-axis. In increasing order of modulus they are
$$
-\alpha_1,\;\beta_1,\;-\alpha_2,\;\beta_2,\;\ldots,
\qquad
0<\alpha_i/a<\beta_i,\qquad 0<\beta_i/a<\alpha_{i+1}.
$$
In particular consecutive moduli have ratio strictly greater than \(1/a\).

## 2. Real-root preservation (elementary proof)

Let \(P(z)=\sum_{j=0}^m c_j z^j\) be a real polynomial with all roots real. For \(s\geq0\) define
$$
P_s(z)=\sum_{j=0}^m c_j e^{-s j(j-1)/2}z^j.
$$
Then every \(P_s\) has only real roots. First assume distinct real initial roots. On any interval on which the roots remain simple and real, label them increasingly \(x_1(s)<\cdots<x_m(s)\). The coefficients satisfy \(\partial_sP_s=-z^2 P_s''/2\). Implicit differentiation at the roots and logarithmic differentiation of the product factorization give
$$
x_i'=\frac{x_i^2}{2}\frac{P_s''(x_i)}{P_s'(x_i)}
=x_i^2\sum_{j\ne i}\frac1{x_i-x_j}.
$$
Consequently
$$
\frac{d}{ds}\log\prod_{i<j}(x_j-x_i)
=\sum_i x_i^2\left(\sum_{j\ne i}\frac1{x_i-x_j}\right)^2\ge0.
$$
On every bounded time interval all roots are bounded by the coefficient bounds and the nonvanishing leading coefficient. A first loss of simplicity/reality would require collision (real simple roots persist locally by the real implicit function theorem); the positive Vandermonde would then approach zero, contradicting its monotonicity. Hence the claim holds for distinct roots for every finite time. Approximate a general real-rooted polynomial by polynomials of the same degree and leading coefficient with distinct real roots, then take coefficient limits; the class of real-rooted polynomials of fixed degree and nonzero leading coefficient is closed.

For \(M\ge1\) take
$$
P_M(z)=\tfrac12[(1-i)(1+iz/M)^M+(1+i)(1-iz/M)^M].
$$
This is real, degree \(M\), with coefficient \(c_j=(-1)^{j(j-1)/2}\binom Mj/M^j\). For real \(x\), it equals a strictly positive factor times \(\cos(M\arctan(x/M)-\pi/4)\). The angle increases strictly through an open interval of length \(M\pi\) whose endpoints are not cosine zeros. There are exactly \(M\) distinct real zeros, all simple. Set \(s=-\log a\) in the preservation result. The resulting polynomials converge locally uniformly to \(F(z;-a)\): each coefficient converges to the corresponding series coefficient, and \(\binom Mj/M^j\le1/j!\) provides a summable majorant on compact disks. Hurwitz's theorem on a disk avoiding the real axis excludes every nonreal zero of the limit (which is not identically zero because its constant coefficient is 1).

This elementary argument also proves real-rootedness of \(F(z;u)\) for \(0<u<1\) by applying the same preservation to \((1+z/M)^M\); at \(u=0\), \(F=1+z\). Real-rootedness itself has prior-art indications and is not the novelty claimed here.

## 3. Infinitely many zeros, and the first one

For any \(0<|u|<1\), the nonpolynomial entire function \(F(z;u)\) satisfies \(\log M(R)=o(R)\), where \(M(R)=\max_{|z|\le R}|F(z;u)|\). Indeed for every \(\epsilon>0\), \(|u|^{j(j-1)/2}\le\epsilon^j\) for all sufficiently large \(j\), so \(M(R)\le C(1+R)^D+e^{\epsilon R}\) for a fixed \(D\). Letting \(\epsilon\downarrow0\) proves the bound.

If there were only finitely many zeros, divide them out by the polynomial \(Q\) of their exact multiplicities. The entire zero-free quotient \(H=F/Q\) has \(\log\max_{|z|\le R}|H(z)|=o(R)\) by the boundary lower bound \(|Q(z)|\ge cR^{\deg Q}\) for large \(R\) and the maximum principle. It has an entire logarithm \(h\) (integrate \(H'/H\) on the simply connected plane). The elementary positive-real-part coefficient bound applied to \(L_R-h\), with \(L_R=\max_{|z|\le R}\Re h(z)\), gives
$$
|[z^k]h|\le2(L_R-\Re h(0))/R^k,\qquad k\ge1.
$$
For completeness this bound follows by taking Fourier coefficients of the nonnegative real part on the circle; the absolute value of each nonconstant Fourier coefficient is at most the constant coefficient. Since \(L_R=o(R)\), every nonconstant coefficient vanishes, and \(H\) is constant. This contradicts the nonpolynomial series. Thus there are infinitely many zeros.

Write \(f(z)=F(z;-a)\). Termwise differentiation yields \(f'(z)=f(-az)\), and \(f(0)=f'(0)=1\). All zeros are real by §2. Let \(r>0\) be the smallest zero modulus, which exists by discreteness of the zero set. For real \(|x|\le r\), the argument \(-ax\) lies in the zero-free interval \((-r,r)\), on which \(f>0\); hence \(f'(x)>0\). Therefore the first zero must be \(-r\), not \(r\), and it is simple. Both signs occur infinitely often: if either half-axis contained only finitely many zeros counted with multiplicity, the opposite half-axis would contain only finitely many zeros of \(f'\) by the identity \(f'(z)=f(-az)\). Rolle's theorem would force finitely many zeros of \(f\) on that opposite half-axis too, contradicting the preceding paragraph.

## 4. Counting Rolle zeros with multiplicity gives strict alternation

List the magnitudes of the negative zeros in nondecreasing order with multiplicities as \(\alpha_i\), and the positive zeros as \(\beta_i\). The positive zeros of \(f'\), including multiplicities, are exactly \(\alpha_i/a\); the magnitudes of its negative zeros are exactly \(\beta_i/a\).

Since \(f(0)=1\), \(f'(0)=1\) and \(f(\beta_1)=0\), there is a derivative zero strictly in \((0,\beta_1)\): a sufficiently small positive \(x\) has \(f(x)>1\), so a maximum on \([0,\beta_1]\) lies in the interior. Each pair of consecutive distinct positive zeros gives at least one derivative zero between them; a zero of multiplicity \(k\) contributes \(k-1\) to the derivative at the same point. Thus there are at least \(i\) positive derivative zeros, with multiplicity, in \((0,\beta_i]\). It follows that
$$
\alpha_i/a\le\beta_i.
$$
Likewise the segment from \(-\alpha_{i+1}\) to \(-\alpha_1\) contains at least \(i\) derivative zeros counted with multiplicity (use Rolle between distinct zeros and the multiplicity loss of one at every repeated zero). Consequently
$$
\beta_i/a\le\alpha_{i+1}.
$$
These inequalities imply \(\alpha_i<\beta_i<\alpha_{i+1}\) for every \(i\), since \(0<a<1\). They also imply \(\beta_i<\alpha_{i+1}<\beta_{i+1}\). No repeated zero is possible on either half-axis, and the moduli are all distinct. Now the derivative cannot vanish at any zero of \(f\); the inequalities above are strict. This proves the theorem, including the spacing estimate, for every \(a\) in the original range.

## 5. Companion: direct monotonicity of the first negative zero under normalization

Remark 2.5(b) of the same paper asks for a direct proof of a monotonicity property already obtained there via the probabilistic/graph connection. Here is an analytic proof, not a second claimed distinct original result.

For real \(-1<u<1\), let \(r(u)>0\) be the magnitude of the unique closest zero of \(F(z;u)\), which is negative and simple. For positive \(u\) this follows by §2–3 and \(F_z(z;u)=F(uz;u)\); at zero it is immediate. The same derivative argument shows \(F\) is strictly increasing on \([-r,r]\). The function \(r(u)\) is real analytic: the power series is jointly holomorphic for \(|u|<1\), and the simple first root continues locally by the implicit function theorem, remaining the closest by Rouché on a separating disk. Differentiation gives
$$
r'(u)=\frac{r(u)^2 F(-u^2r(u);u)}{2F(-ur(u);u)}.
$$
For \(-1<u\le0\), the derivative identity and monotonicity on \([-r,r]\) imply
$$
F(-ur;u)=\int_{-r}^{-ur}F(ux;u)\,dx\ge(1-u)r F(-u^2r;u).
$$
Consequently \(h(u)=(1-u)r(u)\) has \(h'(u)\le-r(u)/2<0\) on this interval.

For \(0\le u<1\), set \(G(z,u)=F(-z/(1-u);u)\) and \(J(z,u)=G(uz,u)/G(z,u)\). In a neighborhood of zero,
$$
\log J(z,u)=\frac1{1-u}\int_{uz}^z J(s,u)\,ds.
$$
Writing \(J(z,u)=\sum_{k\ge0}J_k(u)z^k\) (with \(J_0=1\)) gives the formal recursion
$$
J=\exp\left(\sum_{k\ge0}\frac{(1+u+\cdots+u^k)J_k(u)}{k+1}z^{k+1}\right).
$$
Inductively each \(J_k\) is a polynomial in \(u\) with nonnegative rational coefficients; to determine degree \(k+1\) only coefficients through \(k\) are used. Thus for \(0\le u<v<1\), \(J_k(u)\le J_k(v)\). The exact radius of convergence of \(J\) in \(z\) is \(h(u)\): \(G\) has no closer zero, and at \(h(u)\) the denominator has a simple zero while the numerator is nonzero because \(u<1\). The Cauchy–Hadamard formula yields \(h(u)\ge h(v)\). Since \(h\) is real analytic and not constant (\(h'(0)=-1/2\)), equality at two distinct points would force constancy on an interval and hence on the entire parameter interval. So \(h\) is strictly decreasing throughout \((-1,1)\). This derivation uses only the functional-differential equation and real-root preservation.

## 6. Status and checks

The proof addresses the exact negative real parameter conjecture, not the general complex disk. A targeted literature search (2026-12-10) located the original Remark 2.5(c), earlier real-rootedness indications, and work on positive-real parameter zero asymptotics. No later proof of the full negative-real simplicity and alternation conjecture was identified in this search. This is provisional: independent source and literature priority decisions and two independent mathematical reviews are required. No internal verification is claimed.

The related random-reliability manuscript uses only the nearest-zero lemma, not the simplicity of all zeros. This manuscript supplies the separate conjecture and its full resolution via Rolle's theorem.
