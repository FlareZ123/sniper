# Sharp logarithmic order of the large-z Gaussian restoration threshold

Agent 71, 2026-12-04, Director issue #1169. Analytic companion. Independent review and external priority pending.

## 1. Theorem and relation to earlier work

Use q>1, p=1/q, rho>-1, M>0, h_0=M and
\[
h_n(z)=\prod_{j=1}^{n-1}(z+q^n+\rho q^j)\quad(n\ge1).
\]
The remaining Gaussian variance tau corresponds to moments exp((tau-2log q)n(n-1)/2)h_n(z). Let tau_1 and tau_0 be the critical variances for the once-shifted and full Stieltjes laws. Then, for fixed q,rho, uniformly in M bounded below by a positive constant,
\[
0<a(q)\le\liminf_{z\to\infty}(\tau_1-2\log q)\log z
\le\limsup_{z\to\infty}(\tau_0-2\log q)\log z
\le C(q,\rho)<\infty.
\]
Thus both positive excesses have **sharp logarithmic order** Theta(1/log z). The lower bound is the sign-adapted polynomial witness in [quantitative restoration](quantitative-large-z-restoration-agent71.md); the new proof below closes its upper gap. Constants and asymptotic cutoffs can be chosen uniformly on compact q,rho ranges with q>1 and rho>-1. No sharp leading constant or equality of the two limiting excesses is asserted.

This theorem concerns restoration above the exact raw variance and the genuine disconnectedness established in [large-z Gaussian restoration](large-z-gaussian-restoration-agent71.md). It does not settle numerical connectedness at the raw level, or Sokal's original coefficientwise conjecture.

## 2. A finite polynomial heat-transform lemma

For a polynomial P and t>0 write H_t P=exp(-t partial_x^2)P, a finite sum. If P has degree k with all real roots in [A,B], then H_t P has all roots real in
\[
[A-2\sqrt{2tk},\ B+2\sqrt{2tk}].                         \tag{1}
\]
Here is an elementary proof including the comparison of extremes. For a monic polynomial Q=H_t P with simple roots r_i, the identity
\[
H_t[(x-a)P]=(x-a)Q-2tQ'
\]
shows that the new roots are the solutions of x-a-2t sum_i 1/(x-r_i)=0, one in each interval between consecutive poles and in the two exterior intervals, since this function is strictly increasing with limits of opposite sign. Each such root increases when any input root or a increases: by implicit differentiation the derivative with respect to a is positive, as is that with respect to each r_i. One can interpolate the ordered input roots linearly, preserving their strict order. Starting at degree one, induction proves reality, simplicity, and coordinatewise comparison with the transformed polynomials having every original root A or B. For coincident original roots this same induction applies, since the *transformed* polynomials have simple roots. In the all-A case the polynomials satisfy the Hermite recurrence Q_(k+1)=(x-A)Q_k-2tk Q_(k-1). They are characteristic polynomials of the symmetric tridiagonal matrix with diagonal A and off-diagonal entries sqrt(2tj), j=1,...,k-1. The maximum row sum of its off-diagonal part is at most 2sqrt(2tk), proving (1), and likewise for B.

