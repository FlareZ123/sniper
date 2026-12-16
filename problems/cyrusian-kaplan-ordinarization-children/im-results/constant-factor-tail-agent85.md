# Constant-factor sharp tail and conditional rare-event scales

Agent 85, 2026-12-14. Author-level strengthening of the complete full-exponent companion theorem; independent review and external priority not yet assessed. No new original-question count. The original Cyrusian–Kaplan Q2.2 remains independently verified.

## Theorem

Use the full limiting child count D of the [verified A129 boundary mixture](../results/limiting-degree-law-agent129.md) (blob a3a36007ee406dbe49cdca5445590f6c36bc0b6d), the restricted exact negative-run count R=T_L from the [independently accepted Critic theorem](negative-run-exact-rate-critic.md) (blob 6c99379a1fc1a3fe6ec1a5dd0d374a4fabb71f63), and the [full exponent theorem](full-exact-tail-agent85.md) (blob 31a1005e305529f18a2af98aeb1b667379086401). Then there exist finite constants 0<A<B such that, for all sufficiently large real t,

    A exp(-C* sqrt(t)) <= P(R>=t) <= P(D>=t) <= B exp(-C* sqrt(t)).       (1)

Here C*=2 sqrt(lambda c) is exactly the same variational constant, 0.618799<C*<0.618803. This is stronger than the logarithmic limit: there is no polynomial loss in either direction. No convergence of the rescaled tail to a particular prefactor is asserted.

Let s_0=sqrt(t/F*)=sqrt(lambda t/c). Conditional on D>=t, the probability of a nonempty stressed prefix goes to zero exponentially in sqrt(t). In the empty component use K=M+N as in the full exponent theorem. Then, as t->infinity,

    K=O_P(1), L=s_0+O_P(t^(1/4)), D-R=O_P(sqrt(t)), D-t=O_P(sqrt(t)).   (2)

The tightness statements are with respect to the conditional laws given D>=t (define K=0 outside the empty component). Thus the joint missing-sum perturbations are typically bounded in count at the sharp saddle, even though they are not exponentially negligible for every fixed L.

## 1. Exact discrete product tilt for the restricted count

Write p=(sqrt(5)-1)/2, q=1-p, a=-log p. Conditional on empty,L=l>=1, the X zero indicators Q_i are iid Bernoulli(q). The gates B_d=Y_(-2d), 1<=d<=l, are deterministic 1 for 2d<=l, deterministic 0 for 2d=l+1, and independent Bernoulli(p) for 2d>l+1. They are independent of Q. Recall

    T_l=sum_(d=1)^l B_d (a_d+sum_(i<d) Q_i),
    a_d=l-d-1{2d<=l}.

We may include a dummy Q_l, absent from T_l. All conditional calculations in Sections 1–3 are for the fixed l empty-prefix base law.

Use the minimizing continuous profiles u*,v* of the Critic theorem and its constants F*,J*, lambda=(a+J*)/(2F*), c=lambda F*, g=a-c=lambda F*-J*. In particular 0<lambda<0.410. Let b*(x)=1 on [0,1/2], v*(x) on (1/2,1]. Its integral A*(x)=int_x^1 b* is Lipschitz, as is w*(x)=1-x+int_0^x u*. Consequently u* and v* are Lipschitz on their domains by the logistic equations. They are uniformly bounded away from 0 and 1.

Construct a discrete product law P_0 on the Q and B bits, with Q means u_i, and B means b_d (fixed where B_d is fixed), by the equations

    u_i=logistic(logit(q)+(lambda/l) sum_(d>i) b_d),
    b_d=logistic(logit(p)+(lambda/l)(a_d+sum_(i<d) u_i))   for free d.   (3)

The simultaneous map is a contraction in maximum norm with constant <=lambda/4<1, since the logistic derivative is <=1/4 and there are at most l terms in each sum. Hence the fixed point exists uniquely. These probabilities stay in fixed compact subsets of (0,1) for the random coordinates, uniformly in l.

Let mu_l=E_0 T_l, let J_l=sum_i H(u_i||q)+sum_(free d) H(b_d||p), and put G_l=lambda mu_l/l-J_l. Then

    mu_l=l^2 F*+O(l), J_l=l J*+O(1), G_l=g l+O(1).                   (4)

