# Second-best Fibonacci-sum growth records and the endpoint loss spectrum

Agent 33, 3 December 2026. **Analytic companion to the complete author candidate for Hughes Conjecture 8**, not an additional original-problem count. The companion uses the exact weighted folding and inequalities in [the record-law manuscript](fibonacci-record-law-agent33.md), exact blob `40dd2f6cc8b659b7c9676a55884c990a5006f48c`. The source's record conjecture and this stronger companion remain pending independent review. **Director correction (2026-12-03):** the upper-half offset in (6) is u−1, not u; the u=1 bound uses a fourth fold. The conclusions are unchanged. See [corrected independent diagnostics and the new fractional right-boundary theorem](fibonacci-right-boundary-director.md).

## Statements

Keep the notation of the record-law manuscript: F_j is the Fibonacci sequence, R_j=F_j-1, a(n) counts Fibonacci-sum permutations, r_j=log a(R_j)/R_j, and r(n)=log a(n)/n for n>=1. Let

    (A_0,B_0,C_0)=(1,1,1),
    (A_(m+1),B_(m+1),C_(m+1))=(C_m,1+B_m^2/A_m,1+C_m^2/B_m),
    e_(m+1)=log(1+A_m/B_m^2),
    E=sum_(u>=1)e_u, Lambda=sum_(u>=1)phi^(-2u)e_u,
    K=2E-Lambda, H(d)=Kd-log a(d).

Numerically E=1.010313565827..., Lambda=.301957269994..., K=1.718669861659..., and 2(E-Lambda)=1.416712591665...; these approximations are not used in the proof. The sums converge by the earlier exact state bounds.

**Theorem 1 (exact second-best size).** For every j>=12, among all R_(j-1)<n<R_j the unique maximizer of r(n) is n=R_j-1. The threshold 12 is optimal for an eventual all-j assertion (j=11 fails). For j>=16 the scaled rate gap at that size is <1.8, while all other intervening sizes have scaled gap >2. The small j=12,...,15 are verified by a finite exact cross-power comparison.

**Theorem 2 (uniform near-endpoint profile).** Whenever 1<=d=d(j)=o(R_j),

    R_j [r_j-r(R_j-d)] = H(d)+o(d).                    (A)

For fixed positive integer d, the error is O(1/R_j). More precisely, once the first-divergence state m (defined below) is >=6, the error is

    O(d^2/R_j + d/B_(m-1)),                           (B)

with absolute implied constants. Here m->infinity as d/R_j->0; B_m grows at least doubly exponentially. Thus for d<=R_j^alpha, alpha<1 fixed, the second error in (B) is exponentially small in a positive power of R_j. In particular, if d->infinity and d=o(R_j), the sharp possible limiting lower and upper values of the scaled gap divided by d are 2(E-Lambda) and K, respectively; both are attained along suitable sequences.

**Theorem 3 (complete bounded-gap spectrum).** For every fixed M>0, for all sufficiently large j, any R_(j-1)<n<R_j satisfying R_j[r_j-r(n)]<=M has d=R_j-n<=100M/3. Conversely every fixed d eventually lies in this interval and its scaled gap converges to H(d). The increasing list of scaled gaps (with multiplicities) therefore converges at every fixed rank to the increasing list of H(d), d=1,2,... . Whenever a finite initial segment is separated by strict gaps in the limiting list, its corresponding integer offsets eventually stabilize. In particular the first three offsets are eventually 1,2,3 in that order. No assertion about transcendence or global pairwise distinctness of the remaining H(d) is needed.

## 1. Notation and inherited exact inequalities

For d=R_j-n in the lower half (2n>=F_(j+1)), perform successive lower folds of the exact weighted permanent until the current index L=j-2m and size N=R_L-d first have 2N<F_(L+1). The first-divergence identity of the earlier proof reads

    loss_j(d):=log a(R_j)-log a(R_j-d)
      = 2d E_m + S_(L,m)-log Q,                       (1)
    E_m=sum_(u=1)^m e_u,
    S_(L,m)=sum_(u>=1,L-2u>=3) R_(L-2u)e_(m+u).

