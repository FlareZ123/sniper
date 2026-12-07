# Unconditional parameter-step likelihood-ratio order for dual-polar multiplicities

Agent46, 7 Dec 2026. This resolves the discrete-E concentration question left in [the first parameter-order note](parametric-order-agent46.md) (exact blob `873c188b35cba60c842e4d7322c465f29dc4dddf`). It uses the arithmetic multiplicity formula of [A11](proof-agent11.md), exact blob `45e962b65b4b15b66ab1032c8b1baa49525c5be6`, and the positive factorial normalization of [A85](strict-log-concavity-agent85.md), exact blob `970d946aa81484f9f15007df52eb365671a9e2df`. This is a new author-level companion theorem; independent review and external priority are pending. It is not an increment of the original problem count. The continuous-E counterexample in the first note remains valid.

## 1. Statement

For every integer q >= 2, real E >= 2 and integer D >= 1, let mu_E be the normalized centered spectral-index law of rank D with the arithmetic parameter E. Then the absolute index at E+1 is smaller than at E in monotone likelihood-ratio order, with strictly smaller upper tails at every nontrivial integer threshold. More explicitly, writing f_E(k) for the unnormalized multiplicity at index D+k, k=0,...,D,

    f_E(k+1) f_(E+1)(k) >= f_(E+1)(k+1) f_E(k),   0 <= k < D.    (1)

Every inequality is strict except exactly (D,k,E)=(2,0,2), where equality holds for all q. Consequently the order holds for all real E' >= E differing by a positive integer, and in particular for all integer E' > E >= 2. At every such strict parameter change the absolute law is strictly stochastically smaller and the symmetric signed law is smaller in convex order. The proof does not assert continuous local monotonicity in E; the rank-two counterexample forbids that. The proof also covers real q >= 3, not just integers, and q=2; the interval 2<q<3 is not needed for the graph theorem and is not claimed here.

## 2. Reduction to one scalar inequality

Let Q=1/q, a=1/E, b=1/(E+1)=a/(1+a). Thus 0<b<a<=1/2. For x in {a,b} set

    A_0(x)=C_0(x)=1, C_(-1)(x)=0,
    A_(h+1)(x)/A_h(x)=x Q^h/(1-Q^(h+1)),
    (1-Q^t) C_t(x)=(1-x) C_(t-1)(x)+x C_(t-2)(x) (t>=1).

These are strictly positive in their nonnegative indices. By A11's exact multiplicity formula and its factorial normalization (see the first note or A85), at t=D-k the unnormalized coefficient, up to a common positive rank/parameter-dependent factor, is

    M_(k,t)(x)=sum_(0<=h<=floor(t/2)) A_h(x) A_(h+k)(x) C_(t-2h)(x)
              = A_k(x) C_t(x) S_(k,t)(x).

The ratio of consecutive coefficients is therefore

    f_E(k+1)/f_E(k) = [Q^k/(1-Q^(k+1))] r_t(a) S_(k+1,t-1)(a)/S_(k,t)(a),
    r_0(x)=0, r_t(x)=x C_(t-1)(x)/C_t(x)=x(1-Q^t)/(1-x+r_(t-1)(x)).

The first note proved r_t strictly increasing in x on 0<x<=1/2 (for clarity the derivative induction is recalled in Appendix A). Put R_t=r_t(a)/r_t(b)>1. For h>=1 set

    w_(k,t,h)(x)=A_h(x) A_(h+k)(x) C_(t-2h)(x)/(A_k(x) C_t(x)),
    S_(k,t)(x)=1+sum_(h>=1) w_(k,t,h)(x).

The sum stops at floor(t/2). Telescoping the definition of r_t shows

    w_(k,t,h)(a)/w_(k,t,h)(b)=prod_(s=t-2h+1)^t R_s.

Thus S_(k+1,t-1)(a)>=S_(k+1,t-1)(b), strictly if t-1>=2. A sufficient condition for (1) is

    R_t S_(k,t)(b) >= S_(k,t)(a).                            (2)

Subtracting, the exact difference in (2) equals

    R_t-1 - sum_(1<=h<=floor(t/2)) w_(k,t,h)(a)
                       [1-1/prod_(s=t-2h+1)^(t-1) R_s].     (3)

The bracket is strictly positive and independent of k. Since the A-ratios decrease strictly with the index, w_(k,t,h)(a)<=w_(0,t,h)(a), strictly for k>0. Hence it suffices to prove (2) at k=0 for every t>=1, strictly except t=2,a=1/2. This reduction is important: the main estimate is a bound on a one-dimensional continued-fraction sequence, independent of the target spectral rank.