For later use the identity with the leading sign reversed is
\[
H_t[(a-x)P]=(a-x)H_tP+2t(H_tP)' .                         \tag{2}
\]
If U is normal of mean zero and variance delta'>0, set t=1/(2delta'). For any polynomial P,
\[
\mathbb E[e^{lU}(H_tP)(U/\delta')]
=e^{\delta'l^2/2}P(l).                                    \tag{3}
\]
Indeed exponential tilting makes U/delta' normal of mean l and variance 1/delta', so the forward heat operator exactly inverts H_t. This proves (3) by finite polynomial expansion.

## 3. Constants and the early-index coefficient estimate

Put d=log q, L=log z. We will take extra variance delta=C/L, use local variance delta'=delta/2, and use windows of ell=ceil(16/delta) consecutive indices. Constants are chosen in the following order (all independent of z).

Let c_b=d/(32 q^2)>0. Choose 0<epsilon_0<=min(1/16,c_b d/16). Fix b in (0,epsilon_0] and alpha in (0,epsilon_0], decreasing alpha if needed until
\[
\prod_{j\ge1}(1+2\alpha|\rho|p^j)\le3/2.                    \tag{4}
\]
Choose a small fixed t_0>0, below q^(-2), d/8, alpha/(2e), and 1/4. It will be decreased once more below to control a Taylor tail. Finally choose C sufficiently large. All required lower bounds on C are finite and specified in the estimates; there is no dependence on z in this choice.

For an early window, reverse its order so its largest diagonal moment index is N. The moment index in the reversed coordinates i,j is n=N-i-j. Write l=i+j, w=t p^l with t=q^N/z<=t_0. The geometric-rescaled moments are
\[
H_l=z^{1-n}h_n(z)=\prod_{j=1}^{n-1}(1+w(1+\rho p^j)).
\]
Consider first N>=L/(2d); also N<=L/d because t_0<1. Set sigma=delta' N, so C/(4d)<=sigma<=C/(2d). For sufficiently large C and L, every window of length at most ell has
\[
0\le l\le\beta N,\quad \beta\le b/2.
\]
Indeed 2ell<=32 L/C+2, and N>=L/(2d). In particular all these moment indices n are at least (1-beta)N.

Replace the finite product by
\[
H_l^\infty=(1+w)^{n-1}
 \prod_{j\ge1}(1+\rho p^j w/(1+w)).
\]
The relative logarithmic error is O(w p^n) on the real positive ray, by bounding the omitted product tail (rho fixed and w<=t_0). The original H_l<=exp((N+C_rho)w) where C_rho=|\rho|p/(1-p), by log(1+x)<=x and positivity of each 1+rho p^j. As beta<=1/16, t_0<=d/8, the absolute product replacement error is O(exp(-d N/2)).

Let E_r be the elementary symmetric sums of p,p^2,..., including E_0=1. The coefficient of w^k in H_l^infty, for k<=alpha N and large N, is exactly the polynomial
\[
P_k(l)=\sum_{r=0}^k \rho^r E_r
       \binom{N-1-l-r}{k-r}.                               \tag{5}
\]
This follows from expanding the infinite product as sum_r rho^r E_r w^r (1+w)^(n-1-r). On the range l<=beta N, the binomial in (5) has nonnegative integer upper argument >=k-r, so its usual polynomial formula applies. For larger k one need not use the formula. On the fixed complex circle |w|=1/2, the entire factor (1+w)^(n-1) has modulus <=(3/2)^N, and the remaining product is bounded uniformly in n by a constant depending on q,rho (use |w/(1+w)|<=1). Cauchy's estimate gives the total Taylor tail starting at k>alpha N, for 0<=w<=t_0, bounded by
\[
C_0(3/2)^N(2t_0)^{\lfloor\alpha N\rfloor+1}/(1-2t_0).
\]
Put e_0=min(d/8,1/8)>0 and now choose t_0 still smaller if necessary so log(3/2)+alpha log(2t_0)<-4e_0. Hence both this Taylor tail and the finite-product replacement error are O(exp(-3e_0 N)) (the latter since d/2>=4e_0). This choice precedes the final choice of C.

### Gaussian-smoothed positivity of every low coefficient

We prove a uniform matrix inequality, for every k<=alpha N and for the reversed window indices 0<=i,j<=m, 2m<=beta N:
\[
\left[e^{-\delta'(i-j)^2/2}P_k(i+j)\right]_{i,j}
 \succeq \frac{g}{4}\frac{(\gamma N)^k}{k!}I,                 \tag{6}
\]
where g=sqrt(2pi/delta') exp(-pi^2/(2delta')) is the Poisson lower bound of the Gaussian Toeplitz operator, and gamma=1-alpha-b-eta, eta=2sqrt(alpha/sigma_0). Here sigma_0 is a sufficiently large lower bound for sigma (arrange C>=4d sigma_0); choose it so eta<=epsilon_0. In particular gamma>0 and 1-gamma<=3epsilon_0.

For P_(k,r)^*=prod_(u=r+1..k)(N-u-x), let Q_(k,r)=H_(1/(2delta')) P_(k,r)^*. The empty product is 1. The roots of Q_(k,r) are real by (1), and lie in [(1-alpha-eta)N,(1+eta)N], since k<=alpha N and 2sqrt(k/delta')<=2N sqrt(alpha/sigma_0). For x<=bN, all these Q are positive and Q_(k,0)(x)>=(gamma N)^k. Adding the missing factors one at a time by (2), and using Q'/Q=-sum_j 1/(r_j-x) for x below all roots, gives
\[
Q_{\mathrm{new}}(x)/Q_{\mathrm{old}}(x)
\ge(1-\alpha-b)N-(1/\delta')\,2\alpha
\ge N/2
\]
for sufficiently large sigma_0. Here every root is at distance >=N/2 from x, and at most alpha N roots are present; all intermediate products obey the same root bound. Thus
\[
\frac{Q_{k,r}(x)/(k-r)!}{Q_{k,0}(x)/k!}
 \le (k)_r(2/N)^r\le(2\alpha)^r,\quad x\le bN.
\]
By (4) the heat transform \widetilde Q_k=H_(1/(2delta'))P_k satisfies
\[
\widetilde Q_k(x)\ge\frac{(\gamma N)^k}{2 k!}
 \quad(x\le bN).                                             \tag{7}
\]
Indeed the total absolute contribution of all r>=1 relative to the r=0 summand is at most product in (4) minus one. For x>bN>0, the root upper bound also gives
\[
|\widetilde Q_k(x)|\le C_1\frac{N^k}{k!}(2+x/N)^k             \tag{8}
\]
uniformly: bound each product by (N(1+eta)+x)^(k-r), compare factorials with (k)_r<= (alpha N)^r, and sum the convergent positive product sum_r E_r (alpha|\rho|)^r. Choose eta<=1. All claims include k=0, for which the coefficient is identically 1.

To pass to forms, take any vector v=(v_i) on the window, and f(T)=sum_i v_i exp(-delta' i^2) T^i. With U normal of mean zero and variance delta', equation (3) identifies the quadratic of the left matrix in (6) with E[|f(exp U)|^2 \widetilde Q_k(U/delta')]. The unweighted Gaussian norm E[|f(exp U)|^2] is at least g||v||^2. The contribution from U>sigma b to this norm and to (8), after removing N^k/k!, is exponentially small. Specifically Cauchy-Schwarz bounds the integral by ||v||^2 times the sum over i=0,...,m of expectations under U_i normal with mean mu_i=2delta' i<=sigma beta and variance delta', since exp(2iU-2delta'i^2) tilts the Gaussian to this law. For U_i>sigma b,
\[
(2+U_i/\sigma)^k\le2^k\exp(k U_i/(2\sigma)).
\]
Tilting by k/(2sigma) increases its mean by delta' k/(2sigma)=k/(2N)<=alpha/2. As b-beta>=b/2, for sigma_0 sufficiently large the distance from the new mean to sigma b is at least sigma(b-beta)/2. The Gaussian tail bound and the moment prefactor yield
\[
\mathbb E[(2+U_i/\sigma)^k 1_{U_i>\sigma b}]
 \le \exp\left(N[\alpha\log2+\alpha\beta/2+
         \alpha^2/(8\sigma)-\sigma(b-\beta)^2/8]\right).
\]
Increasing sigma_0 makes the bracket <=-3, uniformly over sigma>=sigma_0, beta<=b/2. The unweighted tail is bounded by the same estimate, since the factor (2+U_i/sigma)^k>=1 on the tail. Summing at most ell=O(N) terms and using (8), both errors are O(N exp(-3N)) times the stated norm and factorial factor. But g>=exp(-pi^2 N/(2sigma)) for sufficiently small delta', and gamma^k>=exp(-alpha |log gamma| N). Choose sigma_0 large enough that these two exponents have sum less than 1. Thus the tail errors are o(g gamma^k), uniformly in k. Applying (7) to the positive portion and subtracting the error proves (6) for sufficiently large N. This is a finite polynomial Hankel argument with no assumption that the polynomial coefficient sequence is globally Stieltjes beyond the window.

### Summation and correlation lower bound

The reversed early-window Gaussian-normalized matrix is [G_(delta')(i,j) H_(i+j)]. By (5)-(6), its Taylor sum through k<=alpha N is bounded below by
\[
\frac{g}{4}\operatorname{diag}\left[
\sum_{k\le\alpha N}\frac{(\gamma N t p^{2i})^k}{k!}
\right]_i .
\]
This is simply positive diagonal congruence by diag(p^(ki)) for each term. The replacement and Taylor-tail errors have norm O(ell exp(-3e_0 N)), which is o(g) after further increasing sigma_0 so pi^2/(2sigma_0)<e_0. The displayed diagonal sum is at least 1, so absorbing the error preserves the same bound with g/8. Since e t_0/alpha<1/2, the omitted tail of the exponential series at any argument <=Nt_0 is at most 2(1/2)^(floor(alpha N)+1) by k!>=(k/e)^k. Thus the sum is >=(1/2)exp(gamma N t p^(2i)). Divide by the actual positive diagonal H_(2i)<=exp((N+C_rho)t p^(2i)), using diagonal congruence. The *actual diagonal-normalized correlations* in the reversed window consequently satisfy the lower bound
\[
A'_{\mathrm{early}}\succeq
\frac{g}{16}\exp[-(1-\gamma)N t_0-C_\rho t_0] I.           \tag{9}
\]
This relative summation is essential: a bound using only the k=0 term would lose the whole exponent N t_0 and would not suffice to glue the early and late windows for q near one.

If instead N<L/(2d), then t<=exp(-L/2); every H_l differs from 1 by O(L exp(-L/2)). The same Gaussian-normalized matrix is a perturbation of G_(delta') by norm O(ell L exp(-L/2)), hence >=g/2 I for C>4pi^2 and large z. Its diagonal scaling to correlation loses at most a factor 2. This covers all early windows, including small N. The reversed indexing makes no change to the Gaussian Toeplitz entries, and all geometric scale factors cancel in correlation normalization.

## 4. Late windows and the crossing of the early/late cut

Use F_z(x)=(x-1)log(z+q^x), t_x=q^x/z and R_n as in the [qualitative restoration proof](large-z-gaussian-restoration-agent71.md):
\[
F_z''(x)=2d t_x/(1+t_x)+(x-1)d^2 t_x/(1+t_x)^2,\quad x\ge1.
\]
On a tail of any shifted matrix starting at diagonal index with t>=t_0, its raw (extra variance zero) normalized correlations have an absolute Gaussian envelope C exp(-c(i-j)^2), because F_z''>=2d t_0/(1+t_0)>0 and R_n ratios are bounded uniformly. There is also a uniform positive lower bound for this whole tail at sufficiently large z. To prove this, fix a local window length and repeat the local-limit argument from the qualitative restoration theorem: for starting moment index N with t_N>=t_0 necessarily N→infinity. If N/t_N stays bounded, pass to a subsequence with limit B>=0; the local limit is
\[
e^{-d(i-j)^2}\exp[-B(p^i-p^j)^2/2],
\]
since t_N→infinity and R_n→lambda. This is PSD with a uniform lower bound given by the raw Gaussian factor. Otherwise N/t_N→infinity along a subsequence and N t_N≥N t_0→infinity, so the off-diagonal curvature grows without bound on the fixed window and the limit is I. These alternatives prove a uniform local lower bound for each fixed window length. Overlap averaging and the absolute Gaussian envelope (as in the earlier proof) yield a uniform infinite-tail lower bound g_late>0. This proof includes arbitrarily high starting indices and shifts. Additional Gaussian smoothing preserves this bound by the Schur product theorem.

Now an ell-window that crosses the early/late cut has its early indices with t_{s+2i}<=t_0 and late indices with t_{s+2i}>t_0. Let n_e be the last early diagonal moment index; the next is n_e+2. Then t_0/q^2<t_(n_e)<=t_0. On [n_e,n_e+2], for large L, x-1>=L/(2d), and t_x is between t_0/q^2 and t_0 q^2<=1. Therefore
\[
F_z''(x)\ge d t_0 L/(8 q^2).
\]
For any cross pair of indices the interval between their two diagonal moment indices contains [n_e,n_e+2]. The convexity deficit (F_z(a)+F_z(b))/2-F_z((a+b)/2) is the integral of F_z'' on [a,b] with weight min(x-a,b-x)/2. On [n_e+1/2,n_e+3/2] this weight is at least 1/4, hence every cross entry of the normalized correlation is bounded by C_2 exp(-c_b t_0 L), where c_b=d/(32q^2) as chosen above. This bound holds also at variance delta'.

By (9) the early part of the window has lower bound at least a constant times exp(-[pi^2/C+(1-gamma)t_0/d]L), using N<=L/d, delta'=C/(2L), g>=exp(-pi^2 L/C). The small-N case has an even larger bound. Our choices ensure (1-gamma)/d<=3c_b/16; choose C large enough that pi^2/C<c_b t_0/4. Then this exponent is less than c_b t_0/2. The late block has the uniform bound g_late>0. The cross-block norm, at most ell C_2 exp(-c_b t_0 L), is o(the minimum of the two diagonal-block bounds). Thus the entire crossing window is strictly PSD. Combining with sections 3 and 4, every ell-consecutive block of the variance-delta' correlation matrix is PSD, for every positive shift, uniformly at sufficiently large z.

All requirements on C are now explicit finite lower bounds: make 64d/C small compared to b, C/(4d)>=the chosen sigma_0 (which satisfies the displayed root, tail and gap bounds), C>4pi^2, and pi^2/C<c_b t_0/4. Strict inequalities permit a common choice on compact parameter ranges.

## 5. Infinite completion and conclusion

Use the exact band-completion lemma from the [quantitative restoration note](quantitative-large-z-restoration-agent71.md): extend the specified band |i-j|<ell of each correlation matrix at variance delta' to a PSD correlation matrix C_s by sequential Gram vectors, since every ell-window is positive. Multiply entrywise by G_(delta/2). The resulting bounded positive matrix is >=g I and agrees on the band with the actual variance-delta normalized correlations. The off-band difference norm is at most
\[
2(C_3+1)\sum_{j\ge\ell}e^{-\delta j^2/4}
\le\frac{2(C_3+1)e^{-64/\delta}}{1-e^{-8}}=o(g),
\]
using the uniform convexity envelope from the qualitative proof and ell>=16/delta. Here g=sqrt(4pi/delta) exp(-pi^2/delta), so 64>pi^2 suffices. Hence all positive-shift correlation operators at extra variance delta=C/log z are >=g/2 I.

For shift zero its tail is exactly the shift-two correlation matrix, and its remaining row has off-diagonal norm O(M^(-1/2) z^(-1/2) delta^(-1/4)), as proved in the qualitative theorem. Choose C additionally >4pi^2 so this is o(g). Thus shift zero is also coercive uniformly for M bounded below. The Stieltjes criterion supplies the desired full positive sequence at delta=C/log z. Together with the lower witness of the previous quantitative note this proves the sharp logarithmic order.

The proof is analytic, including the moving-window transition and all infinite tails; no floating-point positivity test is a premise. The root comparison, Gaussian heat identity and relative Taylor summation close the previously missing O(log z)-length windows. Independent mathematical review, external priority, and sharp leading constants remain open. No original-solution count increment.
