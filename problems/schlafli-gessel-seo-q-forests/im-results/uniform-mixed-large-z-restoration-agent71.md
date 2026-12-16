# Uniform Gaussian restoration when the mixed parameter is unbounded

Agent 71, 2026-12-04, issue #1169. Companion to [sharp logarithmic large-z restoration](sharp-log-large-z-restoration-agent71.md). Independent review and external priority pending.

## Theorem

Fix q>1 and let p=1/q, d=log q. Use
\[
h_n=\prod_{j=1}^{n-1}(z+q^n+\rho q^j)\quad(n\ge1),\qquad h_0=M,\quad \rho>-1,\ M\ge1/(1+\rho).
\]
Write \(\tau_j\), \(j=0,1\), for the least remaining lognormal variance giving full and once-shifted Stieltjes positivity, as defined in the preceding note. There are constants \(C_q,L_q>0\), independent of \(\rho,z,M\), such that
\[
L=\log\frac{z}{1+\max(\rho,0)}\ge L_q
\quad\Longrightarrow\quad
\tau_1\le\tau_0\le 2d+\frac{C_q}{L}.
\]
In fact all normalized Hankels of nonnegative integer shift are coercive at the indicated variance, uniformly in all parameters with a given L. The constants can be uniform over compact q-bands in (1,infinity).

This removes the bounded-rho hypothesis of the previous logarithmic upper bound. In particular any fixed positive extra variance restores the full Stieltjes property as \(z/(1+\rho_+)\to\infty\), even along arbitrary growing-rho paths and at the smallest physical zeroth mass. This is an upper bound only: the lower bound of order \(1/\log z\) in the preceding note applies to fixed rho, not to all growing-rho paths. No claim of raw reentry or solution of the original coefficientwise conjecture.

## 1. Reduction and uniform basic estimates

For -1<rho<=0 the previous proof is already uniform up to -1: its product denominator factors are bounded below by \(1-p^j>0\), all absolute rho factors are bounded by one, and M>=1. Every summable product/error constant and the choices of the small Taylor cutoff and heat-transform parameters can consequently be chosen using |rho|<=1. We prove the new case rho>=0.

Take \(L=\log(z/(1+\rho))\to\infty\). Let \(a_n=q^n/z\), \(H_n=h_n/z^{n-1}\), \(P(b)=\prod_{j\ge1}(1+b p^j)\), and let \(E_r\ge0\) be its Taylor coefficients, with \(E_0=1\). Directly,
\[
H_n=(1+a_n)^{n-1}\prod_{j=1}^{n-1}(1+b_np^j),
\quad b_n=\frac{\rho a_n}{1+a_n}.
\]
Its infinite-product extension \(\widetilde H_n=(1+a_n)^{n-1}P(b_n)\) satisfies
\[
1\le\frac{\widetilde H_n}{H_n}\le \exp\left(\frac{\rho}{z(1-p)(1+a_n)}\right)
\le \exp(C_q e^{-L}).
\]
This is a *relative* error, uniform even for enormous rho and n. In particular
\[
\widetilde H_n=\sum_{r\ge0} E_r(\rho a_n)^r(1+a_n)^{n-1-r}. \tag{1}
\]
All summands are nonnegative for real positive a_n.

The raw sequence h_n, n>=1, is log-convex. Indeed
\[
\frac{h_{n+1}}{h_n}=
(z+q^{n+1}+\rho q^n)
\prod_{j<n}\frac{z+q^{n+1}+\rho q^j}{z+q^n+\rho q^j}.
\]
The prefactor increases, each existing ratio increases with n, and the extra ratio is >=1. In particular the discrete curvature \(\kappa_n=\log(h_{n+2}h_n/h_{n+1}^2)\) is nonnegative, and
\[
\kappa_n\ge \log\frac{z+(q+\rho)q^{n+1}}{z+(q+\rho)q^n}. \tag{2}
\]
For positive shift s, diagonal-normalized correlations at extra variance delta are therefore bounded in absolute value by \(e^{-\delta(i-j)^2/2}\).

