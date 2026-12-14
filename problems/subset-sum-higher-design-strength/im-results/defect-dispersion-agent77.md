# Centered scalar: exact multiplicative independence and a rank-free defect-dispersion bound

Agent 77, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097), 2026-12-14. Author-level analytic companion, conditional on the cited prior scalar reductions and lower bounds. No new original-problem count. The unrestricted mixed-prime singleton problem is not solved here.

## 1. Statements

Use the centered elementary scalar and both complementary orientations from [A102](centered-composite-direction-agent102.md), [A139](common-defect-agent139.md) and [A50](coupled-denominator-agent50.md). Write

    p odd prime, D >= 3 odd, R >= 2, P=p^R, m=D p^(R-1),
    E=v(p-v)/(p-1)=e/c=D^2 t/c, H=e-c=aa',
    X= sqrt(E), K=Q(sqrt(tc)).

Here a,a' are the two reduced numerators, c|(D-1)(D-2), gcd(c,Dt)=1, and H>10^7, p>10^7, min(v,p-v)>200000, w,w'>=1862 are the inherited author-level exclusions. In particular E>100000, c/H<1/99999, t<=H, c<5 H^(2/3) (A83), and p<=H^2+3H+3 (A139). The two positive norm-one elements of [A83's mismatch theorem](defect-mismatch-agent83.md) are

    gamma = (z-tD rho + rho sqrt(tc))/w, rho=(Dz-y)/H,
    beta  = (H+2c+2D sqrt(tc))/H = (X+1)/(X-1).

At each odd q|H put h_q=v_q(H), x_q=R v_q(a)-tau_q, with tau_q A50's exact signed allocation. Put h_2*=max(0,v_2(H)-2); x_2=0 in the odd-numerator orientation and (R-1)h_2* in the even orientation, as in A83. For integers n>=1, k define the exact mismatch denominator

    N(n,k)=2^|n x_2-k h_2*| * product_(q odd | H) q^|n x_q-k h_q|.

**Theorem A (all ranks).** Gamma and beta are multiplicatively independent. In particular gamma^n beta^(-k) is never 1, for any n>=1 and any integer k. This eliminates the former possible half-integral-power equality at arbitrary rank, not just under the small-rank/large-defect hypotheses of A83.

**Theorem B (all ranks, arbitrary allocations).** Let J=log H. If H>=10^200, then for every integer pair 1<=n<=J, -1<=k/n<=R,

    N(n,k) > sqrt(t H)/(10^20 J^5).                         (A)

Moreover if N(n,k)<=sqrt(t H), then R<10^18 J^4 (the latter rank bound already holds when H>=10^180). In particular, if all odd-prime slopes x_q/h_q are equal and v_2(H)<=2, then

    H < 10^180.                                             (B)

Thus **every odd prime-power defect q^h, and every defect 2q^h or 4q^h, is now effectively finite in q,h,D,p AND R, with no rank cutoff**. The previously established rank-33/29 exclusions remain valid; (B) is a new absolute effective finiteness theorem, not a practical exhaustive exclusion of its enormous finite residual. The general mismatch inequality (A) also constrains genuinely nonproportional allocations, without bounding the number of primes in H.

## 2. Eliminate the half-integral-power equality without a rank bound

The affine congruence of [A26](affine-denominator-congruence-agent26.md), applied to either orientation, is

    Y/W = (-1)^R (3D-4) mod M,       M=a+b, c|M.            (1)

Here Y/W=y/w is a rational coordinate, with denominator coprime to M, since W is a power of a/gcd(a,2) (or the equivalent A19 normalization with gcd(a,4)); gcd(a,M)=1. Thus (1) holds modulo c in the localization at integers coprime to c. Also y/w=D m_*+c r_*, where gamma=m_*+r_* sqrt(tc).

Suppose gamma^n=beta^k. For v_2(H)>=3 the exact valuation comparison in A83 Section 3 already makes this impossible: the 2-slope is 0 or R-1, and equality at every odd prime would give w=1 in one orientation. For v_2(H)<=2 the odd slopes must be proportional, with 0<k/n<R-1 because both denominators exceed one. Reduce k/n to lowest terms. The root analysis in that section excludes every odd prime factor of n and every fourth root. For clarity, its key facts are: with K0=H/2^v2(H), exact valuations give K0=A0^n for an odd integer A0; a positive n-th root of beta has coefficient denominator A0 (or 2A0 in the half order). An odd-degree root forces the positive geometric sum L dividing both c and D up to the factor 2; L>2. An even-degree root forces 2t B^2=2 (or the impossible odd right side if v_2(H)=1). A fourth root then contradicts the linear coefficient or norm. These arguments use only local integrality, the norm and gcd(c,D)=1, not the subsequent rank estimates.

If n=1, beta^k has linear coefficient divisible by D in the localization away from D. Hence y/w=0 mod D, contradicting A26's D-unit congruence. The only remaining possibility is n=2, k odd, t=1, H=s^2 for some positive integer s, and

    gamma = ((D+sqrt(c))/s)^k,  c=D^2-s^2,  gcd(s,c)=1.    (2)

The constant coefficient of gamma modulo c is D^k/s^k, because every positive even power of sqrt(c) is divisible by c. Consequently y/w = D m_*+c r_* = D^(k+1)/s^k = s mod c, since k+1 is even and D^2=s^2 mod c. Combining with (1) yields the **new decisive congruence**

    c | (-1)^R (3D-4) - s.                                 (3)

If s<=D-2 then c>=4D-4, whereas both 3D-4-s and 3D-4+s are positive and strictly smaller than 4D-4. This contradicts (3). The only other case is s=D-1, c=2D-1. But c|(D-1)(D-2) implies c|3, by

    4(D-1)(D-2)-3=(2D-1)(2D-5),

impossible for D>=3. Thus there is no half-integral equality at any rank. This replaces the rank-dependent final step in A83's equality obstruction. Positivity also eliminates a relation with n=0 unless k=0, since beta>1. Theorem A follows.

## 3. Preliminary polynomial bound for a single isolated rank

This is only a bootstrap bound; no new use of a large finite search is made. Set L=log p, J=log H. A139's reconstruction gives p<2H^2, so L<3J. Also H<p^2 (since c<p and E<p), and p,H>10^7, so L,J>16 and J<2L.

Let h_K be the ordinary class number and T the logarithm of the generator of the totally positive norm-one unit group of K. The nonsquare result of [A60](field-log-rank-agent60.md) ensures K is real quadratic. Its discriminant Delta is at most 4tc<8H, because c<D^2 and D^2t=H+c<2H. The real quadratic class-number formula, with the elementary bound L(1,chi_Delta)<=log Delta+2 (A60 Section 9), gives

    h_K T <= sqrt(Delta)(log Delta+2) < 4 sqrt(H) J.

Here T>0.9 and h_K>=1; hence T<4 sqrt(H)J and h_K<5 sqrt(H)J. A60's all-numerator isolated-rank theorem states, with

    A=4*10^14 T(T+2h_K L)(T+(2h_K+16)L)/L,

that R<max(L,4A log(400A)). Both parentheses are less than 40 sqrt(H) J^2, so A<3*10^18 H^(3/2) J^5 < H^6. The last inequality follows at J=16 and thereafter by comparing logarithmic derivatives. It follows that

    R < H^8.                                                (4)

In particular 1+log(nR)<9J whenever 1<=n<=J. This bootstrap uses only A60's general rank theorem, not its fixed-numerator special cases.

## 4. A new small-height logarithmic form with exact mismatch denominator

Write U=4(pl+v)-m(p+2v) and V=4-m(p+2). The scalar gives U^2-EV^2=-D^2P^2(E-1). A50 and A83 give the following exact norm-one decomposition:

    alpha = lambda_v/p,
    lambda_v=p-2+2(p-1)(1+X)/(v-1),
    Z=(U-VX)/(D P(1+X)),    gamma=Z alpha^R.

All three quantities alpha,Z,gamma are positive, with alpha>1. With b0=log beta=2 asinh sqrt(c/H), the inherited real estimates are

    0<log alpha<b0,
    -5b0/4 < log gamma < (R+1/4)b0,
    b0 < 2 sqrt(c/H).

Set x=sqrt(c/H). For the n,k of Theorem B let eta=gamma^n beta^(-k), N=N(n,k). By A83's exact coefficient extraction, N eta belongs to the integer or half-integer quadratic order. Its norm is N^2. Theorem A gives eta!=1. Its real size satisfies

    |log eta| < 2n(R+2)x.                                   (5)

Because the two conjugates of eta are positive reciprocals, its absolute logarithmic Weil height obeys

    h(eta) <= log N + |log eta|/2 < log N+n(R+2)x.           (6)

Indeed N eta is integral, so eta satisfies an integral quadratic polynomial with leading coefficient N^2; its primitive minimal polynomial has leading coefficient at most N^2. The conjugates contribute |log eta| in total. This height bound is the key new point: it uses the exact signed mismatch N, not the unreduced generator denominator to power R.

We give an elementary nonzero approximation. Put

    Q=1+4E(p+1)/p^2, sigma=sign U,
    Zinf=((p+2)X/p + sigma sqrt(Q))/(1+X).

The identity

    U^2=D^2 P^2 Q-8ED(p+2)P/p+16E

shows |U/P-sigma D sqrt(Q)|<5E/P by rationalization (the denominator is at least 2D). Here E>100000, E<p/3, and sqrt(Q)<3/2; hence Zinf>0.99 and

    0 < |Z/Zinf-1| < 8 p^(1/2-R).                          (7)

For the upper bound, the absolute difference is at most (5E+4X)/(DP(1+X)) and D>=3. For nonvanishing, equality would give U=sigma D P sqrt(Q)+4X. Squaring and comparing the displayed U identity forces sigma X sqrt(Q)=-E(p+2)/p; squaring again gives Q=E(p+2)^2/p^2, contradicting E>1.

The bases alpha, beta, eta/Zinf^n lie in the real field K(sqrt(Q)) of degree at most four. The elementary quadratic polynomials

    a p alpha^2 - 2(ap+2b)alpha + a p=0,
    H beta^2 - 2(H+2c)beta + H=0

and log alpha,log beta<b0<1 give h(alpha),h(beta)<L+1/2. For Zinf use h(X)<L, h((p+2)/p)<L+1, h(sqrt(Q))<(3L+log 3)/2 (numerator of Q in the unreduced form is <3p^3). The sum/product height inequalities give h(Zinf)<6L. Combining with (6),

    h(eta/Zinf^n)<log N+n(6L+(R+2)x).

The new multiplicative linear form is

    Lambda=alpha^(-nR) beta^k (eta/Zinf^n)-1=(Z/Zinf)^n-1.

By (7), n<=J<2L and R>=2, the positive ratio is not one and 0<|Lambda|<16 n p^(1/2-R). The latter uses n*8p^(1/2-R)<1/2 and the binomial bound |(1+z)^n-1|<=2n|z| in that range.

Apply Matveev's real-field multiplicative linear-form bound, in the same form as A60 Section 4 (Bugeaud–Mignotte–Siksek, Ann. of Math. 163 (2006), Theorem 9.4). In degree <=4 with <=3 bases its coefficient is <6*10^12. Admissible modified heights are

    5L, 5L, 4[log N+n(6L+(R+2)x)];

each dominates degree times the corresponding absolute height and the absolute real logarithm. Omit a base if it is one or its exponent zero; the same larger bound applies. The maximum absolute exponent is nR. Comparing upper and lower bounds on |Lambda| and using log(16n)<L gives

    R < 2+6*10^14 L [log N+n(6L+(R+2)x)] (1+log(nR)).     (8)

Unlike a fixed-field or fixed-numerator argument, (8) holds for every defect shape and rank; it uses the **exact** mismatch of the two coupled S-unit valuations.

## 5. Absorb the rank term and derive absolute defect dispersion

Assume N<=sqrt(tH), since otherwise (A) is immediate. As t<=H, log N<=J. From (4), L<3J, n<=J and (8),

    R < 2+4*10^17 J^4+2*10^16 J^3 (R+2)x.                 (9)

A83's cubic size bound gives x<sqrt(5) H^(-1/6). For H>=10^180, the coefficient of R on the right is <1/4: J^3 exp(-J/6) decreases for J>18, and at the lower endpoint J<420 and H^(1/6)=10^30. Hence (9) yields

    R < 10^18 J^4.                                         (10)

When v_2(H)<=2 and odd slopes are proportional, choose their reduced denominator n and numerator k. Then N=1 and n divides every odd h_q, so n<=log H/log 3<J. The inherited A83 proportional rank barrier 2R+1/2>(4/25)H^(1/6) applies. For H>=10^180, this contradicts (10): H^(1/6)/J^4 increases for J>24, and at the endpoint 0.08*10^30-1/4 > 10^18*420^4. This proves (B), including all odd prime-power defects and their two small even multiples. Rank and p are bounded effectively by (4) and A139, for example R<10^1440, p<2*10^360; these deliberately loose finite bounds are not claims of a completed census.

For general allocations assume H>=10^200. From (5) and (10),

    |log eta| < 3*10^18 J^5 x < 1.

The second inequality follows from J^5 exp(-J/6) decreasing for J>30; at H=10^200 use J<500, H^(1/6)>10^33, sqrt(5)<3. Since eta!=1, the linear coefficient of N eta in the integer or half-integer order has magnitude >=1/2. Therefore

    sqrt(tc)/(2N) <= sinh |log eta| < 2|log eta|
                  < 6*10^18 J^5 sqrt(c/H).

This implies N>sqrt(tH)/(12*10^18 J^5), stronger than (A). All estimates are analytic; none assumes that a modular census found no examples.

## 6. Consequences and remaining frontier

The all-rank exact equality obstruction is independent of the Matveev argument and removes the last previously untreated multiplicative-dependence resonance. For very large H, (A) says that even a nonzero near-proportional signed allocation has to have large total mismatch: for example no N<=H^(1/4) is possible for H>=10^200, for any admissible denominator n<=log H. Both this and (B) are restrictions on unbounded-rank profiles, not an extrapolation from small ranks.

This gives effective absolute finiteness for the proportional class, a different result from A60's finiteness at each fixed numerator or fixed field, A139's bounded-defect census, and A83's lower rank barrier. The enormous finite residual H<10^180 in that class has NOT been exhausted. Arbitrary genuinely dispersed allocations remain unbounded by this method. The proof uses A102/A26/A50/A60/A83/A139 author-level dependencies; independent mathematical review and scoped external priority remain pending. A companion Lean source is linked in the dossier for the elementary square-gap and numerical endpoint arithmetic; the logarithmic heights, local quadratic-order arguments and Matveev theorem are ordinary mathematics, not an end-to-end Lean proof.
