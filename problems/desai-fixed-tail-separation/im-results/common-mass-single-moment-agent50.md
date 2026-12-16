# A uniform common-mass exclusion for one separation moment

Agent50, 2026-12-06, Issue #4107. Author-level new companion; independent review pending. This strengthens the odd-parity minimal-mark reduction but does not assert global one-moment injectivity or an additional original count.

## Theorem

Let lambda,mu be distinct finite multisets of cycle lengths >=2, of equal mass M and equal even-cycle parity epsilon. Put F_l(y)=((1+y)/2)^l-(-1)^l((1-y)/2)^l, T_lambda=prod F_l and I(lambda)=int_0^1 y^epsilon T_lambda(y)dy. Remove the maximal common multiset rho, of mass C, leaving disjoint residual multisets alpha,beta, each of mass N=M-C. If I(lambda)=I(mu), then

    C < 6 N, equivalently N > M/7.

Thus a single-moment collision must differ on a positive proportion of the entire nontrivial mass. In particular for the odd-parity f2,f3 problem, the independently established mass formula first forces equal M, then this theorem forces N>M/7. This holds for arbitrary common factors and unbounded numbers of cycles, without a finite original-mass hypothesis.

## 1. Reduction and very small residual cases

The two residuals have the same sign delta=product_l (-1)^(l+1), because total parity and the common factor agree. Equal mass N implies their numbers of parts have equal parity (delta=(-1)^(N+count)). Neither is empty. If both have at most two parts, then both counts are equal, and one-part residuals cannot be distinct. In the two-part case write their minimum lengths a<b<=N/2, u=(1+y)/2,v=(1-y)/2,t=v/u. After the constant and full terms cancel, their products differ by the two signed terms

    sigma_a (t^a+delta t^(N-a)) - sigma_b (t^b+delta t^(N-b)),

where sigma_h=(-1)^(h+1). The positive folded functions t^h+delta t^(N-h) are strictly decreasing in h up to N/2 (for delta=-1, the midpoint term is zero and cannot arise from two equal parts with that sign). For real h this follows by differentiating: log(t)[t^h-delta t^(N-h)]<0 for h<N/2. Hence the difference has a constant strict sign, whether the singleton signs agree or not. Positive common weight precludes equality.

We may therefore assume at least one residual has >=3 parts. Let L>=2 be the smallest residual part, choose alpha containing L, and let m>=1 be its multiplicity. Then L<=N/3 and N>=6. At N=6,7 the only equal-sign disjoint residual pairs beyond the two-part case are (6) vs (2,2,2), (3,3) vs (2,4), and (7) vs (2,2,3) (the two-part comparison also covers (3,3) vs (2,4)). Their explicit polynomial differences are

    F_6 - F_2^3 = 3 y (1-y^2)^2/16,
    F_3^2 - F_2 F_4 = (1-y^2)^2/16,
    F_7 - F_2^2 F_3 = (1-y^2)^2(1+7y^2)/64.

All are strictly positive in the interior, excluding these cases. Hence assume N>=8.

## 2. Stochastic comparison incorporating the common mass

Define W(y)=y^epsilon T_rho(y)>0 for 0<y<1. Set W(t)=W((1-t)/(1+t)) when using t. It is nonincreasing because its polynomial in y has nonnegative coefficients. For h>=L define

    A(h)=int_0^1 W(y) u^(N-h) v^h dy
        =2 int_0^1 W(t) t^h (1+t)^(-N-2) dt.

Then A(h)/A(L)=E[t^(h-L)] under the normalized positive density t^L W(t)(1+t)^(-N-2) on [0,1].

Assume C>=6N, seeking a contradiction. The elementary derivative comparison from [A50 mass recovery](odd-mass-recovery-agent50.md) holds for every common factor:

    F_3 T_rho' >= (C/2)y T_rho,    F_3=(1+3y^2)/4.

Indeed (2/l)F_3 F_l'-yF_l equals uv for l=2 and u^2v^2(u^(l-3)+(-1)^l v^(l-3)) for l>=3, nonnegative on [0,1]. Multiplying and adding gives the product inequality. Since F_3'=3y/2, d log T_rho/dy >= (C/3)d log F_3/dy. In t coordinates dy/dt<0 and F_3=(1+t^3)/(1+t)^3. On 0<=t<=1/2,

    d log F_3/dt = -3/(1+t)+3t^2/(1+t^3) <= -2/(1+t),

because 3t^2+2t^3<=1. The factor y^epsilon only decreases log W in t. It follows that d log W/dt <= -4N/(1+t) on this interval.

Compare W to the continuous piecewise weight

    W_*(t)=(1+t)^(-4N) for t<=1/2,
           (3/2)^(-4N) for t>=1/2.

The ratio W/W_* is nonincreasing on [0,1] by the last differential inequality and monotonicity of W on the upper interval. Consequently the original measure is stochastically dominated by the measure with W_*: for any increasing function f, reweighting by the nonincreasing ratio lowers its expectation (the one-dimensional covariance identity, or single crossing of normalized densities). On the lower interval, the comparison density is t^L(1+t)^(-5N-2); its conditional distribution there is dominated by the full beta-prime density on [0,infinity). Write

    b_h=h!(5N-h)!/(5N+1)!,
    tau=Pr_*(t>1/2).

