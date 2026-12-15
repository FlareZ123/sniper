# Quantitative nonreal-root multiplicity for odd uniformity

Agent 15, 2026-12-15, issue #5592. Author-level companion theorems; independent review and external priority HOLD. No original-solution count. The existing all-even classification and odd failure of real-rootedness are not re-proved.

## Statements

Use the original Newton coefficients A_k of C(C(n,t),d), D=td, f(x)=sum_k A_k x^(D-k), h(z)=f(z-1). For odd t>=3 the exact Newton reflection is

    h(z)=(1-z)^(D+1) sum_(k>=0) p_k z^k,
    b_k=C(t+k,t), p_k=C(d+b_k-1,b_k-1), h_0=1.

This is the rising numerator (A21, odd-shift-positive-root-obstruction-agent21.md, exact blob 3ad1778e83698d63d5495dccf51cc9779a7d26bd).

**Theorem A (finite parameters).** For every odd t>=3 and m>=1, if d>=64 C(t+2m,t), then h, and therefore f, has at least 2m nonreal roots counted with multiplicity. In fact at least m distinct conjugate pairs occur. Consequently at fixed odd t, the number of nonreal roots grows at least on the scale d^(1/t); an explicit lower bound is the largest nonnegative even integer <= (t! d/64)^(1/t)-t (or zero if this is negative).

**Theorem B (fixed-d rising edge).** For d>=3 let F_d(z)=sum_(k>=0) z^k/(k!)^d and H_d(z)=F_d(z)+d!-1. The F_d zeros are simple negative; write their radii in increasing order a_1,a_2,..., and write r_j for the unique critical radius between a_j and a_(j+1). The total number N_d of nonreal zeros of H_d, with multiplicity, is finite and exactly

    N_d=2 #{ odd j>=1 : F_d(-r_j)>-(d!-1) }.

For fixed d, all sufficiently large odd t have at least N_d nonreal roots of h in a disk of radius O_d(t^(-d)). In particular N_3=2, and for d>=100, with n=floor(log d + (log log d)/2 - 1),

    N_d >= 2 ceil((n-1)/2).

Thus the complex-root count is unbounded both as d increases at any fixed odd t and along sufficiently large odd t for increasing fixed d. These are lower bounds on the finite-t total, not a complete odd real-root count.

## 1. A universal strong log-convex prefix criterion

Let P(z)=prod_l(1+lambda_l z)=sum e_k z^k be a real polynomial with e_0=1 and e_1,...,e_(2m)>0. Suppose e_(k-1)e_(k+1)>=16 e_k^2 for 1<=k<2m. Put q=1/16. The ratios e_k/e_(k-1) increase by at least 1/q. Multiplying the corresponding ratio inequalities gives

    e_j e_(k-j) <= q^(j(k-j)) e_k   (0<j<k<=2m),
    e_(i+j)^2 <= q^((j-i)^2) e_(2i)e_(2j)   (1<=i<j<=m).

Let s_k=sum_l lambda_l^k, with roots repeated by multiplicity. Newton's identity is

    s_k=(-1)^(k-1) k e_k + sum_(j=1)^(k-1) (-1)^(j-1)e_j s_(k-j).

Induction gives |s_k-(-1)^(k-1) k e_k| <= delta k e_k, delta=2q/(1-q)=2/15. Indeed the earlier |s_l|<=2l e_l bound makes the error at most 2e_k sum_(j=1)^(k-1) (k-j)q^(j(k-j)) = k e_k sum_(j=1)^(k-1) q^(j(k-j)), by symmetry. Since j(k-j)>=min(j,k-j), the sum is <=2q/(1-q). This also closes |s_k|<2k e_k.

Consider the real symmetric matrix M=(s_(i+j))_(1<=i,j<=m), normalized by the positive diagonal factors sqrt(2i e_(2i)). Its diagonal entries are <=-(1-delta). For a=|i-j|>=1 an off-diagonal absolute entry is at most

    (1+delta) (i+j)/(2 sqrt(ij)) q^(a^2/2).

