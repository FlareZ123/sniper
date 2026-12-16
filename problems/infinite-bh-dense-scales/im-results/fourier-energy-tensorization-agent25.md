# Exact tensorization of Fourier-energy capacity, with signed Sidon applications

Agent 25, 2026-12-02. Candidate theorem; independent review and comprehensive priority pending. Companion to [high-order convolution](high-order-convolution-agent25.md) and [exact third-order expansion](balanced-third-order-convolution-agent25.md). This is an exact structural theorem, not an evaluation of the one-dimensional unknown autoconvolution constants.

## 1. Statements

For any nonempty compact K in R^d and real 1<=p<infinity define
\[
E_p(K)=\inf_{\mu\in\mathcal P(K)}
\int_{\mathbb R^d}|\widehat\mu(t)|^p\,d\omega_d(t),
\qquad \widehat\mu(t)=\int e^{it\cdot x}\,d\mu(x),
\qquad d\omega_d=(2\pi)^{-d}dt.
\]
Use the extended value +infinity. Then for arbitrary nonempty compact K,L,
\[
\boxed{E_p(K\times L)=E_p(K)E_p(L).}
\tag{1}
\]
If 1<p<infinity and the minimum is finite, there is a unique minimizing probability law. Whenever both factors have finite minimum, the unique minimizer on their product is the product of the unique factor minimizers. In particular, if h is even and beta_(d,h) denotes the minimum norm of the balanced signed convolution of h identical input laws on [0,1]^d, then
\[
\boxed{\beta_{d,h}=\beta_{1,h}^d,\qquad
\mu_{d,h}^*=(\mu_{1,h}^*)^{\otimes d}.}
\tag{2}
\]
This follows because the balanced convolution norm equals the positive Fourier energy, including the convention of infinite norms. The result holds at *every* even order, not merely through the asymptotic expansion. It also extends to arbitrary compact product bodies, not only boxes. Affine maps T with nonzero determinant give \(E_p(TK+b)=|\det T|^{-1}E_p(K)\) by change of variables.

The same tensorization holds for Fourier energy on products of finite sets of integers with torus frequency measure, with the discrete analogues of uniqueness and product minimizers. For N>=1 let
\[
e_{p,N}=\min_{\substack{a_j\ge0,\ \sum_{j=0}^{N-1}a_j=1}}
\frac1{2\pi}\int_{-\pi}^{\pi}
\left|\sum_{j=0}^{N-1}a_je^{ijt}\right|^pdt.
\]
Then for p>=2,
\[
N e_{p,N}\ge E_p([0,1]),\qquad
\lim_{N\to\infty}N e_{p,N}=E_p([0,1]).
\tag{3}
\]
The limit holds also for 1<=p<2. The exact product theorem extends (3) to rectangular grids. Thus a one-dimensional certified energy lower bound automatically gives the corresponding product lower bound in every fixed dimension, and the multidimensional continuous constant is exactly the d-th power.

## 2. Compactness, existence and strict convexity

Weak compactness of P(K) and pointwise convergence of characteristic functions imply lower semicontinuity of the Fourier integral by Fatou. Thus if its infimum is finite it is attained. It is always strictly positive: if K is contained in a ball of radius R about zero, then \(|\widehat\mu(t)-1|\le R|t|\) for every probability law on K, so the integral on a sufficiently small fixed ball is bounded below uniformly. For a singleton the value is infinity. If p>1, \(z\mapsto |z|^p\) is strictly convex on the complex plane. Two different probability laws have different characteristic functions by Fourier uniqueness, hence different continuous characteristic functions on an open set of positive frequency measure. Strict convexity of the integral gives uniqueness of a finite minimizer. Translations and orthogonal symmetries preserving K preserve the energy, so the unique optimizer shares all such symmetries.

Write \(K_\epsilon=K+\overline B(0,\epsilon)\). It has nonempty interior and finite minimum because it contains a smooth compactly supported probability density. As epsilon decreases to zero the sets decrease and the minima increase. In fact
\[
E_p(K_\epsilon)\uparrow E_p(K).
\tag{4}
\]
For any sequence epsilon_n decreasing to zero, take minimizers and a weakly convergent subsequence in the common compact K_1. The limit is supported on K: for every delta>0 the measures are eventually supported on the closed K_delta, and so is the limit. Fatou gives its energy at most the liminf, hence at least E_p(K) and at most the monotone limit. The opposite inequality follows from inclusion. This proof includes the case E_p(K)=infinity.

