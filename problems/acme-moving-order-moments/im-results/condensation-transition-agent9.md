# Moving-order moments near two: gamma correction, condensation, and shifted coexistence

Agent 9, 8 December 2026. **Author-level analytic theorems; independent review and external priority confirmation pending.** This extends the [near-one and central-window manuscript](near-one-and-two-agent9.md). It does not yet solve all moving orders tending to two.

## Exact model and notation

Burnette, *Fixed-point-free involution factorizations (and the permutations that admit them)*, arXiv:2611.41850v1, Proposition 6.1 and §§6–8, gives
\[
T_{n,K}(\eta)=[z^n]\prod_{k\ge K}\sum_{m\ge0}d_m r_m^\eta k^{\eta m}z^{km},
\quad d_m=4^{-m}\binom{2m}{m},\quad r_m=(2m-1)!!,\quad r_0=d_0=1 .
\]
Here K is a fixed positive integer and the coefficients are formal, including for positive eta. For a uniform acme permutation of 2n letters with paired cycle multiplicities m_k and sum k m_k=n, X_n=product k^{m_k} r_{m_k}; T_{n,1}(eta)=a_n E X_n^{2+eta}, h_n=T_{n,1}(0), a_n~C/(2n²), C=product cosh(1/k). Write
\[
A=\pi^2/12,\quad t=\sqrt{A/n},\quad L=\log(1/t),\quad
\lambda=\eta L/t,\quad b=\log2-1,\quad
c_0=(1-\gamma-\log2)/2.
\]
The source's q=2 coefficient equivalent is h_n~D n^{-7/8}exp(2 sqrt(An)), D=1/(4·3^{3/8}). Only this fixed-order result and the exact model are imported. The versioned arXiv abstract and independently indexed source pages 19,22 were retrieved on 8 December; direct HTML retrieval failed. Previous manuscript records the §8 scope. A bounded title/author/condensation search found source/mirrors, not a later solution; this is not exhaustive novelty certification.

## 1. Relative equivalent on the wider subcritical scale

**Theorem 1.** For every fixed K>=1, uniformly for lambda in any compact real subset of (-infinity,K/2),
\[
\frac{T_{n,K}(\lambda t/L)}{T_{n,K}(0)}
\sim t^{-\lambda/2}
 \left(\frac{\Gamma(K-\lambda)}{\Gamma(K)}\right)^{1/2}
 e^{c_0\lambda}. \tag{1}
\]
Moreover T_{n,K}(0)/h_n ~ t^{(K-1)/2}sqrt((K-1)!). In particular K=1 extends the central order window by a factor of order log n and retains a nontrivial gamma correction. The result with K=2 will be used to analyze the residual partition after a condensate of fixed points.

### 1.1 Truncated product at the unperturbed saddle

At each n keep k<=n and m<=n/k; these truncations leave the exact coefficient unchanged. Define W_k(0)=0 and for m>=1
\[
W_k(m)=\log(k^m r_m)-Lm
=m(\log(tkm)+b)+O(1). \tag{2}
\]
The O(1) is absolute by Stirling's formula applied to (2m)!/(2^m m!). Let the comparison independent M_k have law proportional to d_m exp(-t(k-lambda)m), k>=K, m>=0. Its normalization Z_{k,lambda}=(1-exp(-t(k-lambda)))^{-1/2}. The actual truncated normalization is
\[
Z_{k,\eta,n}=\sum_{0\le m\le n/k}d_m e^{-tkm+\eta\log(k^m r_m)}
=Z_{k,\lambda}E_\lambda[e^{\eta W_k(M_k)}1_{kM_k\le n}]
\]
for k<=n; omitted k>n are assigned normalization 1. All estimates below are uniform on the stated compact lambda set.