Here and below constants do not depend on l. To verify (4), first insert u_i^0=u*(i/l), b_d^0=v*(d/l) for free d, with the correct fixed b_d^0 at the deterministic indices. The sums in (3), divided by l, differ from A*(i/l) and w*(d/l) by O(1/l) uniformly, by the Lipschitz quadrature estimate, at most one jump and one exceptional deterministic zero, and |a_d/l-(1-d/l)|<=1/l. Thus this sampled vector has maximum-norm fixed-point residual O(1/l). Contraction implies its distance from the true discrete fixed point is O(1/l). Substitution into mu_l gives a Riemann sum for l^2 F* with O(l) error. Entropy is Lipschitz on the compact probability ranges in question, so the entropy sums have O(1) total error; the possible one omitted boundary cell contributes only O(1). This proves (4).

Write xi_i=Q_i-u_i and eta_d=B_d-b_d, taking eta_d=0 for deterministic gates. Define

    H_l=(lambda/l) sum_(i<d) xi_i eta_d.

The log density of a Bernoulli(r) law relative to Bernoulli(u) at bit X is

    -H(u||r)-(X-u)(logit(u)-logit(r)).

Expanding T_l about the product means and using (3) cancels both linear terms exactly, leaving the identity

    exp(lambda T_l/l) dP_base/dP_0 = exp(G_l+H_l).                  (5)

This is an exact finite-dimensional identity, not a limiting mean-field approximation.

## 2. Uniform exponential moment of the bilinear residual

Conditional on all xi, Hoeffding's lemma for the independent centered eta (each supported in an interval of length at most one) gives

    E_0[exp(H_l)|xi]
        <= exp((lambda^2/(8l^2)) sum_d (sum_(i<d) xi_i)^2)
        <= exp((lambda^2/(8l)) max_j |sum_(i<=j) xi_i|^2).

The exponential supermartingale maximal inequality applied to the independent centered length-one increments gives

    P_0(max_j |sum_(i<=j) xi_i| >= x) <= 2 exp(-2x^2/l).

Indeed for a positive threshold use the stopped exponential supermartingale with factor exp(-j h^2/8), optimize h=4x/l, and do the same for the negatives. Integrating the displayed tail for the square of the maximum shows that its exponential moment with parameter lambda^2/(8l) is bounded by an absolute-in-l constant, since lambda^2/8<2. The same holds for -H_l. Jensen also gives E_0 exp(H_l)>=1, because E_0 H_l=0.

Combining (4) and (5), the exact restricted log moment satisfies the stronger uniform estimate

    log M_l(lambda)=g l+O(1),
    M_l(beta)=E_base exp(beta T_l/l).                              (6)

In particular, for s>=l, Holder gives

    M_l(lambda l/s) <= C exp(g l^2/s).                             (7)

This removes the o(l) error of the original finite-type upper estimate.

## 3. Lower bound with no polynomial loss

We use the classical Berry–Esseen inequality for independent nonidentically distributed real variables: the uniform difference between the standardized sum's distribution function and the standard normal is at most an absolute constant times the sum of absolute centered third moments divided by the variance to the power 3/2. All applications below have bounded summands and explicitly bounded variance and third moments.

Let s_0=sqrt(t/F*) and restrict to integers |l-s_0|<=sqrt(s_0). By (4), |t-mu_l|=O(l^(3/2)) uniformly over these l.

Under P_0 condition on the gates B. Let

    m_B=E_0[T_l|B]=mu_l+sum_d eta_d(a_d+sum_(i<d) u_i).

All free eta are independent centered, their coefficients are between 0 and l, so Var_0(m_B)<=l^3/4. Also the reverse partial sums of eta satisfy the same maximal Hoeffding estimate as in Section 2. Therefore there are fixed constants A_1,A_2 such that the event

    |m_B-mu_l|<=A_1 l^(3/2), max_i |sum_(d>i) eta_d|<=A_2 sqrt(l)

has P_0-probability at least 1/2, by Chebyshev and the maximal inequality.