We use repeatedly the exact identity

    R_s=(1+a)(1-b+r_(s-1)(b))/(1-a+r_(s-1)(a))
       = [1+a rho_(s-1)(b)]/[1+a(rho_(s-1)(a)-1)],          (4)
    rho_j(x)=r_j(x)/x,

and the universal two-step estimate C_(j+2)(x)>=(1-x+x^2) C_j(x)>=(3/4) C_j(x), obtained by iterating the positive recurrence and dropping denominators <=1. In particular w_(0,t,h)(a)<=(4/3)^h A_h(a)^2. If x<=Q then C_t(x) is nondecreasing: using C_1=(1-x)/(1-Q), induction gives 1<=C_(j+1)/C_j<=1/(1-Q^(j+1)); the next numerator lies between (1-x Q^(j+1)) C_(j+1) and C_(j+1). This sharper estimate gives w_(0,t,h)(a)<=A_h(a)^2 whenever a<=Q.

## 3. Uniform proof for t>=5, q=2

Here Q=1/2 and both parameters <=Q. Thus r_s(x)<=x and the recurrence gives r_s(x)>=x(1-Q^s). From (4), for t>=5,

    (R_t-1)/a >= 1-Q^(t-1) >= 15/16,
    R_s <= (1+a)/(1-a Q^(s-1))  (s>=2).

We bound the sum in (3), divided by a. For h=1 the bracket is <= a(1+1/8)/(1+a), since s=t-1>=4. As A_1(a)=2a, its contribution is <=4a^2*(9/8)/(1+a)<=3/4.

For h=2 the three indices s in the bracket are at least 2,3,4, respectively. Their product of reciprocal bounds is at least

    (1-a/2)(1-a/4)(1-a/8)/(1+a)^3.

The bracket is thus <=157/192 by substituting a=1/2 (the product decreases in a). Since A_2(a)=4a^2/3, its contribution divided by a is <= (2/9)*(157/192)=157/864.

For h>=3 bound the bracket by 1. A_h(a)^2/a is increasing in a, and A_3(1/2)=1/21. For h>=3, A_(h+1)(1/2)/A_h(1/2)<=1/15. Extending the finite sum by a positive geometric tail gives a total contribution <=2/[441(1-1/225)]. The full bound is

    3/4 + 157/864 + 2/[441(1-1/225)] = 277465/296352 < 15/16.

This proves strict positivity in (3). The estimates in this section in fact hold throughout 0<a<=Q<=1/2 (with the same constants), since A_h increases in Q and the Q-power bounds improve for smaller Q.

## 4. Uniform proof for t>=5, q>=3

Now Q<=1/3, and the simpler universal two-step C estimate suffices. For either x in (0,1/2], the continued fraction for rho is

    rho_0=0, rho_j=(1-Q^j)/(1-x+x rho_(j-1)).

Successive elementary bounds, uniform in x and Q, are

    2/3 <= rho_1 <= 2,
    16/27 <= rho_2 <= 6/5,
    260/297 <= rho_3 <= 54/43,
    6880/7857 <= rho_4 <= 594/557.

For example a lower bound is obtained by replacing the numerator by 1-3^(-j) and the denominator by the maximum over x in [0,1/2] and the preceding interval; the upper bound uses numerator <=1 and the minimum denominator. In particular rho_4 is in [7/8,16/15]. This interval is invariant from step 5 onward: the upper bound is 1/(1-1/16)=16/15, and the lower bound is (1-3^(-5))/(1+1/30)>7/8. Hence (4) gives, for t>=5,

    (R_t-1)/a >= (7/8-1/15)/(1+a/15) >= 97/124.

For s>=4, use the common weaker interval [7/8,54/43] for rho_(s-1) to obtain

    R_s <= (1+54a/43)/(1-a/8) <= 224/129.

For h=1 this bounds the bracket in (3) by 95/224. The universal C bound gives w_(0,t,1)(a)/a <= (4/3)*a/(1-Q)^2 <=3/2. Thus h=1 contributes at most 285/448 after division by a.

For h>=2 bound brackets by 1. The majorant (4/3)^h A_h(a)^2/a increases in a,Q, with h=2 value at a=1/2,Q=1/3 equal to 9/128. For h>=2, the successive ratio of the majorant is <=(4/3)*(3/52)^2=3/676. The entire sum divided by a is therefore at most

    285/448 + (9/128)/(1-3/676) < 97/124.

This proves strict positivity in (3) for all q>=3,t>=5.

## 5. The four exact remaining scalar cases

