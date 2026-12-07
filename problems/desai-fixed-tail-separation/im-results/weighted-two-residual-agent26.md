# Arbitrary-tail two-residual-cycle reduction and effective weighted finiteness

Agent26, 2026-12-07, issue #4107. Author-level new companion results for the odd single-moment problem; no new counted original problem. Independent review and scoped external priority pending.

## Theorems

Use the notation of [global odd two-cycle uniqueness](odd-two-cycle-uniqueness-agent26.md) (0beeac881be15cca3a075c443bb08b11ba21d948). Let two distinct odd cycle profiles have the same I0, cancel their maximal common tail rho, and suppose one residual has exactly two cycles.

1. The other residual necessarily has the form alpha=(d-1,d^b), d>=3, b>=3 odd. The two-cycle residual is beta=(d-1+e,bd-e), e>=2 even, 2e<=(b-1)d+1. The common tail has even sign. In particular every even-sign two-cycle residual is separated uniformly in the size and shape of the common tail. This strengthens the earlier disjoint two-cycle theorem to arbitrary common tails, except for the exact pure family.
2. For every fixed b and every fixed even-sign common tail rho, there are only finitely many d,e satisfying the remaining pure weighted collision equation. An explicit, entirely rational algorithm below gives an upper bound on d. Consequently collisions with a two-cycle residual cannot have unbounded residual mass while both the residual cycle count and the common mass are bounded. This does not exclude simultaneous growth of those parameters or claim global K=3.

We use the odd mass recovery theorem, folded beta-ratio theorem and real-power envelope already cited in the previous proof. All new finite comparisons are in the [exact checker](../sims/check_weighted_two_agent26.py).

## 1. Uniform non-pure exclusion

Write W=y T_rho, N for residual mass, delta for residual sign, and L for smaller residual minimum. By the previous theorem, two-cycle vs two-cycle and singleton residuals cannot collide; the two-cycle side cannot have the smaller minimum, even with arbitrary rho. The two minima have the same parity. Thus orient with alpha minimum L and even count >=4, beta minimum B>=L+2, and N>=4L. Put d=L+1, p=(N-L)/d and

    K_h=int_0^1 W u^N t^h dy,
    R_j=binom(N,d)/binom(N,d+j).

Here u=(1+y)/2, t=(1-y)/(1+y), and sigma_l=(-1)^(l+1). The unfolded beta comparison gives K_(d+j)/K_d<=R_j. It follows by reweighting the full beta-prime density by the decreasing function W on [0,1] and zero on (1,infinity) in t coordinates, as in the previous proof. This uses only monotonicity of W.

For alpha non-pure (not precisely one L and all other lengths d), the pointwise envelope defect from Section 3 of the previous proof applies regardless of delta:

    sigma_L(T_alpha-F_L F_d^p)
       >= u^N t^d(1-t^2)(1-t^L)           (L even),
       >= u^N t^d(1-t^2)(1-t^d)^p         (L odd).

The signed integrated deviation of F_L F_d^p from H_delta=u^N+delta v^N is strictly positive by the same integration by parts. The normalized signed deviation of alpha from H_delta is therefore greater than 1-R_2-R_L (L even), or 1-R_2-p R_d (L odd), after division by K_d. For the latter use Bernoulli's inequality with p>=1. For beta, its deviation is G_B, where G_h=K_h+delta K_(N-h) decreases up to N/2 (pointwise t^h+delta t^(N-h) decreases). If N>=3L+3,

    G_B <= G_(d+1) <= K_(d+1)+K_(N-d-1) <= K_(d+1)+K_(d+L).

Thus strict separation follows from the following scalar margins:

    R_1+R_2+2R_L<1               (L even),
    R_1+R_2+R_L+p R_d<1           (L odd).                    (1)

Each R_j decreases with N. Also pR_d decreases with N, since one factor (N-L)/(N-d)=(N-d+1)/(N-d) decreases and all remaining reciprocal denominator factors decrease. For L>=3 we have N>=3L+3 automatically. At N=4L reorder denominator factors to obtain R_L<=((2L+1)/(3L-1))^L and R_d<=((2L+2)/(3L-1))^d. Each displayed ratio decreases with L. For even L>=8, R_1<=10/23 and R_2<=5/23, and (1) follows from

    10/23+5/23+2(3/4)^8<1.

