# Large-K asymptotics of the exact directionless boundary covariance

**Author-level complete analytic companion; independent review requested.** This uses the fixed-K martingale covariance formula of [boundary-martingale-explicit-variance-agent11.md](boundary-martingale-explicit-variance-agent11.md). It concerns the limiting coefficients as K tends to infinity, not a simultaneous n,K central limit theorem. No new count of the original Huang C4.11 conjecture.

Write Sigma_K for the single-cut orientation covariance matrix, and
\[
 q_{+,K}=(1,1)\Sigma_K(1,1)^T,\qquad
 q_{-,K}=(1,-1)\Sigma_K(1,-1)^T.
\]
Let l=log 2. Then
\[
 \boxed{
 \begin{split}
 q_{+,K}&=K^3\left(\frac{17}{48}-\frac l2\right)+O(K^2),\\
 q_{-,K}&=K^3\left(\frac13-\frac l4\right)+O(K^2\log(2K)).
 \end{split}}
 \tag{1}
\]
In particular
\[
 \frac{\Sigma_K}{K^3}\longrightarrow
 \frac14
 \begin{pmatrix}
  11/16-3l/4 & 1/48-l/4\\
  1/48-l/4 & 11/16-3l/4
 \end{pmatrix}.
 \tag{2}
\]
For total interval-boundary counts, the limiting variance coefficient (the limit as n tends to infinity of Var B_n/log n, for fixed K) is 2 q_{+,K}. Thus its large-K leading term is
\[
 (17/24-\log2)K^3.
\]
The two orientation counts have a strongly negative limiting correlation as K grows, while their sum still has positive variance. Both eigenvalues in (2) are positive: log 2<17/24 (for example by the convergent expansion 2 sum_{j>=0}(1/3)^{2j+1}/(2j+1), bounded above by 2/3+2/81+1/540<17/24), and log2<1. The proof below also gives a simpler O(K^{5/2}) error for both coefficients without any bias expansion.

## 1. Rescale the exact martingale integrands

Let A_i and B_i be successive arrival locations of two independent rate-one Poisson processes on (0,infinity), and let C_i be the successive arrival locations of their union, a rate-two process. They can all be defined on one probability space for every K. For a left-child insertion at distance x in log-time coordinates, put
\[
 R_K(x)=\sum_{i=1}^K 1_{\{2x+B_i<A_{K-i+1}\}},\quad
 S_{A,K}(x)=\sum_{i=1}^K\log_+(A_i/x),\quad
 S_{C,K}(x)=\sum_{i=1}^K\log_+(C_i/x),
\]
where log_+(y)=max(log y,0). By the exact corrector jumps, the total and difference martingale increments at such an insertion are
\[
 R_K(x)-\frac12 S_{A,K}(x)+\frac12 S_{C,K}(x),\qquad
 R_K(x)-\frac12 S_{A,K}(x).
\]
Right insertions give the same expected square (for the difference the sign reverses). Therefore
\[
 \frac{q_{\pm,K}}{K^3}=2E\int_0^\infty f_{\pm,K}(u)^2\,du,
 \tag{3}
\]
where
\[
 \begin{split}
 r_K(u)&=K^{-1}R_K(Ku),\\
 a_K(u)&=K^{-1}S_{A,K}(Ku),\quad c_K(u)=K^{-1}S_{C,K}(Ku),\\
 f_{+,K}&=r_K-a_K/2+c_K/2,\qquad f_{-,K}=r_K-a_K/2 .
 \end{split}
\]
The symbol a_K in this manuscript is a function, not the boundary mean constant.

The deterministic limits are
\[
 r(u)=(1/2-u)_+,\quad
 a(u)=1_{\{0<u<1\}}(-\log u-1+u),\quad
 c(u)=1_{\{0<u<1/2\}}(-\log(2u)-1+2u).
 \tag{4}
\]
Define f_+=r-a/2+c/2 and f_-=r-a/2. Explicitly,
\[
 f_+(u)=
 \begin{cases}(1-l-u)/2&0<u\le1/2,\\
 (\log u+1-u)/2&1/2<u\le1,\\0&u>1,\end{cases}
\]
\[
 f_-(u)=
 \begin{cases}1+\tfrac12\log u-\tfrac32u&0<u\le1/2,\\
 (\log u+1-u)/2&1/2<u\le1,\\0&u>1.\end{cases}
 \tag{5}
\]
In particular f_+ extends continuously to zero and is bounded and globally Lipschitz on [0,infinity); f_- has a logarithmic singularity at zero only.

## 2. Quantitative convergence in the integrated square norm

