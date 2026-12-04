# Conjugate-pole quotient positivity and sharper fixed-prefix cutoffs

Agent 10, 2026-12-04, #1303. This is an analytic strengthening of the auxiliary fixed-total prefix TN theorem, not a proof of unrestricted central or mixed q-SGS positivity. It builds on the direct disjoint path formula of [Agent 2](fixed-prefix-dual-agent2.md), blob 92e55379bd13b2cad21992d472b135873ccaa9a3, the [chain degree theorem](prefix-degree-chains-agent34.md), blob e6d08504561c4911191137fb39397d9829d91148, the [relative-height absorption](prefix-large-total-agent34.md), blob 334573afbd08fa792f9218c984745ae72737ee4f, and the [variance bound](prefix-variance-cutoff-agent10.md), blob c73d605c5e63d948d1a542ffffedf9eec121b531. No repeated minor census is required.

## Theorem

For a feasible minor of the fixed-total prefix matrix B_n, write H=max h_i, S=sum h_i, J=sum j_i, Delta=S-J, J2=sum binom(j_i,2), and K=max(0,Delta+2smax-2), where smax is the diagonal-chain maximum from Agent 34. Then the entire minor belongs to Z_{>=0}[r], q=1+r, in any of the following regimes:

* H>=10 and n>=68H/25+13.
* H>=60 and 20 Delta<=9S.
* H>=221 and 25 Delta<=12S.

The earlier sufficient conditions and the complementary theorem still apply independently. Together with [displacement-20 positivity](prefix-displacement20-agent10.md), blob 941630cfdd221f87511d68759d2f1df4c8c47d6c, any counterexample at displacement Delta<=d has d>=21, H<max(60,20d/9), and n<68H/25+13. In particular for d>=27, n<(272/45)d+13, compared with the old bound (417/125)(3d+2). The new bounds are uniform in order and all gaps.

There is also a rational row-specific criterion below, and a stronger general quotient lemma allowing exact cyclotomic cancellation before the low-degree test. The high-degree polynomial-part theorem remains unchanged. This distinction is essential because the proper fractions need only cancel in the entire minor.

## 1. Quotient lemma retaining the conjugate-pole signs

Call A a positive centered root-product sum if it is a nonnegative linear combination of products of q^e (e a nonnegative integer), q+1, and quadratics q^2-2c q+1 with -1<=c<1, with every product having the same reciprocal center alpha. Require A nonzero. Each such A has nonnegative coefficients at q=1+r, and A(1)>0. Every symmetric nonnegative ordinary-q polynomial is of this class: pair monomials about alpha to obtain q^e(1+q^d), whose nonzero roots lie on the unit circle. The class also includes arbitrary products of cyclotomic factors other than Phi_1.

Let D be a real monic polynomial whose roots zeta, with multiplicities, all satisfy |zeta|=1 and zeta!=1. Put beta=deg(D)/2, mu=alpha-beta, Z=1/(1-zeta), V=sum |Z|^2, and choose any R>=max |Z|. The denominator-free case is immediate. Write
    qD'/D-beta = sum_(l>=1) b_l r^l.
The constant is zero by pairing conjugate roots. Since Re Z=1/2 and zeta Z=Z-1=-conj(Z), the EXACT coefficient identity is
    b_l = sum |Z|^2 (-Z)^(l-1).                              (1)
In particular b_1=V and b_2=-V/2. Using conjugate pairs, the following one-sided bounds hold:
    b_l <= V R^(l-1)                     (l=1 mod 4);
    b_2 < 0;
    b_l <= V (l-1)/2 R^(l-2)             (even l>=4);
    b_l <= V (l-1)(l-2)/8 R^(l-3)       (l=3 mod 4).           (2)
Indeed for Z=1/2+it, write m=l-1. For odd m, Re (it)^m=0 and the mean-value integral along [0,1/2]+it gives |Re Z^m|<=m R^(m-1)/2. For m=2 mod 4 the initial real value (it)^m is nonpositive and the first real derivative at it vanishes. The second-order integral remainder is at most m(m-1) R^(m-2)/8. All intermediate moduli are <=|Z|. For m=0 mod 4 use the absolute bound. This proves (2), even for real root -1.

For k>=2 write w=k-1. For every c0>0 the finite rational sufficient criterion for positivity of A(1+r)/D(1+r) through degree k is
    mu >= w+c0+sum_(l=1)^w max(b_l,0) (w/c0)^l.              (3)