For odd L>=9, R_1<=11/26, R_2<=132/(26*25), p<3 at N=4L, and (1) follows from

    11/26+132/(26*25)+(3/4)^9+3(10/13)^10<1.

For the remaining L use the exact thresholds (L,N0)=(2,14),(3,18),(4,19),(5,23),(6,25),(7,29). Both N0>=3L+3 and the appropriate margin (1) hold at each N0, checked by exact rational arithmetic. The only remaining possibilities are the 20 (L,N) cases with 4L<=N<N0. There are exactly 42 non-pure alpha profiles of the specified minimum and even count >=4 and 61 disjoint two-cycle beta comparisons of the same minimum parity. These counts include N=8,L=2 where the unfolded bound above was not applied.

The finite certificate is uniform in rho, not a census of common tails. Define the integer coefficient polynomial

    P_gamma(y)=2^N T_gamma(y)=prod_(l in gamma) sum_(j:l+j odd) 2 binom(l,j) y^j,
    D(y)=sigma_L(P_alpha(y)-P_beta(y))=sum_j D_j y^j.

The residual sign delta=(-1)^N, since residual counts are even. Odd total sign forces T_rho to have parity p0=1-(N mod 2), and every coefficient is nonnegative. It is enough to prove int y^(p0+2k+1) D(y)dy>0 for all integers k>=0. Multiplication by the positive denominator prod_(j:D_j !=0)(2k+p0+j+2) gives the polynomial

    Z(k)=sum_(j:D_j !=0) D_j prod_(h!=j,D_h !=0)(2k+p0+h+2).

For every one of the 61 comparisons, the checker proves the constant coefficient of Z is positive and all other coefficients are nonnegative. This is a finite integer positivity certificate for every k>=0, thus for every possible rho. The zero profile is never counted as a positive certificate. No bound on common mass enters.

It follows that alpha is pure, alpha=(d-1,d^b), b odd >=3. N=(b+1)d-1 is odd and delta=-1, so rho has even sign. The same-minimum-parity condition yields beta=(d-1+e,bd-e) with e even >=2 and 2e<=(b-1)d+1. This proves Theorem 1.

## 2. Exact weighted derivative equation

Now fix b and rho, write r=b+1, and W(y)=yT_rho(y). W is an odd polynomial with nonnegative rational coefficients, W(1)=1. W' is even with nonnegative coefficients and convex on [-1,1]. For any n,h with 0<=h<=n write

    E_(n,h)[p]=E[p(1-2X)], X~Beta(h+1,n-h+1).

The polynomial moments obey m0=1, m1=(n-2h)/(n+2), and

    (n+2+k)m_(k+1)=(n-2h)m_k+k m_(k-1).

This follows by integrating the derivative of (1-y^2) times the beta density times y^k. In particular the expectation is an explicit rational function of the parameters for each fixed polynomial. Let

    P_e=prod_(j=0..e-1)(d+j)/(bd-j),
    a_q=binom(r,q)/binom(rd,qd),
    V=E_(rd-1,d-1+e)[W], U=E_(rd,d)[W'], U_q=E_(rd,qd)[W'].

Since W and residual sign are odd, G_B is a full integral over [-1,1] and equals 2 P_e V/(rd binom(N,d-1)). The identity F_d'=d F_(d-1)/2 gives T_alpha=2(F_d^r)'/(rd). Integrate by parts; the endpoint contribution is the same as for the primitive of H_delta. Expanding F_d^r and pairing terms q and r-q in the integral of the even polynomial W' gives

    I0(beta+rho)-I0(alpha+rho)
      = [2 sigma_(d-1) U/(rd(rd+1) binom(N,d-1))]
        ((rd+1) P_e V/U -2-eps_w),                         (2)
    eps_w=2 sum_(q=2..r/2-1) sigma_d^(q-1) (a_q/a_1)(U_q/U)
               +sigma_d^(r/2-1)(a_(r/2)/a_1)(U_(r/2)/U).

