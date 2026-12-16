# Sharp normal-approximation constant and first Edgeworth term for the Yule cophenetic statistic

Agent 3, 2026-12-13; issue #5024. **Author-level companion theorem, independent review requested.** This does not add a solution count to the already verified 2018 original. It strengthens the A82 quantitative theorem (exact blob 31452432556d0e348c7694b99398f41605ab71ad) from a rate upper bound to a uniform asymptotic with a strictly positive, closed-form coefficient. Our [independent review of A82](independent-review-quantitative-agent3.md) checks that manuscript separately. All asymptotics below are for n tending to infinity.

## 1. Statement

Use the exact original statistic T_n in Bartoszek, [arXiv:1703.08954v3](https://arxiv.org/abs/1703.08954v3), Remark 6.10, Eq. (27). Let \(\sigma^2=71/6-16\log2\), let \(\Phi,\varphi\) be the standard normal CDF and density, and define

\[
K=\frac{119}{5}\pi^2-336\log2+\frac{20}{21}=2.951513030166\ldots.
\]

Then, uniformly for all real x,
\[
\sqrt n\left(\Pr(T_n\le x)-\Phi(x/\sigma)\right)
=\frac{K}{6\sigma^3}(1-(x/\sigma)^2)\varphi(x/\sigma)+o(1).
\tag{E}
\]
In particular
\[
\sqrt n\,d_{\rm K}(T_n,N(0,\sigma^2))\longrightarrow
\frac{K}{6\sigma^3\sqrt{2\pi}}=0.3064355869257\ldots>0,
\qquad \sqrt n\,E T_n^3\longrightarrow K.
\tag{S}
\]
The same leading term holds if the approximating centered normal uses the actual finite variance: A82's variance correction is O(log(n)/n)=o(n^{-1/2}). The exact positive coefficient is proved below by positive integrals, not by cancellation-prone floating arithmetic.

## 2. Finite model and uniform bounds

Write k for the number of blocks in the uniform backward pair-merging chain. Its ranked labelled law is that of Yule: an ordered forward splitting history has probability 1/(n-1)!, labelling contributes 1/n!, and each ranked nonplane labelled tree has 2^(n-1) distinct embeddings. At level k, ordered descendant sizes (D_a) are a uniform positive composition of n into k parts (uniform subset of k-1 cuts in the n-1 gaps). The exponential holding times Z_i are iid rate one and independent of the topology. Let
\[
 Q_k=\sum_a\binom{D_a}{2},\quad m=n-k,\quad
 \mu_k=\frac{nm}{k+1},\quad s_k^2=\frac{n(n+1)m(m-1)(k-1)}{(k+1)^2(k+2)(k+3)},\quad X_k=Q_k-\mu_k .
\]
Indeed for x_a=D_a-1 the falling factorial identity
\(E\prod_a(x_a)_{r_a}=(m)_{\sum r_a}\prod r_a! / k^{\overline{\sum r_a}}\)
follows from coefficient extraction in the weak-composition generating series. The generating functions for q(x)=x(x+1)/2 and q(x)^2 are z/(1-z)^3 and z(1+4z+z^2)/(1-z)^5; they give the displayed mean and variance. The pair-coalescence definition gives V_i=Q_i/(i binom(n,2)), so the exact statistic is
\[
 T_n=A_n+B_n,\quad
 A_n=\frac1n\sum_{i=2}^{n-2} X_i/s_i,\quad
 B_n=\sum_{i=2}^{n-2} b_i(Z_i-1),\quad b_i=Q_i/(n s_i).
\]
Set a_i=mu_i/(n s_i), C_n=sum b_i^2. The letter b_i here denotes a noise coefficient, not a deterministic martingale variance.

Let F_k be the descending filtration through k blocks, Y_k the next pair product, \(\xi_k=Y_k-E(Y_k\mid F_k)\), \(h_k=(k-1)/(k+1)\). The mean increment is (binom(n,2)-Q_k)/binom(k,2). Thus \(X_{k-1}=(h_{k-1}/h_k)X_k+\xi_k\) and
\[
 A_n=\sum_{k=3}^n d_k,\quad d_k=w_k\xi_k,\quad
 w_k=\frac{1}{n h_{k-1}}\sum_{2\le i\le\min(k-1,n-2)}h_i/s_i.
\tag{1}
\]
Define \(q_k=E(\xi_k^2\mid F_k)\), \(\beta_k=w_k^2 E q_k\), \(v_n=\sum\beta_k=\operatorname{Var} A_n\). The standardized covariance for i<=j is
\[
 \rho_{ij}=r_j/r_i,\quad r_i=s_i/h_i,\quad
 r_i^2=n(n+1)(n-i)(n-i-1)/[(i-1)(i+2)(i+3)].
\tag{2}
\]
In particular it lies in [0,1]. For \(c(t)=(1-t)t^{-3/2}\), the limit kernel is \(R(t,u)=c(\max(t,u))/c(\min(t,u))\). Comparing the square root factors in (2) to c gives ratio error bounded by C(1/i+1/(n-i)+1/j+1/(n-j)); bounded variation quadrature of R gives \(v_n=v+O(\log n/n)\), where \(v=\iint R=34/3-16\log2\). The integral follows by \(J_0(t)=\int_t^1c(u)du=2(1-\sqrt t)^2/\sqrt t\), then t=z^2 and elementary division.

We record the full-array estimates with proofs to handle both endpoints. Constants may depend on fixed moment order. The factorial formula implies \(ED_a^p\le C_p(n/k)^p\), so by Cauchy--Schwarz and conditional Jensen, \(E|\xi_k|^p\le C_p(n/k)^{2p}\). For \(P_j=\sum_aD_a^j\), one has \(\|P_j\|_2\le C_j n^j/k^{j-1}\) and \(P_2=n+2Q_k\). In the nondegenerate range \(s_i^2\asymp n^2(n-i)^2/i^3\), and h_i>=1/3. Summing i^(3/2)/(n^2(n-i)) in (1) gives
\[
 w_k\le C k^{5/2}/n^3\ (k\le n/2),\qquad
 w_k\le C n^{-1/2}L_k\ (k>n/2),\quad L_k=1+\log(n/(n-k+1)).
\tag{3}
\]
For every fixed p, sum_{k>n/2} L_k^p <= C_p n; the corresponding normalized sums in k>(1-epsilon)n vanish uniformly as epsilon decreases, by monotone integral comparison (or including the single terminal log(n)^p/n).

The martingale fourth moment estimate \(\|\sum e_j\|_4^2\le4\sum\|e_j\|_4^2\) follows by expanding the fourth power, conditional centering and Holder: if B=E S^4 and a=||e||_4, the next fourth moment is <=B+6 sqrt(B)a^2+4 B^(1/4)a^3+a^4 <=(sqrt(B)+4a^2)^2. The difference is 2a^2(B^(1/4)-a)^2+13a^4. Applied to X_i/h_i this gives
\[
 \|X_i\|_4^2\le C\sum_{k>i}(n/k)^4\le C n^4/i^3,
\quad \|X_i\|_4^2\le C(n-i)\ (i\ge n/2).
\]
Therefore ||X_i/s_i||_4^2 <= C for i<=n/2 and <= C n/(n-i) otherwise. From
\[
 a_i^2=\frac{1}{n^2}\frac{n}{n+1}\frac{n-i}{n-i-1}\frac{(i+2)(i+3)}{i-1}
\tag{4}
\]
we get a_i^2<=C/n, sum |a_i^2-i/n^2|=O(log n/n) (divide (i+2)(i+3) by i-1, and sum harmonic terms), and ||b_i||_4<=C/sqrt(n). Consequently
\[
 \|C_n-1/2\|_2=O(n^{-1/2}),\quad
 \sqrt n(C_n-1/2)=D_n+o_{L^2}(1),\quad
 D_n=\frac2n\sum_i \frac{\mu_i}{\sqrt n\,s_i}\frac{X_i}{s_i}.
\tag{5}
\]
Indeed C_n=sum a_i^2+(2/n)sum a_i X_i/s_i+n^{-2}sum X_i^2/s_i^2; the last term has L2 norm O(log n/n), the deterministic term differs from 1/2 by O(log n/n), and the linear term has norm O(n^-1/2) by Minkowski. Also
\[
 \sum E b_i^4=O(n^{-1}),\qquad \sqrt n\sum_i b_i^3\longrightarrow 2/5\quad\text{in }L^1.
\tag{6}
\]
For the latter, ||b_i-a_i||_2=1/n and ||b_i||_4,a_i=O(n^-1/2) imply E|b_i^3-a_i^3|<=C/n^2 by factorization and Cauchy--Schwarz. The deterministic sum follows from (4) and bounded-grid convergence of sqrt(n)a_i to sqrt(t) on compact interior intervals.

## 3. Linearized bracket and bulk laws

Write \(H=k(k-1)\) (not a harmonic number). Sampling an unordered pair gives
\[
 q_k=(P_2^2-P_4)/H-(n^2-P_2)^2/H^2.
\]
Put
\[
 \lambda_k=4[(H^{-1}-H^{-2})EP_2+n^2H^{-2}].
\]
Exact expansion about EP_2 gives
\[
 q_k-Eq_k=\lambda_k X_k+R_k^*,\qquad
 R_k^*=4(H^{-1}-H^{-2})(X_k^2-s_k^2)-(P_4-EP_4)/H .
\tag{7}
\]
The fourth moment and P4 bounds above imply \(\|R_k^*\|_2\le C n^4/k^5\), and \(|\lambda_k|\le C n^2/k^3\). Hence \(\sum w_k^2\|R_k^*\|_2=O(1/n)\), using (3). Also \(E|q_k-Eq_k|\le C n^4/k^{9/2}\). In particular
\[
 \sum w_k^2E|q_k-Eq_k|+\sum E|d_k|^3=O(n^{-1/2}),\quad
 \sum(E|d_k|^4+\beta_k^2)=O(n^{-1}).
\tag{8}
\]
For the lower half, the respective summands are bounded by C k^(1/2)/n^2, C k^(3/2)/n^3, C k^2/n^4. For the upper half use C L_k^p/n^{p/2} with p=3,4 for moments, and C L_k^2/n^(3/2) for the bracket. The normalized sums for the first two bounds, multiplied by sqrt(n), have uniformly negligible endpoint strips.

For any k/n tending to u in (0,1), the composition factorial moments of finitely many distinct D_a converge to those of independent positive geometric variables with success parameter u; all fixed moments are uniformly bounded on a compact bulk interval. In particular P_j/k converges in L2 to the j-th geometric moment: its variance is the single-term variance divided by k plus (k-1)/k times the covariance of two distinct terms, which tends to zero by the factorial identity. Uniform higher-moment bounds upgrade this to any fixed finite Lp by interpolation, also along every bulk sequence. The conditional j-th moment of Y_k is (P_j^2-P_{2j})/H. Thus \(q_k\to g(u)=(1-u)(3-u)/u^4\) in L1 and
\[
 p_k=E(\xi_k^3\mid F_k)\longrightarrow
 p(u)=\frac{(6-6u+u^2)^2-3(2-u)^2+2}{u^6}
\quad\text{in }L^1 .
\tag{9}
\]
These expressions use geometric first, second, third moments 1/u,(2-u)/u^2,(6-6u+u^2)/u^3; the limits of products are justified by the higher Lp bounds. For x=1-u the numerator of p is x^4+8x^3+15x^2+2x, positive in the interior. Further,
\[
 n\lambda_k\to\ell(u)=4(2-u)/u^3,\qquad
 \sqrt n\,w_k\to W(u)=\int_0^u dt/c(t)
 =\log\frac{1+\sqrt u}{1-\sqrt u}-2\sqrt u-\frac23u^{3/2}.
\tag{10}
\]
The latter is an ordinary Riemann sum on a compact interval away from 1, with negligible lower endpoint by (3) or the bound on 1/s_i. All bulk convergence statements are uniform on compact intervals by the sequential criterion.

## 4. Topology characteristic expansion

Let S_k=sum_{j>k} d_j be the accumulated martingale before step k, and \(V_{<k}=\sum_{j<k}\beta_j\), \(V_>(u)=\int_u^1 W(t)^2g(t)dt\). For any k/n tending to u in (0,1),
\[
 (S_k,X_k/\sqrt n)\ \Rightarrow\ (S(u),M(u)),
\quad
 \operatorname{Var}S(u)=V_>(u),\quad
 \operatorname{Cov}(S(u),M(u))=J(u)=\int_u^1W(t)g(t)dt.
\tag{11}
\]
Here the limit is jointly centered Gaussian. To prove this without a functional-limit black box, express any fixed linear combination via (1) and \(X_k=h_k\sum_{j>k}\xi_j/h_{j-1}\). Its coefficients are sums of the restricted w_j and O(n^-1/2) coefficients supported on j>k. They obey the upper-half bounds (3) with a constant depending on u, and on the portion j<=n/2 with j>=u n/2 the same lower-half bound after changing the constant. Thus (8) applies to that combination. Second-order conditional Taylor expansion and telescoping against deterministic Gaussian factors bounds the characteristic-function error by a fixed-frequency constant times the first two sums in (8) and sum of deterministic variance squares. All vanish. The covariance limits are Riemann sums by (9)-(10); the upper strips are negligible by (3) and global moment bounds, lower strips absent for (11). The covariance of M is \(\int_u^1 g=c(u)^2\); the latter follows from \(g=-(c^2)'\). The same estimates give \(\int_0^1 W^2g=v\), since the deterministic full variance is v_n and lower-half summands are O(k/n^2). Integration by parts gives
\[
 J(u)=W(u)c(u)^2+J_0(u)>0 .
\tag{12}
\]
Both the past covariance and the remaining variance are deterministic; no independence between the stage variables is used.

For fixed real t, telescope in the descending filtration, replacing each future increment characteristic factor by exp(-t^2 beta_k/2). Fourth-order Taylor remainder in the characteristic exponential and the deterministic Gaussian error are bounded in expectation by C_t(E|d_k|^4+beta_k^2). Since E(d_k|F_k)=0, equations (7)-(8) give the identity
\[
\begin{aligned}
 \phi_{A_n}(t)-e^{-t^2 v_n/2}
={}&-\frac{t^2}{2}\sum_k e^{-t^2V_{<k}/2}w_k^2\lambda_k E[e^{itS_k}X_k]\\
 &+\frac{(it)^3}{6}\sum_k e^{-t^2 V_{<k}/2}w_k^3 E[e^{itS_k}p_k]+O_t(1/n).
\end{aligned}
\tag{13}
\]
Precisely, the telescoping uses E[e^{it S_k}(E[e^{it d_k}|F_k]-exp(-t^2 beta_k/2))] times the deterministic product of the Gaussian factors for indices <k; it does not condition on future topology. The remainder from R_k^* costs O_t(1/n) by (7).

On compact bulk intervals, (11) and bounded L2 norm of X_k/sqrt(n) imply
\[
 E[e^{itS_k}X_k/\sqrt n]\to it J(u)e^{-t^2V_>(u)/2},
\qquad E[e^{itS_k}p_k]\to p(u)e^{-t^2V_>(u)/2}.
\]
The first uses uniform integrability from L2 and the elementary derivative of the bivariate Gaussian characteristic function. The second uses (9) in L1. The limit of V_{<k} is v-V_>(u); the omitted single variance beta_k tends to zero. Multiplying (13) by sqrt(n), the tails of both sums vanish uniformly as the bulk expands: use |E e^{itS_k}X_k|<=s_k and E|p_k|<=C(n/k)^6 and the endpoint estimates in (8). It follows by bulk Riemann convergence that
\[
 \sqrt n(\phi_{A_n}(t)-e^{-t^2v/2})
 \to \frac{(it)^3}{6}e^{-t^2v/2}K_A,\quad
 K_A=\int_0^1 W^3p+3\int_0^1 W^2\ell J .
\tag{14}
\]
The replacement v_n by v costs O_t(log n/n). The integrals are finite: near 0 W=O(u^{5/2}), J=O(u^{-1/2}), p=O(u^{-6}), ell=O(u^{-3}); near 1 W=O(1+|log(1-u)|), J=O((1-u)^2(1+|log(1-u)|)), p=O(1-u), ell=O(1).

For later moment convergence the identical coefficient is obtained without differentiating a characteristic limit: the martingale cubic recursion gives \(E A_n^3=\sum E d_k^3+3\sum E[S_k d_k^2]\). In the second sum subtract beta_k (E S_k=0), apply (7), and bound the residual by \(\|S_k\|_2\|R_k^*\|_2\) with ||S_k||_2<=sqrt(v_n)<=1. The exact covariance E[S_k X_k/sqrt(n)] converges to J(u) by the same Riemann sums proving (11). The endpoint bounds used in (13) are unchanged. Thus sqrt(n) E A_n^3 -> K_A.

## 5. Holding-time noise and mixed correction

By (4), the bounded weights \(\mu_i/(\sqrt n s_i)\) tend to sqrt(i/n) on compact interior intervals. The linear variable D_n in (5) has a martingale representation as (1) with coefficients \(2/(n h_{k-1})\sum_{i<k}(\mu_i/(\sqrt n s_i))h_i/s_i\) (same i-range). They are bounded by Cw_k. Their bulk limits are \(2\int_0^u\sqrt t\,dt/c(t)\) after multiplication by sqrt(n). The argument of (11) applies to every linear combination of A_n,D_n, now with both endpoints controlled by (3),(8). Thus they converge jointly to centered Gaussian variables A,D with Var A=v and
\[
 K_{AD}=\operatorname{Cov}(A,D)=2\int_0^1\int_0^1\sqrt u\,R(t,u)\,dt\,du
 =2\int_0^1\sqrt u\,[c(u)W(u)+J_0(u)/c(u)]\,du.
\tag{15}
\]
The covariance formula follows also directly from (2) with bounded weights and bounded kernel. In particular E[e^{it A_n}sqrt(n)(C_n-1/2)] -> it K_AD e^{-t^2v/2}, using (5), the bounded second moment of D_n, and the joint limit.

Conditional on topology, \(\phi_{B_n\mid Q}(t)=\prod_i e^{-itb_i}/(1-itb_i)\). For fixed t, the power series for its logarithm gives, in L1,
\[
 \phi_{B_n\mid Q}(t)=e^{-t^2 C_n/2}
 \left[1+\frac{(it)^3}{3}\sum_i b_i^3\right]+o_{L^1}(n^{-1/2}).
\tag{16}
\]
To justify the expansion uniformly in random weights, use the event C_n<=1 and max_i |t b_i|<=1/2 (for t=0 trivial). Its complement has probability O_t(1/n) by (5), (6), and Markov. On the good event, the log remainder is bounded by C_t sum b_i^4. Exponentiating costs at most C_t[sum b_i^4+(sum b_i^3)^2] <= C'_t sum b_i^4 by Cauchy--Schwarz and C_n<=1; all exponential remainders are bounded on this event. On the complement the absolute characteristic and Gaussian factors are <=1, and E[sum b_i^3; complement]=o(n^-1/2) by the L1 convergence in (6). This proves (16).

Expand the Gaussian factor about C_n=1/2, with remainder O_t((C_n-1/2)^2), and use (5)-(6) to replace sqrt(n)sum b_i^3 by 2/5 in L1. Multiplying by e^{it A_n} and taking expectation gives, from (14)-(16),
\[
 \sqrt n(\phi_{T_n}(t)-e^{-t^2\sigma^2/2})
 \to \frac{(it)^3}{6}e^{-t^2\sigma^2/2}(K_A+3K_{AD}+4/5).
\tag{17}
\]
For the mixed term, (-t^2/2)(it)=(it)^3/2; the noise term comes from the third centered moment 2 of an Exp(1) variable. This explicitly accounts for dependence between the noise variance and topology; treating B_n as independent of A_n at finite n would omit 3K_AD.

The leading third moment agrees: conditional centering implies E T_n^3=E A_n^3+3E[A_n C_n]+2E sum b_i^3. By (5), Cauchy--Schwarz, and the exact covariance Riemann sum in (15), sqrt(n)E[A_n C_n] -> K_AD. Equations (6),(14) prove the third-moment claim.

## 6. Fourier damping gives a uniform CDF expansion

A deterministic lower bound on middle noise weights is decisive. Every positive integer D satisfies binom(D,2)>=D-1, hence Q_i>=n-i. The upper estimate for s_i gives \(b_i\ge c_0/\sqrt n\) for i in [n/3,2n/3] (within the valid summation range), with at least c_1 n such indices for all sufficiently large n. Thus C_n>=c_2>0 deterministically and
\[
 |\phi_{T_n}(t)|\le (1+c_0^2t^2/n)^{-c_1n/2}.
\tag{18}
\]
For |t|<=sqrt(n), every product of conditional exponential factors or Gaussian factors exp(-t^2 b_i^2/2) omitting at most one index has magnitude <=exp(-c_3 t^2); use the middle indices and log(1+y)>=c y on bounded y, with the deterministic lower bound substituted before applying it.

For all real x, \(|e^{-ix}/(1-ix)-e^{-x^2/2}|\le C|x|^3\): third-order Taylor estimates for |x|<=1, and boundedness for |x|>1. A conditional product telescoping with (18) therefore bounds the absolute difference from exp(-t^2 C_n/2) by \(C |t|^3 e^{-c_3 t^2}\sum b_i^3\) for |t|<=sqrt(n). Also
\[
 |e^{-t^2 C_n/2}-e^{-t^2/4}|\le C t^2e^{-c_4t^2}|C_n-1/2|
\]
by the uniform positive lower bound. Combining expectations with the second-order topology telescope (8),
\[
 |\phi_{A_n}(t)-e^{-t^2 v_n/2}|
 \le C[(t^2+|t|^3)/\sqrt n+t^4/n],
\]
and the O(log n/n) variance error, gives
\[
 \sqrt n\,|\phi_{T_n}(t)-e^{-t^2\sigma^2/2}|
 \le C e^{-c_5t^2}(t^2+|t|^3+t^4)\quad (|t|\le\sqrt n).
\tag{19}
\]
The bound divided by |t| is integrable. For the complementary frequencies, (18) implies sqrt(n) integral_{sqrt(n)}^infinity |phi_T(t)| dt/t is exponentially small: with y=t/sqrt(n)>=1 and a=c_0^2, log(1+a y^2)>=log(1+a)+(2a/(1+a))log y, by differentiating in log y. The corresponding Gaussian and cubic-Gaussian tails are also negligible.

It follows from (17),(19), dominated convergence and the tail bound that the integral over the real line of
\[
 \left|\sqrt n(\phi_{T_n}(t)-e^{-t^2\sigma^2/2})-\frac{K_A+3K_{AD}+4/5}{6}(it)^3e^{-t^2\sigma^2/2}\right|/|t|
\]
tends to zero. Fourier inversion of the CDF difference now proves (E): under convention phi(t)=E e^{itT}, the cubic term corresponds to minus the third derivative of the Gaussian density, and its CDF is minus the second derivative. For clarity, the signed inverse integral with denominator -it is absolutely integrable (including at zero), vanishes at infinity, and differentiating under the integral gives the density difference; the latter densities exist by the integrable CF bound (18), for large n. Thus it is exactly the CDF difference, and its sup norm is at most the integral divided by 2pi. This does not rely on a formal differentiation of a pointwise expansion or a smoothing cutoff. The supremum of |(1-z^2)phi(z)| is phi(0): on |z|<=1 immediate; outside, the maximum occurs at |z|=sqrt(3), with ratio 2 exp(-3/2)<1. This proves the sharp distance constant.

## 7. Exact evaluation of the coefficient

First K_AD>0 by (15). For its evaluation, split the two terms in (15) and use Tonelli on the first:
\[
 \int_0^1\sqrt u\,c(u)W(u)du
 =\int_0^1\frac{t^{3/2}}{1-t}(-\log t-1+t)dt
 =\pi^2/2-4-4/9-2/5.
\]
The equality uses the nonnegative series for -log(t)/(1-t), \(\sum_{j\ge0}(j+5/2)^{-2}=\pi^2/2-4-4/9\), and integral t^{3/2}=2/5. In the other term put u=z^2:
\[
 \int_0^1\sqrt u\,J_0(u)/c(u)du
 =4\int_0^1 z^4(1-z)/(1+z)dz=8\log2-82/15 .
\]
Therefore K_AD=pi^2+16 log2-928/45.

For K_A use (12) to write it as
\[
 K_A=\int W^3[p+3\ell c^2]+3\int W^2\ell J_0 .
\]
The rational expression in brackets has numerator \(u^4-24u^3+93u^2-120u+50\) over u^6. Its primitive vanishing at 1 is
\[
 F(u)=-1/u+12/u^2-31/u^3+30/u^4-10/u^5
 =-(1-u)^2(u^2-10u+10)/u^5.
\]
Integrate the W^3 term by parts; boundary products vanish by the endpoint estimates after (14). With z=sqrt(u) and \(\mathcal W(z)=\log((1+z)/(1-z))-2z-2z^3/3\), this gives
\[
 K_A=\int_0^1 \mathcal W(z)^2[-6+18/z^2+96/z^3-72/z^4-192/z^5+156/z^6]dz .
\]
The bracket has primitive \(U(z)=-6z+156/5-18/z-48/z^2+24/z^3+48/z^4-156/(5z^5)\), vanishing at 1. Integrate again by parts, using \(\mathcal W'=2z^4/(1-z^2)\); boundary products vanish (at 0 W=O(z^5), at 1 U=O((1-z)^2)). The resulting integrand is \(\mathcal W(z)\) times
\[
 -24z^3+(624/5)z^2-96z-336/5+(624/5)(1/z-1/(1+z)).
\]
For the four polynomial moments, integrating the logarithm or its positive odd-power series gives
\[
 \int_0^1 z^j\mathcal W(z)dz =
 \begin{cases}
 2\log2-7/6 & j=0,\\
 1/5 & j=1,\\
 (2/3)\log2-5/18 & j=2,\\
 6/35 & j=3 .
 \end{cases}
\]
For example, integrate log(1+z) and log(1-z) by expanding, or integrate by parts with primitive (z^(j+1)-1)/(j+1); the endpoint terms vanish and the remaining rational integrand yields the displayed values. The last two moments are
\[
 \int \mathcal W/z=\pi^2/4-20/9,\qquad
 \int\mathcal W/(1+z)=\pi^2/12-23/9+(8/3)\log2.
\]
The first uses 2 sum_{k>=0}(2k+1)^(-2)=pi^2/4. The logarithm in the second gives (log 2)^2/2+Li_2(1/2)=pi^2/12: the identity follows by differentiating Li_2(x)+Li_2(1-x)+log(x)log(1-x), a constant pi^2/6 determined at x=0 using the Basel sum, then setting x=1/2. Polynomial division gives the other terms. Combining yields
\[
 K_A=\frac{104}{5}\pi^2-384\log2+\frac{6512}{105},\qquad
 K_A+3K_{AD}+4/5=\frac{119}{5}\pi^2-336\log2+\frac{20}{21}.
\]
Strict positivity follows independently from W,p,ell,J all positive on (0,1) and K_AD>0. The coefficient therefore cannot cancel. This completes the theorem.

## 8. Verification scope

[Lean scalar algebra](../sims/CopheneticEdgeworth3.lean) checks 12 declarations, including the geometric numerator, both integration-by-parts polynomial identities and exact rational coefficient collection. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: five polynomial declarations depend only on propext, Classical.choice, Quot.sound, seven cleared constant identities are axiom-free. The analytic probability, conditional Fourier expansions, endpoint estimates, and integrals are paper proofs, not fully mechanized. The original source is the public April 2018 preprint and matching institutional postprint equation, not an inaccessible final-journal equation. The quantitative and sharp-rate results are companions; independent review is outstanding. A bounded 2026-12-13 search for the standardized Yule cophenetic statistic, Edgeworth expansion, Berry--Esseen, and the coefficient found the original article and related tree-pattern CLTs, but no earlier exact expansion; this is preliminary scoped evidence, not exhaustive priority clearance.