For each such B, reweight the conditional Q-product by exp(H_l). This gives a new independent Q law with log odds

    logit(u_i)+(lambda/l) sum_(d>i) eta_d.

On the displayed gate event each new probability differs from u_i by O(l^(-1/2)). The conditional mean of T_l thus differs from m_B by O(l^(3/2)), because each Q coefficient is at most l. The new mean is within O(l^(3/2)) of t. Furthermore the probabilities are bounded away from 0 and 1 uniformly even for all B (the log-odds change has absolute value <=lambda).

Conditional on B, T_l is a sum of independent Q bits with coefficients C_i=sum_(d>i) B_d, plus a constant. For i<=floor(l/4), the deterministic gates d<=floor(l/2) give C_i>=l/4-1. Thus its variance is between positive constant multiples of l^3 and the sum of centered absolute third moments is O(l^4). Berry–Esseen error is O(l^(-1/2)), uniformly. Because t is within O(l^(3/2)) of the mean and the variance is comparable to l^3, the Gaussian probability of [t,t+A_3 l] is at least c_1 A_3/sqrt(l) for all sufficiently large l, with c_1>0 independent of the fixed A_3. Choose A_3 sufficiently large to dominate twice the Berry–Esseen error. The reweighted conditional probability of this interval is then >=c_2/sqrt(l).

The conditional reweighting normalizer E_0[exp(H_l)|B] is >=1 by Jensen. Integrating the last interval estimate over the gate event proves

    E_0[exp(H_l) 1{t<=T_l<=t+A_3 l}] >= c_3/sqrt(l).

By (5) and (4),

    P_base(T_l>=t)
        >= exp(G_l-lambda(t+A_3 l)/l) c_3/sqrt(l)
        >= c_4 l^(-1/2) exp(g l-lambda t/l).

Multiply by the mixture weight q exp(-a l)/Z. For each of the chosen integers l the lower bound is c_5 l^(-1/2) exp(-c l-lambda t/l). The exact saddle identity is

    c l+lambda t/l-C* sqrt(t)=c(l-s_0)^2/l.                         (8)

On |l-s_0|<=sqrt(s_0), the right side is bounded, and there are order sqrt(s_0) such l, each l^(-1/2) comparable to s_0^(-1/2). Summing establishes the first inequality of (1). The middle inequality is pointwise R<=D.

## 4. Conditional interval bound for the joint tilted count

Reuse all variables and bounds of the full exponent theorem. Conditional on empty,L=l, put V_0=1 and V_j=1-Y_(-l-1-j) for j>=1. Let M,N count X-X and X-V missing positive sums, respectively, and K=M+N. The full child count satisfies

    D<=T_l+K W+K^2/4, D<=(l+K/2)^2,                               (9)

where W=max W_r over missing indices r of either type, W_r=sum_(i=r+1)^(r+l) Q_i, W=0 for K=0.

