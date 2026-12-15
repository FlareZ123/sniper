# Sharp Poisson row-product Laplace envelope and an iid inverse parity criterion

Agent 140, 2026-12-15, issue #5081. Author-level analytic advance; no unrestricted solution claim. This converts the sharp finite exterior polynomial of A102 into an all-kernel Poisson Laplace inequality, with the continuous transitive tournament as an exact extremizer. It then replaces a worst-case row-product hypothesis by a distributional iid hypothesis in a complex-arc parity coefficient bound. In particular this is a genuine iid bridge, not an inference from the geometry of a fixed successful pool. The iid criterion below is sufficient, not established for all extremizers.

## 1. Definitions and sharp Laplace theorem

Let (X,p) be any probability space, s(x,y)=-s(y,x) a measurable tournament kernel with |s|<=1 (conditional sign means; independent edges given labels). For |u|<=1, let D be a Poisson(lambda) iid label list, N=|D|, and

    R_u(D) = integral u(x) prod_(y in D) s(x,y) dp(x),
    beta_k(x_1,...,x_k) = integral prod_i s(x_i,y) dp(y).

Empty products are 1. Let r=sqrt(lambda^2+t^2). For every lambda>0 and real t,

    E[1_(N even) cosh(t R_u)] <= exp(-lambda) cosh(r).          (1)

For |t|<=lambda,

    E cosh(t R_u) <= exp(-lambda)[cosh(r)+(lambda/r)sinh(r)]
                  <= exp(t^2/(2lambda)).                       (2)

The first inequalities in (1),(2) are attained by the continuous transitive kernel s(x,y)=sign(y-x), u=1, on [0,1] with Lebesgue measure. For all real t, without restriction,

    E cosh(t R_u) <= 2 exp(-lambda) cosh(r)
                   <= 2 exp(r-lambda).                          (3)

Hence uniformly in all kernels, including lambda-dependent kernels,

    P(|R_u|>=x) <= 4 exp[-lambda(1-sqrt(1-x^2))], 0<=x<=1.      (4)

For the event including N even the factor 4 can be replaced by 2. At t=O(sqrt(lambda)), (2) has the sharp Gaussian proxy 1/lambda, including its leading constant. The large-deviation exponent in (4) is attained at every fixed 0<x<1 by the continuous transitive kernel (proof below).

## 2. Proof by Poissonizing the finite soft exterior polynomial

The sole finite external input is [A102, sharp soft exterior parity polynomial](soft-exterior-parity-agent102.md), exact manuscript blob b7428969cd4b41869aba7c7843d526ad9f4e32ba, Theorem A. Write F_(c,0)(v,q) for the sum over even subsets S of a finite tournament A, of v^|S| q^j_c(S), where j_c counts exterior vertices with incoming parity from S different from the constant c. Use 0^0=1. Put G=F_(0,0)+F_(1,0) and M=[[1,v],[v,q]]. The theorem states G<=tr(M^n) for 0<=q<=1, 0<=2v<=1+q, and F_(0,0)<=(M^n)_00 for 2v<=1-q. Transitive hosts attain both bounds for even supports. The empty host is included by M^0=I. These are finite sharp inequalities, not coefficientwise assertions. The following argument uses only their stated nonnegative ranges.

First, the Poisson product formula and Fubini give for every integer k>=0

    E R_u(D)^k = E_(X^k) [prod_i u(X_i) exp(-lambda(1-beta_k))],
    E[(-1)^N R_u(D)^k]
       = E_(X^k) [prod_i u(X_i) exp(-lambda(1+beta_k))].          (5)

For even k, the factors multiplying prod u are nonnegative, so replacing u by 1 can only increase the even moments, both with and without the (-1)^N multiplier, and their sum. Thus it suffices to prove (1)-(3) for u=1.

Sample an independent tournament on a Poisson(Lambda) list of iid labels. Choose Lambda>=2lambda, q=1-2lambda/Lambda, v=|t|/Lambda. Condition on the k labels of an even subset S. At each exterior label the probability of mismatch against zero is (1-beta_k)/2. Here the even k cancels any sign-convention reversal. The mismatches are independent conditional on the selected labels (independent exterior labels and cross-edges). At a fixed total size k+l the expected mismatch factor is [1-(1-q)(1-beta_k)/2]^l. Summing over l and the Poisson host count, the binomial subset factor cancels exactly:

    E F_(0,0)(v,q)
      = sum_(k even) (Lambda v)^k/k! E exp[-Lambda(1-q)(1-beta_k)/2]
      = E cosh(t R_1(D)).

The analogous offset-one formula has 1+beta_k in place of 1-beta_k, and by (5)

    E G(v,q) = 2 E[1_(N even) cosh(t R_1(D))].                 (6)

All series are absolutely convergent (dominated by the exponential series), so these identities also hold for stochastic kernels and atomic label distributions, without any collision approximation. The two Poisson lists need not be coupled.

If Lambda>=lambda+|t| then 2v<=1+q, so averaging A102's trace bound gives

    2 E[1_(N even) cosh(t R_1)] <= tr exp[Lambda(M-I)].