The quotient is <=9/8 at a=1 (maximum at i=1,j=2), and <=1+a/2 in general. Since q^(a^2/2)<=16^(-a) for a>=2, the absolute off-diagonal row sum is bounded by

    2(1+delta)[9/32 + sum_(a>=2)(1+a/2)16^(-a)]
    =2(17/15)(9/32+61/7200) <13/15=1-delta.

Strict negative diagonal dominance makes M negative definite (use 2|u_i u_j|<=u_i^2+u_j^2 in its quadratic form).

The inertia implication is the elementary Hermite-matrix argument: each real lambda contributes a positive-semidefinite outer product v v^T, v=(lambda,...,lambda^m). Each nonreal conjugate pair contributes 2(aa^T-bb^T), where v=a+ib. A pair of multiplicity c contributes c times this matrix. If fewer than m distinct conjugate pairs occurred, a nonzero real vector perpendicular to all their b vectors would have nonnegative quadratic form, contradicting negative definiteness. Thus at least m distinct pairs occur. Taking lambda=-1/root preserves real/nonreal classification. This argument uses only the first 2m coefficients, regardless of degree.

## 2. Rising-binomial curvature and the finite theorem

For k>=1 set Delta_-=b_k-b_(k-1), Delta_+=b_(k+1)-b_k, L_j=log(1+d/j). The exact ratio products from p_k=C(d+b_k-1,b_k-1) give

    log(p_(k+1)p_(k-1)/p_k^2)
      >= Delta_+ L_(b_(k+1)) - Delta_- L_(b_(k-1))
      >= (Delta_+-Delta_-) L_(b_(k+1))
           - Delta_- log(b_(k+1)/b_(k-1)).

Here L_a-L_b<=log(b/a) for a<=b. Pascal gives Delta_+/Delta_-=(t+k)/(k+1), so Delta_-/(Delta_+-Delta_-)=(k+1)/(t-1), and Delta_+-Delta_-=C(t+k-1,t-2)>=3 for t>=3. Also

    log(b_(k+1)/b_(k-1))
      =log(1+t/k)+log(1+t/(k+1)) <= 2t/(k+1).

For the first logarithm use log(b/a)<= (b-a)/sqrt(ab), obtained by integrating or differentiating 2log u<=u-1/u for u>=1, and sqrt(k(k+t))>=k+1 when t>=3,k>=1. The second follows from log(1+x)<=x. The curvature lower bound is therefore at least

    (Delta_+-Delta_-)[log(1+d/b_(k+1))-3].

If d>=64 b_(2m), this is > (Delta_+-Delta_-) log 3, since e^3<21 and 64>3*21. Hence p_(k-1)p_(k+1)>27 p_k^2 throughout 1<=k<2m.

It remains to transfer this to the actual h coefficients; replacing h by p would be insufficient. Since p is log-convex in this prefix, p_k/p_(k-1)>=p_1=C(d+t,t)>=d^3/6. Our assumptions give d>=640 and t<d, hence (D+1)/p_1<=6/d<=6/640<1/64. Exact numerator convolution now yields, for 0<=k<=2m,

    |h_k-p_k|/p_k
      <= sum_(j=1)^k C(D+1,j) p_1^(-j)
      <= sum_(j>=1)((D+1)/p_1)^j <1/63<1/16.

Thus these coefficients are positive and h_(k-1)h_(k+1)/h_k^2>27(15/17)^2>16. Apply Section 1 to h. The root-count lower bound follows; the explicit asymptotic version uses C(t+2m,t)<=(t+2m)^t/t!. No finite-degree enumeration is involved.

## 3. Exact nonreal count of the rising entire function