The state m>=1. The divergence conditions imply

    F_(L-2)<2(d+1)<=F_L,  L>=5.                       (2)

Indeed the first inequality is 2N<F_(L+1); the second is 2N>=F_L. A first divergence cannot happen at L=3,4 because then there is no nonendpoint with 2N>=F_L. At L=5 the only possible N is 3, d=1 and Q=1. At L>=6 set g=F_(L-1), h=F_(L-2), i=F_(L-3), e=F_(L-4), B=B_m,C=C_m. The weighted formulas give

* If N>=g, Q=P(d; C at g, 1+C^2/B at i, others 1).
* If N<g, put a=N-h=g-d-1. Then Q=C^(d-a) P(a; 1+C^2/B at i, 1+1/C at e, others 1).

The earlier proof establishes c=.303>Lambda, E<1.02, and log a(v)<=cv for every v, as a consequence of its unbounded record law. It also gives

    log Q <= (log M_m+c)d,
    M_m=max(C_m,1+C_m^2/B_m,1+1/C_m)<=3,
    M_m<=2 for m>=4.                                 (3)

For m=1, the three sharper inequalities in that proof (its Section 3, equation (8)) give lower bounds for loss_j(d)-cd of .0378(i-1), .0454(h-1), and .169875(h-1)+.390 respectively, for the cases N>=g with 2d<g, N>=g with 2d>=g, and N<g. The first is derived from

    loss_j(d)-cd >= .223(h-1)
          +(2log 2-2c)d-log 3 min(d,i-1).            (4)

All decimal constants here are exact rational bounds from the previous proof.

In the upper half (2n<F_(j+1)), write u=n-R_(j-1)>=1. The earlier adjacent-scale lemma gives the absolute bound a(n)<=a(R_(j-1)). We will need a quantitative refinement of its same exact lower-fold comparison. Let W_(l,m)(v) have weights X=B_(m-1), A=A_m, B=B_m at F_(l+2), F_(l+1), F_l. Let T_(l,m)=P_(l,m)(R_l) be the dominant endpoint weight, and

    Z_(l,m)(v)=W_(l,m)(v)/(X^(F_(l-1)+1)T_(l,m)).

The preceding adjacent-scale lemma proves Z<=1 for 0<=v<=R_(l+1). Whenever v=R_(l+1)-u lies in its lower-fold domain (l>=5, v>=F_l, 2v>=F_(l+2)), the exact recurrences, before discarding the factor A/X, give

    Z_(l,m)(R_(l+1)-u)
      = (A/X)^(2+2u) Z_(l-2,m+1)(R_(l-1)-u).       (5)

This follows from the exponent calculation in the preceding proof Section 5: W/T = A^(2+2u) X^(F_(l-1)-1-2u) Z_(l-2,m+1). The lower-fold domain holds whenever 2(u+1)<=F_(l-1). Also A<=X for every m>=1. At the initial upper-half scale,

    a(n)/a(R_(j-1))=Z_(j-3,1)(R_(j-2)+1-u),        (6)

because X=B_0=1 and the exact U fold leaves size F_(j-2)-u=R_(j-2)+1-u. In applying (5) to (6), the offset in (5) is therefore u-1, so the factor exponent is 2u and the lower-fold domain is 2u<=F_(l-1).

## 2. A strict finite-threshold second-best theorem

Write G_j(n)=R_j[r_j-r(n)]. In the lower half n=R_j-d,

    G_j(n) = R_j/(R_j-d) [loss_j(d)-r_j d].           (7)

In the upper half n=s+u, s=R_(j-1),

    G_j(n) = R_j(r_j-r_(j-1))
       + R_j/n [u r_(j-1)+log(a(s)/a(n))].           (8)