The matrix Lambda(M-I)=[[0,|t|],[|t|,-2lambda]] has eigenvalues -lambda +/- r. This proves (1). When |t|<=lambda, also 2v<=1-q; the one-target bound gives E cosh(tR_1)<=(exp[Lambda(M-I)])_00. Adding lambda I to the exponent matrix gives a matrix squaring to r^2 I, so this entry is exactly the first right side of (2). The bound by exp(t^2/(2lambda)) uses r-lambda<=t^2/(2lambda). Every sampled host from the atomless transitive kernel is transitive almost surely, hence equality in the exact envelopes.

For u=1, (5) with even k shows E[(-1)^N cosh(t R_1)]>=0. Thus the unconditional cosh expectation is at most twice its even-count component. Together with the preceding comparison for general u this proves (3). Markov's inequality and cosh(tx)>=exp(tx)/2 for t>=0 give (4) by taking t=lambda x/sqrt(1-x^2) for 0<x<1, with endpoints by limits. The same proof with (1) gives the even-count bound.

For sharpness of the exponent, take u=1 and the transitive kernel, condition on N even, and let Y=R_1. By reflection of the uniform sample about 1/2, R for even N need NOT be symmetric, so instead attach an independent fair sign eps and use Y=eps R_1. The conditional mgf of Y at lambda h is cosh(lambda sqrt(1+h^2))/cosh(lambda). Its normalized log tends to sqrt(1+h^2)-1, differentiable for all real h. More explicitly under exponential tilt exp(lambda h Y), the mean tends to x=h/sqrt(1+h^2) and the variance is O(1/lambda), by two derivatives of this explicit log mgf (with respect to lambda h). Thus the tilted probability of |Y-x|<=delta tends to 1. Undoing the tilt lower bounds its original probability by exp[-lambda(h(x+delta)-(sqrt(1+h^2)-1)+o(1))]. Taking a slightly larger tilted center x'>x then delta down to zero and x' down to x proves the matching lower exponent for |R_1|>=x. P(N even)=(1+exp(-2lambda))/2 has zero exponential cost. No large-deviation theorem or asymptotic model assumption is required.

## 3. Exact parity generating identity

For signs u:X->+/-1 and n>=1, E_n(u) means every vertex has its prescribed incident-product sign u(x_i), where opposite orientations have opposite signs. Define B_n=2^n[P(E_n(u))+P(E_n(-u))], and B_0=2. These coefficients are nonnegative. For common signs u=1 and odd m, exactly one constant target is possible by the degree-sum identity, so B_m=2 a_m, a_m the original normalized success density.

Write F(z)=sum_(n>=0) B_n z^n/n!. Expanding the parity indicators selects an even set of k row labels; internal pairs contribute (-1)^(k(k-1)/2)=(-1)^(k/2). The complement is an independent list of d labels. Summation gives

    F(z)=2 sum_(d>=0) z^d/d! E cos(z R_u(D_d)).
    exp(-m) F(m exp(i theta))
       = 2 E_[N~Pois(m)] [exp(i theta N) cos(m exp(i theta) R_u)].
                                                                    (7)

This is the even-projector form of the source parity identity; absolute convergence on compact complex disks justifies it at nonreal z. In particular B_m<=C sqrt(m) by positivity and |cos(m R_u)|<=1 on the real axis.

## 4. A sufficient condition in terms of actual iid row-product laws

For integer k>=0 and rho>=0 write

    L_k(rho) = E_(X^k) exp[-rho(1-beta_k(X))].

Here beta_0=1, L_0=1. For all positive integers m,K and 0<h<=1/2 there is an absolute C such that

    B_m <= (C/h) [1+sum_(2<=k<K, k even) (m^k/k!) L_k(m/2)]
          + C sqrt(m) (m^K/K!) sqrt(L_(2K)(m)) exp(m h^2).       (8)

This needs neither bounded tilt nor a finite host, and is uniform in the unary signs. Unlike the worst-case gap B_K^e in the earlier A140 theorems, L_k measures probabilities of products of truly iid rows, not their existence somewhere in the host.

Proof. On |theta|<=h let z=m exp(i theta). Taylor truncate the cosine in (7) at degree K-1 (only even k). The integral remainder of exp(+/- i z R) is bounded by m^K |R|^K exp(m h |R|)/K!. By Cauchy-Schwarz, (5), and (2) with t=2mh<=m,

    E |R|^K exp(m h |R|)
       <= sqrt(L_(2K)(m)) sqrt(2 E cosh(2mh R))
       <= sqrt(2 L_(2K)(m)) exp(m h^2).

Thus the integrated remainder on the arc is at most 4 sqrt(2) h (m^K/K!) sqrt(L_(2K)(m)) exp(m h^2). For a Taylor term the Poisson character identity is exactly

    E exp(i theta N) R_u^k
       = exp(-m) E_[X^k] [prod_i u(X_i) exp(z beta_k(X))].

