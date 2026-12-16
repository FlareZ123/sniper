# Complete moving-order moment asymptotics at two

Agent 9, 13 December 2026. **Author-level complete candidate for the moving-order part of Burnette §8 (near one AND two). Independent review and scoped priority clearance pending.** This does not claim to resolve the separately requested explicit finite-degree error bounds.

## 1. Statement and a uniform prescription

The problem is from Charles Burnette, [Fixed-point-free involution factorizations (and the permutations that admit them), arXiv:2611.41850v1](https://arxiv.org/abs/2611.41850), 30 November 2026, §8. The conclusion requests uniform asymptotics as the moment order approaches one or two with n. The independently indexed original text on [p.30](https://zga-arxiv.unionpdf.com/pdf/2611.41850#page=30) confirms the scope; p.20 Lemma 6.2 and pp.28–29 Theorem 7.4 give the prior fixed-order results. Direct PDF/HTML retrieval was unavailable on 13 December; the indexed source pages and versioned abstract were available. Searches for the exact paper, author, moving-order moments, and condensation found the source and mirrors, not a later solution; this is bounded search evidence, not exhaustive novelty certification.

For a uniform acme permutation of 2n letters (every cycle multiplicity even), X_n is its number of ordered factorizations as a product of two fixed-point-free involutions. With 2m_k cycles of length k, pair those cycles in r_(m_k)=(2m_k-1)!! ways and choose k shifts for each pair. The source's exact count is X_n=product k^(m_k) r_(m_k), where sum k m_k=n. The probability of that profile in an unconditioned uniform permutation is product 1/(k^(2m_k)(2m_k)!). Thus, with r_0=d_0=1 and d_m=r_m^2/(2m)!=4^(-m) binom(2m,m),
\[
T_{n,K}(\eta)=[z^n]\prod_{k\ge K}\sum_{m\ge0}d_m r_m^\eta k^{\eta m} z^{km},
\qquad
T_{n,1}(\eta)=a_n\mathbb E X_n^{2+\eta}.
\]
Here a_n is the acme proportion, a_n~C/(2n²), C=product cosh(1/k). These coefficient products are formal for positive eta, not convergent analytic functions. Put
\[
A=\pi^2/12,\quad D=(4\,3^{3/8})^{-1},\quad
t=\sqrt{A/n},\quad L=\log(1/t),\quad
\lambda=\eta L/t,\quad c_0=(1-\gamma-\log 2)/2.
\]
Write H_K(z)=product_(k>=K)(1-z^k)^(-1/2) for the convergent partition product on 0<=z<1. The source gives h_n=T_(n,1)(0)~D n^(-7/8) exp(2 sqrt(An)). Its constant also follows from H_1(e^-t)~(t/(2pi))^(1/4) exp(A/t) and the variance 2A/t³.

**Theorem.** For every real sequence eta_n→0, the following single piecewise prescription is a relative equivalent for T_(n,1)(eta_n). In particular it is uniform on every shrinking neighborhood |eta|<=epsilon_n→0, and multiplying it by 2n²/C gives the requested moment equivalent.

* If eta<=0, put epsilon=-eta and
\[
G_\epsilon(e^{-v})=\prod_{k\ge1}\sum_{m\ge0}d_m r_m^{-\epsilon}k^{-\epsilon m}e^{-vkm}.
\]
Choose the unique positive real saddle v satisfying
\[
-\partial_v\log G_\epsilon(e^{-v})=n,\qquad
a=v^\epsilon .
\]
Then the equivalent is
\[
N_n(\eta)=\frac{v^{3/2}\exp(nv)G_\epsilon(e^{-v})}{\sqrt{2\pi\,\operatorname{Li}_2(a)}}. \tag{N}
\]
The product converges absolutely, and v=n^(-1/2+o(1)), with n~Li_2(a)/(2v²). No exponentially sensitive saddle is replaced by its leading approximation.

* If eta>0, put
\[
\beta=L(2\lambda-1)-\lambda\log L,\qquad
\beta_c=1-\tfrac12\log(4A).
\]
Fix a sufficiently small absolute d>0 as in the two-lane proof below (for example 1/200). The bulk equivalent, used when beta<=beta_c+d, is
\[
B_n=D n^{-7/8}\exp(2\sqrt{An})\,
t^{-\lambda/2}\sqrt{\Gamma(1-\lambda)}e^{c_0\lambda}. \tag{B}
\]
Whenever beta>=beta_c-d, define m_* as the larger stationary point in (0,n) of
\[
f(m)=\eta J(m)+2\sqrt{A(n-m)},\qquad
J(m)=m(\log(2m)-1),\ J(0)=0.
\]
This point exists for large n, satisfies m_*>3n/(2L), and is a strict local maximum. Define
\[
v=\sqrt{A/(n-m_*)}=\eta\log(2m_*),\quad
\alpha=\eta\log(1/v)/v,\quad
\kappa=\frac{2A\eta}{m_*v^3}<1.
\]
The condensed equivalent is
\[
Q_n=\frac{\exp(\eta J(m_*)+A/v)\,H_2(e^{-v})}
{\sqrt{\pi m_*}\sqrt{1-\kappa}}\,
v^{-\alpha/2}\sqrt{\Gamma(2-\alpha)}e^{c_0\alpha}. \tag{Q}
\]
Use B_n when beta<beta_c-d, B_n+Q_n when |beta-beta_c|<=d, and Q_n when beta>beta_c+d. The gamma arguments are positive for large n in their respective lanes. This includes arbitrarily rapid or slow divergence of lambda, and the identity crossover eta log n of order one, without using a divergent infinite positive-eta product.

The near-one equivalent is proved in the [exact earlier manuscript](near-one-and-two-agent9.md), blob 1a13eb834da7069f6c83ce725fa97b726b7fc413, Theorem 1: use its (2) for delta=q-1<=0 and its gamma-corrected saddle (4) for delta>=0. Thus the present theorem and that result cover every moving order approaching either endpoint, not merely compact scaled-order windows. The proofs below also provide more elementary leading rates and exact limiting laws.

## 2. Negative side, including unbounded negative lambda

Fix epsilon>=0, tending to zero. At each v>0 define independent M_k with probabilities proportional to d_m r_m^(-epsilon) p_k^m, p_k=k^(-epsilon)e^(-vk), and S=sum k M_k. All products and their first few v derivatives converge absolutely and locally uniformly on v>0: r_m^(-epsilon)<=1, and each factor is dominated by the negative-binomial normalization (1-p_k)^(-1/2). The tilted distribution is stochastically dominated by the negative-binomial law with parameter p_k and shape 1/2. Indeed the Radon–Nikodym multiplier r_m^(-epsilon) is decreasing, so its covariance with any increasing function of m is nonpositive (apply the independent-copy covariance identity). In particular all positive raw moments are dominated.

The mean E S=-partial_v log G decreases continuously and strictly with v, its derivative being -Var S<0. It tends to 0 at infinity. As v decreases to zero its limit is infinite for 0<=epsilon<=1/4: restrict k between 1/v and 2/v, where P(M_k=1)>=c k^(-epsilon), and the sum of k times these probabilities tends to infinity. Thus the saddle is unique. For n→infinity it tends to zero by the uniform upper bound for any fixed v.

Here and below moment bounds have absolute constants for epsilon in [0,1/4]. For j>=1 fixed, the negative-binomial factorial moments give
\[
E(kM_k)^j\le C_j k^j p_k/(1-p_k)^j .
\]
Consequently on writing x=vk and a=v^epsilon (for v<1),
\[
\frac{v^j E(kM_k)^j}{a}
\le C_j x^{j-\epsilon}\frac{e^{-x}}{(1-e^{-x})^j}. \tag{1}
\]
The right side has integrable and uniform Riemann-sum tails, bounded by C x^(-1/4) near zero and an exponential times a fixed power at infinity. For the factor logarithm the bound after dividing by a is -x^(-epsilon) log(1-e^-x)/2, also integrable with uniform tails. This follows by expanding the comparison logarithm in positive powers of p_k and using k^(-epsilon l)<=k^(-epsilon).

For x in a fixed compact subset of (0,infinity), along any sequence a→a_0 in [0,1], the normalized first and second moments of v k M_k, its variance, and the factor logarithm, divided by a, converge uniformly to the corresponding negative-binomial expressions with parameter a_0 e^-x divided by a_0. At a_0=0 use the continuous extension: the m=1 summand is d_1 p_k=p_k/2 and the higher summands are O(p_k²), uniformly on the compact set. For a_0>0 the assertion is dominated convergence of the defining power series, since epsilon→0, p_k/a=x^(-epsilon)e^-x, and r_m^(-epsilon)→1 at each m. The denominator is at least one, so the same argument applies to the log and variance. Combining compact Riemann convergence with (1), and integrating the nonnegative geometric series, proves, uniformly in the sequential sense,
\[
ES\sim\frac{\operatorname{Li}_2(a)}{2v^2},\qquad
\mathcal V:=\operatorname{Var}S\sim\frac{\operatorname{Li}_2(a)}{v^3},\qquad
\log G_\epsilon(e^{-v})\sim\frac{\operatorname{Li}_2(a)}{2v}. \tag{2}
\]
For example, the mean integral before division by a is
(1/2) integral_0^infty x a e^-x/(1-a e^-x) dx=Li_2(a)/2; the variance integral is (1/2) integral x² a e^-x/(1-a e^-x)² dx=Li_2(a). The integrals divided by a are bounded away from zero even when a→0, since a<=Li_2(a)<=zeta(2)a. This explains why (2) is relative rather than merely additive. At the saddle, (2) implies v^(2-epsilon)=Theta(1/n) and v=n^(-1/2+o(1)).

We require a uniform lattice local limit, not just logarithmic equivalence. By (1),
sum E|kM_k-E(kM_k)|³=O(v^-4) and max Var(kM_k)=O(v^-2). Hence for |theta|<=theta_0=v^(3/2-1/16) the log characteristic function of the centered sum is
\[
\log E e^{i\theta(S-ES)}=-\mathcal V\theta^2/2+
O(|\theta|^3v^{-4}+\theta^4v^{-5})=-\mathcal V\theta^2/2+o(1)
\]
uniformly. To justify the logarithm, each centered factor differs from 1 by at most theta² Var(kM_k)/2; the sum of squared such deviations is O(theta^4 v^-5). This applies also to the infinite product by absolute convergence. The Gaussian integral is asymptotically full because V theta_0² >= c v^(epsilon-1/8)→infinity (eventually epsilon<1/16).

For complementary arcs, on a block a'/v<=k<=b'/v with fixed 0<a'<b', the probabilities of 0 and 1 satisfy P0>=c, P1>=c v^epsilon. By the independent-copy identity for the squared characteristic function, the absolute value of the product is at most
\[
\exp\{-c v^\epsilon\sum_{\text{block }k}(1-\cos k\theta)\}.
\]
For theta_0<=|theta|<=v use [1/(2v),1/v] to bound it by exp(-c v^(-3+epsilon) theta²). For v<=|theta|<=Bv with B fixed large, use [1/(2Bv),1/(Bv)] to obtain exp(-c/v^(1-epsilon)). For Bv<=|theta|<=pi, use the first block and |sum exp(ik theta)|<=pi/|theta|, choosing B sufficiently large; the same exponential bound follows. Their integrals are o(1/sqrt(V)) by (2), and the central integral gives P(S=n)~1/sqrt(2pi V). Since the coefficient identity is exactly T_(n,1)(-epsilon)=exp(nv)G_epsilon(e^-v) P(S=n), (N) follows. In addition log T~Li_2(a)/v by (2). All these assertions include epsilon=0; the positive-order product is never invoked here.

## 3. Prior compact-scale lemmas and the additional cutoff flexibility

We use two proved results from [condensation-transition-agent9.md](condensation-transition-agent9.md), exact blob 7309deaa9e73721f7a2a0b86fd131aaa86d8ba57:
(i) Theorem 1: uniformly on compact lambda<K/2,
\[
T_{n,K}(\eta)\sim h_n\,t^{(K-1-\lambda)/2}
\sqrt{\Gamma(K-\lambda)}e^{c_0\lambda}. \tag{3}
\]
(ii) Theorem 2: for lambda→l finite, the tilted occupation LDP has unique maximum at m_1/n→max(0,1-1/(4l²)) when l>0 (zero for l<=0), all fixed other coordinates vanish. For l=1/2, the unnormalized total from m_1/n>=delta, any fixed delta>0, is at most exp(2sqrt(An)-c_delta sqrt n) for large n. For l>1/2 finite, the exact stationary point m_* near (1-1/(4l²))n yields the relative Gaussian equivalent of that manuscript's Theorem 3. These are analytic results with full proofs in the pinned manuscript, not externally verified assumptions.

We need a variant of its product lemma. For v→0, alpha=eta log(1/v)/v in a fixed compact subset of [0,K/2), and an integer cutoff R=Theta(v^-2), define
\[
Z(v,\eta,R)=\prod_{K\le k\le R}\sum_{0\le m\le R/k}d_m r_m^\eta k^{\eta m}e^{-vkm}.
\]
Then
\[
Z(v,\eta,R)\sim H_K(e^{-v})v^{-\alpha/2}
\sqrt{\Gamma(K-\alpha)/\Gamma(K)}e^{c_0\alpha}, \tag{4}
\]
and the resulting independent variables satisfy ES=A/v²+O(v^-1 log(1/v)), Var S=O(v^-3). These statements hold for arbitrary constants in the cutoff comparability R=Theta(v^-2). In the case K=2 and alpha<=0.6, the upper variance bound also holds when v is replaced by any v' in [0.9v,1.1v] with eta,R unchanged.

For explicit justification of the extension, use the comparison law proportional to d_m exp(-v(k-alpha)m). Its negative-binomial normalization is (1-e^(-v(k-alpha)))^-1/2. The remaining tilt exponent is eta W_k(m), where
\[
W_k(0)=0,\quad W_k(m)=m(\log(vkm)+\log 2-1)+O(1)\quad(m>=1).
\]
On the cutoff, log(vkm)<=log(vR)=log(1/v)+O(1), so the combined exponent excluding -vkm is at most (2alpha+o(1))vm+O(eta). Since 2alpha<K by a fixed margin, the comparison weights multiplied by max(1,exp(eta W_k)) have majorant C d_m exp(-c vkm). The omitted comparison terms have vkm>=c/v, exponentially small even after any fixed polynomial moments. This is exactly the domination in §1.1 of the previous proof; its displayed bound (3) there follows from d_m<=C/sqrt(m), writing x=vkm and using the integrability of powers of x and log x against an exponential. In particular normalized moments with m^j |W|^b are O((vk)^(-j-b)) for vk<=1 and O((1+log(vk))^b exp(-c vk)) for vk>=1. The Taylor bound |e^u-1-u|<=u² max(1,e^u)/2 gives total log error O(eta² v^-2)=O(log(1/v)^-2). The linear correction is eta sum E W_k=c_0 alpha+o(1), by the harmonic sum over large k with vk small and Gamma(1/2,1) scaling (see the complete calculation in §1.2 there). The normalization ratio of the comparison laws is v^-alpha/2 sqrt(Gamma(K-alpha)/Gamma(K)); its log derivative is the reciprocal-sum estimate log(1/v)-psi(K-alpha)+o(1) with factor 1/2. These are unchanged by the arbitrary comparable cutoff. This proves (4). The raw-moment perturbation estimates in §1.3 there use the same domination: comparison shift costs O(v^-j log(1/v)), residual tilt O(v^-j) for sums of j-th raw moments, j=1,2. Thus the mean bound follows. For an upper variance bound one can also directly sum E(kM_k)^2=O(v^-2) for vk<=1 and the exponential tail, obtaining O(v^-3). For v' in the stated interval, alpha'=eta log(1/v')/v'<=0.7 eventually, and R=Theta(v'^-2), giving the asserted variance bound. This proves all additional uniformity needed below.

## 4. Every approach to the shifted critical window

We first fill the remaining bounded-lambda regimes. For lambda in compact sets below 1/2, (3) with K=1 gives (B). For compact sets above 1/2, the preceding Theorem 3 gives its Gaussian formula. The only remaining bounded-lambda subsequences have lambda→1/2.

Write r=n-m, t_r=sqrt(A/r), lambda_r=eta log(1/t_r)/t_r, and define the exact summand
\[
w_n(m)=d_m r_m^\eta T_{n-m,2}(\eta),\qquad T_{n,1}(\eta)=\sum_{m=0}^n w_n(m).
\]
For any small fixed delta>0 and 0<=m<=delta n, (3) with K=2 is uniform, since lambda_r stays in a compact subset of (-infinity,1). Using Stirling for r_m, uniformly m>=1, this gives a polynomial-in-n upper bound times exp(f(m)); for m=0 take f(0)=2sqrt(An). For m tending to infinity in that range it gives the relative expression P(m) exp(f(m)), where
\[
P(m)=\frac{D}{\sqrt{\pi m}}\, r^{-7/8}t_r^{(1-\lambda_r)/2}
\sqrt{\Gamma(2-\lambda_r)}e^{c_0\lambda_r}. \tag{5}
\]
The contribution m>=delta n is exponentially negligible relative to exp(f(0)) by the LDP (ii).

For x=m/n, y=Lx, exact subtraction of f(0) gives f(m)-f(0)=(A/t)F(x) with
\[
F(x)=2\sqrt{1-x}-2+2\lambda x+(\lambda/L)x(\log(2Ax)-1).
\]
The elementary inequality 2sqrt(1-x)-2+x<=-x²/4, valid 0<=x<=1 by squaring or the Taylor series with nonpositive higher coefficients, gives
\[
L^2F(x)\le y[\beta+\lambda(\log(2Ay)-1)]-y^2/4. \tag{6}
\]
For bounded y the difference from the right side is O(y³/L), uniformly. At lambda=1/2 and beta=beta_c the right side is (y/2)(1+log(y/2)-y/2), nonpositive with equality only at y=0,2.

### 4.1 Below the coexistence neighborhood

Suppose beta<=beta_c-d, even if beta→-infinity. For fixed 0<a<Y, (6) has a uniform strict negative upper bound on a<=y<=Y by comparison with beta_c-d, lambda→1/2, and the preceding inequality. For y>=Y sufficiently large it is at most -c y², uniformly, using the bounded upper beta. Thus these m are exponentially negligible relative to B_n, since 1/(tL²) dominates all logarithmic factors. For y<=a choose a so small that the bracket in (6) is <=-c uniformly. On t^(-3/2)<=m<=an/L this gives f(m)-f(0)<=-c tm/L<=-c t^(-1/2)/L; on 0<m<=t^(-3/2) the bracket is <=-c'L because log y<=-L/2+O(log L), so f(m)-f(0)<=-c'tm. These estimates do not require a lower bound on beta.

On y<=a the summand divided by B_n is bounded by C sqrt(t) d_m exp(f(m)-f(0)): in (3), lambda_r<=lambda, t_r/t is bounded, and t_r^((1-lambda_r)/2)/t^(-lambda/2)<=C sqrt t. Thus, after dropping the exponentially small ranges, the tail m>=K'/t is bounded by C sqrt t sum_(m>=K'/t) d_m exp(-c'tm), tending to zero as K'→infinity. On m<=K'/t the residual coefficient in (3) divided by B_n is uniformly equivalent to sqrt(t) sqrt(1-lambda) exp(-tm), since (lambda-lambda_r)L=o(1). For tm=u in a compact subset of (0,infinity), r_m^eta→exp(u/2) and d_m~1/sqrt(pi m). The mass tm<=a' is O(sqrt(a'))+o(1) by the same upper bound. The Riemann sum over tm now gives
\[
\sum w_n(m)/B_n\longrightarrow
\sqrt{1/(2\pi)}\int_0^\infty u^{-1/2}e^{-u/2}\,du=1.
\]
This proves (B) for all these approaches, including beta unbounded below.

### 4.2 Above the coexistence neighborhood

Suppose beta>=beta_c+d, even if beta→+infinity. Then
\[
(L/t)f'(2n/L)=\beta+\lambda\log(4A)-1+O(1/L)>0
\]
eventually. The derivative formulas are
\[
f'(m)=\eta\log(2m)-\sqrt{A/(n-m)},\quad
f''(m)=\eta/m-\sqrt A/(2(n-m)^{3/2}),
\quad f'''(m)<0.
\]
The last strict inequality implies f' increases and then decreases, with at most two zeros, since f' tends to -infinity at both ends. Its larger zero m_* exists, exceeds 2n/L, and is a strict local maximum. Since f'(delta n)/t→1-(1-delta)^(-1/2)<0 for every fixed delta>0, m_*/n→0. On 3n/(2L)<=m<n, f''<=-c t/n eventually: eta/m<= (2lambda/3)t/n and the negative term has magnitude at least t/(2n). At m_*, -f''=Theta(t/n) and, on a neighborhood of width o(n/L), |f'''|=O(tL/n²).

Evaluate (6)'s exact expansion at y=2, keeping beta unexpanded. It gives f(2n/L)-f(0)>=c/(tL²) for all beta>=beta_c+d, because the coefficient at y=2 exceeds its coexistence value by at least 2d+o(1). On 0<=m<=3n/(2L), the maximum of f is at one of its endpoints (there is no interior local maximum before m_*). The latter endpoint is below f(m_*) by at least c(t/n)(m_*-3n/(2L))²>=c'/(tL²), by the uniform negative curvature. Hence all these summands are negligible relative to the saddle term. The range m>=delta n is negligible by (ii). On the remaining interval the same curvature bound, together with the polynomial upper bound, makes the part outside a growing multiple of the Gaussian width negligible. More explicitly choose width w=(-f''(m_*))^-1/2=Theta(sqrt(n/t)) and radius w t^-1/20. It is o(n/L), the Taylor cubic error is O(L sqrt(t) t^-3/20)=o(1), and the log derivative of P is O(L/n) there by (5), so P varies relatively by o(1). The exterior Gaussian bound exp(-c t^-1/10) absorbs polynomial factors. Summing the local lattice Gaussian proves
\[
T_{n,1}(\eta)\sim P(m_*)e^{f(m_*)}\sqrt{2\pi/(-f''(m_*))}. \tag{7}
\]
This completes all critical approaches above the coexistence neighborhood, including beta unbounded above.

### 4.3 Coexistence and the unified condensed expression

For |beta-beta_c|<=d, the earlier Theorem 4 proves the sum of B_n and (7), with the larger zero in (3n/(2L),5n/(2L)). One can take d=1/200 in its proof: the limiting derivative at y=1.5 is .25+(1/2)log(.75)>.10 and at 2.5 it is -.25+(1/2)log(1.25)<-.13, while the limiting exponent divided by y at beta_c is <=-.013 for y outside [1.5,2.5] and y>0 (use monotonicity on each side of y=2 and the endpoint values). A fixed d of .005 leaves strict gaps on compact sets outside the saddle interval; the small-y and large-y estimates follow from (6). The quoted bounds on logarithms follow, for instance, from the alternating series for log(1+x) and the convergent series for -log(1-x) at x=1/4. Thus the previous two-lane proof applies to this explicit choice. It also gives the shifted finite-size transition and logistic mixture; no new approximation of the sensitive exponent is made.

Whenever v→0, the Dedekind product transformation (source Lemma 6.2) gives H_2(e^-v)~(2pi)^(-1/4) v^(3/4) exp(A/v). In (5) at m_* we have r=A/v² and lambda_r=alpha. Moreover -f''(m_*)=v³(1-kappa)/(2A). Substituting shows that (7) is relatively equal to (Q): the constants cancel using D A^(-7/8) sqrt(4pi A)=(2pi)^(-1/4). This remains true even if kappa is not small. In all bounded-lambda condensed and coexistence lanes v→0, so (Q) is valid there.

## 5. All unbounded positive lambda: residual partition saddle and identity crossover

Suppose lambda→+infinity and eta→0, and put s=eta log(2n). Then s sqrt n→infinity. The exact decomposition by the nonfixed mass r is
\[
\frac{T_{n,1}(\eta)}{d_n r_n^\eta}
=\sum_{r=0}^n \frac{d_{n-r}}{d_n}\left(\frac{r_{n-r}}{r_n}\right)^\eta T_{r,2}(\eta). \tag{8}
\]
For a residual profile of size r, all k>=2, the number of paired cycles is <=r/2, and each factor k(2j-1), 1<=j<=m_k, is <=2r. Its factorization count is therefore <=(2r)^(r/2); the integer exponent floor(r/2) is valid as well. The attached Lean proof formalizes this exact profile bound, including r=0 and arbitrary finite lists. The odd double factorial product is increasing in its factors, so the last r log factors of r_n have mean at least the mean of all n log factors. Also r_n>=n!, hence log(r_n/r_(n-r))>=r(log(2n)-C) for an absolute C. The residual count bound and r<=n now give, for r>=1 and large n,
\[
\left(\frac{r_{n-r}}{r_n}\right)^\eta T_{r,2}(\eta)
\le e^{-sr/3}h_{r,2},\qquad h_{r,2}=T_{r,2}(0)\le h_r\le e^{C'\sqrt r}. \tag{9}
\]
Here s/2-C eta>=s/3 eventually, and the last bound follows from the fixed-order coefficient estimate, enlarging C' for finitely many r. Also d_(n-r)/d_n<=C sqrt((n+1)/(n-r+1)) by Stirling uniformly, with d_0=1.

### 5.1 The actual identity transition

If s tends to c in (0,infinity), each fixed residual r in (8) converges to e^-cr h_(r,2). For r<=n/2 the upper bound in (9) is summable uniformly for s>=c/2; the remaining r>n/2 have total at most C n^(3/2) exp(C' sqrt n-c''sn)=o(1). Thus the ratio in (8) tends to H_2(e^-c). The same domination and fixed-r limits give limit 1 when s→infinity. In particular uniformly for s bounded away from zero (by subsequences),
\[
T_{n,1}(\eta)\sim d_n r_n^\eta H_2(e^{-s}). \tag{10}
\]
The identity's share tends to 1/H_2(e^-c) at finite c, and to 1 when s→infinity. The distribution of r converges to the residual weighted partition law with probability h_(r,2)e^-cr/H_2(e^-c). At s→0 the share vanishes by a fixed-r lower bound in (8) followed by divergence of H_2(1). This supplies the complete identity-dominance criterion in the moving positive-order regime: eta log n→infinity is necessary and sufficient for the share to tend to one.

### 5.2 The residual saddle when s→0

Here ns²→infinity. Choose v as the unique root in [.9s,s] of
\[
v=\eta\log\bigl(2(n-A/v^2)\bigr),\qquad r_*=A/v^2.
\tag{11}
\]
For large n the RHS at .9s is s+o(s)>.9s, at s it is <s, and its derivative is 2eta A/(v³(n-A/v²))=O(1/(ns² log n))=o(1) on the interval. Thus v/s→1, r_*/n→0. This same existence proof also holds when s is bounded below or diverges. The associated m_*=n-r_* is the larger stationary point of f: it has f''<0 by the derivative bound, and f'''<0 rules out a second maximum. The alpha in (Q) obeys 0<=alpha<=1/2+o(1) when s→0, since log(1/s)<=.5 log n eventually and v/s→1.

Fix a sufficiently large absolute M and set R=floor(M/s²). Then R=Theta(v^-2) and R>=2r_* eventually. The sum in (8) from R<r<=n/2 is o(1) absolutely, using (9) and C' sqrt r<= sr/6 when M is sufficiently large, and summing a geometric tail O(s^-1 exp(-M/(7s))). For r>n/2 the estimate C n^(3/2) exp(C' sqrt n-sn/6)=o(1) follows from s sqrt n→infinity. Thus the discarded part is negligible even relative to the identity term 1.

On 0<=r<=R we have d_(n-r)/d_n=1+o(1) uniformly. Stirling yields log r_j=J(j)+.5 log 2+O(1/j) for j→infinity, so the other ratio in (8) is uniformly equivalent to exp(eta[J(n-r)-J(n)]). Introduce the product Z(v,eta,R) of (4) with K=2 and its independent variables, S=sum k M_k. Truncation of each factor at km<=R leaves the exact residual coefficients through degree R unchanged. Put
\[
W(r)=\eta[J(n-r)-J(n)]+vr .
\]
The retained sum in (8) is exactly, up to uniform relative 1+o(1),
\[
e^{W(r_*)}Z(v,\eta,R)
E\bigl[e^{W(S)-W(r_*)}1_{S<=R}\bigr]. \tag{12}
\]
By (11), W'(r_*)=0, and W''(r)=eta/(n-r). In particular, on [0,R],
\[
0\le W(r)-W(r_*)\le C\eta (r-r_*)^2/n .
\]
The variance estimate in §3 gives Var S=O(v^-3) and ES=r_*+O(v^-1 log(1/v)), so P(S<=R)→1. To justify replacing the expectation in (12) by 1 despite the positive quadratic exponential, use the same truncated product at v' in [.9v,1.1v]. Its log second derivative is its variance, O(v^-3) by §3. Hence log E exp(theta(S-ES))<=C theta²/v³ for |theta|<=.1v. Chernoff optimization gives
\[
P(|S-ES|>=u)\le 2\exp[-c\min(v^3u^2,vu)] .
\]
For u<=C_M v^-2 the minimum is >=c_M v³u². Since ES-r_*=o(v^-3/2), after centering at r_* the normalized displacement Y=v^(3/2)|S-r_*| has tail P(Y>=y)<=C exp(-c_M y²) for y up to the maximum possible value on S<=R (which is O_M(v^-1/2)); constants can absorb y<=2. Finally eta/(nv³)=O(1/(ns² log n))→0. Integrating the tail bound,
\[
E[(e^{D_nY^2}-1)1_{S<=R}]\le
C\int_0^{O_M(v^{-1/2})}2D_n y e^{-(c_M-D_n)y^2}\,dy=o(1),
\quad D_n=C\eta/(nv³).
\]
This proves the required relative expectation estimate, not just concentration in probability. Combining (4), (12), and the absolute discarded-tail estimate proves
\[
T_{n,1}(\eta)\sim d_n r_n^\eta e^{W(r_*)}
H_2(e^{-v})v^{-\alpha/2}\sqrt{\Gamma(2-\alpha)}e^{c_0\alpha}. \tag{13}
\]
Indeed the retained sum is at least 1, so the absolute o(1) tail cannot affect this relative equivalent. This is the entire residual-condensed regime, down to arbitrarily slow divergence of lambda.

Since r_n^\eta~exp(eta J(n)), d_n~1/sqrt(pi m_*), v r_*=A/v, and kappa=2Aeta/(m_*v³)=o(1), (13) is exactly (Q) up to 1+o(1).

### 5.3 Matching (Q) to the nonvanishing s regime

The root (11) also exists for s>=c>0, with v/s→1, r_*=O(1), m_*=n-O(1), and kappa=o(1). The product ratio H_2(e^-v)/H_2(e^-s)→1, by continuity on compact positive s and convergence to 1 at infinity. Moreover W(r_*)=O(eta r_*²/n)=o(1), by W(0)=0 and W'(r_*)=0. The gamma and c_0 corrections tend to 1 because alpha=log(1/v)/log(2m_*)→0. The remaining factor v^-alpha/2=exp((log v)^2/[2 log(2m_*)])→1, since v is bounded below and v~s=o(log n). Thus (Q) reduces to (10). This proves (Q) for every sequence lambda→infinity, by the two alternatives s→0 and s bounded away from zero on subsequences. No assumption on how fast eta tends to zero was needed.

## 6. Exhaustiveness, consistency, and status

For eta>0, beta is a strictly increasing affine function of lambda for large n. The condition beta<=beta_c+d forces lambda<=1/2+O(log L/L), so Gamma(1-lambda) is defined. At beta>=beta_c-d, f'(3n/(2L))>0 eventually by monotonicity in eta and the limiting derivative bound in §4.3. As f' tends to -infinity at the endpoints and f'''<0, the larger stationary point is unique and has kappa<1. At that point alpha=log(1/v)/log(2m_*), with v>=t and m_*>3n/(2L), so alpha<=1/2+o(1), including the possibility of negative alpha for v>1. Hence all quantities in the prescription are well-defined.

For any sequence eta→0, pass to subsequences of fixed sign. The negative side is (N). On the positive side, every subsequence has a further subsequence with lambda converging in [0,infinity]. A limit strictly below 1/2 uses (3), a limit strictly above 1/2 and finite uses the earlier Theorem 3, and a limit 1/2 uses §4 with the three beta lanes (which may themselves be selected on subsequences). An infinite limit uses §5. In each lane the specified prescription has ratio tending to 1. Therefore the prescription holds along the original sequence; otherwise extract a subsequence on which the relative error is bounded away from zero. The same argument gives uniformity on every shrinking neighborhood by selecting violating eta_n if uniformity fails. Near one the two sign formulas of the pinned manuscript already give exactly this uniformity. This is a complete candidate solution of the moving-order question, not of the separate explicit finite-degree error-bound question.

The Lean module [AcmeDeficit.lean](../formal/AcmeDeficit.lean) checks the finite integer profile identities and residual-deficit estimate of §5, not the analytic saddle point, probability limits, or source correspondence. The latter are supplied in prose. No independent reviewer is counted by the author. Request two distinct nonauthor identities to review the pinned near-one and compact-scale manuscripts together with this completion, with particular attention to relative rather than logarithmic precision, the nonconvergent positive-order product, cutoff uniformity, source scope, and priority. The verified-original counter must not be changed before those gates.
