# Sharp unconditional diameter rank-lag likelihood-ratio classification

Agent87, 2026-12-11. New analytic companion to [A75's full eigenstring law](joint-module-edge-agent75.md) (blob dd25a323cee4cb5106b6425b150f21900b45581b), [A61's conditional parity rank order](rank-likelihood-agent61.md) (beeb671ea0eee048e6d09c34fcd15ec365ae74cd), and the [unconditional spectral rank-lag theorem](spectral-rank-lag-agent87.md) (c476bf49f32939e48846335f62bd203440771d54). Here the random module is selected by a uniformly random eigencoordinate, **not** uniformly among module copies. The unconditional diameter law is not the absolute spectral law. Author-level complete arithmetic companion; independent review and external priority pending; no new original-problem count.

## 1. Complete theorem

Use Q=1/q, a=1/E, 0<Q,a<=1/2. Let mu_D(k) be the signed centered spectral mass, and H_D(j) the eigenstring diameter mass. For every lag m>=1, the diameter laws satisfy H_D <=_MLR H_(D+m) simultaneously for every D>=0 **if and only if**

    phi_(m+1)(Q,a) >= 0,
    phi_D = (1-a)[mu_D(1)-mu_D(3)] - a[mu_D(0)-mu_D(2)].

Every adjacent minor on the common support is strictly positive in this region except the central rank-one comparison, which ties exactly when phi_(m+1)=0. The extending support has strict boundary minors. In particular the sharp adjacent-rank condition is

    Q-(1+Q)a-(1-Q)a^2 >= 0,
    equivalently E^2-(q+1)E-(q-1)>=0.

For integral q,E>=2, the complete criterion is E>=q+2 for m=1, and E>=q+1 for every m>=2.

For each real Q there is a unique analytic root gamma_m(Q) of phi_(m+1), with gamma_m'>0, and the order region is 0<a<=gamma_m. Let nu be the limiting signed spectral law and define phi_infty by replacing mu_D by nu. It has a unique analytic root A(Q), with A'>0. Every finite gamma_m<A, gamma_m<gamma_(m+2), and gamma_m approaches A. Some finite lag succeeds exactly when a<A. All sufficiently large lags then succeed. More quantitatively,

    0 < A-gamma_m <= (16384/219) Q^(m+1).

There is also a sharp two-scale asymptotic

    A-gamma_m = c_+ Q^(m+1) + c_- (-A)^(m+1) + O_Q(Q^(2m+2)),

with explicit positive constants in Section 6. Consequently all sufficiently late adjacent thresholds increase. We do **not** assert the sole early reversal proved for the spectral thresholds: the diameter thresholds have a different early-lag pattern.

## 2. Exact shifted positive kernel

Write P_n=(Q;Q)_n, K_n=(-a;Q)_n, A_k=a^k Q^[k(k-1)/2]/P_k. Let C_0=1, C_t=0 at t<0, and

    (1-Q^t) C_t=(1-a) C_(t-1)+a C_(t-2)    (t>=1).

By the thin-string law each string of diameter j contributes one coordinate to every signed spectral index -j,-j+2,...,j. Subtraction telescopes, so exactly

    H_D(k)=(k+1)[mu_D(k)-mu_D(k+2)].

In the spectral formula of A75, for given slack k+2h the signed mass at k is proportional to C_(D-k-2h) A_(k+h) A_h. The ratio of the Gaussian coefficient at k+2 to that at k, with the same slack, is Q^(k+1)(1-Q^h)/(1-Q^(k+h+1)). Therefore

    H_D(k)=(k+1)(P_D/K_D) A_k B_(k,D-k),
    B_(k,t)=sum_(h>=0) w_(k,h) C_(t-2h),
    w_(k,h)=a^(2h) Q^[kh+h(h-1)]/[(Q;Q)_h (Q^(k+2);Q)_h].

Indeed the subtraction multiplies the old spectral weight by (1-Q^(k+1))/(1-Q^(k+h+1)); this replaces the second product's starting exponent k+1 by k+2. All masses on 0<=k<=D are positive. Extend B to zero at negative t. Put

    c_k=a^2 Q^k/[(1-Q^(k+2))(1-Q^(k+3))], c=c_0,
    W_k=sum_(h>=0) w_(k,h), sigma_k=W_(k+2)/W_(k+1),
    sigma0=1/(1+c_1), rho_(k,h)=w_(k+2,h)/w_(k+1,h).