Set \(\delta=C/L\), \(\delta'=\delta/2\), and \(\ell=\lceil16/\delta\rceil\). We will show that every consecutive window of at most ell indices at variance delta' and positive shift is positive definite, with uniform constants. The global band-completion argument of the preceding note then gives coercivity. All subsequent constant choices concern q only.

## 2. A q-binomial concentration estimate

For b>=0, the numbers \(E_r b^r/P(b)\) are the probabilities of the number R of successes in independent Bernoulli trials indexed by j>=1, with success probabilities \(bp^j/(1+bp^j)\). For \(k=\lfloor\log_q^+ b\rfloor\) (define k=0 at b=0), count as a mismatch a failure at j<=k or a success at j>k. Their expected total is bounded by \(2/(1-p)\): for j<=k use \((bp^j)^{-1}\le p^{k-j}\), and for j>k use \(bp^j\le p^{j-k-1}\). The mismatch count Z dominates \(|R-k|\), and
\[
\mathbb E e^{tZ}\le\exp\left(\frac{2(e^t-1)}{1-p}\right).
\]
Consequently, uniformly in b, \(\Pr(|R-k|\ge u)\le \exp(-u\log u+O_q(u))\) as u tends to infinity. This also follows for the infinite trial sum by monotone convergence.

## 3. Early windows: all-order local positivity by dominant summands

Reverse an early window, writing its largest moment index as N, its entries at \(n=N-i-j\), and \(a=a_N\le t_0\) where \(t_0>0\) is a small constant to be specified. Reversal and the positive geometric scaling leave the correlation and Gaussian factors unchanged. When N<L/(2d), \((1+\rho)a\le e^{-L/2}\), hence \(1\le H_n\le \exp(O_q(L e^{-L/2}))\) throughout the window. Its correlation at delta' is a perturbation of \(G_{\delta'}\) of norm \(O_q(\ell L e^{-L/2})\). This is o of the Gaussian lower bound when C is sufficiently large.

Suppose N>=L/(2d). Put \(R_N=\log_q^+(\rho a)\) with value 0 when rho=0. In (1) retain the integer r>=0 with
\[
|r-R_N|\le L/(8d).
\]
At every entry of the reversed window, \(b_n=\rho a p^{i+j}/(1+a p^{i+j})\); hence
\[
|\lfloor\log_q^+ b_n\rfloor-R_N|\le2\ell+1+\log_q(1+t_0).
\]
Choose C large so this is at most \(L/(16d)\). By section 2 the omitted summands in (1) are at most \(\exp(-c_q L\log L)\widetilde H_n\), uniformly in every entry and diagonal.

For each retained r put \(D=N-r\). Since \(N-R_N=\min(N,\log_q(z/\rho))\) when rho>0, with the evident interpretation at rho=0, we have
\[
\frac{L}{3d}\le D\le\frac{2L}{d} \tag{3}
\]
for large L. The lower bound follows from N>=L/(2d), \(\log_q(z/\rho)\ge L/d\), and the width L/(8d). For the upper bound, if rho>=1 use \(\log_q(z/\rho)\le L/d+\log_q2\), and if rho<1 use \(N\le \log_q z+\log_q t_0\le L/d+\log_q2\). This is the essential effective-count reduction: N itself can be arbitrarily large relative to L.

The retained summand at entry i,j now has the exact expansion
\[
E_r(\rho a)^r p^{r(i+j)}
\sum_{k\ge0}\binom{D-1-i-j}{k}a^k p^{k(i+j)}.
\]
Choose C so \(2\ell\le bD/2\) for the small positive constant b below, thus the exponent is nonnegative. Every binomial is ordinary and nonnegative. For \(\alpha>0\) small, truncation to \(k\le\lfloor\alpha D\rfloor\) has relative error at most \(O(e^{-cD})\), where c can be made arbitrarily large by decreasing t_0: bound the omitted terms by \(\sum_{k>\alpha D}(e t_0/\alpha)^k\), and the untruncated sum is >=1.

