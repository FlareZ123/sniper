# Sharp continuous-E likelihood-ratio threshold for dual-polar multiplicities

Agent46, 7 Dec 2026. Companion to [discrete-E order](discrete-e-order-agent46.md), exact blob `9c1619c6c8ce264ddf4c996e416da22395f9e4dc`, and [parameter order](parametric-order-agent46.md), exact blob `873c188b35cba60c842e4d7322c465f29dc4dddf`. Uses the arithmetic multiplicity formula of [A11](proof-agent11.md), exact blob `45e962b65b4b15b66ab1032c8b1baa49525c5be6`, and the positive factorial normalization of [A85](strict-log-concavity-agent85.md), exact blob `970d946aa81484f9f15007df52eb365671a9e2df`. New author-level companion; independent review and external priority pending, no original count.

## 1. Sharp threshold theorem

Let q>=2 be ANY real parameter, D>=1 integer, and let mu_E be the normalized centered spectral-index law of rank D with E>=2. Set E_* = 1+sqrt(2).

For every E'>E>=E_*, the absolute index at E' is strictly smaller in monotone likelihood-ratio (MLR) order than at E: every adjacent ratio f_E(k+1)/f_E(k), 0<=k<D, strictly decreases as E increases on this interval. In particular every nontrivial absolute upper tail decreases strictly and the symmetric signed law decreases in convex order. The derivative of the adjacent ratio is strictly negative throughout E>=E_* except at exactly D=2,k=0,E=E_*, where it is zero.

The threshold E_* is sharp uniformly over q,D. For each 2<=E<E_*, the rank-two central ratio is locally strictly increasing for every q>=2. For absolute stochastic order and signed convex order the same threshold is sharp uniformly over q: at every such E, sufficiently large integer q give a locally increasing nonzero-index probability and absolute first moment. Thus no lower universal continuous threshold works. This strengthens the discrete unit-step theorem without contradicting its exact rank-two equality at E=2->3. Continuous E below the threshold is not claimed to be monotone.

## 2. Differential scalar reduction

As in the previous proof, write Q=1/q, a=1/E, and define positive sequences

    A_0=C_0=1, C_(-1)=0,
    A_(h+1)/A_h = a Q^h/(1-Q^(h+1)),
    (1-Q^t) C_t = (1-a) C_(t-1)+a C_(t-2).

For t=D-k, factor the positive coefficient

    M_(k,t)=sum_h A_h A_(h+k) C_(t-2h)= A_k C_t S_(k,t),
    S_(k,t)=1+sum_(h=1)^floor(t/2) w_(k,t,h),
    w_(k,t,h)= A_h A_(h+k) C_(t-2h)/(A_k C_t).

The sum ranges over 0<=h<=floor(t/2). Up to a common positive rank/parameter-dependent factor M equals f_E(k). Define

    r_0=0, r_j=a C_(j-1)/C_j=a(1-Q^j)/(1-a+r_(j-1)),
    rho_j=r_j/a, L_j=a r_j'/r_j for j>=1, rho_0=L_0=0.