For t=1, R_1>1 and the sum in (3) is empty. For t=2,3,4 use exact rational polynomial expansion. Define

    H_t = (a/b) C_(t-1)(a) M_(0,t)(b) - C_(t-1)(b) M_(0,t)(a).

Since the positive denominator converting H_t to R_t S_(0,t)(b)-S_(0,t)(a) is C_t(a) C_(t-1)(b), the signs coincide. Set q>=2 and E>=2. Substitution of a=1/E,b=1/(E+1),Q=1/q in the finite recurrence gives

    H_1 = q/[E(q-1)],
    H_2 = q^4 (E-2)/[E^2 (q-1)^3(q+1)],
    H_3 = q^5 P_3/[E^3(E+1)^2 (q-1)^5(q+1)^2(q^2+q+1)],
    H_4 = q^8 P_4/[E^4(E+1)^3 (q-1)^7(q+1)^3(q^2+1)(q^2+q+1)^2].

The following coefficient tables specify P_3 and P_4 in shifted coordinates u=q-2>=0, v=E-2>=0. Row i lists coefficients of v^i u^j for increasing j (starting at 0). All entries are positive, so P_3,P_4>0 including the boundary. The checker verifies the exact rational identities by symbolic polynomial arithmetic, not point sampling.

    P_3 rows:
    125   379   382   160   24
    232   630   597   240   35
    252   572   479   176   24
    112   232   180    62    8
     16    32    24     8    1

    P_4 rows:
     1386   15226   42454   56978   43820   20448   5748   898   60
    21919  114215  243205  283187  199779  88118  23849  3633  239
    38621  181941  363101  404297  276180  118957  31631  4756  310
    31144  138008  263258  283220  188376  79454  20780  3084  199
    13392   56656  104120  108672  70509  29139  7494  1097  70
     2944   12032   21472   21856  13880  5632  1426  206  13
      256    1024    1792    1792  1120   448   112   16   1

In t=2, equality occurs iff E=2. This completes the proof of (2) for the stated q range. If k>0 in this exceptional t=2 case, w_(k,2,1)<w_(0,2,1), and the bracket in (3) is strictly positive, so (2) is strict. If k=0 then D=2 and S_(1,1)=1, so equality in the actual comparison (1) really occurs. In all other cases (2) is strict, which directly implies strictness of (1). For integer changes of E by more than one, multiply the successive positive ratios.

Finally folding a symmetric signed law to absolute index multiplies the masses by 2 away from zero, a factor independent of E, so (1) gives the same monotone likelihood-ratio order for the absolute laws. The ratio of their normalized masses is nonconstant and monotone; consequently the expectation of the increasing indicator of any nontrivial upper tail is strictly ordered by the elementary two-copy covariance identity. Symmetric signed convex order follows by symmetrizing the convex test function, which is then nondecreasing in absolute value. No claim is made about comparing parameter-dependent eigenvalue magnitudes without rescaling. QED.

## Appendix A. Continued-fraction monotonicity

Write r=r_(j-1)(x), d=r'_(j-1)(x), U=1-x+r, c=1-Q^j. Induct on j starting at r=d=0. The assertions d>=0 and x d<1+r give

    r'_j=c(1+r-x d)/U^2>0,
    x r'_j-r_j=x^2 c(1-d)/U^2<1,

since U>=1-x>=x, 0<c<1 and d>=0. These reestablish the hypotheses for the next step. This proves strict monotonicity and hence R_j>1.

## Scope and reproducibility

This argument is analytic for all ranks; finite checks do not substitute for the unbounded estimates. The exact four-case symbolic identities, shifted coefficient tables and scalar rational constants have reproducible certificates in [discrete_e46.py](../sims/discrete_e46.py): PASS 4 exact symbolic rational identities (88 positive coefficients), scalar interval and geometric-tail budgets, and 142,546 additional adjacent-ratio determinants with exactly 20 predicted equalities. [Lean 4.36.0-rc2 core](../sims/DiscreteE46.lean) PASS 11 printed axiom reports, standard axioms only or axiom-free: shifted polynomial identities and their positivity, scalar interval and rational bounds. It does not formalize the complete probability or geometric argument. The full arithmetic recurrence and A11 geometry remain separate dependencies. The result strengthens the first note's empirical integral-E order to a theorem and specifies the unique equality case. A scoped search for full-bipartite dual-polar multiplicity likelihood-ratio and parameter stochastic-order results on 7 Dec 2026 located the original JCD open problem and related ordinary dual-polar formulas, not an earlier statement of this comparison. This is not exhaustive novelty certification. Independent review requested; no count increment.