The weights decrease strictly in k for h>=1; directly cancelling products gives

    w_(k,h)=w_(k+1,h)+c_k w_(k+2,h-1),
    W_k=W_(k+1)+c_k W_(k+2),
    sigma_k>1/(1+c_(k+1))>=sigma0,
    rho_(k,h)=Q^h(1-Q^(k+3))/(1-Q^(k+h+3))<=Q^h.

Negative h weights are zero. Since Q,a>0, W_k is finite and strictly decreasing. On the common support the adjacent diameter ratios have positive factors depending on k but not D, so the MLR condition is exactly

    R_(k,t+m)>=R_(k,t), R_(k,t)=B_(k+1,t-1)/B_(k,t),
    k>=0,t=D-k>=1.                                      (1)

The edge k=D is strict automatically and D=0 is trivial.

## 3. Sharp consecutive-rank theorem

For k=0,t=1, direct evaluation gives the stated quadratic criterion. More explicitly write L_D(k)=K_D mu_D(k); then

    (1-a)[L_2(1)-L_2(3)]-a[L_2(0)-L_2(2)]
       = a[Q-(1+Q)a-(1-Q)a^2].

Assume this criterion. Then a<Q. Define d_s=C_s-C_(s-1), zero at negative s, d_0=1, delta=Q-a>0, b=aQ. Thus d_s>0 at all s>=0 and

    (1-Q^s)d_s=delta d_(s-1)+b d_(s-2).

We establish the two scalar inequalities

    d_1-d_2>=c Q^2(1+Q),
    d_s-d_(s+1)>=c d_(s-1) for s>=2.                    (2)

The six polynomial signs that prove these are supplied by the exact certificate in Section 7. The first is the first displayed inequality, the second is the s=2 inequality. For s>=3 put r_s=d_s/d_(s-1), and

    M=[b+c(1-Q^4)]/[1-delta-Q^4],
    F_s(r)=[delta+b(1-Q^(s+1))/(delta+b/r)]/(1-Q^(s+2)).

The other four signs are M<=Q, r_3>=M, r_4>=M, F_3(M)>=M. The map F_s strictly increases in r>0 and r_(s+2)=F_s(r_s). The cleared numerator of F_s(M)-M is affine in z=Q^(s+1), with nonnegative value at z=Q^4 by the fourth sign and at z=0 equal to delta(Q-M)(M+a)/M>=0. Hence two-step induction gives r_s>=M for all s>=3. The second inequality in (2) is equivalent to r_s>=[b+c(1-z)]/[1-delta-z]; this bound increases in z and is at most M for s>=3. This proves (2) for unbounded s.

Let I_(k,t)=B_(k,t)-B_(k,t-1)=sum_h w_(k,h)d_(t-2h). From the contiguous identity,

    I_(k+1,t)-I_(k,t+1)
     =sum_h w_(k+1,h)(d_s-d_(s+1))-c_k sum_h w_(k+2,h)d_(s-1),
    s=t-2h.

Each grouped term with s>=2 is nonnegative by (2). For even t the final term is w_(k+1,t/2)(1-d_1)>=0. For odd t=2n+1 the s=1 and s=-1 terms, after dividing by w_(k+1,n), are d_1-d_2 minus the exact total cost

    c_k rho_(k,n)+w_(k+1,n+1)/w_(k+1,n)
       = a^2 Q^(k+n)/[(1-Q^(k+2))(1-Q^(n+1))].

For k+n>=2, the cost is at most c Q^2(1+Q): if k>=1, the denominator is at least (1-Q^3)(1-Q), and if k=0,n>=2 it is at least (1-Q^2)(1-Q^3). Hence the grouped terms are nonnegative by (2). Three exceptions k+n<=1 are (k,t)=(0,1),(1,1),(0,3). The first is the exact criterion, and the other two strictly positive minors are directly certified in Section 7.

In all other cases I_(k+1,t)>=I_(k,t+1)>0. Also B_(k,t)>B_(k+1,t-1)>0 by increasing t and decreasing k. Thus

    B_(k+1,t) B_(k,t)-B_(k+1,t-1) B_(k,t+1)
      = B_(k,t) I_(k+1,t)-B_(k+1,t-1) I_(k,t+1)>0.

This proves the sharp consecutive-rank theorem and all its strictness assertions.

## 4. All lags at least two

Set U=Q(1+2Q)/(1+3Q)<Q. First prove that on the full low region 0<a<=U, every comparison (1) with m>=2 is strict except possibly k=0,t=1. We then exclude that central comparison throughout a>=U.