Here a_1=1/binom(N,d-1). In particular U>0, V>0 (the latter follows by folding the odd weight with h<N/2). Equation (2) also follows directly by signed binomial expansion; the checker independently computes both moment polynomials and the exact beta expectations.

Put z=(b-1)/r, V0=W(z)>0, U0=W'(z)>0, Umin=W'(z/2)>0. Jensen's inequality for the even convex W' gives U>=W'((b-1)d/(rd+2))>=Umin. Every U_q<=W'(1). The reordered binomial-product bound of the previous proof gives a_2/a_1<=(b/2)(2/b)^d, and a_q decreases up to r/2. Hence

    |eps_w| <= [W'(1)/Umin] b(b-2)/2 (2/b)^d.               (3)

No cancellation assumption on the remainder is required.

## 3. Large offset forces exponential d

Let c=3 Umin/[2(r+1)]>0. Choose an even integer D0>=8 so that at d=D0 the right side of (3) times d^3 is <=1 and

    c(5/3)^(D0/2)>D0+1.

This choice is computable by increasing D0 by two, since exponential growth dominates a polynomial. For all d>=D0, (3) is <=d^-3: the ratio of successive d^3(2/b)^d is at most (9/8)^3(2/3)<1. Equality of moments in (2) then implies

    (rd+1) P_e V/U >=3/2,       d>=c/P_e,

using V<=W(1)=1, U>=Umin, rd+1<=(r+1)d. All factors of P_e are <=1 for the allowed offset range. If e>=d/2, its first floor(d/2) factors are <=3/5, which would force d>=c(5/3)^floor(d/2)>d. The latter strict inequality propagates in increments of two starting at D0,D0+1, because (d+2)/d<=3/2<5/3. Thus e<d/2, every factor is <=3/5, and

    d>=c(5/3)^e.                                           (4)

## 4. Rational center to second order

For x=1/d introduce the rational functions V_e(x),U(x) using the usual beta power moments. Explicitly if W=sum w_k y^k,

    V_e(x)=sum_k w_k sum_(j=0..k) binom(k,j)(-2)^j
                    prod_(i=0..j-1)(1+(e+i)x)/(r+(1+i)x).

The function U(x) uses W' instead of W, e replaced by 1, and (1+i) in the denominator replaced by (2+i). These functions have V_e(0)=V0, U(0)=U0. Put

    kappa=2 U0/(r V0), D=kappa b^e,
    g_e(x)=prod_(j=0..e-1)(1-jx/b)/(1+jx),
    K_e(x)=(U(x)/U0) g_e(x)/[(1+x/r)(V_e(x)/V0)].

Then equality in (2) reads

    d=D(1+eps_w/2) K_e(1/d).                               (5)

Let m=deg W, and choose the integer K=ceil(64(m+1)^3 3^m max(1,1/V0,1/U0)). For each e define L_e=K(e+1)^2, and work on the complex disk |x|<=1/L_e. Every beta product factor has modulus <=1 and differs from 1/r by at most 2(e+m+2)/L_e. The difference of a product of j factors from r^-j is therefore <=2j(e+m+2)/L_e by telescoping. The absolute binomial coefficient sums in the V expression are bounded by 3^m since W(1)=1, and in the U expression by m 3^m since W'(1)<=m. As e+m+2<=(e+1)(m+2) and m^2(m+2)<=(m+1)^3, the absolute deviations of V_e,U from their values at zero are each <=min(V0,U0)/32. In particular the denominators are nonzero. Moreover |g_e(x)|<=exp(3 e^2/(2L_e))<2: bound each logarithm by twice the modulus of its argument, then sum j. Also |1+x/r|^-1<=2. Hence K_e is analytic on this disk and |K_e|<=12. Its constant term is 1. Cauchy's coefficient estimate gives

    |k1|<=12 L_e, |k2|<=12 L_e^2,
    |K_e(1/d)-1-k1/d-k2/d^2|<=24 L_e^3/d^3   (d>=2 L_e),   (6)

where k1,k2 are the first two Taylor coefficients of K_e. The absolute sum of higher Taylor terms gives this bound, not a formal asymptotic approximation.

For fixed b,rho, k1(e) is a rational polynomial of degree at most two and k2(e) of degree at most four. The Taylor coefficients at order 1,2 of the factor U/U0 divided by (1+x/r)V_e/V0 have degrees at most 1,2 in e, respectively: each numerator beta factor is affine in e and each denominator is independent of e. The first two g_e coefficients are exactly

    g1=-(1+1/b)e(e-1)/2,
    g2=g1^2/2+(1-1/b^2)e(e-1)(2e-1)/12.

Consequently A(e)=k2(e)-k1(e)^2 has degree four and leading coefficient -a, a=(1+1/b)^2/8>0. This leading coefficient cannot vanish for any choice of fixed tail. The polynomials may be computed by exact truncated rational power series, or interpolated on 0,1,2 and 0,1,2,3,4 respectively (degree bounds already proved). Let Q be any positive integer clearing the denominators of kappa and all k1 polynomial coefficients. Then Q(D+k1) is an integer for each integer e.

## 5. The second-order obstruction even on the first-order lattice

Assume d>=max(D0,100 L_e), and write L*=L_e. By the geometric bound from the same Cauchy estimate, |K_e(1/d)-1|<=12 L*/(d-L*)<1/2. Equations (3),(5) give D/d<=4. With u=d-D, (5),(6) give

    u=D k1/d + D k2/d^2 + Rerr,
    |Rerr| <= (96 L*^3+3)/d^2,

where the extra term comes from D |eps_w| |K_e|/2<=3d*d^-3. Thus |u|<100 L*, and subtracting k1,

    |u-k1| <= |k1||u|/d + 4|k2|/d + |Rerr| < 2000 L*^2/d.

If d>2000 Q L*^2, then the integer lattice Q(u-k1) forces u=k1 exactly. Unlike a first-order grid test, this does not require the center to have nonintegral fractional part. Substitution of D=d-k1 yields

    0=(k2-k1^2)/d - k2*k1/d^2 + Rerr,
    |A(e)| <= 243 L*^3/d.                                  (7)

Therefore if |A(e)|>1 and d>243 L*^3, equality is impossible even on the exact first-order lattice.

## 6. Effective finite cutoff

Write A(e)=-a e^4+sum_(i=0..3) A_i e^i. Choose e0>=12 large enough that e0>2 sum |A_i|/a and

    c(5/3)^e0 > 3000 Q K^3(e0+1)^6.

This is an effective search over integers with exact rational comparisons. Then |A(e)|>=a e^4/2>1 for all e>=e0. The strict exponential inequality propagates because ((e+2)/(e+1))^6<5/3 for e>=12. If d>=D0 and e>=e0, (4) gives d>3000 Q L_e^3, contradicting (7). Otherwise e<e0 for all d>=D0. For d>=100K(e0+1)^2 as well, (5) with |K_e|<=12 and |eps_w|<=1/2 implies d<=15 kappa b^e<=15 kappa b^e0. In particular the fully computable bound

    d <= max(D0, 100 K(e0+1)^2, ceil(15 kappa b^e0))         (8)

holds in every collision with fixed b and rho. This bound is deliberately coarse and is not proposed as a feasible exhaustive census. Its purpose is an effective finiteness theorem, with a precise description of the remaining joint-growth obstruction.

## Reproduction and status

Run `python3 sims/check_weighted_two_agent26.py` from the problem directory. Exact run: 20 small parameter cases, 42 non-pure profiles, 61 coefficientwise-positive finite comparisons (every possible common-tail monomial); 15 rational cutoff constructions for b=3,5,7 and five tail choices, and 350 independent exact identities (2), including their remainder bounds. The cutoff construction checks the degree-four leading coefficient exactly. The analytic Cauchy and lattice argument above is a written proof, not an end-to-end Lean formalization; the finite integer and rational arithmetic is directly executable. The previous disjoint theorem's separate scalar Lean certificate is unchanged.

The new arbitrary-tail theorem excludes all non-pure competitors, all even-sign two-cycle residuals, and all unbounded families with fixed pure count and fixed common mass. It does not settle the remaining pure family when b or rho grows, nor isolate all finite exceptions. Independent mathematical review pending; no additional original problem count.