We prove
\[
 E\int_0^\infty\left(
 |r_K-r|^2+|a_K-a|^2+|c_K-c|^2\right)\,du\le C/K .
 \tag{6}
\]
All constants below are absolute. For deterministic x,y>0, with M=max(x,y) and m=min(x,y), direct integration gives
\[
 \int_0^\infty[\log_+(x/u)-\log_+(y/u)]^2du
 =2(M-m-m\log(M/m))
 \le \frac{2(x-y)^2}{M}.
 \tag{7}
\]
The inequality follows from log z+1-z<=0 at z=m/M. In particular with y=i/K and x=A_i/K, the expected right side is at most 2/K since EA_i=i, Var A_i=i and M>=i/K. With y=i/(2K), x=C_i/K, it is at most 1/K. Jensen's inequality for the K-term average shows that replacing every random arrival location by its mean changes either log sum by O(K^{-1/2}) in L² of probability times du. The deterministic sums differ from the integrals of log_+(v/u) or log_+(v/(2u)) over 0<=v<=1 by at most K^{-1}log_+(1/u), since the summands are monotone in v and right-endpoint Riemann sums. The integral of the square of this bound is 2/K². This gives the two log terms in (6), without a uniform bound near u=0.

For the reward term, let
\[
 \eta_K=K^{-1}\max_{1\le i\le K}(|A_i-i|+|B_i-i|).
\]
The centered arrival-location sequences are sums of independent centered exponential variables. Doob's fourth-moment inequality and the elementary fourth moment of such a sum give E eta_K^4<=C/K². Each random threshold (A_{K-i+1}-B_i)/(2K) differs from its deterministic threshold d_i=(K+1-2i)/(2K) by <=eta_K. The latter thresholds form a grid of spacing 1/K, with positive ones covering [0,1/2] to within 1/K. Thus |r_K(u)-r(u)|<=C(eta_K+1/K) for all u>=0. Both terms vanish when u>1+A_K/K, which has bounded second moment. Cauchy-Schwarz yields the r term in (6).

Consequently ||f_{\pm,K}-f_\pm||_{L²(P x du)}=O(K^{-1/2}); the norms of f_{\pm,K} are bounded by (6) and (5). Inserting in (3) already proves q_{\pm,K}/K³=2 int f_\pm²+O(K^{-1/2}).

## 3. Bias cancellation improves the error

Expand the square in (3) around f=f_+ or f_-:
\[
 E\int f_{\pm,K}^2-\int f^2
 =2\int f(u)\,E(f_{\pm,K}(u)-f(u))\,du
   +E\int(f_{\pm,K}-f)^2 .
 \tag{8}
\]
The last term is O(1/K) by (6). We bound the linear bias term, separately for the log sums and the reward.

### 3.1. Log-sum bias

For either f define F(x)=int_0^x f(u)log(x/u)du, x>0. The integrals are finite; differentiation gives
\[
 F'(x)=x^{-1}\int_0^x f(u)du,\qquad
 F''(x)=\frac{f(x)-x^{-1}\int_0^x f(u)du}{x}.
 \tag{9}
\]
These formulas hold continuously across x=1/2,1 (one can also use their one-sided derivatives). For f_+, Lipschitz continuity implies |F''(x)|<=C everywhere. For f_-, |F''(x)|<=C/x: at x<=1/2 the difference of the logarithm and its average is constant, and the linear term contributes O(x); for x>=1/2 both f(x) and its average are bounded.

Take x=A_i/K and b=i/K, or x=C_i/K and b=i/(2K). In either case Ex=b. For f_+, Taylor's theorem gives E(F(x)-F(b))=O(Var x)=O(1/K), uniformly in i. For f_- we use the deterministic remainder bound
\[
 |F(x)-F(b)-F'(b)(x-b)|\le C(x-b)^2/b .
 \tag{10}
\]
Indeed for x>=b/2 the segment between x and b has |F''|<=2C/b. For x<b/2, write the remainder integral int_x^b (t-x)F''(t)dt, bounded by C(b-x)<=2C(b-x)^2/b. The variance-to-b ratio is <=1/K, so the expected bias is again O(1/K) uniformly in i. Averaging over i proves that replacing the log-sum locations by their means produces an O(1/K) contribution to the linear term in (8) for either f. The Riemann approximation error is also O(1/K), because int_0^1 |f(u)| log(1/u)du is finite. Fubini in these computations follows from (6) and Cauchy-Schwarz (or the explicit logarithmic moments).

### 3.2. Reward bias for f_+

Put D_i=(A_{K-i+1}-B_i)/(2K), with ED_i=d_i as above, and write e_i=D_i-d_i. Direct exponential-sum moments give E e_i²<=C/K and E e_i^4<=C/K² uniformly over i. Define G(x)=int_0^{x_+} f(u)du. Then
\[
 \int f(u)\,E r_K(u)du=K^{-1}\sum_i E G(D_i).
\]
The deterministic reward sum with d_i differs from r by <=C/K on [0,1], hence contributes O(1/K) to the bias.