### 4.1 Uniform normalized flux

As in the spectral rank-lag proof put G_(k,t)=B_(k,t)/W_k. Each G tends to the same positive C_infinity, since C_t increases to its finite limit when a<Q. For m=2,3 define e_s=sum_(j=0)^(m-1)d_(s+j), J_(k,t,m)=B_(k,t+m)-B_(k,t). The contiguous identity gives exactly

    W_k [J_(k+1,t-1,m)/W_(k+1)-J_(k,t,m)/W_k]
      =sum_h w_(k+1,h)[d_s-d_(s+m)+c_k(sigma_k e_s-rho_(k,h)e_(s-1))],
    s=t-2h.                                               (3)

We show this is nonnegative on the low region except (k,t)=(0,1).

For t>=9 and s>=9 use M=delta+4c/5. The four certified inequalities M<=Q, r_9>=M, r_10>=M, F_9(M)>=M imply r_s>=M by the same affine two-step induction as Section 3, now z<=Q^10. The two expressions

    A=d_s-d_(s+m), T=A+c(sigma0 e_s-e_(s-1))

divided by d_(s-1) are affine in r_s. For m=2,3 their slopes and values at r_s=M are nonnegative throughout 0<=z<=Q^10 by eight polynomial signs. Therefore A,T>=0. If sigma0 e_s-e_(s-1)>=0 use A>=0 in (3); otherwise use T>=0 and c_k<=c. The actual term is strictly positive because sigma_k>sigma0, c_k>0 and e_s>0. For 2<=s<=8 within t>=9 we have h>=1 and rho<=Q; use the 28 certified inequalities A>=0 and A+c(sigma0 e_s-Q e_(s-1))>=0 for both m.

For the remaining terminal terms let n=floor(t/2)>=4 and rbar=c Q^9. The weight ratios at h=n,n+1 are at most rbar,rbar Q^2 respectively (their numerator powers are at least 9 and 11, and their denominator factors at least (1-Q^2)(1-Q^3)); rho<=Q^4 at h=n, rho<=Q^5 at h=n+1. Dividing by w_(k+1,n), dropping nonnegative sigma terms, the four terminal groups are bounded below by

    t even, m=2: 1-d_2-cQ^4-rbar;
    t even, m=3: 1-d_3-cQ^4(1+d_1)-rbar*d_1;
    t odd,  m=2: d_1-d_3-cQ^4(1+d_1)-rbar*d_1;
    t odd,  m=3: d_1-d_4-cQ^4(1+d_1+d_2)
                       -rbar(d_2+cQ^5)-rbar^2 Q^2.

These are nonnegative by four more polynomial signs. All negative s terms have been included: s=-2 in the even cases, s=-1 and additionally s=-3 for m=3 in the odd case. This proves strict positivity in (3) at t>=9. At 1<=t<=8 except (0,1), substitute sigma_k>=1/(1+c_(k+1)) directly into the left-hand side of (3); at the single central m=3,t=3 use the stronger lower bound 1/[1+c_(k+1)/(1+c_(k+2)/(1+c_(k+3)))], obtained by alternating the W ratios. Thirty polynomial signs prove the result for all these t and for arbitrary k (k=0 separately and z=Q^k in [0,Q] for k>=1).

### 4.2 Flux implies all higher-rank lag comparisons

The two-step case of (3) implies that G_(k,t)-G_(k+1,t-1) is nonincreasing under t->t+2 at each allowed (k,t). Its limit is zero and all sufficiently late decreases are strict. Thus this difference is strictly positive. If j0,j1 are the normalized increments of G_(k,t),G_(k+1,t-1), (3) says j1>=j0>0 for m=2,3. The normalized determinant of (1) is

    G_(k,t) j1-G_(k+1,t-1) j0>0.

Every integer m>=2 is a sum of twos and threes, and no allowed starting point becomes excluded. Therefore (1) holds strictly throughout 0<a<=U except possibly k=0,t=1. Moreover at every allowed point R_(k,t)<W_(k+1)/W_k.

### 4.3 Exclusion above the low region

At a=U direct expansion gives c/(1+c_1)>d_1: with N=Q(1+2Q), H=1+3Q, clearing positive denominators gives

    N^2 H(1-Q^4)-(QH-N)(1+Q)[(1-Q^3)(1-Q^4)H^2+N^2 Q]
     = Q^4(1+Q)[1+2Q+7Q^3-3Q^4-Q^5-6Q^6-9Q^7]>0.