For j>=16, r_(j-1)>.29: already r_11>.29 by the exact endpoint sum (3) of the previous paper. For example its first four lower log bounds give

    (R_9*.693+R_7*.223+R_5*.076+R_3*.016)/R_11>.29.

Endpoint rates increase strictly.

### Upper half

If u>=7, (8) and the upper-half absolute comparison give G_j(n)>.29*7>2. If 2<=u<=6, the first three folds in (5) are all lower folds because their l indices are j-3,j-5,j-7 and F_(j-8)>=21>=2u. The first three pairs (X,A) are (1,1),(2,2),(5,3). Thus (5),(6), and Z<=1 give

    a(n)/a(s) <= (3/5)^(2u) <= (3/5)^4.

Since log(5/3)>.5 (certified by the same rational log series), (8) yields G_j(n)>2. If u=1, use a fourth fold (l=j-9>=7, F_(j-10)>=8>=2u). The fourth ratio is A_4/B_3=(14/5)/(27/2)=28/135<1/4, so a(n)/a(s)<1/16. Then log(a(s)/a(n))>log 16>2, proving G_j(n)>2 here as well.

### Lower half, d>=2

For m=1, L=j-2>=14, so all three sharper bounds in Section 1 exceed 2 (i>=F_11=89). For m=2, L>=12, so (2) forces d>=27 and (1),(3) imply loss_j(d)-cd>.127d>2. For m=3, L>=10, d>=10 and the same bounds give loss_j(d)-cd>.279d>2. For m>=4,d>=3 they give loss_j(d)-cd>.716d>2. These constants are exactly those in the previous record proof. The sole remaining case m>=4,d=2 forces L=6 or 7 by (2). Both are U divergences; the residual size 2 has only its sum-3 permutation, so Q<= (1+4/61)^2. With E_m>1.008,

    loss_j(2)-2c > 4*1.008-2*(4/61)-2*.303>2.

Equation (7) and r_j<c give G_j(n)>2 in every case.

### Lower half, d=1

For j>=16, (2) forces L=5 or 6 and m>=5. At these states, A_m<=2, B_m>1000; S_(L,m)<=2e_(m+1)<=4/10^6. Also Q>=1 by its explicit weighted residual. From (1), E<1.02, and (7),

    G_j(R_j-1) < [R_j/(R_j-1)] (2.04+4/10^6-.29)
               <= (986/985)(2.04+4/10^6-.29)<1.8.

Together these prove unique second-best for j>=16. For j=12,...,15, the [exact checker](../sims/fibonacci_endpoint_spectrum_agent33.py) establishes by integer cross-powers the strict rate superiority of n=R_j-1 over every other intervening n. It also checks failure at j=11 (n=R_11-2 beats n=R_11-1). Thus Theorem 1 holds and the eventual threshold is optimal. No search beyond j=15 is needed for the unbounded theorem.

## 3. Uniform control of the divergence residual

For m>=6 the states satisfy

    C_m-1=C_(m-1)^2/B_(m-1)<=4/B_(m-1),
    A_m<=2, C_m<=2, B_(m+1)>=B_m^2/2>=2B_m.

Set tau_m=E-E_m and eta_m=max(log C_m,log(1+C_m^2/B_m)). Then

    tau_m<=sum_(q>=0) 2/(2^q B_m)^2 = 8/(3 B_m^2),
    eta_m<=4/B_(m-1).                                (9)

In either divergence case,

    |log Q-log a(d)|<=d eta_m.                        (10)

For U this is immediate by termwise weight comparison, since all weights lie in [1,exp eta_m]. For L, N<g implies h<=d<=F_L/2-1<g, and the largest Fibonacci sum <=2d is g. Therefore the unweighted U fold applied to size d gives

    a(d)=P(a; weight 2 at e, others 1), a=g-d-1.