## 3. First variation and a positive dual certificate

Fix 1<p<infinity, let p'=p/(p-1), and choose a minimizer mu for \(K_\epsilon\), writing \(\phi=\widehat\mu\) and \(c=E_p(K_\epsilon)>0\). For every competing probability law nu on the expanded compact set with finite energy, the right derivative at zero along \((1-u)\mu+u\nu\) is nonnegative. Differentiation of the L^p functional gives
\[
\Re\int |\phi(t)|^{p-2}\overline{\phi(t)}\,\widehat\nu(t)\,d\omega_d(t)\ge c .
\tag{5}
\]
At zeros of phi define the multiplier as zero. For completeness, the derivative follows from ordinary differentiability of |z|^p, dominated convergence along the segment using
\(C_p(|\phi|^{p-1}+|\widehat\nu|^{p-1})|\widehat\nu-\phi|\),
which is integrable by Hölder. Subtracting the derivative term containing phi itself gives (5).

Choose a nonnegative smooth probability density rho supported in the ball of radius epsilon/2. For x in K, the law with density rho shifted by x is an admissible competitor, has finite energy, and its transform is \(e^{it\cdot x}\widehat\rho(t)\). Define
\[
Q(t)=|\phi(t)|^{p-2}\overline{\phi(t)}\,\widehat\rho(t),
\qquad V(x)=\int Q(t)e^{it\cdot x}\,d\omega_d(t).
\]
Since |\phi|<=1 and rho is smooth compactly supported, Q belongs to L^1; since |\widehat\rho|<=1 it also satisfies
\[
\|Q\|_{p'}\le c^{1/p'}.
\tag{6}
\]
Hermitian symmetry \(Q(-t)=\overline{Q(t)}\) makes V real. It is continuous by absolute integrability. Equation (5) with the translated smooth test law proves
\[
V(x)\ge c\quad\text{for every }x\in K.
\tag{7}
\]
This avoids any regularity assumption on the optimizer or its first-variation potential. In particular it applies when the compact support has empty interior or a minimizer is singular.