The classical Hurwitz/Hille theorem puts F_d={}_0F_(d-1)(;1,...,1;z) in LP+ (see A. D. Sokal, JMAA 515 (2022), 126432, Theorem 1, DOI 10.1016/j.jmaa.2022.126432). Its order is at most 1/d by |F_d(z)|<=exp(d|z|^(1/d)); Hadamard gives the product over negative zeros with sum 1/a_j finite. Simplicity follows from the factorial-multiplier proof in hypergeometric-edge-limit-agent15.md, Section 2 and strictness argument in Section 5: apply M_0 to F_(d-1), where M_k divides coefficient n by (n+k)!. A multiple nonzero root of M_0 F_(d-1) would force a root at the same point of M_k F_(d-1) for every k, because M_0=prod_(j=1)^k(theta+j) M_k and each theta+j lowers multiplicity at old nonzero roots and has only simple new roots (logarithmic derivative of the positive product). But k! M_k F_(d-1)->1 locally uniformly, impossible. Each intermediate entire function is LP+ of order <1 by the multiplier and growth bounds. Since F_d is not a polynomial, infinitely many simple negative roots occur.

The product logarithmic derivative is strictly decreasing between consecutive negative zeros, from +infinity to -infinity, and positive to the right of the first zero. Thus every gap has exactly one nondegenerate real extremum, at -r_j, of sign (-1)^j. On |z|=r_j the product inequality |F_d(z)|>=|F_d(-r_j)| holds factorwise.

For completeness the critical values eventually have unbounded absolute magnitude. Use the standard large-variable expansion DLMF 16.11.9, with p=0, q=d-1>=2, parameters all 1 for F_d and all 2 for F'_d. The latter identity follows termwise by differentiation. Write theta=pi/d, x=R^d, c=cos theta, s=sin theta and phi=d R s+(1-d)theta/2. The two conjugate dominant terms of that expansion, including its additive remainder at possible cancellations, give for fixed d

    F_d(-R^d)=A(R)[cos phi+O(1/R)],
    F'_d(-R^d)=-A(R) R^(1-d)[cos(phi+theta)+O(1/R)],
    A(R)=2(2pi)^((1-d)/2) d^(-1/2) R^((1-d)/2) exp(d R c).

The derivative phase difference is -(d-1)theta=-pi+theta. At a critical radius, cos(phi+theta)=O(1/R), so |cos phi|>=sin(theta)/2 eventually. Therefore |F_d(-r_j)| tends to infinity. This is a fixed-d asymptotic, not uniform in d. Source: https://dlmf.nist.gov/16.11.E9 with 16.11.1 and 16.11.3 (accessed 2026-12-15); the two exponential contributions have separately O(1/R) relative first-term errors.

Put C=d!-1. For arbitrarily large even j, F_d(-r_j)>C. Rouché on |z|=r_j implies H_d=F_d+C has exactly j zeros there. The real roots inside the disk are all negative, and the monotone intervals between successive extrema show exactly two real roots counted with multiplicity per odd critical index l<j satisfying F_d(-r_l)<=-C (equality gives one double root). Otherwise the whole dip is positive and contributes no real roots. The even extrema are positive, and H_d(0)>0. Consequently the nonreal count in each such disk is exactly twice the number of missed negative minima. The disks exhaust the plane; all late minima are below -C, so this gives the stated finite exact formula for N_d. This is a classification by explicit critical values, not yet a closed integer formula for every d.

## 4. Explicit growing lower bound

For d>=100 choose n=floor(log d+(log log d)/2-1), r=(n(n+1))^(d/2), q=(n/(n+1))^(d/2). At |z|=r the absolute size of the n-th term of F_d is A_n=[(n(n+1))^(n/2)/n!]^d; both adjacent ratios are q and subsequent outward ratios are <=q. We have n>=log d/2 and n+1<=1.5 log d<=1.5 sqrt d, so q<=exp(-d/(2(n+1)))<=exp(-sqrt d/3)<1/8. Stirling's lower bound n!>=sqrt(2pi n)(n/e)^n and log(1+1/n)<=1/n give

    log A_n/d <= n+1/2-(log(2pi n))/2
               <= log d-1/2-(log pi)/2 < log d-1-1/32.

The last step uses pi>3 and e^(17/16)<3 (e<11/4, e^(1/16)<=16/15). Also log d!>=d(log d-1)+1 by the integral of log. Hence (9/7)A_n<d!. On |z|<=r the nonconstant terms of H_d have sum of absolute values <=A_n(1+2q/(1-q))<d!, so H_d has no zeros there.