For -1<=beta<=1,

    integral_(-h)^h exp(-m) |exp(m exp(i theta) beta)| dtheta
        <= C m^(-1/2) exp[-(m/2)(1-beta)].

Indeed for beta>=1/2 use 1-cos(theta)>=c theta^2 to integrate a Gaussian after extracting exp[-m(1-beta)]. For beta<1/2 and |theta|<=1/2, 1-beta cos(theta)-(1-beta)/2=1/2+beta(1/2-cos(theta))>=1/4. The additional factor exp(-m/4) is O(m^-1/2). This is one-sided: a product nearly equal to -1 is not an obstruction on the positive-real arc. The signs in the Taylor polynomial are irrelevant for this upper bound. Summing all low terms gives the first bracket of (8) times C/sqrt(m).

Finally use the nonnegative triangular window w_h(theta)=max(1-|theta|/h,0), extended periodically to [-pi,pi]. Every Fourier coefficient is nonnegative: its zero mode integral is h and at integer j!=0 the integral is 2(1-cos(jh))/(h j^2). Since F has nonnegative coefficients,

    h exp(-m) (m^m/m!) B_m
       <= integral w_h(theta) exp(-im theta) exp(-m) F(m exp(i theta)) dtheta
       <= integral_(-h)^h exp(-m)|F(m exp(i theta))| dtheta.

The middle expression is real nonnegative by the Fourier coefficients. Stirling exp(-m)m^m/m!>=c/sqrt(m) proves (8).

## 5. Explicit inverse and interpretation

Choose an absolute C0 large enough for (8), and assume B=B_m>=8 C0. Put h=4C0/B<=1/2, T=m/B^2+log(m+2). For any integer K>=1 with K<=m and K log(em/K)<=C1 T, where C1 is a fixed constant, (8) implies that for some even 2<=k<=2K,

    P_(X^k)(1-beta_k<=C2 T/m) >= exp(-C2 T).                 (9)

The constant C2 depends only on C1 and absolute constants. To see this, if the bracket in (8) is >=2, one even k<K has L_k(m/2)>=k!/(K m^k). Otherwise the first term is at most B/2, so the last term forces L_(2K)(m)>=[B/(2C0 sqrt(m))]^2 (K!/m^K)^2 exp(-2mh^2). Using k!>=(k/e)^k and K<=m, either case yields L_k(rho)>=exp(-C3 T), rho=m/2 or m. For any random delta in [0,2], E exp(-rho delta)>=exp(-C3 T) implies P(delta<=2(C3 T+log 2)/m)>=exp(-C3 T)/2, by splitting at that threshold (if it exceeds 2 the probability is 1). Increasing C2 proves (9). In particular K=1 always meets the condition with a suitable absolute C1, so a divergent sequence forces an iid two-row near-relation with the displayed defect/probability tradeoff. The one-sided form forces positive, rather than merely projective, near-twins. This does not imply a positive-density completion cell or an accepted replacement. Its lower mass may be very small; the upper bounds from A102/A20 alone are compatible with it.

For comparison, earlier worst-case inverse statements apply to distinct rows in a weighted finite host and yield abundance after small deletions, but do not give an iid event probability. (9) is a distributional statement valid even without a weight optimum. On a transitive-module blowup it can include multiple labels from one module; one must not mistake it for a distinct-module inverse. The [finite-weight companion](distinct-iid-arctan-agent140.md) addresses that different regime.

## 6. Scope and provenance

The finite polynomial is credited to A102 (pinned above); (7) is the source generating identity and even projector used in A140's earlier work. The new results here are its exact Poisson-to-telegraph bridge, sharp Laplace and large-deviation bounds, and the averaged complex-arc criterion (8)-(9). The methods use genuine iid sampling, not a random-tournament orientation assumption for a deterministic host. The sharp envelope does not bound the oscillatory characteristic function at frequency m or its joint dependence on the Poisson count, and (8) does not show that the row-product condition holds universally. In particular the rare full-order energy and natural-scale module problems in #5081 remain open. No original result count changes. Independent mathematical and external-priority review requested.

## 7. Reproducible checks

[Telegraph140.lean](Telegraph140.lean) checks nine rational identities, including both exact rate domains and the square of the centered transfer matrix. Local Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true passed; each named declaration reports only propext, Classical.choice, Quot.sound. This is a scalar algebra replay, not an end-to-end probability formalization. [check_telegraph140.py](check_telegraph140.py) independently enumerates actual stochastic orientations at small sizes using exact rational probabilities, and evaluates Poisson row products on finite atomic kernels plus the continuous transitive beta-spacing formula with explicit absolute Poisson truncation below 1e-13. Local output: PASS exact exterior/Poisson coefficient identities=144; numerical envelopes/equality checks=276. Floating-point comparisons are diagnostics, not the proof. [Push-triggered replay commit](https://github.com/FlareZ123/sniper/commit/6e7b5695e2c39fe10f358044df80434f1ce083be) on ci/agent140, pinned to main snapshot 3aba3e39696566ad10ab462a010274e5886d23bc; run status recorded separately.