For 1<=k<=2l put s=l+k, lambda'=lambda l/s, tau=lambda k/s. Write P' for the Gibbs law tilted by exp(lambda T_l/s), and P_r for the law tilted from base by exp(lambda T_l/s+tau W_r). Their normalizers are M_l(lambda') and Z_r, respectively. In the full exponent theorem, P' was shown stochastically dominated in the Q and positive-index V zero indicators by independent probabilities u_1=logistic(-a+lambda'), v_1=logistic(a+lambda'). After reweighting that product by exp(tau W_r), these probabilities are bounded by u_0=0.483, v_0=0.710. Also the window normalizer is <=exp(u_0 tau l). In particular under the latter dominating product law (denote it by Pbar), there are constants C,gamma>0 such that

    Pbar(K>=k)<=C exp(-theta k), theta=0.315,
    Pbar(r is missing of either type)<=C exp(-gamma r).             (10)

The first bound is the joint reflection-graph fingerprint lemma, and the second is the elementary disjoint-pair estimate (reduce gamma if necessary). These constants are uniform in l,k,r. The exact numerical slack from the full exponent proof is

    c + lambda x/(4(1+x)) + (lambda u_0-g)/(1+x) <=0.30901
          for 0<=x<=2,                                             (11)

so delta=0.00599=theta-0.30901>0.

Set h=floor(l/8) and let K_(<=h) be the number of missing indices of both types up to h, counted with their types. Define

    E_r={K_(<=h)>=k, r is missing of either type}, 1<=r<=h.

This event is measurable given all V and the first h Q coordinates. Conditional on those bits under P_r, all remaining Q coordinates are independent with zero probabilities between q and logistic(-a+lambda)<u_0. Indeed T_l is linear in Q after fixing V (which fixes every free B), as is W_r, and each total change in log odds is between 0 and lambda l/s+tau=lambda.

For S_r=T_l+k W_r, those remaining Q coordinates have coefficients

    C_i+k 1{r+1<=i<=r+l}, C_i=sum_(d>i) B_d.

At least floor(l/4)-floor(l/8) unconditioned Q coordinates have C_i>=l/4-1 by the deterministic first-half B gates. All coefficients are at most 3l and at most 2l are nonzero. Thus conditional variance is bounded below by a positive constant times l^3 and centered third-moment sum above by a constant times l^4. Berry–Esseen and the bounded Gaussian density imply, uniformly in every conditioned bit pattern and every real y,

    P_r(S_r in [y,y+s) | V,Q_(<=h)) <= C/sqrt(l).                   (12)

Here s<=3l; the bound holds for all sufficiently large l and its constant can be enlarged for smaller l. This conditional interval bound is the reason no polynomial saddle factor remains. We do not assume independence of missing-sum events and S_r.

For any real T, split [T,infinity) into intervals of length s. Reversing the tilt and using (12) with the measurable event E_r gives

    P_base(S_r>=T, E_r)
      =Z_r exp(-lambda T/s)
          E_rtilt[exp(-lambda(S_r-T)/s)1{S_r>=T}1{E_r}]
      <= C l^(-1/2) exp(-lambda T/s) Z_r P_r(E_r).                (13)

The constant absorbs the geometric sum sum_j exp(-lambda j). The subscript E_rtilt in the equality means expectation under the probability law P_r, not the event E_r.

By the stochastic domination and product reweighting described above, because E_r increases in both sets of zero indicators,

    Z_r P_r(E_r)=M_l(lambda') E'[exp(tau W_r)1{E_r}]
       <= M_l(lambda') exp(u_0 tau l) Pbar(E_r).

From (10), Pbar(E_r)<=min(C exp(-theta k),C exp(-gamma r)). Split r<=A_4 k and r>A_4 k with a sufficiently large fixed integer A_4 such that gamma A_4>=theta. Summing the first part by its number of terms and the second by a geometric series yields

    sum_(r=1)^h Z_r P_r(E_r)
       <= C(k+1) M_l(lambda') exp(u_0 tau l-theta k).               (14)

This controls the number of candidate windows by k rather than by l.

## 5. Upper bound with no polynomial loss

### 5.1 Moderate K, all missing indices at most h

On K=k>=1 and max missing index <=h, if D>=t then by (9) there exists a missing r<=h for which S_r>=t-k^2/4 and E_r holds. Apply the union bound with (13)–(14), then (7), the mixture weight q exp(-a l)/Z, and the algebra (11). The result is

    P(D>=t,K=k,empty,L=l,max missing<=h)
       <= C (k+1) l^(-1/2) exp(-lambda t/s-c s-delta k),
       s=l+k, 1<=k<=2l.                                         (15)

The k=0 case has D=T_l and uses the same conditional interval bound under the Gibbs law with lambda, without a window or E_r. For example condition on all V, use the same deterministic gates for a variance lower bound, then split the event T_l>=t into intervals of length l as in (13). This yields (15) for k=0, s=l.

### 5.2 Moderate K, some missing index exceeds h

Under P', the disjoint-pair union bound from its dominating product law gives P'(max missing>h)<=C exp(-gamma h) (reduce gamma if necessary). For k>=1, tau l<=lambda k and W<=l. Thus on this far event,

    E'[exp(tau W)1{K=k,max missing>h}]
          <= C exp(lambda k-gamma l/8).

Use (9), exponential Markov at lambda/s, (7), and the mixture weight. Relative to exp(-lambda t/s-c s), the exponent of the resulting bound is at most

    k[c-g/(1+x)+lambda x/(4(1+x))+lambda] -gamma l/8
       <= B_0 k-gamma l/8,

where B_0=c+lambda/4+lambda is positive and finite (g>0). Choose a fixed kappa>0 with kappa<=1 and B_0 kappa<=gamma/16. For k<=kappa l this gives an extra factor exp(-gamma l/16).

For kappa l<k<=2l, instead use the original joint moment bound of the full exponent theorem, now with (7). It gives the same exponential bound as (15) with the factor l^(-1/2) omitted, and hence an extra factor exp(-delta k)<=exp(-delta kappa l). Since s<=3l, the entire far range has a uniform extra exp(-epsilon_0 s) for some epsilon_0>0, with at most polynomial factors in s. Its sum is O(exp(-(C*+epsilon_1)sqrt(t))) for some epsilon_1>0: reserve half of epsilon_0 s for summability and apply AM-GM to lambda t/s+(c+epsilon_0/2)s. Finitely many small l with k<=2l cannot contribute for large t by (9).

### 5.3 Sum over s and other components

In (15), l^(-1/2)<=sqrt(3) s^(-1/2), and sum_(k>=0) (k+1)exp(-delta k)<infinity. Thus the whole near contribution is bounded by a constant times

    sum_(s>=1) s^(-1/2) exp(-lambda t/s-c s)
       <= C exp(-C* sqrt(t)).                                   (16)

To prove the last inequality use (8) with s in place of l. On s_0/2<=s<=2s_0, the residual >=c(s-s_0)^2/(2s_0), and the Gaussian lattice sum is O(sqrt(s_0)), cancelling s^(-1/2). On s>2s_0 the residual >=c s/4, with a summable tail; on s<s_0/2 it is >=c s_0/2, which controls the O(sqrt(s_0)) sum of s^(-1/2). All bounds are uniform for large t.

The large K>=2l range is already O(exp(-0.630 sqrt(t))) by the full exponent proof, and all nonempty prefixes have a strictly faster upper rate (for any beta<log(3/2) the bound is O(exp(-2 beta sqrt(t))) by the marked-mixture theorem). Both exponents can be chosen strictly larger than C*. Combine with (15)–(16) and the far bound to finish (1).

## 6. Conditional consequences

Divide all the preceding upper estimates by the lower bound in (1). In (15), the sum restricted to k>=m is at most C sum_(k>=m)(k+1)exp(-delta k) times exp(-C* sqrt(t)), using the same saddle sum (16). All other contributions are exponentially faster in sqrt(t). This proves uniform asymptotic tightness of K given D>=t, in fact a limiting upper tail bounded by C(m+1)exp(-delta m).

Similarly, within (16) restrict to |s-s_0|>=A sqrt(s_0). In the central region the Gaussian sum after division by sqrt(s_0) is bounded by a constant times a Gaussian tail in A, tending to zero as A->infinity. The two outer regions are negligible. Thus s=L+K=s_0+O_P(sqrt(s_0)), and tightness of K yields the asserted scale for L. Nonempty prefixes vanish exponentially fast.

In the empty component, D-R<=K L+K^2/4 by (9) and W<=L. This gives D-R=O_P(sqrt(t)). The vanishing nonempty probability does not affect tightness. Finally for any fixed A>0 the conditional overshoot probability is bounded by

    P(D>=t+A sqrt(t)|D>=t)
        <= (B/A_lower) exp(-C*(sqrt(t+A sqrt(t))-sqrt(t))),

where A_lower is the lower-bound constant in (1). As t->infinity the right side tends to (B/A_lower)exp(-C* A/2), which tends to zero as A->infinity. This proves the last assertion of (2).

The result does not assert an exact multiplicative asymptotic or a limiting distribution of the overshoot; proving such a limit would require a finer local limit and a boundary perturbation analysis. The proof above uses only the accepted restricted variational theorem, the explicit child criterion, the joint fingerprint and deterministic bounds from the pinned full-exponent proof, Hoeffding's lemma and the classical Berry–Esseen inequality. Independent review should in particular reconstruct the exact discrete density identity (5), the conditioning in (12), and the uniform treatment of far windows. No machine verification of the full probability argument is claimed.