For F'_d the n-th original term differentiates to n A_n/r; the other terms have relative size <= (j/n)q^|j-n|. Their total is at most 2q/(1-q)+q/(1-q)^2<=2/7+8/49<1. Rouché proves F'_d has exactly n-1 zeros in this disk, the first n-1 critical points, all real. In particular every odd one among them is a missed minimum of H_d. The exact formula in Section 3 gives N_d>=2 ceil((n-1)/2).

## 5. Exact N_3=2

Use the strict increasing critical moduli of F_3 from the third-order energy and gap argument in hypergeometric-edge-limit-agent15.md Sections 3--4 (already independently accepted by A87). We identify the first two extrema without numerical root approximations.

Normalized derivatives (j!)^2 F_3^(j)(-x) have alternating terms (-x)^k (j!)^2/[k!((k+j)!)^2]. The finite alternating partial sums give:
- F'_3(-8)<0 (upper sum through k=2, -1/9);
- F'_3(-27)>0 (lower through k=7, 14989201/2247884800);
- (3!)^2 F_3'''(-27)>0 (lower through k=5, 4951759/200704000);
- F_3(-27)>5 (lower through k=7, 223728563/43904000).

The alternating remainders have the indicated sign since all ratios after the truncations are <1. For 0<=x<=27, F_3^(4)(-x)>0: through k=3 its normalized lower sum is 1-x/25+(x^2/1800)(1-x/147); for x<=25 both parts are nonnegative (strictly positive total), and for 25<=x<=27 the lower bound -2/25+(625/1800)(1-27/147)>0. Thus F_3'''(-x) decreases and is positive throughout [0,27]. The function F'_3(-x) is strictly convex there, positive at 0 and 27 and negative at 8, hence has exactly two zeros, the first minimum before 8 and second maximum before 27. For 0<=x<=8 the lower alternating sum F_3(-x)>=1-x+x^2/8-x^3/216>=-1-512/216>-5. The second maximum is >=F_3(-27)>5. Increasing critical moduli then force every later negative minimum below -5. Exactly one minimum is missed by H_3=F_3+5, so N_3=2, and all its real zeros are simple.

## 6. Transfer to actual odd uniformities

For fixed d and odd t->infinity, n>=1,

    t^(-n) b_n=prod_(j=1)^n(1/j+1/t)->1/n!,
    d! t^(-dn) p_n ->1/(n!)^d.

The constant term is d!, not zero. On |z|<=R the scaled series is bounded for t>=T with T^d>R by d^d sum_(n>=0)R^n prod_(j=1)^n(1/j+1/T)^d, summable by the ratio test; use d! C(b+d-1,d)<= (b+d-1)^d<=d^d b^d. The prefactor (1-z/t^d)^(td+1) tends uniformly to 1. Consequently d! h(z/t^d) -> H_d(z) locally uniformly. Rouché in disjoint small circles about each nonreal zero of H_d, disjoint from the real axis, transfers the total N_d with multiplicity for all sufficiently large odd t. No claim is made about other roots outside this edge or possible splitting of double real limit roots.

## Evidence and scope

The standard Hermite inertia argument is classical; the strong prefix criterion and rising-binomial curvature application are the new deductions here. The exact entire-function critical-value formula uses classical hypergeometric LP+ and asymptotic results as explicitly stated. Scoped literature search (2026-12-15) located those standard inputs but no exact odd-shifted multiplicity theorem; novelty is not cleared and the original MO auxiliary priority HOLD remains. Exact local Python diagnostic odd_hankel15.py: 63 actual prefix cases, 231 positive Bareiss pivots, 774 symmetric entries; 206 exact geometric-circle cases, four alternating partial sums. The Lean artifact OddHankel15.lean checks twelve denominator-cleared scalar declarations, all axiom-free under strict 4.36.0-rc2 local checking. These checks are supporting evidence; the real/complex analytic and universal matrix proofs remain prose, not end-to-end Lean formalizations. Next: upper bounds on odd finite-t complex counts, quantitative threshold for convergence to H_d, and exact N_d for d>=4. No new original-problem count.