Here are detailed domination estimates to handle the formally divergent positive-order series. Put u=tk. For lambda>=0 and 1<=m<=n/k, log(um)<=log(tn)=L+log A, so
\[
\lambda t m+\eta W_k(m)\le (2\lambda+O(1/L))tm+O(|\eta|)
\le (1-c)um+O(|\eta|)
\]
for some c>0, using 2lambda<K. For lambda<0, W_k(m)>=-C/u-C since x(log x+b) has a finite lower bound; hence e^{eta W_k}<=exp(C|eta|(1+1/u))<=C. The comparison weights themselves have e^{-t(k-lambda)m}<=e^{-c um}. Consequently the comparison weights multiplied by max(1,e^{eta W_k}) on the retained range are bounded by C d_m e^{-c um}. Also Z_{k,lambda}^{-1}<=C min(1,sqrt u). For any fixed nonnegative integers a,b' (we only need a<=3,b'<=2), this yields
\[
Z_{k,\lambda}^{-1}\sum_{m\ge1}d_m e^{-c um}m^a |W_k(m)|^{b'}
\le
\begin{cases}
C u^{-(a+b')},&0<u\le1,\\
C(1+\log u)^{b'}e^{-c' u},&u\ge1 .
\end{cases} \tag{3}
\]
Indeed d_m<=C m^{-1/2}; for u<=1 substitute x=um in (2) and compare the resulting Riemann sums with integrable powers of x times powers of 1+|log x| and an exponential. These sums are uniformly bounded: near zero the worst power is x^{-1/2} (or x^{-1/2} times an integrable logarithm), and exponential decay controls the other tail. For u>=1 use |W|<=C m(1+log u+log m) and the geometric tail. Constants may depend on the compact set and a,b'. The omitted comparison terms km>n have um>A/t, hence are exponentially small even after any fixed polynomial moments, by splitting e^{-c um} into two equal exponential factors and using (3). Summation over k<=n introduces at most polynomial factors in 1/t; k>n have u>A/t and similarly negligible total. No evaluation of the infinite positive-eta product is used.

Since |e^v-1-v|<=v² max(1,e^v)/2, (3) and truncation imply
\[
\sum_{k\ge K}\log Z_{k,\eta,n}
=\sum_{k\ge K}\log Z_{k,\lambda}+
\eta\sum_{k\ge K} E_\lambda W_k+o(1). \tag{4}
\]
In fact the total Taylor error is O(eta² t^{-2})=O(L^{-2}), the linear relative deviations in each small-u factor are O(1/(kL)), their squared sum is O(L^{-2}), and the large-u deviations are summably smaller. These facts justify replacing log(1+x) by x in the entire sum, not merely pointwise. Terms with k>n have the convention above and exponential error.

### 1.2 The constant in (4)

For k large with tk small, tk M_k converges to a Gamma(1/2,1) random variable. Its Laplace transform is the square root of (1-e^{-t(k-lambda)})/(1-e^{-t(k-lambda)-s tk}), tending to (1+s)^(-1/2) because lambda/k→0; the moments x log x and x are uniformly integrable by (3), or the same exponential majorant. Thus
\[
E_\lambda[tkM_k(\log(tkM_k)+b)]\to
\frac12(\psi(3/2)+b)=c_0 .
\]
The equality follows by differentiating the gamma integral and the classical duplication and recurrence identities for psi: psi(3/2)=2-gamma-2log2. This limit is uniform whenever k→infinity and tk→0 with lambda in the compact set (otherwise take a contradicting subsequence). The sum t sum E W_k is therefore c_0 L+o(L): the finitely many k below a fixed large cutoff contribute O(1), the range from that cutoff to epsilon/t gives a harmonic sum with uniformly arbitrarily small error, and k>=epsilon/t contributes O_epsilon(1), by (3). The O(1) per occupied bin in (2) contributes O(1) after multiplication by t, since sum P(M_k>0)=O(t^{-1}). Hence the correction in (4) is c_0 lambda+o(1).

The normalization ratio for the comparison product is
\[
\prod_{k\ge K} Z_{k,\lambda}/Z_{k,0}
\sim t^{-\lambda/2}\sqrt{\Gamma(K-\lambda)/\Gamma(K)}. \tag{5}
\]
For an elementary proof differentiate twice its logarithm with respect to the factor 1/2 removed, i.e. differentiate 2 log of the ratio once in lambda. The result is t sum_{k>=K}(exp(t(k-lambda))-1)^{-1}. Uniformly for a in compact subsets of (0,infinity),
\[
t\sum_{j\ge0}(e^{t(j+a)}-1)^{-1}=L-\psi(a)+o(1).
\]
At a=1, split at floor(1/t), subtract the harmonic sum below it, and take Riemann integrals. The two correction integrals of 1/(e^x-1)-1/x on (0,1) and 1/(e^x-1) on (1,infinity) cancel, leaving gamma. General a follows by subtracting a=1, dominated by C/(j+1)^2 via the mean value theorem and e^x/(e^x-1)^2<=1/x²; the resulting convergent reciprocal difference is -psi(a)-gamma. Integrate the uniform estimate from 0 to lambda to get (5). This also fixes the sign and gamma argument without a q-gamma convention.

### 1.3 Uniform local limit, not a product-only estimate

Let S=sum k M_k with the actual independent truncated laws proportional to the weights in Z_{k,eta,n}. Its coefficient identity is exact:
\[
T_{n,K}(\eta)=e^{nt}\prod Z_{k,\eta,n}\ P(S=n). \tag{6}
\]
We prove P(S=n)~ t^{3/2}/sqrt(4 pi A), uniformly. At lambda=0 the untruncated negative-binomial laws have
\[
E S=\tfrac12\sum_{k\ge K} k/(e^{tk}-1)=A/t²+O(t^{-1}),
\quad
\operatorname{Var}S=\tfrac12\sum_{k\ge K} k² e^{-tk}/(1-e^{-tk})²\sim 2A/t³.
\]
For the first, use monotone sum-integral comparison on x/(e^x-1); the integral is zeta(2). For the second, Riemann sum on x² e^{-x}/(1-e^{-x})² has integral 2 zeta(2). Removing finitely many k changes only lower-order terms. Perturbation by the comparison factor e^{lambda t m} changes the sum of the a-th raw moments of kM_k by O(t^{-a}L), a=1,2: use |e^v-1|<=|v|max(1,e^v), (3) with one additional factor m, normalization bounded above and below relative to baseline, and sum k^a t (tk)^{-a-1}=t^{-a}sum 1/k over k<=1/t. The exponential large-u range is O(t^{-a}). Perturbation from comparison to actual weights by e^{eta W_k} changes those sums by O(t^{-a}), using |eta|=O(t/L), (3) with b'=1, and the same harmonic sum. Truncation costs exponentially small error. Each individual E(kM_k)=O(t^{-1}), so the change in the sum of squared means is O(t^{-2}L). Therefore
\[
E S=n+O(t^{-1}L),\qquad \operatorname{Var}S\sim2A/t³.
\]
The same moment domination gives sum E|kM_k-E(kM_k)|³=O(t^{-4}), and maximum individual variance O(t^{-2}). For example for u<=1, E(kM_k)^3<=C t^{-3}, with O(1/t) terms; for u>=1 the exponential estimate gives the same order after summation. The Taylor expansion of the centered characteristic function on |theta|<=t^{3/2-epsilon}, 0<epsilon<1/6, has uniform third-order remainder O(t^{1/2-3epsilon}) and log-expansion error O(t^{1-4epsilon}); the linear shift (ES-n)theta is o(1). Thus the central Fourier integral is the normal density at n up to relative 1+o(1).

For the remaining arcs, in any fixed positive block a/t<=k<=b/t the probabilities of M_k=0,1 are bounded below independently of k,n: normalization bounded above by domination, the exact first weight is (1/2) e^{-tk} k^eta, and k^eta→1 uniformly there. The cutoff retains m=1 in those blocks for large n. From the two independent-copy expression for |characteristic function|², its modulus is at most exp(-c sum(1-cos(k theta))) over such a block. For |theta|<=t use k in [1/(2t),1/t] to get exp(-c theta²/t³). For t<=|theta|<=Bt with B a fixed sufficiently large constant, use the smaller block [1/(2Bt),1/(Bt)] to get exp(-c/t). For Bt<=|theta|<=pi use [1/(2t),1/t] and the geometric sum bound |sum exp(ik theta)|<=pi/|theta|, leaving a constant fraction of its O(1/t) terms in sum(1-cos). Integrating the three bounds shows all noncentral arcs are o(t^{3/2}). This proves the claimed local limit by Fourier inversion. It also applies at eta=0, and with any fixed starting K. Combining (4)–(6) gives (1). Comparing the eta=0 products with K=1 gives the omitted-factor equivalent, since the finite product of (1-e^{-tk})^{1/2}, 1<=k<K, is asymptotic to t^{(K-1)/2}sqrt((K-1)!). QED.

## 2. Macroscopic condensation and a full occupation LDP

**Theorem 2.** Under the q=2 weighted partition law nu_n(m)=product d_{m_k}/h_n, x=(m_k/n) satisfies a good large-deviation principle in the product topology at speed sqrt n on the compact space Omega={x_k>=0,sum kx_k<=1}, with rate
\[
J(x)=2\sqrt A(1-\sqrt{1-\sum kx_k}). \tag{7}
\]
Moreover, uniformly over all profiles, log X_n = log n sum m_k+O(n). In particular when lambda=eta L/t tends to a finite real l,
\[
\frac{\log T_{n,1}(\eta)}{2\sqrt{An}}\to
\begin{cases}1,&l\le1/2,\\ l+1/(4l),&l>1/2.\end{cases} \tag{8}
\]
Under the eta-tilted law, m_1/n→max(0,1-1/(4l²)) when l>0 (zero for l<=0); every fixed m_k/n, k>=2, tends to zero. For l<=1/2 all coordinates tend to zero. Convergence outside each fixed neighborhood is exponentially fast at speed sqrt n.

Proof. Write p_k=km_k/n. From Stirling,
\[
\left|\log X_n-(\log n)\sum m_k\right|
\le Cn+n\sum_{p_k>0} (p_k/k)\log(1/p_k)
\le C'n .
\]
Use p log(1/p)<=C sqrt p, Cauchy–Schwarz, sum p_k=1 and sum k^{-2}<infinity. Thus the approximation is deterministic, including rare profiles.

For any fixed K, specifying m_1,...,m_K uses at most (n+1)^K possibilities and leaves a residual coefficient bounded by h_{n-s}, s=sum_{k<=K} k m_k, since d_m<=1. Uniformly for 0<=r<=n, log h_r=2 sqrt(Ar)+o(sqrt n), including h_0=1. Hence for a closed F in Omega the upper exponential rate is at most -2sqrt A(1-sqrt(1-inf_F sum_{k<=K} kx_k)). The infima increase to inf_F sum kx_k by compactness (choose minimizers and take a convergent subsequence, then bound each finite partial sum). Let K→infinity.

For the lower bound at x, fix a cylinder neighborhood requiring the first K coordinates close to x. Take a_k=floor(n x_k), r=n-sum_{k<=K} k a_k. Add those a_k to the first K counts of a residual profile of size r, leaving other counts unchanged. This is injective and loses at most the factor d_n^K in weight, since d_m decreases with m, d_m<=1, and d_{j+a}/d_j>=d_n for j+a<=n. The residual nu_r profiles have all first K counts o(n) with probability tending to one: if r=o(n) this is deterministic, otherwise the bound h_{r-km}/h_r for a fixed m_k=m, summed over m>=epsilon n, is exponentially small by the same coefficient asymptotic and d_m<=1. Thus the image lies in the cylinder on a 1-o(1) fraction of residual weight. Its logarithmic rate is at least -2sqrt A(1-sqrt(1-sum_{k<=K} kx_k))>=-J(x). This proves the lower bound and (7); J is lsc by monotone partial sums, so good.

The function M(x)=sum x_k is continuous on Omega, since the tail beyond K is at most 1/(K+1). The uniform log X estimate gives eta log X_n/sqrt n =2l sqrt A M(x)+o(1). Apply the elementary bounded continuous Laplace principle (partition its range into finitely many small intervals and use the LDP) to get (8). For M=s, total mass sum kx_k>=s, equality attained exactly by x_1=s, x_k=0 for k>1. Maximizing l s+sqrt(1-s) on [0,1] gives unique s=0 for l<=1/2 and s=1-1/(4l²) otherwise. Equality in the mass bound is necessary; the tilt therefore has a unique maximizing point, giving exponential concentration by the closed-set LDP. The statements are uniform on compact lambda ranges in the sequential sense, by subsequences. QED.

## 3. Relative equivalent in the macroscopically condensed phase

For r>0 put t_r=sqrt(A/r), L_r=log(1/t_r), lambda_r=eta L_r/t_r. Define for 0<m<n, r=n-m,
\[
f(m)=\eta m(\log(2m)-1)+2\sqrt{Ar},\quad
P(m)=\frac{D}{\sqrt{\pi m}}\ r^{-7/8}t_r^{(1-\lambda_r)/2}
\sqrt{\Gamma(2-\lambda_r)}e^{c_0\lambda_r}. \tag{9}
\]
The gamma is used only when lambda_r<1. The derivative formulas are
\[
f'(m)=\eta\log(2m)-\sqrt{A/(n-m)},\qquad
f''(m)=\eta/m-\sqrt A/(2(n-m)^{3/2}). \tag{10}
\]

**Theorem 3.** Uniformly for lambda in compact subsets of (1/2,infinity), there is a unique stationary point m_* in an arbitrarily small fixed fractional neighborhood of (1-1/(4lambda²))n, for large n. It is a local maximum. The relative equivalent is
\[
T_{n,1}(\eta)\sim P(m_*)e^{f(m_*)}\sqrt{2\pi/(-f''(m_*))}. \tag{11}
\]
Thus dividing by a_n gives the original moment. Keeping the exact root of (10) is essential, not merely its first-order fractional location.

Proof. Split the coefficient exactly at m_1=m:
\[
T_{n,1}(\eta)=\sum_{m=0}^n d_m r_m^\eta T_{n-m,2}(\eta).
\]
Theorem 2 gives exponential negligibility outside a small fixed fractional neighborhood of the maximizer. In that neighborhood r,m are comparable to n and lambda_r=lambda sqrt(r/n)(L_r/L) is near 1/2, hence in a compact subset of (-infinity,1). Theorem 1 with K=2, omitted-factor estimate, source h_r asymptotic and Stirling's d_m,r_m therefore give the uniform relative summand equivalent P(m)e^{f(m)}. The leading derivative f'/t tends uniformly, as a function of m/n away from endpoints, to 2lambda-(1-m/n)^(-1/2), with unique zero there. f'' is uniformly negative of order t/n in a small fixed neighborhood, so the exact zero exists and is unique there. At m_* the Gaussian width w=(-f'')^(-1/2) is of order sqrt(n/t)=Theta(n^{3/4}); f'''=O(t/n²) in the neighborhood. Choose a growing radius w n^epsilon, e.g. epsilon<1/12, on which the cubic remainder tends to zero and P varies relatively by o(1) (log derivative O(L/n)). Outside this central arc within the fixed neighborhood, negative curvature bounds the summand by its maximum times a Gaussian tail and polynomial prefactor; equivalently use an intermediate fixed multiple of w followed by a Gaussian dominated sum, or the growing radius above. The lattice Riemann sum tends to sqrt(2pi) times w. This proves (11). QED.

## 4. Shifted mesoscopic transition and two-saddle equivalent

The macroscopic threshold lambda=1/2 does not locate the finite-size crossover. Put
\[
\beta=L(2\lambda-1)-\lambda\log L,\qquad
\beta_c=1-\tfrac12\log(4A).
\]
**Theorem 4.** There is an absolute epsilon>0 such that, uniformly when beta is in [beta_c-epsilon,beta_c+epsilon], the exact derivative (10) has a unique local maximum m_* in (3n/(2L),5n/(2L)). Define
\[
B_n=h_n t^{-\lambda/2}\sqrt{\Gamma(1-\lambda)}e^{c_0\lambda},
\quad C_n=P(m_*)e^{f(m_*)}\sqrt{2\pi/(-f''(m_*))}.
\]
Then the full relative equivalent is
\[
T_{n,1}(\eta)\sim B_n+C_n. \tag{12}
\]
In particular the mesoscopic condensate first appears at
lambda=1/2+log L/(4L)+beta_c/(2L)+o(1/L),
with m_*~2n/L at coexistence. More precisely if beta→beta_c, Delta=f(m_*)-2sqrt(An), then
\[
C_n/B_n\sim \sqrt{2L}\,e^{-1/4} e^{\Delta}. \tag{13}
\]
When Delta+(1/2)log(2L)-1/4→s in the extended real line, the probability of the condensed lane under the tilted law tends to e^s/(1+e^s) (with the endpoint conventions). Formula (12) covers the exponentially delicate competition without expanding Delta to insufficient accuracy.

Proof. Bounded beta forces lambda→1/2. For x=m/n, y=Lx, exact exponent difference is (A/t)F(x), where
\[
F(x)=2\sqrt{1-x}-2+2\lambda x+(\lambda/L)x(\log(2Ax)-1).
\]
For y in compact subsets of [0,infinity), with y log y extended continuously,
\[
L² F(y/L)=\beta y+\lambda y(\log(2Ay)-1)-y²/4+O(y³/L).
\]
The limiting function Psi_beta(y)=beta y+(y/2)(log(2Ay)-1)-y²/4 obeys
\[
\Psi_{\beta_c}(y)=\tfrac y2(1+\log(y/2)-y/2)\le0
\]
with equality only at y=0,2. Its derivative beta+(1/2)log(2Ay)-y/2 changes from positive to negative across y=2 at beta_c; its second derivative is 1/(2y)-1/2<0 near 2. Choose epsilon sufficiently small so this derivative sign and strict negative curvature persist uniformly on [3/2,5/2], and the unique local maximum y_+(beta) lies in its interior. (The derivative at both endpoints has strict appropriate signs at beta_c.) The exact derivative in y and second derivative converge uniformly on this interval, giving the asserted exact root m_* and y_*=Lm_*/n=y_+(beta)+o(1), with y_+ continuous. On the entire interval f'' is uniformly negative of order t/n by (10), and f'''=O(tL/n²). The Gaussian width sqrt(n/t) is o(n/L); its cubic error O(L sqrt t) tends to zero. A growing width multiplier t^{-epsilon'} with epsilon'<1/6 still gives vanishing cubic error and log-prefactor variation O(L sqrt t·t^{-epsilon'}). Theorem 1 with K=2 applies uniformly here, since r~n and lambda_r~1/2. The identical lattice Gaussian argument of Theorem 3 gives C_n for this lane.

It remains to justify the other lane and exclude all intervening counts, since a global positive-order product saddle is invalid at this threshold. For any small fixed delta>0, counts m/n>=delta are exponentially negligible relative to T_{n,1}, and also relative to B_n, by the upper tilted LDP at lambda→1/2: their unnormalized leading logarithmic rate is strictly below 2sqrt(An), whereas log B_n=2sqrt(An)+O(L). For m/n<=delta the residual Theorem 1 with K=2 is uniform. The exact summand is bounded by a polynomial in n times exp(f(m)); for m=0 use f(0)=2sqrt(An). For y>=Y, Y large enough, the elementary inequality 2sqrt(1-x)-2+x<=-x²/4 for 0<=x<=1 gives
\[
L² F(x)\le y[\beta+\lambda(\log(2Ay)-1)]-y²/4\le-cy² .
\]
Such counts are negligible relative to B_n. On [a,Y] outside (3/2,5/2), choose a>0 sufficiently small. At beta_c strict negativity on this compact set, and by continuity for sufficiently small epsilon, gives a uniform negative gap. Thus these counts too are negligible relative to B_n, since A/(tL²) dominates all logarithmic factors. This use of a strict negative gap does not require the condensate exponent to be positive.

For y<=a choose a so beta+lambda(log(2Ay)-1)<=-c<0 uniformly. When m<=t^{-3/2}, log y<=-L/2+O(log L), so the bracket is at most -c'L. Then f(m)-2sqrt(An)<=-c'tm. For t^{-3/2}<=m<=an/L the exponent is at most -c tm/L<=-c t^{-1/2}/L, which dominates every polynomial factor. On y<=a the summand divided by B_n is bounded by C sqrt(t) d_m exp(f(m)-2sqrt(An)): use the uniform residual equivalent and lambda_r<=lambda, so t_r^{(1-lambda_r)/2}/t^{-lambda/2}<=C sqrt t, with all other smooth ratios bounded. The r_m Stirling error is O(eta)=o(1), uniformly m>=1, and m=0 is exact. Consequently the tail m>=K'/t within this small lane is bounded, up to o(1), by C sqrt t sum_{m>=K'/t}d_m e^{-c'tm}, tending to zero as K'→infinity, uniformly.

For m<=K'/t, residual normalization divided by B_n is asymptotic uniformly to sqrt t sqrt(1-lambda) e^{-tm}; here r/n→1 and (lambda-lambda_r)L=o(1). At tm=u>0 in a compact interval away from zero, r_m^eta→exp(lambda u) by (2), and d_m~1/sqrt(pi m). The mass tm<=a' is bounded by C sqrt t sum_{m<=a'/t}d_m<=C sqrt(a')+o(1), so a Riemann sum yields, with lambda→1/2, small-lane weight divided by B_n tending to
sqrt((1-1/2)/pi) integral_0^infinity u^{-1/2}e^{-(1-1/2)u}du=1.
This includes m=0, whose contribution is O(sqrt t). Together with the Gaussian lane and the excluded ranges, this proves (12).

For beta→beta_c, y_*→2. From lambda_r=lambda sqrt(1-x)(1+(log(1-x))/(2L)), at x=y_*/L we get (lambda-lambda_r)L→lambda y_*/2→1/2. The prefactor ratio therefore contains t^{(lambda-lambda_r)/2}→e^{-1/4}; the other r/n and smooth gamma/exponential ratios tend to one except sqrt(Gamma(2-lambda)/Gamma(1-lambda))=sqrt(1-lambda)→1/sqrt2. With m_*~2n/L and -f''(m_*)~t/(4n), the Gaussian and d_m factors together with sqrt t sqrt(1-lambda) give sqrt(2L). This proves (13) and the logistic mixture. The stated shift follows from beta_c and beta=L(2lambda-1)-lambda log L. QED.

## 5. Scope and reproducibility

These are relative equivalents in compact subcritical and compact macroscopically supercritical ranges, and in a bounded neighborhood of the shifted critical parameter, plus the full finite-lambda leading rate and occupation LDP. The exact two-saddle equivalent includes both lanes; it does not approximate their exponent difference by a first-order Taylor term. Remaining obligations: extend relative equivalents to all approaches lambda→1/2 outside the stated mesoscopic neighborhood, lambda→±infinity, including the identity-dominance scale eta log n; verify novelty and independent proofs. No verified-original increment. The analytic local limit and LDP are not claimed kernel-formalized.

[Diagnostic](../sims/condensation_diagnostic9.py) uses the exact finite product convolution with floating arithmetic, not an exhaustive proof or certified numerical error. Local run for n=250,1000,4000 gave exact-coefficient/predicted-equivalent ratios at K=1, lambda=-0.5: 0.90574,0.93273,0.95041; lambda=0.2: 1.05022,1.03963,1.03243; lambda=0.4: 1.13908,1.11839,1.10114. At K=2, lambda=0.7: 1.24718,1.19588,1.16133. All approach one slowly, consistent with log-scale corrections. These tests are illustrative only; the mathematical argument above establishes the limits.