For f_+ put b_0=f_+(0). The function G(x)-b_0 x_+ has a globally Lipschitz derivative, because its derivative is 0 for x<0 and f_+(x)-b_0 for x>0, agreeing at 0. Its Taylor expectation error at d_i is O(E e_i²)=O(1/K). For the remaining positive part, the centered error satisfies
\[
 0\le E(D_i)_+-(d_i)_+
 \le E[|e_i|1_{\{|e_i|\ge|d_i|\}}]
 \le C\min(K^{-1/2},K^{-2}|d_i|^{-3}),
 \tag{11}
\]
where the second alternative is interpreted as infinite if d_i=0. The first inequality is convexity; subtract the linear term e_i 1_{d_i>0}, and the remaining difference vanishes unless the segment crosses zero. The final bound uses the second and fourth moments. Since d_i form a grid of spacing 1/K, averaging (11) gives O(1/K): at most O(sqrt K) indices have |d_i|<=K^{-1/2}, and the remaining sum is bounded by the integral of K^{-2}t^{-3} from K^{-1/2} to 1 (plus the first mesh term). Thus the reward bias in (8) is O(1/K) for f_+.

### 3.3. Reward bias for f_-

Let delta=K^{-1/2}, taking K>=16 so delta<=1/4; finitely many smaller K can be included by increasing constants. Replace f_-(u) on (0,delta) by f_-(delta), obtaining f_delta. It is bounded by C log(2K); its derivative in the piecewise smooth regions is bounded by C/max(u,delta) on u>0 (above 1 it is zero). The integral of |f_delta-f_-| over (0,delta) is O(delta), from the logarithm and linear formulas in (5). Since E sup_u|r_K-r|<=C K^{-1/2} by the bound in Section 2, this replacement changes the reward bias by O(1/K). For f_delta the deterministic-grid error is O(1/K) as well, since its L¹ norm is uniformly bounded.

Write G_delta(x)=int_0^{x_+}f_delta(u)du. For all |d_i|<=2delta, choose as linear term e_i f_delta(d_i) if d_i>0, otherwise zero. Its expectation vanishes; the absolute remainder is <=C log(2K)|e_i|, since G_delta and the linear term are Lipschitz with that constant. The number of these indices is O(K delta), so their averaged expected remainder is O(log(2K)/K).

For d_i>2delta and |e_i|<=d_i/2, the segment lies above delta and the derivative of f_delta is bounded by C/d_i, even across the finitely many derivative breakpoints. The Taylor remainder is <=C e_i²/d_i. The averaged expectation of these good-event remainders is <=C K^{-1} log(2K), by the harmonic sum over d_i>2delta. For d_i<-2delta and |e_i|<=|d_i|/2 the remainder is identically zero. On all other (bad) events with |d_i|>2delta, the Lipschitz bound gives expected remainder <=C log(2K) E[|e_i|1_{|e_i|>|d_i|/2}]<=C log(2K)/(K² |d_i|³). Its average is O(log(2K)/K) by the same grid sum as (11). The centered linear term has zero expectation over the whole space, not only the good event; hence summing these remainder bounds is legitimate. This proves the reward bias for f_- is O(log(2K)/K).

Combining Sections 3.1-3.3 with (8) proves the respective errors O(1/K) and O(log(2K)/K) in (3).

## 4. Evaluate the deterministic integrals

The common upper part u in [1/2,1] contributes
\[
 J=\int_{1/2}^1 \tfrac14(\log u+1-u)^2du
   =5/48-l^2/8-l/16 .
\]
This follows using the primitives u(log²u-2log u+2), u log u-u, and u²(log u)/2-u²/4. The lower parts of the two squared integrals are
\[
 \int_0^{1/2}f_+(u)^2du=7/96+l^2/8-3l/16,
\]
\[
 \int_0^{1/2}f_-(u)^2du=1/16+l^2/8-l/16 .
\]
Thus 2 int f_+²=17/48-l/2 and 2 int f_-²=1/3-l/4, proving (1). The orientation matrix is invariant under reflection in the continuum, with equal diagonals and symmetric off-diagonals, so its entries are (q_++q_-)/4 and (q_+-q_-)/4, respectively. Their stated asymptotics prove (2).

## 5. Scope

This provides explicit leading constants and quantitative deterministic-order errors for the exact fixed-K limiting covariance coefficients, by an integrated Poisson order-statistic argument that avoids evaluating the finite sums at large K. The order of limits is important: first n tends to infinity with K fixed, then K tends to infinity in the variance coefficient. It neither asserts a joint growing-K Gaussian boundary limit nor assumes that the fixed-K approximation errors are uniform in K. The companion martingale proof and these estimates require independent mathematical review. No numerical experiment is a premise.