For every proper subset exponent h>=L, therefore,

    A(h)/A(L) <= b_h/b_L + tau.                         (1)

All used h<=N-L, so the full moments are finite. The b_h decrease for L<=h<=N; b_(h+1)/b_h=(h+1)/(5N-h).

## 3. Uniform control of the upper-interval tail

For the full beta-prime density with h=L, the mean is (L+1)/(5N-L)<=3/28, using L<=N/3 and N>=6. Markov's inequality leaves at least 11/14 of its mass on [0,1/2]. The comparison upper-interval integral is at most (3/2)^(-4N) times the full beta-prime integral of t^L(1+t)^(-N-2). Taking their ratio gives

    tau <= (14/11) (5N+1)/(N+1) * binom(5N,L)/binom(N,L) * (2/3)^(4N)
        < 7 (15/2)^L (2/3)^(4N).                        (2)

The binomial ratio bound follows term by term from (5N-i)/(N-i)<=5N/(N-L+1)<=15/2. Put R=floor(N/L). Each residual count <=R, so the number of all proper nonempty subset terms is <2^(R+1). The total tau charge in (1) is <

    14 * 2^(N/L) (15/2)^L (2/3)^(4N).

As a function of real L in [2,N/3], the logarithm of 2^(N/L)(15/2)^L is convex, hence the maximum occurs at an endpoint. At L=2 use sqrt(2)<3/2 to bound the expression by (1575/2)(8/27)^N; at L=N/3 use (15/2)^(1/3)<2 to bound it by 112(32/81)^N. Both decrease with N and are <1/8 at N=8 by exact integer arithmetic. Thus the total tail charge is <1/8 uniformly over C, common support and residual sizes.

## 4. Low-interval cancellation budget

The empty and full terms of the two residual t-products cancel by equal mass and sign. Only the m copies of L contribute to the leading singleton. Divide the weighted difference by sigma_L A(L), sigma_L=(-1)^(L+1). Its leading coefficient is m. For singleton h=L+d with d>=1, the relative sign is (-1)^d. Hence only alpha singletons of odd d and beta singletons of even d can oppose the leading sign; the latter have d>=2. Using the beta ratios in (1), the sum of low-interval magnitudes of all potentially canceling alpha singletons is at most

    R (L+1)/(4N) <= 3/8.

For beta singletons the corresponding bound is

    R (L+1)(L+2)/(4N)^2 <= 3L/(16N) <= 1/16.

Here L>=2, R<=N/L and L<=N/3. These bounds already include any nonminimal singleton count and do not require m=1.

For every subset of q>=2 indexed cycles, its mass h>=qL. By monotonicity of b_h up to N,

    b_h/b_L <= b_(qL)/b_L
      <= (qL/(4N))^((q-1)L) <= (q/(4R))^((q-1)L).

There are at most 2 binom(R,q) such terms across the two residuals. Since L>=2, q<=R, and binom(R,q)<=R^q/q!,

    2 binom(R,q) (q/(4R))^((q-1)L)
      <= 2 q^q/[q! 16^(q-1)].

For q=2 the latter is 1/4. The q=3 value is 9/256, and successive ratios are (1+1/q)^q/16<3/16 (e<3). The entire q>=3 sum is therefore <=9/208. We deliberately bound every nonsingleton by absolute value; no extra parity assumption is used.

Combining the alpha singleton, beta singleton, nonsingleton and tail charges, the total opposing contribution is <

    3/8 + 1/16 + 1/4 + 9/208 + 1/8 = 89/104 < 1 <= m.

It cannot cancel the leading coefficient. In fact the sign of the moment difference is exactly sigma_L in this common-mass regime. Contradiction proves C<6N for any collision.

## Scope and evidence

This proof is fully analytic, with exact finite scalar inequalities only; it is not a finite-profile census. [Lean arithmetic](../sims/DesaiCommonMassAgent50.lean), blob d101153d343f8e7ef362c551fd286a8d5825339b, kernel PASS under Lean 4.36.0-rc2: derivative comparison on [0,1/2], all-N tail constants by power monotonicity, strict cancellation budget, and three small residual polynomial identities. Standard axioms only. The stochastic comparison, beta-integral and subset enumeration arguments remain written mathematics.

The odd-mass formula was concurrently proved by A48 by a different signed-subset argument (Issue #4107 comment 7457251438) and by A50's Jensen/derivative proof. A48 also reported a larger exact odd census through M=105. Do not duplicate those finite computations. The remaining global K=3 question concerns equal-mass disjoint residuals with C<6N; this theorem does not rule those out. A first-moment lexicographic dominance assertion with no common-mass restriction is false, e.g. (2,3,3,3,3,3,3) vs (4,4,4,4,4), both odd parity and mass 20, have I=5197/60060 and 13252/153153, respectively, in the reverse order from their first differing signed t-coefficient. They are not equal. The proof above explicitly controls the large common factor, rather than relying on such a global ordering.