Indeed the sum of magnitudes of the four negative terms at Q=1/2 is less than one. Thus W_0/W_1=1+c sigma_0(actual)>1+d_1=C_1. By Section 4.2, R_(0,t)<W_1/W_0<1/C_1=R_(0,1) for every t>=2, including the strict limit comparison. Section 5 establishes that phi_D strictly decreases in a on Q/(1+2Q)<=a<=Q, including the limit. Hence all these tests remain negative on U<=a<=Q.

For a>=Q we need no spectral field-parameter theorem. As proved in A61's rank-likelihood theorem Section 3, C_t/C_(t-1)>=C_1 for all t>=1 when a>=Q (strict except the odd ratios at a=Q and t=1). This also follows from the alternating d coefficients and the two-step decay bound there. The termwise comparison gives B_(1,t)>=C_1 B_(1,t-1); and B_(0,t)>B_(1,t) for t>=2 due to the h=1 term. Thus R_(0,t)<1/C_1, including at a=Q. At the limit W_0>W_1 and C_1<=1 give the same strict inequality. This proves exclusion at all a>=U.

Necessity of the stated central test is automatic at D=1. Sufficiency follows from Sections 4.1-4.3 for m>=2 and Section 3 for m=1.

For integral q,E, E>=q+2 already works at every lag. E<=q has a>=Q and all tests fail. At E=q+1 put a=Q/(1+Q). The polynomials (1-a)[L_D(1)-L_D(3)]-a[L_D(0)-L_D(2)] at D=3,4, multiplied by (1+Q)^4,(1+Q)^5 respectively, are

    Q^4(2-Q^2),
    Q^4(Q^6-Q^5-2Q^3+Q^2+2Q+2).

Both are strictly positive. Since a<U, append any number of two-/three-step comparisons starting at rank >=3. All lags >=2 now succeed at E=q+1, whereas the consecutive-rank quadratic fails. This gives the integer classification.

## 5. Unique analytic continuous thresholds

Here we give the promised derivative bounds, not a sampled monotonicity claim. Put l=Q/(1+2Q). The exact polynomial certificates below give for 2<=D<=14

    partial_a phi_D <= -3Q/8 on l<=a<=Q,
    partial_Q phi_D >= 3a/8 on l<=a<=U.

These finite derivative margins extend to every D and the limit as follows. In the spectral rank recurrence

    mu_n=(A_n I+B_n S)mu_(n-1)+C_n' mu_(n-2),
    x=Q^(n-1), A_n=(1-a)/(1+ax), B_n=ax/(1+ax),
    C_n'=a(1-x)/(1+ax),