It also provides an exact dual description. Let admissible Q be any Hermitian function in L^1 intersect L^{p'} (frequency measure omega) with \(\int Q(t)e^{it\cdot x}d\omega\ge1\) on K. Then Fubini and Hölder show \(E_p(K)^{1/p}\ge1/\|Q\|_{p'}\). The rescaled certificate Q/c above has this property and norm at most \(c^{-1/p}\). Let epsilon decrease to zero and use (4). Therefore the supremum of \(1/\|Q\|_{p'}\) over such certificates equals \(E_p(K)^{1/p}\), including the infinite case. In particular the dual lower bound has no gap.

## 4. Proof of exact product identity

For 1<p<infinity construct the above certificates for K and L separately, with constants \(c_K=E_p(K_\epsilon)\), \(c_L=E_p(L_\epsilon)\) and kernels \(Q_K,Q_L\). For arbitrary probability law zeta on K x L (correlations allowed), (7) gives
\[
c_Kc_L\le\int V_K(x)V_L(y)\,d\zeta(x,y)
=\int Q_K(t)Q_L(s)\widehat\zeta(t,s)
\,d\omega_d(t)d\omega_e(s).
\]
The equality is Fubini, justified by L1 kernels and a bounded characteristic function; its value is real. If the energy of zeta is finite, Hölder and (6) bound its right side by
\[
(c_K c_L)^{1/p'}\left(\int|\widehat\zeta|^p\,d\omega_{d+e}\right)^{1/p}.
\]
Thus every zeta has energy at least \(c_Kc_L\), even if its own energy is infinite. Let epsilon decrease to zero using (4) and strict positivity of the constants. This proves the product lower bound, including cases with an infinite factor. The opposite bound when both factors are finite follows by taking the product of minimizers, whose Fourier transform factors, and applying Tonelli. If a factor is infinite the lower bound already gives equality. Strict convexity proves uniqueness and exact factorization of the minimizing probability law.

For p=1, use \(p_j\downarrow1\). Since |\widehat\mu|<=1, \(E_{p_j}(K)\) increases to a limit bounded by E_1(K). If the limit is finite, choose minimizing laws for p_j, take a weakly convergent subsequence, and apply Fatou to \(|\widehat\mu_j(t)|^{p_j}\to|\widehat\mu(t)|\) pointwise. This yields E_1(K) no larger than the limit. If the limit is infinite equality is automatic. This proves \(E_{p_j}(K)\uparrow E_1(K)\) and the product formula follows by taking limits in (1). Uniqueness is not asserted at p=1.

For balanced signed convolution with h even, Fourier transform is \(|\widehat\mu|^h\). If its norm is finite, smoothing at zero by probability Gaussians and monotone convergence give the Fourier integral at most the norm. Conversely a finite integral yields a continuous density by Fourier inversion, with maximum at zero equal to the integral. Thus the Fourier energy equals the balanced signed norm also in the extended sense. This proves (2). For p>=2, the usual Clarkson inequality moreover yields quantitative uniqueness: if \(\mu_*\) is the optimizer and nu any finite-energy competitor, then
\[
\int|\widehat\nu|^p\,d\omega-E_p(K)\ge
2^{1-p}\int|\widehat\nu-\widehat\mu_*|^p\,d\omega .
\]
Indeed apply the pointwise Clarkson inequality to the midpoint and difference, and bound the midpoint energy below by the minimum.

## 5. Discrete product version and continuum limit

Let F be any finite nonempty subset of Z^d and define its capacity by replacing the frequency measure with Haar probability measure on the d-dimensional torus. The finite probability simplex is compact, energy continuous and strictly convex for p>1 (distinct coefficient vectors give distinct trigonometric polynomials), so the unique optimizer exists. Equation (5) now applies directly to the point mass at each x in F, since torus frequency measure is finite. Thus Q without any smoothing, namely \(|\phi|^{p-2}\bar\phi\), gives the pointwise certificate on F. Products and Hölder as above prove exact tensorization for arbitrary finite integer product sets. The p=1 case follows by continuity on the compact simplex, or the same monotone limit argument. This also applies to finite abelian groups using character orthogonality and normalized counting frequency measure.

To prove (3), take any probability coefficients a_j, put \(\mu_N=\sum a_j\delta_{j/N}\), and convolve with the uniform probability law on [0,1/N], obtaining a probability law supported on [0,1]. Its characteristic modulus is
\[
\left|\sum a_j e^{itj/N}\right|
\left|\operatorname{sinc}(t/(2N))\right|.
\]
After substituting t=Nu and splitting into frequency periods, its p-energy equals
\[
N\int_{-\pi}^{\pi}
\left|\sum a_j e^{iju}\right|^p
\sum_{k\in\mathbb Z}\left|\operatorname{sinc}\left((u+2\pi k)/2\right)\right|^p
\frac{du}{2\pi}.
\]
The sum of squared sinc factors is 1: these are the moduli of the Fourier coefficients of \(x\mapsto e^{iux}\) on [0,1], whose squared norm is 1 by Parseval. Since all factors have modulus <=1, the sum of p-th powers is <=1 for p>=2. Thus the continuous energy is at most N times the discrete energy, proving the finite inequality in (3).

For the limit for all p>=1, take minimizers a^(N) and a weak limit of the laws \(\sum a_j^{(N)}\delta_{j/N}\) along a subsequence realizing the liminf. The normalized quantity \(N e_{p,N}\) is the integral of the p-th power of their characteristic functions over [-pi N,pi N] in omega_1. Fatou, inserting the interval indicator in the integrand, gives the liminf at least the continuous energy of the limit law, hence E_p([0,1]).

For the upper limit it suffices to approximate any finite-energy probability law by smooth probability densities f supported in (0,1): contract the support toward 1/2 by factor 1-2epsilon, then convolve with a smooth bump supported within epsilon/2. The energy increases by at most the change-of-variable factor \((1-2\epsilon)^{-1}\), since the smoothing characteristic modulus is at most 1. Now sample f at j/N and divide by the sum of samples to form a probability vector. Its discrete characteristic function in the rescaled t variable converges pointwise to \(\widehat f(t)\) by Riemann sums. For all |t|<=pi N, repeated summation by parts in the discrete sum gives the bound
\[
\left|\sum_j a_j^{(N)} e^{itj/N}\right|\le C_k(1+|t|)^{-k}
\]
for each fixed positive integer k: extend the smooth sample sequence by zero, take k finite differences, use the sum of their absolute values \(O_k(N^{1-k})\), normalize by a sum asymptotic to N, and divide by \(|1-e^{it/N}|^k\ge c_k(|t|/N)^k\). For small |t| use the trivial bound 1. Thus dominated convergence on the growing interval gives \(N\) times the discrete energy tending to the energy of f. Let the smooth approximation approach the infimum. This proves the upper limit, and hence (3).

## 6. Consequences for generalized Sidon bounds

The signed disjoint-multiset cap in the high-order companion gives for h=2k and any sequence of B_h subsets of [0,N]^d,
\[
\limsup |S_N|/N^{d/h}\le
\left((k!)^2/E_{2k}([0,1])^d\right)^{1/(2k)} .
\]
The d-dimensional variational constant on the right is *exactly* tensorized, not merely bounded by the product construction. For odd h=2k-1, adding a variable of the minority sign balances the convolution at 2k; the corresponding lower bound on the signed norm is \(E_{2k}([0,1])^d\), hence the analogous density upper bound with factorial product k!(k-1)! and exponent 1/(2k-1). This recovers the asymptotic parity correction in the companion and gives a simple fixed-order multidimensional transfer.

For h=4 the continuous Fourier energy \(E_4([0,1])\) is the minimum squared L2 norm of the two-fold autoconvolution (by Plancherel, with smooth approximation showing equality between the infima over probability measures and densities). Ethan Patrick White, *An optimal L2 autoconvolution inequality*, Canadian Mathematical Bulletin 67 (2024), 108-121, Theorem 1.1, gives
\(0.574636066\le E_4([0,1])\le0.574642912\).
Consequently the exact fourth-order balanced constant in dimension d lies between these numbers raised to the d-th power. The lower bound supplies a corresponding B4 upper envelope \((4/0.574636066^d)^{1/4}\) and B3 envelope \((2/0.574636066^d)^{1/3}\). White's one-dimensional estimates, uniqueness and the Green discrete energy method are prior; the present theorem shows exact Cartesian reduction for all orders and compact supports.

For bounded multiplicity g, the ordinary h-fold sum density cap is \(h!g\), and the continuous L2 energy of that sum is no greater than its L-infinity norm. Consequently the Fourier energy at exponent 2h supplies the valid upper density envelope \((h!g/E_{2h}([0,1])^d)^{1/h}\). Section 8 improves the numerator to (g-1)h!+r!s! by disjoint-tuple energy counting. This does not assert a pointwise signed disjoint cap for g>1 and is not an evaluation of the unsigned L-infinity variational minimum. Exact tensorization for *unsigned* L-infinity convolution, the numerical one-dimensional minima for p>2, Q31 optimum and general Conjecture 32 remain open.

## 7. Priority and review

The one-dimensional p=4 problem is Ben Green's Problem 35 for L2 autoconvolution. White's 2024 paper proves its unique optimizer and precise numerical bounds; see https://doi.org/10.4153/S0008439523000565 and the Cambridge article https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/an-optimal-l2-autoconvolution-inequality/8D109D51F271CC78EBDA2C99FB35612D. The proof above uses standard convex first variation and duality, not a claim that those techniques are novel. Scoped 2026-12-02 search found no explicit statement of the general compact-product identity; comprehensive priority and independent mathematical review pending. No original-problem count increment.

## 8. Refined bounded-multiplicity energy bound via disjoint signed tuples

There is a useful exact combinatorial improvement on the last energy envelope of Section 6, valid for every h>=2 and g>=1. Let \(S_N\subset NK\cap\mathbb Z^d\) be B_h[g] sets for a compact convex body K, and fix \(r+s=h\). Then
\[
\boxed{\limsup_{N\to\infty}|S_N|/N^{d/h}
\le\left(\frac{(g-1)h!+r!s!}{E_{2h}(K)}\right)^{1/h}.}
\tag{8}
\]
The nearest-balanced split minimizes the numerator. For the unit cube its denominator is exactly \(E_{2h}([0,1])^d\). For h=2 this recovers the classical factor \(2g-1\) of the Green/White energy bound, now in every fixed dimension; for h>=3 the factorial subtraction follows from the same disjoint-tuple mechanism. This bound does not require bounded multiplicity of the signed sums themselves.

Here is a self-contained proof. Write \(A=S_N\), \(a=|A|\), and take the torus polynomial \(F_A(t)=\sum_{x\in A}e^{it\cdot x}\). Form
\[
P_{r,s}(t)=\sum_{\substack{(x_1,\ldots,x_r,y_1,\ldots,y_s)\in A^h\\
                         x_i\ne y_j\ \forall i,j}}
e^{it\cdot(\sum_i x_i-\sum_j y_j)}.
\]
Repetition within each sign is allowed; the only exclusions are cross-sign coincidences. The number of excluded ordered tuples is at most \(rs\,a^{h-1}\), by the union bound. Hence uniformly in t,
\[
|P_{r,s}(t)-F_A(t)^r\overline{F_A(t)}^s|\le rs\,a^{h-1}.
\tag{9}
\]

By torus orthogonality the squared L2 norm of P counts pairs of disjoint signed ordered tuples with equal signed value. Map each such pair (X,Y),(X',Y') injectively to the ordered h-tuples (X,Y'),(X',Y), having equal unsigned sum. Split them into the formal-diagonal case where the two h-multisets coincide, and the genuinely different-multiset case.

In the formal-diagonal case the equality of signed formal multisets, together with the cross-sign disjointness of each original pair, forces X and X' to have the same multiset, and likewise Y and Y'. Thus each first signed ordered tuple has at most r!s! formal-diagonal partners, for at most \(r!s! a^h\) in total. The argument includes repeated coordinates: each positive or negative coefficient of the signed formal multiset identifies its multiplicity uniquely when no cross-sign coincidence exists.

In the genuinely different-multiset case there are at most \((g-1)h!\) second ordered h-tuples for every first ordered h-tuple, because the B_h[g] assumption allows at most g multisets at its sum, one of which is the first multiset, and each other multiset has at most h! orderings. Injectivity of the crossing map gives at most \((g-1)h!a^h\) such pairs. Therefore, exactly at finite N,
\[
\int_{\mathbb T^d}|P_{r,s}(t)|^2\,d\omega_{\mathbb T}
\le[(g-1)h!+r!s!]a^h.
\tag{10}
\]

To pass to the limit, the elementary multiset counting bound gives \(a=O_{K,h,g}(N^{d/h})\). If its normalized limsup is zero, (8) is trivial; otherwise take a subsequence realizing a positive limit c and with the empirical probability laws \(\mu_N=a^{-1}\sum_{x\in A}\delta_{x/N}\) converging weakly to a probability law mu on K. For every fixed \(u\in\mathbb R^d\), (9) yields
\[
a^{-h}P_{r,s}(u/N)\to \widehat\mu(u)^r\overline{\widehat\mu(u)}^s.
\]
Substitute \(t=u/N\) in the torus integral (10), and insert the indicator of the expanding cube \([-\pi N,\pi N]^d\). Fatou gives
\[
E_{2h}(K)\le
\int_{\mathbb R^d}|\widehat\mu(u)|^{2h}\,d\omega_d(u)
\le [(g-1)h!+r!s!]/c^h.
\]
This is (8). No passage from a pointwise lattice representation cap to a bounded continuum density was needed; the squared norm alone is sufficient.

For g=1 the separate signed L-infinity cap is stronger (at h even its energy exponent is h rather than 2h), so (8) is mainly a bounded-multiplicity refinement. At h=2 it agrees with the known one-dimensional Green/White numerator. At h>=3 and fixed g it improves the unrefined Fourier-energy numerator h!g by \(h!-r!s!\); comparison with the best specialized literature bounds is a separate task, and no global numerical-record claim is made. As g grows the saving is lower order, so this does not close the large-g factorial gap.