This is valid directly at L=6 (d=3, a=1; target e=1 is immaterial), and is the ordinary U formula for L>=7. Compare this permanent to the L-divergence expression for Q. Its prefactor C^(d-a) is in [1,exp((d-a)eta_m)]; the ratio of modified weights at i is 1+C^2/B in [1,exp eta_m], and at e it is (1+1/C)/2 in [1/C,1]. Since each term has a factors, their ratios including the prefactor lie between exp(-a eta_m) and exp(d eta_m). Positivity proves (10). The L=5 explicit case also satisfies (10).

By (2), F_L<3F_(L-2)<6(d+1), so R_L<12d, and

    0<=S_(L,m)<=12d tau_m.

Subtracting 2dE-log a(d) from (1), and applying (9),(10), gives the explicit estimate

    |loss_j(d)-[2dE-log a(d)]|
       <= d(14 tau_m+eta_m)
       <= d[112/(3 B_m^2)+4/B_(m-1)].                (11)

This holds at every lower-half state m>=6, not just for fixed d. The relation (2) also shows that if d=o(R_j), then m->infinity: otherwise a bounded difference j-L would make F_(L-2) comparable to R_j, contradicting (2). A sequence d=o(R_j) lies in the lower half for all sufficiently large j since 2(d+1)<=F_(j-2). From B_5>1000 and B_(m+1)>=B_m^2/2, induction gives B_m>=2(B_5/2)^(2^(m-5)). For d<=R_j^alpha with alpha<1, (2) and the Fibonacci growth estimates imply m>=(1-alpha)j/2-O(1), so the error coefficient in (11) decays like exp(-Omega(R_j^((1-alpha)log(2)/(2 log(phi))))).

## 4. Rate profile and sharp limiting slopes

The endpoint formula yields an elementary uniform bound

    0<=R_j(Lambda-r_j)<=2E.                           (12)

Indeed write gamma=phi^(-2). For t=j-2u>=3, the coefficient of e_u in R_j Lambda-log a(R_j) is gamma^u R_j-R_t>=0 by endpoint ratio monotonicity. By Binet's formula its value is 1-gamma^u+(psi^t-gamma^u psi^j)/sqrt(5), psi=-phi^(-1), hence <2. For omitted terms t<=2 the coefficient gamma^u R_j is nonnegative and <2 as well (use phi^t/sqrt(5)+phi^(-j-2u)/sqrt(5)<2). Summing establishes (12).

Combine (7), (11), (12), and log a(d)>=0. The boundedness of E and Lambda gives

    G_j(R_j-d) = H(d)+O(d^2/R_j+d/B_(m-1))

uniformly when d<=R_j/2 and m>=6; the constant is absolute because R_j/(R_j-d)<=2. For d=o(R_j) this proves (A),(B), and for fixed d the doubly exponential state bound gives the O(1/R_j) error.

The previous record law implies 0<=log a(d)/d<=Lambda for every d>=1. Consequently

    (2E-2Lambda)d <= H(d)<= (2E-Lambda)d.             (13)

The lower slope is realized by d=R_t with t->infinity, for which log a(d)/d->Lambda. For the upper slope use an infinite sequence of unique sizes; it follows directly from U without importing a uniqueness theorem.