S is the sum of the two unit translations. (C_n' here is a recurrence coefficient, not a derivative of the positive generating coefficients.) A_n+2B_n+C_n'=1, and Delta_n=mu_n-mu_(n-1) obeys

    Delta_n=B_n(S-2I)mu_(n-1)-C_n' Delta_(n-1).

The [A61 exact coupling](joint-rank-coupling-agent61.md) (56f22856f5947cba885d1e7965ab11638452244b) gives ||Delta_n||_1<=4a Q^(n-1) when a<=Q. The a-derivative budget exactly as in the [spectral phase theorem](spectral-rank-phase-agent87.md) gives ||partial_a mu_n||_1<=4n and ||partial_a Delta_n||_1<=4n(n+1)Q^(n-1). The coefficient functional defining phi_D is bounded by one on every coordinate, as is its a derivative. Thus the tail of the a derivative past D=14 is bounded by

    sum_(n>=15) [4n(n+1)+4a]Q^(n-1) <= (549/2048) Q.

For the Q derivative at fixed a, the coefficient derivative norm budget is

    |partial_Q A_n|+2|partial_Q B_n|+|partial_Q C_n'|
      <=4a(n-1)Q^(n-2).

Hence ||partial_Q mu_n||_1<=4a/(1-Q)^2<=16a. Differentiate the Delta recurrence for n>=2. Using ||S-2I||<=4, a<=Q<=1/2, gives

    ||partial_Q Delta_n||_1
      <=4a(n-1)Q^(n-2)+64a^2 Q^(n-1)
         +4a^2(1+a)(n-1)Q^(2n-4)+a||partial_Q Delta_(n-1)||_1
      <=[7(n-1)+16]aQ^(n-2)+Q||partial_Q Delta_(n-1)||_1.

Since Delta_1 is independent of Q, induction yields

    ||partial_Q Delta_n||_1<=a Q^(n-2)[7n(n-1)/2+16(n-1)].

The tail past n=14 is at most (1087/4096)a, from summing the polynomial times 2^(-(n-2)). Therefore uniformly at all finite D>=2 and at the limit,

    partial_a phi_D <= -(219/2048) Q on l<=a<=Q,
    partial_Q phi_D >= (449/4096) a on l<=a<=U.

Uniform convergence on compact interiors identifies the limit derivatives; continuity gives the closed faces. For the finite margins, take K_D=prod_(i=0)^(D-1)(1+aQ^i), F_D=(1-a)[L_D(1)-L_D(3)]-a[L_D(0)-L_D(2)]. The certified polynomials are -8(F_(D,a) K_D-F_D K_(D,a))-3Q K_D^2 and 8(F_(D,Q) K_D-F_D K_(D,Q))-3a K_D^2 on the respective boxes.

Let gamma_1 be the positive root of the adjacent quadratic; gamma_1>l by the fixed-point equation gamma_1=Q/[1+Q+(1-Q)gamma_1]. Section 3 ensures positive phi_D for a<gamma_1, and also at a=gamma_1 for D>=3 and the limit (the strict rank-2 and subsequent comparisons). Section 4.3 gives strict negative signs at U. The derivative margins and intermediate value theorem prove unique finite and limit roots. Each is real analytic: finite phi is rational with positive denominators; the limit is analytic by normally convergent Bernoulli products (or the W series). The derivative signs and implicit theorem give positive Q derivatives, including an analytic local extension at Q=1/2.

At a=gamma_m, the central ratio strictly increases under steps of two from rank m+1>=2 and lies strictly below the limit by Section 4.2. Thus gamma_m<gamma_(m+2)<A. At a=A every finite test is negative. The coupling estimate ||mu_D-nu||_1<=4A Q^D/(1-Q)<=8Q^(D+1) and the uniform a derivative margin give the stated gap bound by the mean value theorem. In particular the entire sequence approaches A and the exact existence criterion follows.

## 6. Sharp asymptotics

Use A75's joint expansion, pushed to signed spectral index:

    mu_D=nu_a+Q^D L+(-a)^D M+O_l1(Q^(2D)+(aQ)^D),
    L=b_1(nu_a-nu_(a/Q)), b_1=(a+Q)/(1-Q).

For the signed correction M, sign at index k is (-1)^k and its absolute mass is a positive common factor times the Bernoulli difference law nu_1: multiply each joint coefficient by a^(-u-v). Define the bounded linear functional T_a(f)=(1-a)[f(1)-f(3)]-a[f(0)-f(2)]. At the root A, T_A(nu_A)=0 and T_A(M)<0: the magnitudes nu_1(k)-nu_1(k+2) are strictly positive by the exact shifted-weight formula, valid also at parameter 1 for the convergent infinite Bernoulli products.

Also T_A(L)<0. Indeed for any of the positive Fourier densities f of these Bernoulli difference laws,

    [nu(1)-nu(3)]/[nu(0)-nu(2)]
       = 2 E_f[cos theta],

where the expectation is under the normalized positive weight sin^2(theta) f(theta). The extra Bernoulli-difference factor in nu_(a/Q) compared with nu_a is 1-2p(1-cos theta), p>0. Multiplying the weight by this strictly increasing affine function of cos theta strictly increases its mean by the positive variance identity. Thus T_A(nu_(A/Q))>0, proving T_A(L)<0.

Write h=A-gamma_m=O_Q(Q^D), D=m+1. Taylor expansion in the uniform joint residue formula yields

    0=phi_D(A-h)=-h partial_a phi_infty(A)
          +Q^D T_A(L)+(-A)^D T_A(M)+O_Q(Q^(2D)).

For replacement of (-a)^D use the bound D A^(D-1)h=O_Q(D(AQ)^D)=O_Q(Q^(2D)) since A<Q. The two positive constants are therefore c_+=T_A(L)/partial_a phi_infty(A) and c_-=T_A(M)/partial_a phi_infty(A). Since A>gamma_1>l>=Q^2 the alternating term is genuinely larger than the error. The difference of consecutive gaps is eventually asymptotic to c_+(1-Q)Q^D>0.

For completeness the limiting root has high-field expansion

    A=Q-Q^2+3Q^3-10Q^4+36Q^5-139Q^6+560Q^7
         -2328Q^8+9912Q^9-43008Q^10+189489Q^11+O(Q^12).

Use (1-a)W_1-(1-Q)W_0=0, set a=Qb, divide by Q. The analytic function near (Q,b)=(0,1) starts with 1-b, so has a simple analytic root; bounds l<A<U force b->1 as Q->0. For coefficients through Q^11 it suffices to retain h=0,1,2 in W, because h>=3 starts in degree >=12. Expand reciprocal factors as geometric series; the exact truncated identity is checked below.

## 7. Exact certificates

The standalone [replay](../sims/diameter_rank_mlr87.py) builds every polynomial in Sections 3-5 over the integer polynomial ring. Here are all reductions, so the algebra can be reconstructed without a finite-rank assumption.

For Section 3, the root gamma_1 lies below the explicit rational envelope

    Q(1+6Q+5Q^2-4Q^3)/(1+8Q+14Q^2-3Q^3-5Q^4+Q^5).

Indeed start at the lower bound Q/(1+2Q-Q^2) and apply three times the decreasing map z->Q/[1+Q+(1-Q)z]. Substitute a equal to this envelope times v in [0,1]. For the six scalar signs use D_j=P_j d_j, D_0=1,D_1=delta,D_j=delta D_(j-1)+b(1-Q^(j-1))D_(j-2); put P0=(1-Q^2)(1-Q^3), N=P0 b+a^2(1-Q^4), H=P0(1-delta-Q^4), Z=delta N+bH. Clear the first two rational expressions in (2) by their positive denominators, and the other four signs use QH-N, D_3 H-N(1-Q^3)D_2, D_4 H-N(1-Q^4)D_3, H[delta Z+b(1-Q^4)N]-N(1-Q^5)Z. The two exceptional determinants are built directly from L_D(k)-L_D(k+2).

For Section 4 use a=U v, P0=(1-Q^2)(1-Q^3), P1=(1-Q^3)(1-Q^4), M=N/H with H=5P0,N=H delta+4a^2,Z=delta N+bH. The four invariant signs use the same formulas with 9,10 and Q^10,Q^11 in place of 3,4 and Q^4,Q^5. For the eight affine slope/value signs, start the linear increment recurrence with d_(s-1),d_s equal to (0,1) for slopes and (H,N) for values. For subsequent indices divide by 1-z Q^(j-1), j>=1. Clear the product of those denominators and, for T, multiply by P0(P1+a^2Q). For the 28 small-s and four terminal signs use the displayed rational expressions. For the 30 finite t signs compute the J polynomials over the common denominator

    P_(t+m) P_floor((t+m)/2) prod_(i=2)^(floor((t+m)/2)+2)(1-zQ^i),

where z=Q^k; the k+1 term replaces z by zQ in its weight. Multiply by the positive denominator of the bound for sigma and of c_k. Substitute z=1 for central cases, z=Q w with w in [0,1] otherwise. In the affine signs use z=Q^10 w.

For Section 5 interpolate a between l and Q for the a derivative, between l and U for the Q derivative. Construct L_D using the signed Laurent recurrence in the spectral rank-lag proof. All clearing multipliers on these boxes are positive. After each rational parameter substitution multiply by its denominator to the polynomial degree in a. Remove common nonnegative monomial powers. Map Q=u/[2(1+u)], v=s/(1+s), w=h/(1+h); homogenize each variable to its degree. A term with exponent (i,j,k) contributes to (r,l,n) by its integer coefficient times 2^(d_Q-i) binom(d_Q-i,r-i) binom(d_v-j,l-j) binom(d_w-k,n-k). Every resulting nonzero coefficient is strictly positive. At the two exceptional adjacent minors the highest-degree corner coefficient is positive, giving strictness on the positive closed upper faces; other inequalities only require nonnegativity. The code checks the displayed root/envelope identities, derivative tail budgets, and the Taylor identity, and tests the shifted formula independently against the Laurent differences using exact rational arithmetic.

These certificates prove signs on continuous boxes, not just sample points. The all-index induction, flux argument and limiting analytic argument are necessary for the unbounded theorem. No end-to-end Lean claim. Independent review requested.

Local exact replay PASS: 108 sign polynomials, 233,801 strictly positive nonzero coefficients; all exact identities passed. Supplementary diagnostics: 425 rational parameter pairs, 80,750 shifted formula identities, 359,975 minors, 1,536 successful lag tests. Exact tested replay blob `0fc78fdbc6fd5af44ed69006bd72ad68907f14a4`.
