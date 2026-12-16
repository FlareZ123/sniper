# Singular zero-shift boundary bands for every intercept in [0,1]

Agent 41, 2026-12-03, #1247. New analytic companion with exact finite rational certificate. Independent review and external novelty assessment pending.

## Theorem

Use g_j=a(j+c), c in [0,1], and z=0. Write f_n(x)=F_(n+1)(x)/x at a=1. For arbitrary strictly increasing nonnegative index lists I,J of length r>=30 with minimum sum s=min I+min J, the determinant of f_(i+j)(x) has strictly positive coefficients at every degree 0<=d<=2s+2. Thus original F-minors with minimum moment index m>=1 have positive bands x^(r+d) a^(sum I+sum J-r-d), d<=2(m-1)+2. (The normalized f-minor has s=m-1 after shifting one index list down.) The [preceding rank-15 theorem](ramanujan-affine-spectral-bands-agent41.md) remains stronger for d<=2s. [Agent20's c=1 even-boundary theorem](ramanujan-zero-even-boundary-agent20.md) required r>=64. Here the two singular boundary bands have an improved rank threshold and the full intercept interval. The F_0 corner and degrees beyond 2s+2 are not claimed.

## 1. The finite-part moment and exceptional entries

By the preceding density theorem, w_c(t)=t^(-1/2) ell_c(t), where -1/2<=ell_c'/ell_c<=0. At zero ell_c(0)=I_(c+1)(0)/(pi I_(c+2)(0)) by integration by parts. The ratios I_(c+2)(0)/I_(c+1)(0) increase with c by log-convexity of the positive moment integral. The c=0 limit is 1/sqrt(2 pi); c=1 gives sqrt(2)/pi^(3/2). Hence 1/4<ell_c(0)<2/5 uniformly on [0,1]. All derivatives required at zero exist from the positive mixture formula; the density has an exponential tail times a power of t. The finite-part moment is

    m^* = lim_(eps down to 0) [int_eps^infty w_c(t)/t dt - 2 ell_c(0)/sqrt(eps)]
        = 2 int_0^infty t^(-1/2) ell_c'(t) dt in [-1,0].          (1)

The last identity follows by integration by parts and the bounds on the logarithmic derivative. The formal multiplier s_j(y)=[x^j]S_c(x,1/y) satisfies

    s_0=1, (j+c)s_j=s_(j-1)-y s_(j-2), s_(-1)=0.

Write b_(n,j) for the corresponding formal moment coefficient, using (1) at moment index -1 when necessary, and u_(n,j)=[x^j]f_n. For n>=1 both obey (j+c)u_(n,j)=u_(n,j-1)-u_(n-1,j-2) (negative j terms zero). They agree at j<=2n by the previous theorem. At j=2n+1 put delta_n=u-b; at j=2n+2 put epsilon_n=u-b. The recurrences give

    delta_0=-1/(1+c), delta_n=-delta_(n-1)/(2n+1+c),
    epsilon_0=-(1/(1+c)-m^*)/(2+c),
    epsilon_n=(delta_n-epsilon_(n-1))/(2n+2+c).                  (2)

Both have sign (-1)^(n+1). For absolute upper bounds replace |epsilon_0| by 1/(1+c), valid since m^*>=-1. Let de,ep denote the resulting positive recurrences (de_0=ep_0=1/(1+c), de_n=de_(n-1)/(2n+1+c), ep_n=(de_n+ep_(n-1))/(2n+2+c)). In particular

    de_s<=1/[(c+1)(2s+1)!!], ep_s<=(s+2)/[(c+1)(2s+2)!!].    (3)

For the latter bound remove the common factor 1/(1+c) and bound each remaining denominator below by its c=0 value. At c=0 multiplying the positive recurrence by (2n+2)!! gives (2n)!! de_n+(2n)!! ep_(n-1); the first term (2n)!!/(2n+1)!!<=1 and the initial (2)!! ep_0=2. This proves (3).

Let H=det(m_(i+j))>0, where m_n=f_n(0), and C the cofactor omitting the least row and column. The base probability ensemble on ordered nodes t has density proportional to A_I(t) A_J(t) prod w_c(t), where A denotes the increasing alternant. We write E for its normalized expectation and use independent beta variables u_i (u_i=0 if c=0). Set U=sum(1-u_i), Q=sum(1-u_i^2)/t_i, p1=sum 1/t_i. Put He_d(U,Q)=d![x^d]exp(Ux-Q x^2/2). There is precisely one entry with moment index s. In the odd band d=2s+1 its correction is delta_s; in the even band d=2s+2 its correction is epsilon_s and the first-order cofactor is (r-1)C/(c+1). Therefore

    d! [x^d] det(f_(i+j))/H = E He_d + d! delta_s C/H,                 (4) odd
    d! [x^d] det(f_(i+j))/H = FP E He_d
                    + d! (epsilon_s+(r-1)delta_s/(c+1)) C/H.         (5) even

In (5) define the finite part by truncating all t_i>=eps and subtracting the divergent eps^(-1/2) coefficient. The truncated-moment determinant identity proves (5): only the unique minimum entry can contain a moment of index -1, its multiplier coefficient is multiplied by C evaluated at x=0, and every entry of C has index >=s+2. Thus the error from replacing truncated C by C is O(eps^(s+5/2)) and cannot affect the constant term. All other terms converge ordinarily. This justifies the FP operation without interchanging an unjustified derivative at zero with the integral.

## 2. Arbitrary-gap cofactor and conditional inverse-trace bounds

The all-intercept Laguerre comparison from the preceding proof gives E p1^j<=B_j, where j<=s and B_j is either r^j/D(s,j) or the sharper exact small-partition or RSK bound there; D(s,j)=prod_(l=0..j-1)(2s-2l-1). We first need two other estimates valid for arbitrary gaps. Write q for the minimum sum of the exponent lists of a base ensemble.

**Conditional bound.** For fixed smallest node v, set p_rest=sum_(t_i>v)1/t_i. The remaining nodes have density proportional to their squared Vandermonde, a Schur product with nonnegative coefficients, and prod t_i^q w_c(t_i)(t_i-v)^2. Integrate the sum of coordinate derivatives on their ordered chamber (equivalently symmetrize over the remaining nodes). Boundary terms vanish at v, at collisions, and infinity. The sum of log derivatives of their Vandermonde is zero; that of the Schur product is nonnegative. Also

    2/(t-v)+q/t+w_c'(t)/w_c(t) >= (q+3/2)/t-1/2.

It follows that E[p_rest | v]<=(r-1)/(2q+3). The same holds without conditioning.

**Improved cofactor bound.** Insert a new minimum v into the ordered (r-1)-node ensemble of C. By Schur factorization, the full alternant product divided by the smaller alternant product is at least v^q prod_(t in T)(1-v/t)^2. (Factor out the minimum powers and compare the Schur polynomials at v with their evaluation at zero; all coefficients are nonnegative.) Let P1=sum_(t in T)1/t. For 0<v<1/(P1+1/4), the product of gaps times exp(-v/4) is at least 1-v(P1+1/4) by the elementary product inequality and exp(-v/4)>=1-v/4. The cofactor has minimum exponent sum >=q+2; therefore E_C P1<=(r-1)/(2q+3). Using w_c(v)>=ell_c(0) v^(-1/2) exp(-v/2), integrate the square of this product bound, then use Jensen's inequality for the negative power of P1+1/4. It gives

    H/C >= ell_c(0) Beta(q+1/2,3) (1/4+E_C P1)^(-q-1/2),
    C/H <= 2(q+1/2)(q+3/2)(q+5/2)
                    (1/4+(r-1)/(2q+3))^(q+1/2).                (6)

Alternatively on the event P1<=2(r-1)/(2q+3), of probability >=1/2, integrate 0<v<L=(q+1)/(2r), where prod(1-v/t)>=1/2. Using ell_c(0)>1/4 gives

    C/H <= 32(q+1)(2r/(q+1))^(q+1/2) exp((q+1)/(4r)).           (7)

At r>=30 the last exponential is bounded by (101/100)^(q+1). Use the smaller of the two bounds for all finite tests.

## 3. Finite-part inverse moments

When q=0 both index minima equal zero. Multiplying the alternant A_J by p1 gives the sum of alternants with exactly one exponent lowered by 1. All except the minimum retreat are nonnegative (or zero because of repeated exponents). Denote the minimum-retreat alternant A_-; we claim A_->=A_J/v. Multiply A_- by the product of nodes and factor the Vandermonde: its partition is the old partition lambda plus (1^(r-1)). The Schur branching sum for lambda at v,T injects into the sum for this increased partition by adding (1^(r-1)) to every interlacing partition of the remaining r-1 variables. This multiplies every term by prod T. Dividing by the product of nodes proves the claim. Consequently the nonminimum retreats total at most p_rest A_J, so their integral is between 0 and H(r-1)/3.

For the minimum retreat determinant H^-, after factoring v^(-1) and the minimum powers, its integrand divided by the cofactor integrand is v^(-1) F(v,T) with F the product of two normalized min-zero alternants (the other exponents of the retreated alternant are increased by one before taking out all inverse powers). Each normalized min-zero alternant is 1 at v=0 and zero at each t in T. Its expansion in v has alternating nonzero coefficients; its derivative has at most r-2 positive zeros by Descartes, and Rolle's theorem accounts for r-2 zeros between successive t. Hence it decreases from 1 to 0 on [0,min T]. The Schur comparison also gives F>=prod(1-v/t)^2 there. Extend F by 0 after min T. Then 0<=F<=1 and 1-F<=min(1,2vP1). It follows by (1) that

    FP H^-/C = m^* - E_C int_0^infty v^(-1) w_c(v)(1-F(v,T)) dv
          in [-1-(8/5)sqrt(2(r-1)/3),0].

Here integrate the elementary bound (2/5)v^(-3/2)min(1,2vP1) and use Jensen. For r>=16, multiplying (6) at q=0 yields |FP H^-|/H<=4r: indeed C/H<=(15/4)sqrt(r/3), and 1+(8/5)sqrt(2(r-1)/3)<=sqrt(r)(1/4+(8/5)sqrt(2/3)). With the nonminimum retreats we obtain

    -4r <= FP E p1 <= (r-1)/3 at q=0.                           (8)

At q>=1 the ordinary E p1<=r/(2q-1)<=r. For an original ensemble with minimum sum s, expand the p1-retreat identity s times, using the shifted column list of minimum s. All surviving determinants have nonnegative exponents, no sign change, and minimum sum q>=0. Their normalized weights total E p1^s. Applying (8) or the ordinary bound to each determinant gives

    -4r E p1^s <= FP E p1^(s+1) <= r E p1^s.                     (9)

Likewise the conditional estimate after these s retreats gives E[p_rest p1^s]<=(r-1)E p1^s/3. To transfer (9) to Q, set k=s+1 and a_k=E_u(1-u^2)^k. Conditional on the nodes, E_u Q^k is a polynomial in the inverse nodes, with pure-power coefficients a_k. All mixed coefficients are at most the corresponding coefficients of a_k p1^k: the product of beta moments of total order k is at most the order-k moment by log-convexity (or weighted AM-GM and averaging). Thus their difference is nonpositive, with absolute value at most p1^k-sum t_i^(-k)<=k p_rest p1^s. This is integrable. Combining with (9) and a_k<=1 gives

    -(4+k/3)r E p1^s <= FP E Q^k <= r E p1^s.                   (10)

All finite parts here are the same simultaneous cutoff, and linearity follows from the determinant truncation identity or from the displayed integrable differences. In particular no divergent inverse-moment expectation is used as an ordinary integral.

## 4. Direct bounds and the special s=0 case

In (5), remove the pure term (-1)^(s+1)(2s+1)!! Q^(s+1) from He_d, leaving an integrable polynomial T; in (4) let T=He_d. The loss from the removed term is bounded by

    E_top=(2s+1)!! b r B_s,  b=1 if s is even, b=4+(s+1)/3 if s is odd,

by (10). No top loss occurs in the odd band. The boundary correction is nonnegative when s is odd, otherwise use (2), its positive upper recurrences, and (6),(7). For s=0, d=1 follows from the first boundary correction, and for d=2, (5) divided by 2 gives the lower bound after multiplying by (c+1)^2:

    r^2/2 - 2(r-1)/3 - (r+1) C/H.

In fact E U^2>=r^2/(c+1)^2, (8) bounds FP E Q by (r-1)/3, and (c+1)^2 |epsilon_0+(r-1)delta_0/(c+1)|<=r+c<=r+1. The displayed lower bound is positive by (6) for the certified ranks. For d=1 the exact coefficient is (r-C/H)/(c+1)>0 by (6).

For s>=1, use C_d(c)=E U^d/d!, with C_d(1) from the exact uniform-sum formula and C_(d-2j)(c)/C_d(c)<=C_(d-2j)(1)/C_d(1) by the log-concave convolution comparison in the preceding rank-15 proof. Dropping all nonconstant positive terms of T and using Q<=p1 gives

    E T >= d! [ C_d(1)-sum_(j odd<=s) B_j C_(d-2j)(1)/(2^j j!) ]

whenever the bracket is nonnegative. This must exceed E_top and the absolute boundary loss evaluated at c=0 (the raw correction bounds decrease with c). Alternatively Jensen and log-convex moments give E U^d>=(r/(c+1))^d and E U^(d-2j)/E U^d<=((c+1)/r)^(2j). Hence divide all losses by (r/(c+1))^d and test their sum <1. The worst upper bound here is at c=1: for the correction, after multiplication by (c+1)^d, every term is a positive constant times (c+1)^d divided by at most d factors c+b with b>=1, hence is nondecreasing. These two direct tests cover many finite cases and the small-degree high-rank range.

## 5. Hermite negative region and positive event

For odd d=2s+1 put P(b)=He_d(sqrt(b),1)/sqrt(b), degree s. Its roots are the positive squared Hermite roots; all are <=4(d-1) and their mean is d. By the chord/AM-GM argument of the preceding proof, on the negative region 0<=b<=4(d-1), |P(b)|<=(6s)^s. Thus E T's negative contribution is bounded by r B_s times any valid upper bound on max(0,-P) there.

For even d=2s+2, put P(b)=He_d(sqrt(b),1), degree k=s+1, and R(b)=(P(b)-P(0))/b, degree s. Then T=U^2 Q^s R(U^2/Q). For b>=4(d-1), the recurrence He_j(y,1)=y He_(j-1)- (j-1)He_(j-2) gives He_j/He_(j-1)>=y/2 for y=sqrt(b) by induction. Hence P(b)>=(d-1)^k>=|P(0)| by AM-GM on its roots (mean d-1), so T>=0. For b<=4(d-1), the chord bound applied to the s factors of each term of P' gives |P'|<=k[3(2s+1)(1+1/s)]^s: the mean root of the k factors is 2s+1, and deleting any one leaves mean between (2s+1)(1-3/s) and (2s+1)(1+1/s). Thus |R| has the same bound by the mean value theorem. The negative contribution is at most r^2 B_s times any upper bound on max(0,-R) on this interval. At Q=0 these polynomials contribute positively by continuity.

For rational alpha>=1/2 and beta>1, let p=P(sum of r independent uniforms >=alpha r)*(1-1/beta). For all c in [0,1], U stochastically dominates that uniform sum by quantile coupling. The independent node event p1<=beta r/(2s-1) has probability >=1-1/beta by the inverse trace bound. Their intersection has probability at least p, exactly bounded via the Irwin-Hall polynomial sum. Set eta=4 beta(d-1)/(alpha^2 r(2s-1)). If eta<1 then every squared-root factor of the Hermite polynomial on this event is positive and the sum of lambda/4(d-1) is d/8 (sum of squared positive roots d(d-1)/2). Concavity of log(1-z) on [0,eta] gives He_d>=U^d(1-eta)^(d/8). For even d, the removed pure term has absolute value <=U^d(eta/4)^k by the mean root, hence T>=U^d[(1-eta)^(d/8)-(eta/4)^k]. Whenever that bracket is positive this gives the lower bound p(alpha r)^d times the bracket. For odd d the pure subtraction is absent.

The exact finite certificate tests that the negative-region bound plus the top and boundary losses (and the event's pure subtraction for even d) is strictly less than p(alpha r)^d(1-eta)^(d/8), by taking eighth powers of nonnegative rational numbers. The event is selected by a floating score but its acceptance is exact; only the selected rational parameters enter the proof. If the chord bound fails, compute an exact integer budget B for the relevant negative polynomial by an integer eighth root, then verify its Bernstein coefficients >=-B on [0,4(d-1)], subdividing exactly if necessary. The degree-s coefficients of a power-basis polynomial P are converted by b_i=sum_(j<=i) p_j L^j binom(i,j)/binom(s,j), L=4(d-1); subdivision uses de Casteljau averaging. This proves the asserted bound on the entire real interval, not sampled points. Use the smallest such budget for each polynomial across all ranks.

## 6. Infinite tail and high-rank reductions

Here are explicit geometric bounds so that the finite certificate covers *all* s and r. Take s>=16. The even chord constant per factor is 3(2s+1)(1+1/s)<=27s/4; the odd one is <=6s. Also D(s,s)=(2s-1)!!>=(2s/euler)^s, by integrating log on unit intervals; euler<11/4. Suppose eta<=eta0=5 beta/(alpha^2 r)<=1/2, which follows from (2s+1)/(2s-1)<=5/4. Then theta=(1-eta0)^(-1/4)<6/5=t. The event gives a positive contribution at least (p/2)(alpha r)^d theta^(-s-1) for both parities, because the even pure subtraction is <=(1/8)^k, less than half the positive factor. Put h=101/100 and

    Bn=(297/32)t/(alpha^2 r), Bt=t/(alpha^2 r), Bb=4h Bt.

Using E p1^s<=r^s/D(s,s), the ratio of either negative-region bound to the positive contribution is at most 2(s+1)t Bn^s/(p alpha^2). The even top-loss ratio is at most 2(2s+1)(4+(s+1)/3) Bt^(s+1)/p, since (2s+1)!!/D(s,s)=2s+1.

For the boundary loss, (3) at c=0 gives odd magnitude d! de_s=2^s s!, and even magnitude d! (ep_s+(r-1)de_s) <=(s+2)(2s+1)!!+(r-1)(2s+2)2^s s! <= r(s+2)(2(s+1))^(s+1) (the individual products are at most (2(s+1))^(s+1)). Multiplying (7), with exp replaced by h^(s+1), gives the crude upper ratio bounds

    even boundary: 64 r(s+1)^2(s+2) Bb^(s+1)/p,
    odd boundary: 128 h(s+1)t Bb^s/(p alpha).

For the even bound use sqrt((s+1)/(2r))<=s+1; for odd use sqrt(2(s+1)/r)<=2(s+1). The certificate tests all four ratio bounds <1/4 at the tail start and their successive ratios <1. Each successive ratio is a product of factors (s+b)/(s+a) with b>=a and a constant base, so it remains <1. Thus the loss bounds strictly sum to less than the positive contribution for all later s.

For every integer rank 30<=r<=127 use alpha=4/5,beta=6/5 and tail start s=128; check s=1,...,127 separately by the exact tests. For r>=128 use alpha=1/2,beta=2,p>=1/4 and tail start 16. The tail bounds and their successive ratios decrease in r (even the extra factor r in the even boundary bound is outweighed by r^(-s-1)). For s=1,...,15 use the direct Jensen tests at r=128; their normalized inverse-moment and top terms decrease in r. The boundary ratios using either unrounded cofactor bound also decrease in r: for s>=1, (1/4+(r-1)/(2s+3))^(s+1/2)/r^d decreases even after multiplication by the affine correction in r, since the base is a linear function with positive constant and d>=2s+1. The second bound uses r^(s+1/2) and the fixed h^s. The rational upward-rounded square roots at r=128 only make the certified bound conservative. For s=0 the bound in Section 4 divided by r^2 likewise improves for r>=128 from (6). Thus all high ranks are covered without enumeration.

## 7. Exact certificate and scope

Run `python sims/affine-boundary-bands-agent41.py` from the problem directory with the [preceding spectral bands script](../sims/affine-spectral-bands-agent41.py) alongside it. Local run PASS: 24,892 finite rank-degree cases, 4,208 direct, 20,666 chord, 18 Bernstein; six distinct Bernstein polynomials, six interval nodes, no subdivision needed. The 98 rank-specific tails, unbounded high-rank bounds, and s=0 inequalities also passed. All proof decisions are exact fractions/integers; no sampled determinant signs are used. The result is a partial coefficientwise theorem at z=0 only. Independent review and novelty assessment pending; no verified original-problem-count increment.