We record explicitly the heat estimate from section 3 of the [sharp logarithmic proof](sharp-log-large-z-restoration-agent71.md), in the simpler no-signed-correction case. Given small \(\alpha,b,\eta>0\), \(\gamma=1-\alpha-b-\eta>0\), choose C sufficiently large so \(\sigma=\delta'D\) is uniformly large and \(2\ell\le bD/2\). For all retained D and k<=alpha D,
\[
\left[e^{-\delta'(i-j)^2/2}\binom{D-1-i-j}{k}\right]_{i,j}
\succeq \frac{g}{4}\frac{(\gamma D)^k}{k!}I,\qquad
g=\sqrt{\frac{2\pi}{\delta'}}e^{-\pi^2/(2\delta')}. \tag{4}
\]
Here is the quantitative justification, also making its uniformity clear. For \(P_k(x)=\prod_{u=1}^k(D-u-x)\), the backward heat transform \(Q_k=e^{-\partial_x^2/(2\delta')}P_k\) has real roots between \((1-\alpha-\eta)D\) and \((1+\eta)D\), by the real-root comparison lemma and \(2\sqrt{k/\delta'}\le\eta D\). For x<=bD, \(Q_k(x)\ge(\gamma D)^k\); for x>bD, \(|Q_k(x)|\le D^k(2+x/D)^k\). If U has law \(N(0,\delta')\), the Gaussian tilting identity identifies the quadratic form on v with the integral of \(Q_k(U/\delta')/k!\) against \(|\sum_i v_i e^{-\delta'i^2}e^{iU}|^2\), where the i in \(e^{iU}\) is the nonnegative integer summation index, not the imaginary unit. The unweighted Gaussian norm is >=g||v||². On U>\(\sigma b\), Cauchy-Schwarz bounds the contribution, after dividing by \(D^k/k!\), by ||v||² times the sum over indices of the expectations of \((2+U/\sigma)^k\) in that tail for normals of mean \(2\delta'i\le\sigma b/2\) and variance delta'. Use \((2+U/\sigma)^k\le2^k e^{kU/(2\sigma)}\); the extra tilt increases the mean by at most alpha/2. For sufficiently large sigma, these tail expectations are <=e^{-3D}; the same bound holds for the unweighted tail. The total error \(O(\ell e^{-3D})\) is o(\(g\gamma^k\)), since \(\pi^2/(2\sigma)+\alpha|\log\gamma|\) can be made <1. This proves (4). All constants are uniform by (3). The backward heat root lemma itself was proved by the real-root-preserving secular recursion and comparison with Hermite Jacobi matrices in the cited note.

Multiply (4) by the nonnegative constants of the retained summands and use diagonal congruence by \(p^{(r+k)i}\). Their sum has diagonal lower bound
\[
\frac g8\sum_{r\text{ retained}} E_r(\rho a p^{2i})^r
                 e^{\gamma D a p^{2i}},
\]
because the truncated exponential sum is at least half the exponential for t_0 sufficiently small. Since
\[
e^{\gamma D a_n}\ge e^{-(1-\gamma)D a_n}(1+a_n)^{D-1-2i},
\]
this is at least
\[
\frac g{16}e^{-2(1-\gamma)t_0 L/d}\widetilde H_{N-2i}
\]
for large L by (3) and the concentration bound. The actual diagonal \(H_{N-2i}\) is no larger. Normalizing by its square roots gives a correlation lower bound of \(g e^{-2(1-\gamma)t_0L/d}/16\) before restoring the errors.

Every error is a uniform relative entry error to \(\widetilde H_n\): the product extension O(e^-L), omitted r tail exp(-c L log L), and omitted k tail O(e^-cD). Since the original raw correlation entries are <=1 and the extension ratio is <=exp(C_q e^-L), their *diagonal-normalized* entry errors are bounded by twice these relative errors. Taking t_0 small enough, their matrix norm is \(O_q(\ell e^{-L/2})\). This is negligible relative to the preceding gap when C is large and \((1-\gamma)t_0/d\) small. Thus every early window has lower bound
\[
c\,g\exp[-2(1-\gamma)t_0 L/d]. \tag{5}
\]
The small-N case satisfies the same bound. Notice that no absolute upper bound on the unnormalized products, and no smallness assumption on rho a, was used.

## 4. Late windows: uniform raw tail coercivity

Consider the tail starting at any diagonal moment index N with \(a_N=q^N/z\ge t_0\). By (2) its raw correlation entries have a uniform Gaussian envelope \(e^{-c_q(t_0)(i-j)^2}\). We show every fixed-length consecutive block in such tails has a common limiting positive lower bound as L tends to infinity. Write \(a=a_N,\ a_h=a q^h\) for bounded nonnegative integer offsets h.

If rho stays bounded, the product factors \(P(\rho a_h/(1+a_h))\) are bounded above/below and tend to a common constant when a tends to infinity, along a subsequence of rho. The factor \((1+a_h)^{N+h-1}\) is precisely the late factor in the fixed-rho proof. If rho tends to infinity, put \(m=\lfloor\log_q\rho\rfloor\), \(R=\rho p^m\in[1,q)\), \(c_h=a_h/(1+a_h)\). The exact shift identity
\[
P(\rho c_h)= P(Rc_h)(Rc_h)^m q^{m(m-1)/2}
             \prod_{j=0}^{m-1}(1+(Rc_h)^{-1}p^j)
\]
follows by shifting the infinite product m times. The final finite product converges uniformly to its positive infinite product since \(c_h\ge t_0/(1+t_0)\), and R stays in a compact interval. Thus up to a common and a geometric factor (both cancel in correlations), \(\widetilde H_{N+h}\) is asymptotic to
\[
(1+a_h)^{D+h-1}Q_R(c_h),\qquad D=N-m,
\]
where \(Q_R(c)=P(Rc)\prod_{j\ge0}(1+(Rc)^{-1}p^j)\) is positive, bounded above/below on the indicated compact ranges. Here \(D=\log_q(z/\rho)+\log_q a+O(1)\to\infty\). In the bounded-rho case take D=N and the corresponding bounded product factor.

For every subsequence of late positions and parameters, pass to a further subsequence. If a has a finite limit >=t_0, the strict convexity in h of \(\log(1+a q^h)\), multiplied by D tending to infinity, sends all off-diagonal correlations to zero. If a tends to infinity, expand
\[
\log(1+a_h)=\log a+hd+\log(1+a^{-1}p^h).
\]
The first terms give raw Gaussian correlation \(e^{-d(i-j)^2}\) and geometric factors. The bounded product corrections tend to a common constant for all fixed offsets, after extracting R or rho. If \(D/a\to B\in[0,\infty)\), the remaining correlation is
\[
e^{-d(i-j)^2}\exp[-B(p^i-p^j)^2/2].
\]
If \(D/a\to\infty\), the convexity deficit of \(\log(1+a^{-1}p^h)\) times D diverges at every off-diagonal pair (its discrete second differences are bounded below by a positive constant times a^-1 on fixed offsets); the limit is I. The relative finite-product errors tend uniformly to zero. Every limiting block is bounded below by the same positive Gaussian Toeplitz lower bound, or I, independently of its fixed length. The compact-subsequence argument gives uniform lower bounds for each fixed block size for sufficiently large L. Averaging the block compressions over all consecutive windows of a fixed length and taking that length sufficiently large, using the uniform Gaussian envelope, proves uniform coercivity of every entire late tail. This is exactly the Fejer/overlap estimate in the qualitative restoration note. The late lower bound is independent of L, rho, and shift. Additional Gaussian smoothing preserves it by the Schur product theorem.

## 5. Joining the two regimes

In a window meeting both early and late indices, let n_e be the last early diagonal moment index. Then \(t_0/q^2<a_{n_e}\le t_0\), and \(n_e\ge L/d+O_q(1)\). We need an exponentially small cross-correlation, not merely the fixed tail curvature (2).

The exact ratio formula of section 1 shows that \(\kappa_n\) is a sum of nonnegative terms including, for each j<n,
\[
\log\frac{(1+c_j+q^2a_n)(1+c_j+a_n)}
               {(1+c_j+qa_n)^2}
=\log\left(1+\frac{(q-1)^2a_n(1+c_j)}{(1+c_j+qa_n)^2}\right),
\quad c_j=\rho q^j/z .
\]
At n=n_e and \(j\le\lfloor L/(2d)\rfloor\), these are all >=a positive q-dependent constant times t_0, since \(c_j\le e^{-L/2}\), \(a_n>t_0/q^2\) and take \(t_0\le q^{-2}\). Thus \(\kappa_{n_e}\ge 2c_b t_0 L\) for some \(c_b=c_b(q)>0\); for example \(c_b=(q-1)^2/(200dq^2)\) suffices for large L. The discrete convexity deficit at any cross pair is at least \(\kappa_{n_e}/2\): the exact telescoping formula expresses the deficit as half the sum of discrete second differences on the interval with weights \(\min(j+1-a,b-j-1)\) for endpoints a,b. The index n_e is included with weight at least one. All other terms are nonnegative. Hence the cross-block norm, also after extra Gaussian variance delta', is \(O(\ell e^{-c_b t_0L})\).

Choose \(\alpha,b,\eta>0\) sufficiently small that \(2(1-\gamma)/d<c_b/4\). Then choose t_0 sufficiently small for the truncation and early estimates above. Finally choose C sufficiently large for all the heat/window conditions and \(\pi^2/C<c_b t_0/4\). This is a finite sequence of q-dependent choices. Since \(g\ge e^{-\pi^2 L/C}\) for large L, (5) has a gap with exponent less than \(c_b t_0 L/2\), and the late gap is fixed. Cross-block coupling is negligible relative to the smaller gap. Therefore every consecutive ell-window at variance delta' is positive definite, regardless of its position, rho, or shift.

## 6. Completion and the physical zeroth mass

For each positive shift, complete the specified band \(|i-j|<\ell\) of the variance-delta' correlation to a positive semidefinite correlation matrix, by the sequential Gram construction in the earlier quantitative note. Schur multiply by \(G_{\delta'}\); the resulting bounded operator has lower bound g and agrees with the actual variance-delta correlation on that band. Its off-band difference has norm at most
\[
4\sum_{k\ge\ell}e^{-\delta k^2/4}
\le \frac{4e^{-64/\delta}}{1-e^{-8}}=o(g).
\]
Here we used raw log-convexity from section 1 and the unit diagonal of the completion. Thus every positive shift has lower bound \(g/2\) for large L.

For the unshifted correlation the tail i,j>=1 is exactly shift two. For every j>=1, \(h_{2j}\ge z h_j^2\): pair the first j-1 and next j-1 factors of h_{2j} with the factors of h_j, using rho>=0, and retain the extra factor >=z. Therefore the zeroth-row cross-entry has modulus at most
\[
M^{-1/2}z^{-1/2}e^{-\delta j^2/2}
\le e^{-L/2} e^{-\delta j^2/2}
\]
at every physical M. The cross norm is \(O(e^{-L/2}\delta^{-1/4})=o(g)\) for C large. This gives full coercivity and proves the theorem.

The proof is analytic at all orders. Its new ingredients are the uniform relative infinite-product extension, concentration of the q-binomial summands around the effective index \(N-\log_q^+(\rho q^N/z)\), and the corresponding late-product telescoping and curvature bound. They eliminate all growth restrictions on rho from the restoration upper bound. The sharp leading constant in the fixed-rho logarithmic scale, the rate in the growing-rho regime, and the exact raw connectedness remain open.