For k=1 use mu>=0. For a closed form, choose any rational 0<lambda<1, set c0=Rw/lambda, and define
    a(lambda)=lambda/(1-lambda^4),
    b(lambda)=((lambda^2)(1+lambda^2)/(1-lambda^2)^2-lambda^2)/2,
    c(lambda)=lambda^3/8 [
       16 lambda^4(1+lambda^4)/(1-lambda^4)^3
       +12 lambda^4/(1-lambda^4)^2+2/(1-lambda^4)].
Then (2) and the geometric power sums imply the simpler sufficient criterion
    mu >= w(1+R/lambda)+(V/R)(a(lambda)+b(lambda)/R+c(lambda)/R^2).
                                                                  (4)
All coefficients through k are strict when (3) or (4) holds and k>=2.

Proof of (3): Put S_A=(qA'-alpha A)/(q-1). This is zero or a positive centered root-product sum of center alpha-1/2. The product rule proves it from the factors: monomials contribute zero, q+1 contributes 1/2, and a quadratic q^2-2c q+1 contributes q+1. Therefore this class is closed under the required centered derivative, unlike arbitrary reciprocal polynomials with negative q-coefficients. If F_i=[r^i]A/D, the exact recurrence is
    (i+1)F_(i+1)=(mu-i)F_i+[r^(i-1)]S_A/D
                         -sum_(l=1)^i b_l F_(i-l).
For i=0 the middle term is zero and F_1=mu F_0. Induct on k, simultaneously for all numerator sums of the class, and within k on i to prove i F_i>=c0 F_(i-1)>0 for 1<=i<=k. At i<=w the S_A term is nonnegative by the lower-degree induction: using the same c0, the right side of (3) is nondecreasing with w and drops by at least 2 when w drops by 2, whereas the center drops by only 1/2. Degrees 0 and 1 use their elementary base cases. If S_A=0 the term vanishes. From the preceding ratio bounds, F_(i-l)/F_i <= (w/c0)^l. Negative b_l can be discarded because F_(i-l)>0. Hence (3) gives the next ratio bound, completing the induction. To deduce (4), insert c0=Rw/lambda and sum (2): the l=1 mod 4 sum is lambda/(1-lambda^4), the even sum excluding l=2 gives b(lambda), and the l=3 mod 4 sum uses (4j+2)(4j+1)=16j^2+12j+2 and gives c(lambda). This proves the lemma without an analytic approximation to the signs.

## 2. Application with exact cyclotomic cancellation

For a direct path j->h use the notation of the pinned network. The path after q-factorial absorption is
    r^s q^E prod_(m=n-h+1)^(n+j)[m]_q prod_(u in U)[u]_q /
          ([j]!_q prod_(d in L)(1+q^d)).
The q-integer quotient in the numerator is a product of cyclotomic factors with nonnegative exponents. For each integer m>=2 its exponent is exactly
    A_m=floor((n+j)/m)-floor((n-h)/m)-floor(j/m)
             +#{u in U:m divides u}.
The denominator exponent is
    D_m=#{d in L:m divides 2d but m does not divide d}.
Cancel the common factors before applying (3) or (4). The remaining numerator is in the centered root-product class, even if its ordinary-q coefficients are not all positive, and the remaining denominator has exponent (D_m-A_m)_+. This also applies globally to a family, with exponents summed before taking positive parts. Its exact residual inverse-distance square sum is
    V=(1/12) sum_(m>=2) (D_m-A_m)_+ J_2(m),
    J_2(m)=m^2 prod_(prime p|m)(1-1/p^2).
To verify this identity without root approximation, for [m]_q the root formula (1) at l=1 equals the variance (m^2-1)/12 of the uniform distribution on 0,...,m-1, by logarithmic differentiation. Partition the roots by primitive order and apply Möbius inversion. The maximum inverse distance at primitive order m is 1/(2 sin(pi/m)). Thus one can use exact rational bounds for R and exact V, or compute the finitely many b_l directly by rational division of qD'/D. Cancellation leaves the center unchanged.

For the uniform estimates we do not need this additional cyclotomic cancellation. Use the already absorbed residual factors from the variance theorem. For a disjoint family with s vertical rises, that theorem gives
    4V <= Q0+H^2 s <= (4/27)(H+2)^2 S+H^2 s,
    Q0=sum_i max_(j_i<=d<=h_i) d^2 min(h_i-j_i,h_i+1-d),
    mu >= n(2S-Delta+s)/2+J2.                                 (5)
For H>=10, R=8H/25 bounds every pole inverse distance by the sine inequality in the complementary theorem (blob 60100a7839398972701f1fb36ee668b7338f0b70). H>=10 is used only for the simplified constants.

Only families with s<=K affect degrees <=K. For k=K-s>=2 put w=k-1. A new fully rational row-specific sufficient test for the WHOLE minor is, for each integer 0<=s<=min(smax,K-2), choose any lambda in (0,1) and test
    n(2S-Delta+s)/2+J2 >= w(1+R/lambda)
             +(Q0+H^2 s)/(4R) (a+b/R+c/R^2).                 (6)
For fixed lambda and R both sides are affine in s, so only the two endpoints are needed if using one lambda. A finite list of lambda values can certify intervals by exact linear inequalities. The earlier variance criterion (I) remains an alternative, including for small H. The lower-degree k<=1 families satisfy the elementary quotient lemma by the positive center in (5).

For all coefficients >=K+1, use the ORIGINAL polynomial-part projection from the pinned proof, with its original residual factors, not the cyclotomic reduced denominator. Its high-degree bound ell>=Delta+2smax-1 is unconditional. The actual Taylor coefficients of all families through K and the polynomial-part coefficients of their total sum above K prove full polynomial TN. We do not interchange polynomial parts and Taylor coefficients for separate families.

## 3. Uniform rank and displacement bounds

Throughout H>=10, w<=3Delta-s, R=8H/25 and 4V<=4(H+2)^2 S/27+H^2 s. With lambda=4/5 the three constants in (4) are bounded by 34/25,15/4,4 respectively. Thus a+b/R+c/R^2 <=34/25+12/H+40/H^2, and
    (1+2/H)^2 (34/25+12/H+40/H^2)
      <= (1+22/(5H))(34/25+12/H+40/H^2)
      <= 34/25+30/H.
Inserting these bounds into (4) and using H>=10 yields
    threshold <= (6H/5+3) Delta+(4H/25+7/2) S
                                  +(53H/80+23/2) s.          (7)
For example the coefficient of S before rounding is at most (17/108)H+125/36; that of s before subtracting w's s contribution is at most (17/16)H+25/2. Let x=Delta/S and y=s/S. Divide (7) by S(2-x+y). For fixed y the result increases with x, so use x=1. It is then linear-fractional in y and has maximum at one of y=0,1. The endpoint y=0 gives 34H/25+13/2, and y=1 is no larger for H>=10. Therefore n>=68H/25+13 makes the center in (5) at least (7). This proves the first assertion.

With lambda=3/4 the constants are bounded by 11/10,52/25,17/10. Hence a+b/R+c/R^2 <=11/10+(13/2)/H+17/H^2, and multiplication by (1+2/H)^2 gives at most 11/10+17/H. Inserting in (4) gives
    threshold <= (32H/25+3) Delta+(13H/100+2) S
                                  +(7H/16+11/2) s.           (8)
The S coefficient before rounding is <=55H/432+425/216, and the s coefficient before subtracting w's s contribution is <=55H/64+13/2. For n>=H, the required margin between H(2-x+y)/2 and (8) divided by S is affine in x,y. On 0<=y<=x<=x0 it suffices to check (x,y)=(x0,0),(x0,x0), because increasing x with y fixed decreases the margin. At x0=9/20, H>=60, both exact margins are nonnegative (the tight one at H=60,y=x0 is 1/400). At x0=12/25,H>=221, both margins are positive. This proves the two near-diagonal assertions. The exceptional tiny H<=9 has Delta<=floor(H^2/4)<=20, so is covered by displacement-20. Infeasible minors vanish, isolated index zero factors, and all positive-index singleton minors are positive by the subset formula. Thus the counterexample cutoffs follow as claimed.

The bound is a strict extension in concrete cases not certified by the previous tests. For n=300, h=(99,100), j=(1,2), one has H=100, Delta=196, smax=195, K=584, Q0=300763. The old direct variance criterion (I) fails at s=0: its squared-margin difference is -2504536580. The old complementary criterion also fails, already before its square-root term (mu0-w(1+R_n)=-26250). The new rank theorem applies since 300>=285. This is a new all-degree certificate, not a finite numerical check of the minor.

## 4. Replay and scope

[Exact standard-library diagnostic](../sims/prefix_conjugate_poles_agent10.py) checks all constants and affine corner comparisons, computes b_l by exact rational power-series division for 1<=d<=150, 1<=l<=60 (9000 inequalities), and verifies the explicit new case. Local output: PASS exact phase bounds 9000 scalar corners 6; H=100,n=300,Delta=196,smax=195,K=584,Q0=300763,old_gap=-2504536580. These are diagnostics for the analytic proof, not a bounded-minor extrapolation. The finite rational criterion (3) and cyclotomic residual formula can be used without the rounded constants.

Unrestricted prefix polynomial TN remains unresolved, especially sparse high-displacement blocks with n near H. Even a complete prefix theorem would not alone settle overlapping total ranks or the full original A=0 divided Newton problem. Independent review and external priority pending; no verified original count change.