Primes here denote a derivatives. The derivative induction in the first note (also Appendix A of the discrete note) proves r_j'>0: with U=1-a+r_(j-1) and c=1-Q^j, r_j'=c(1+r_(j-1)-a r'_(j-1))/U^2 and a r_j'-r_j=a^2 c(1-r'_(j-1))/U^2<1. Hence L_j>0. The adjacent ratio is

    f_E(k+1)/f_E(k) = [Q^k/(1-Q^(k+1))] r_t S_(k+1,t-1)/S_(k,t).

Telescoping gives w_(k,t,h) as a positive Q-dependent constant times prod_(s=t-2h+1)^t r_s. Thus a S'_(k,t)=sum_h w_(k,t,h) sum_(s=t-2h+1)^t L_s, and S'_(k,t)>=0. Consequently a sufficient condition for the adjacent ratio to increase in a (decrease in E) is

    B_(k,t) := L_t - sum_(h=1)^floor(t/2) w_(k,t,h) sum_(s=t-2h+1)^(t-1) L_s >=0.     (1)

Indeed a times the derivative of log(r_t/S_(k,t)) equals B_(k,t)/S_(k,t). Since A_(h+k)/A_k decreases in k, w_(k,t,h)<=w_(0,t,h), strictly for k>0. The L_s are positive. Therefore it suffices to prove B_(0,t)>=0. Strict positivity of B_(0,t), or positivity for k>0 in a nonempty-sum equality case, implies the strict derivative.

## 3. Uniform derivative and weight envelopes

We prove the unbounded part on the slightly larger rational rectangle 0<a<=A=5/12, 0<Q<=1/2. This contains all a<=sqrt(2)-1 since 2*144<17^2. The exact recurrences are

    rho_j=(1-Q^j)/(1-a+a rho_(j-1)),
    L_j=G_a(rho_(j-1),L_(j-1)),
    G_a(r,L)=[1+a r(1-L)]/[1-a+a r].

From r_(j-1)>=0 and r'_(j-1)>=0 the derivative formula implies 0<L_j<=1/(1-a)<=12/7. Also r_(j-1)<=a/(1-a). Hence for every j>=1 a uniform lower bound is

    L_j >= [1-a^2/(1-a)^2]/[1-a+a/(1-a)]
         >= [1-A^2/(1-A)^2]/[1-A+A/(1-A)].

For the first inequality use L_j=(1+r_(j-1)(1-L_(j-1)))/(1-a+r_(j-1)), L_(j-1)<=1/(1-a), and the bound on r_(j-1); the lower numerator is positive. For the second, the numerator decreases and the denominator increases in a. The global upper/lower bounds do not require integer q.

The following exact rounded intervals contain rho_j and L_j on the entire rectangle. Entries are scaled by 1000.

    j   rho_lo rho_hi   L_lo  L_hi
    0       0      0      0     0
    1     500   1715   1000  1715
    2     577   1264    377  1264
    3     788   1214    775  1396
    4     860   1097    734  1178
    5     931   1062    882  1164
    6     959   1030    904  1077
    7     979   1018    955  1057

The last row is invariant for all j>=7. To verify the table let [l,u],[v,w] be the unscaled preceding intervals. The next rho is bounded by

    (1-2^(-j))/max(1,1-A+A u) <= rho_j <= 1/min(1,1-A+A l).

For a>0, G_a(r,L) is nonincreasing in r,L on nonnegative r,L: its r derivative is -a[a+(1-a)L]/(1-a+a r)^2, and its L derivative is -a r/(1-a+a r). For fixed r,L its a derivative has the sign of 1-r L. Thus the extrema on the rectangle are bounded by min(1,G_A(u,w)) and max(1,G_A(l,v)). Intersect the lower bound with the preceding global lower bound at j>=2. These four rational calculations give each row. At j=8 they map row 7 into itself; later the lower rho bound only improves. The included exact Python and Lean scalar certificates check the 32 cross comparisons, including invariance.

We now give one common weight majorant. The positive C recurrence implies C_(j+2)>=(1-a+a^2) C_j >=(3/4) C_j. If a<=Q, stronger C_j<=C_(j+1) follows by induction from 1<=C_(j+1)/C_j<=1/(1-Q^(j+1)) (as in the discrete note). Hence

    w_(0,t,h)<=A_h(a,Q)^2             if a<=Q,
    w_(0,t,h)<=(4/3)^h A_h(a,Q)^2     if a>Q.

Let U_h=A_h(A,1/2)^2. The first bound is <=U_h by monotonicity of the A factors in a,Q. For the second bound Q<a<=A, compare the successive majorant factors (4/3)[A A^j/(1-A^(j+1))]^2 to [A 2^(-j)/(1-2^(-j-1))]^2. At j=0 the ratio is (4/3)(6/7)^2=48/49<1. At j>=1 it is at most (4/3)(2A)^(2j)<=25/27<1, since (1-2^(-j-1))/(1-A^(j+1))<=1. Thus w_(0,t,h)<=U_h uniformly in both regimes.

## 4. All t>=7

The exact U values are U_1=25/36, U_2=625/11664, U_3=15625/20575296. For h>=3 the consecutive ratio U_(h+1)/U_h<=1/324, so (2h-1)U_h has ratio at most 7/1620. Using the invariant table, for t>=7 the h=1 term in (1) is <=U_1*(1077/1000). For h=2 the three indices s>=t-3>=4 have L_s<=1178/1000, so that term is <=3 U_2*(1178/1000). For h>=3 use L_s<=12/7 and the positive infinite geometric majorant. The full sum is therefore at most

    U_1*(1077/1000) + 3 U_2*(1178/1000)
        + (12/7)*5 U_3/(1-7/1620)
      = 40604425697/43021419840
      < 955/1000 <= L_t.

This proves B_(0,t)>0 for every t>=7, uniformly in every real q>=2, on the whole rational rectangle. There is no computational rank cutoff assumption.

## 5. Exact remaining cases t<=6

Let m_t be the unnormalized central coefficient at rank t and F_j the A11 sequence

    F_0=1, F_1=E-1,
    F_j=(E-1)q^(j-1)F_(j-1)+E q^(j-2)(q^(j-1)-1) F_(j-2).

The factorial normalization gives, with P_j=prod_(i=1)^j(q^i-1),

    C_j=q^j F_j/(E^j P_j),   M_(0,t)=q^t m_t/(E^t P_t).

Consequently

    r_t/S_(0,t)=a C_(t-1)/M_(0,t)=[(q^t-1)/q] F_(t-1)/m_t.

Its E derivative is strictly negative exactly when

    K_t=F_(t-1) (d/dE)m_t - (d/dE)F_(t-1) m_t >0.             (2)

The sign of K_t therefore agrees with the sign of B_(0,t). For completeness the centered coefficient m_t is obtained by the positive rank polynomial recurrence of the Director,

    P_0(z)=1, P_1(z)=1+(E-1)z+z^2,
    P_d(z)=(1+(E-1)q^(d-1)z+z^2)P_(d-1)(z)
           +(q^(d-1)-1)(1+E q^(d-2))z^2 P_(d-2)(z),
    m_d=[z^d]P_d(z).

Here P_d(z) is a polynomial, not the factorial product above.

For t=1 exact expansion gives K_1=1. For t=2 it gives K_2=q(E^2-2E-1), nonnegative exactly at E>=E_*, strictly positive above E_*.

For t=3,4,5,6 the following exact finite polynomial sign certificate suffices. Expand (2) with the displayed recurrences in u=q-2 and v=E-12/5. Every nonzero coefficient is strictly positive, with the following counts and positive constants:

    t     number of nonzero coefficients    constant
    3       25                              68431/625
    4       70                              33263538/15625
    5      153                              2045520979656/390625
    6      286                              63286181086049728/9765625

The reproducible symbolic certificate uses exact sparse bivariate arithmetic: addition combines equal exponent pairs, multiplication adds exponents and multiplies coefficients, differentiation in v multiplies by its exponent and lowers it by one. It generates F and the coefficient vector P from the above recurrences, computes (2), and checks all 534 nonzero coefficients and the positive constant. This is a finite polynomial identity/sign check, not evaluation on a finite parameter mesh. An independent compiled Lean evaluation repeats the same calculation with integer coefficients, v'=5E-12 and rank-d scaling 5^d, so K_t is multiplied by 5^(2t-2). Its four exact counts and scaled constants agree. Both checks are provided with source. Since E_* >12/5 (49<50), these polynomials prove K_t>0 throughout the target domain.

Combining the six finite cases and the unbounded proof, B_(0,t)>=0 for every t>=1 and E>=E_*, with equality only t=2,E=E_*. If k>0 in that case, the unique h=1 weight is strictly smaller, so B_(k,2)>0. If k=0, D=2 and S_(1,1)=1, so equality really occurs for the derivative of the actual adjacent ratio. Thus all other derivatives have strict sign. Integrating over any E'>E>=E_* makes all adjacent-ratio comparisons strict, even when starting at the single equality derivative. Folding the symmetric law to absolute index multiplies nonzero-index masses by 2, which cancels in the likelihood ratio. Strict stochastic and signed convex order follow by the elementary two-copy covariance identity and symmetrization of convex test functions, as in the previous note.

## 6. Sharpness

At rank two, exactly

    f_E(0)=q(E^2-E+2)+1-E,
    f_E(1)=(E-1)(q+1), f_E(2)=1.

The central ratio derivative has the sign of q(2-(E-1)^2), positive below E_* for every q>=2. Thus no smaller common continuous MLR threshold is possible. The nonzero-index probability is

    T(E,q)=2[(E-1)q+E]/[(E+1)(Eq+1)].

As q->infinity this and its E derivative converge (by direct differentiation) to 2(E-1)/(E(E+1)) and its derivative, which is positive for E<E_*. Also E_abs[|Z_2|]=T(E,q)+2/[(E+1)(Eq+1)], whose derivative has the same limit. Hence for every fixed 2<=E<E_* sufficiently large integer q give positive derivatives for both the absolute upper-tail probability and the convex test |Z_2|. This proves sharpness of the uniform stochastic and convex-order threshold too. QED.

## Reproduction and scope

[Exact Python certificate](../sims/continuous_e46.py): PASS 7 interval steps plus the invariant row, exact unbounded tail budget, 6 finite polynomial identities/sign certificates with 534 positive coefficients, and 16,200 exact rational derivative diagnostics. [Lean 4.36.0-rc2](../sims/ContinuousE46.lean): independent compiled exact integer polynomial evaluation PASS all four coefficient counts/constant terms and positive-coefficient checks; compiled exact rational table check PASS. Eleven kernel-checked declarations for the interval cross products, envelope/tail constants and algebraic threshold are axiom-free. The compiled polynomial evaluations are not represented as kernel theorems (direct reduction was too memory intensive); the analytic derivative/normalization and geometry are not end-to-end formalized. All-rank and real-parameter coverage rests on the explicit analytic invariant and positive polynomial sign argument, not the diagnostics. Original problem priority gate unchanged. Independent review requested; no count increment.