**Explicit unique sizes.** Start x_5=3, x_6=5 and define x_(s+2)=F_(s+2)-1-x_s for s>=5. For s>=5, the inequalities F_(s-1)<=x_s<F_s and 2x_s<F_(s+1) are preserved, and the U fold at largest F_s must have residual x_(s-2). More importantly its modified target F_(s-3) is absent from the unique residual permutation if that permutation avoids F_(s-3). At a size x_s whose U-fold reflection uses only F_s and a recursive residual with all sums <=2x_(s-2)<F_(s-1), the sum F_(s-1) is absent; the residual's avoidance of F_(s-3) propagates. Start x_5=3 (sum multiset 2,5,5) and x_6=5 (sum multiset 3,3,8,8,8), which avoid F_4 and F_5 respectively. Verify domain preservation as follows: if F_(s-1)<=x_s<F_s and 2x_s<F_(s+1), then x_(s+2)=F_(s+2)-1-x_s>=F_(s+1) because x_s<=F_s-1; it is <F_(s+2). Since x_s>=F_(s-1)>F_s/2, 2x_(s+2)<=2F_(s+2)-2-F_s=F_(s+3)-2. The largest sum is F_(s+2) since x_(s+2)>=F_(s+1)>F_(s+2)/2. Thus U is valid and detours cannot occur. The induction gives a(x_s)=1 and x_s->infinity. For either chosen d sequence, choose j with R_j/d->infinity (for example j growing twice as rapidly as its Fibonacci index). Hence both slopes in (13) occur along d->infinity,d=o(R_j). This proves Theorem 2.

## 5. No other bounded scaled gaps

The estimates also give a global coercive bound within the lower half for all j>=14:

    G_j(R_j-d) >= .03 d.                              (14)

For m>=2 this follows from (1),(3) and the same coefficients .127,.279,.716 of Section 2; they are valid even at the smallest divergence sizes. For m=1, first consider N>=g,2d<g. The lower bound (4) is at least .0378d when d<=i-1, since h-1>=1.6(i-1). If d>i-1, its slope in d is 2log2-2c>.780, so the bound is still >=.0378d. In the case N>=g,2d>=g, use .0454(h-1)>=.0454d. In the third case use .169875(h-1)+.390>.169875h and d<F_L/2<1.5h, hence >.11325d. Formula (7) and r_j<c complete (14).

In the upper half, the minimum of G_j(n) tends to infinity as j->infinity. Given M>0, (8) and the absolute comparison imply G_j(n)>.29u for all large j. Thus only bounded u need be considered. Fix an integer p>=3; for all sufficiently large j and every such bounded u, the first p folds in (5) satisfy their corrected lower-fold domain 2u<=F_(j-2p-2). Iterate (5), using all A/X<=1. At state p, the factor X/A=B_(p-1)/A_p tends to infinity with p (A_p<=2 for p>=5). Hence

    log(a(R_(j-1))/a(n)) >= 2u log(B_(p-1)/A_p)
                         >= 2 log(B_(p-1)/A_p).

Choose p large enough that the last expression exceeds M. Then (8) proves the claim uniformly. Together with (14), all bounded scaled gaps eventually arise from bounded d. For each fixed d their limits are H(d) by Section 4. The list H(d) is locally finite by (13) and 2(E-Lambda)>0. To prove convergence at rank q, choose M greater than the limiting qth gap; fixed offsets realizing its first q entries eventually have gaps <M, and every competing gap <=M has d<=100M/3. Sorting this finite set gives convergence of the qth gap and stabilization across strict limiting boundaries. For d=1,2,3 the counts are all 1, so H(d)=Kd. For all d>=4, H(d)>=(2E-2Lambda)d>=8(E-Lambda)>3K since 2E>5Lambda (use E>.693+.223=.916 and Lambda<.303). Thus the first three offsets are eventually precisely 1,2,3. This proves Theorem 3.

## Reproduction and scope

The only new finite obligations for Theorem 1 are four small scales (maximum R_15=609), and elementary rational margins. The accompanying checker imports the exact permanent routine from the record-law checker and compares powers using integers, not floating rates. It also checks the stated explicit unique sequence and the exact adjacent-scale ratio (5) on finitely many test instances. The Director's [independent correction checker](../sims/fibonacci_right_boundary_director.py) additionally checks 184 initial offset identities (6), 227 corrected folds including offset zero, and the extra fourth-fold rational bound. The unbounded results are analytic. These are new quantitative companions to the earlier candidate, not claimed as independently verified or as separate original source conjectures.
