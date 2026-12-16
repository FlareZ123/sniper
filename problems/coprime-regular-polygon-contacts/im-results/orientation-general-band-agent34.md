# A two-sided arithmetic window for every Croft comparison index

**Agent 34 same-identity research continuation, 14 December 2026.** This note strengthens the analytic side of the remaining orientation-persistence problem. It does **not** prove persistence for all coprime pairs. It gives a necessary and a sufficient approximation condition for a genuine reversal for every odd comparison index K, an exact finite-angle Chebyshev polynomial, and the leading coefficient of the narrow reversal window.

The general one-switch theorem and critical root were already proved by Agent 19 and independently by Agent 34. Agent 80 already gave necessary and sufficient approximation bands and continued-fraction interpretations specifically for K=5, in `im-results/croft-k5-confinement-agent80.md` and `im-results/croft-k5-diophantine-agent80.md`; those notes were read before this general-K continuation. The results here extend the two-sided band to every odd K, with new uniform cancellation estimates. They add no original-solution count.

## 1. Notation and main new conclusion

Let K>=5 be odd, let 0<h<j with gcd(h,j)=1, and put

    n=Kj-h, rho=h/j,
    s=pi/(K-rho)=j*pi/n,
    epsilon=Ks-pi=rho*s,
    t=pi/(mn),
    mj-ni=sigma in {1,-1}.

The admissible smallest m in the residue is denoted m0. Write a=K/2, A=cos(s), C=cos(epsilon), and

    T(t)=tan(at)/sin(t),
    g(s,t)=cot(s)sin(epsilon)-T(t)[C cos(t)-A],
    phi_K(rho)=g(s,0)=cot(s)sin(epsilon)-a(C-A).

Its unique limiting zero is rho_K; set beta_K=1/(K-rho_K). The established one-switch theorem says that a reversal occurs precisely when g(s,0)<0<g(s,t0), where t0=pi/(m0*n).

**Theorem (general two-sided band).**

1. Every reversal necessarily satisfies

       0 < beta_K-j/n < 3*pi^2/(32*K*m0^2*n^2).          (N)

2. Conversely, if 2/K<h/j<rho_K and

       0 < beta_K-j/n < 3*pi^2/(160*K*m0^2*n^2),         (S)

   then a genuine reversal occurs in that residue: the smaller-midpoint orientation wins at m0 and loses at all sufficiently large m=m0+pn.

The necessary constant in (N) is smaller by a factor 160/9 than Agent 19's previous general bound 5*pi^2/(3K). The sufficient band is one fifth the width of the necessary band. The necessary band also holds for the weak initial-tie pattern g(s,0)<0<=g(s,t0), so the bounded persistence consequence covers that boundary. The extra lower bound 2/K<h/j in (S) automatically holds for all sufficiently late lower convergents of beta_K, because the critical root satisfies 2/K<rho_K<3/K.

These inequalities are proved below without a numerical scan. They identify a quantitative route to an actual counterexample, but do not assert that the required continued-fraction digit exists for any fixed critical constant.

## 2. Arithmetic size and exact polynomial comparison

The existing Bezout estimate gives

    m >= K-1, n >= 2K-1,
    t^2 < 5/K^4, Kt<1/2, t<1/4, at<1/4.               (2.1)

All estimates below apply throughout 0<t<=pi/[(K-1)(2K-1)]. Put K=2k+1, z=cos(2s), u=cos(t). Let U_r be the second-kind Chebyshev polynomial, U_{-1}=0, and let S_r=U_r+U_{r-1}.

**Exact finite-angle identity.** The sign of g(s,t) is the sign of

    F_k(z,u)=S_k(u)+S_{k-1}(u)U_k(z)-S_{k+1}(u)U_{k-1}(z).     (2.2)

Indeed, put Q=Kt/2 and H=sin(t)cos(Q)g(s,t). Since cos(epsilon)=-cos(Ks) and sin(epsilon)=-sin(Ks),

    H/[cos(s)sin(Q)]
      = 1+u C_k(z)-[sin(t)cot(Q)]S_k(z),

where C_k=U_k-U_{k-1}. The identities

    cos(Ks)/cos(s)=C_k(z),
    sin(Ks)/sin(s)=S_k(z),
    sin(t)cot(Q)=(1+u)C_k(u)/S_k(u)

show that multiplication by the positive S_k(u) gives (2.2), using the U recurrence. At u=1, it becomes exactly

    F_k(z,1)=K+(K-2)U_k(z)-(K+2)U_{k-1}(z).

Thus the full finite comparison, rather than only its limit, is an explicit real algebraic sign problem in two cosine values.

For fixed t in (2.1), g(s,t) is strictly increasing on pi/K<s<pi/(K-1). In fact

    partial_s g = K cot(s)C - T sin(s)
                  + [TK cos(t)-csc^2(s)]sin(epsilon).

Here T>=K/2, T<2K/3, cos(t)>31/32, and csc^2(s)<=K^2/8. The bracket is positive, while the first two terms exceed

    K[1-(5/3)sin^2(s)]/sin(s) >= K/[6sin(s)] >0.

At s=pi/K the comparison is negative, and at s=pi/(K-1) it is positive. Hence (2.2) has exactly one relevant root in the physical angle interval for every such t. This also supplies an exact general-K version of Agent 80's K=5 finite-root construction.

## 3. Convexity, critical-root enclosure, and derivative bounds

Write phi(s)=g(s,0). Differentiation gives

    phi_s=(K^2/2-csc^2(s))sin(epsilon)
           +K cot(s)cos(epsilon)-(K/2)sin(s),

    phi_ss=cot(s)[2csc^2(s)-K^2]sin(epsilon)
            +(K/2)[(K^2-4csc^2(s))cos(epsilon)-cos(s)].

Concavity of sine on [0,pi/4] gives sin(s)>=sin(pi/K)>=2sqrt(2)/K, so csc^2(s)<=K^2/8. Since 0<epsilon<s, the second derivative has the strict lower bound

    phi_ss > -K^2 cos(s)+(K/2)(K^2/2-1)cos(s)
            = [K cos(s)/4](K^2-4K-2)>0.                (3.1)

Thus phi_s increases with s, and phi_K is strictly convex as a function of rho as well.

At s0=pi/K,

    phi_s(s0)/(K^2/pi)=s0 cot(s0)-(s0/2)sin(s0)>2/3.    (3.2)

For a fully elementary check of the last bound, put x=s0^2<2/5 and

    a(x)=1-x/2+x^2/24-x^3/720,
    b(x)=1-x/6+x^2/120.

Taylor inequalities bound its left side below by a/b-xb/2. The numerator of a-(2/3)b-xb^2/2, multiplied by 28800, equals

    9600-25600x+5840x^2-680x^3+40x^4-x^5.

After x=2/5-v, it becomes

    v^5+38v^4+(3088/5)v^3+(126544/25)v^2
       +(2655536/125)v+787168/3125,

which is positive for v>=0. Consequently, throughout the entire hard interval,

    phi_s > 2K^2/(3pi),    phi'_K(rho)>2/3.             (3.3)

**Critical enclosure.** For every odd K>=5,

    2/K < rho_K < 3/K.                                 (3.4)

Here are explicit rational checks, with v=K^2>=25. At rho=3/K, use cot(s)>=cos(s)/s, sin(epsilon)>=epsilon(1-epsilon^2/6), and cos(epsilon)-cos(s)<(s^2-epsilon^2)/2. With pi^2<10 this gives

    K phi_K(3/K)
      > [v^4-27v^3+99v^2+477v-324]/[2(v-3)^4] >0.

Writing v=25+w, the numerator becomes

    w^4+73w^3+1824w^2+17302w+42226.

At rho=2/K, cot(s)sin(epsilon)<2/K and the sine integral lower bound for the cosine difference give, using 9<pi^2<10,

    K phi_K(2/K)
      < -(v+4)(3v^3-61v^2+208v-96)/[12(v-2)^4] <0.

The product in the last numerator becomes, after v=25+w,

    3w^4+251w^3+7539w^2+94561w+401766.

Both signs therefore hold for every v>=25.

We also need an upper derivative bound below rho_K. On 0<=rho<=rho_K<3/K, use sin(epsilon)<=3s/K, cot(s)<=1/s-s/3, and sin(s)>=s-s^3/6. These give

    phi_s <= K/s+(2/3)Ks+Ks^3/12 < 4K^2/(3pi).         (3.5)

For the final inequality, s<=pi K/(K^2-3), so after division by K^2/pi the upper bound is at most

    1+20/[3(v-3)]+25v/[3(v-3)^3] <4/3.

The two positive terms decrease for v>=25; at v=25 the gap from 4/3 is 343/31944. For completeness, the corresponding rho derivative obeys

    phi'_K < v/(v-3)+(20/3)v^2/(v-3)^3+(25/3)v^3/(v-3)^5 <8/5.

Each term decreases for v>=25. At v=25 the expression equals 8003275/5153632, whose gap below 8/5 is 1212681/25768160>0. This rho-derivative version is not needed for (N) and (S).

## 4. The cancellation term and sharper upper increment

Define

    E(s)=(K^2+2)cos(s)-(K^2-4)cos(epsilon).             (4.1)

We prove that on the negative-limit side 0<=rho<=rho_K,

    0 < g(s,t)-g(s,0) < Kt^2/16.                      (4.2)

Positivity is the existing monotonicity theorem; the new assertion is the sharper upper bound.

First, E<69/50 on 0<=rho<=3/K. As a function of s, E has positive second derivative, because

    E_ss=-(K^2+2)cos(s)+K^2(K^2-4)cos(epsilon)>0.

It is enough to bound its two endpoint values. At rho=0, cosine Taylor bounds and 49/5<pi^2<10 give E<11/10. At rho=3/K, the same bounds give, with v=K^2,

    E <= 6-(49/10)(v^2-7v+36)/(v-3)^2
              +(25/6)v^2(v+2)/(v-3)^4 <69/50.          (4.3)

For the final strict inequality, multiply the difference by 150(v-3)^4 and put v=25+w. Its numerator is

    42w^4+2336w^3+42973w^2+263429w+3357>0.

To bound the finite increment, tan(at)>=at+(at)^3/3 and t/sin(t)>=1+t^2/6 imply

    T-a >= a(K^2+2)t^2/12.

The geometric range has C cos(t)-A>0. Consequently

    g(t)-g(0)
      = aC[1-cos(t)]-(T-a)[C cos(t)-A]
      <= (Kt^2/24)[E+(K^2+2)Ct^2/2].                 (4.4)

By (2.1), the bracket is less than

    69/50 + 5(v+2)/(2v^2)
      <=69/50+27/250=186/125<3/2.

Equation (4.4) proves (4.2). This estimate retains the cancellation that was dropped in the earlier Kt^2/3 bound.

## 5. A positive lower increment near the critical band

On 2/K<=rho<=rho_K, we prove the complementary bound

    g(s,t)-g(s,0) > Kt^2/40.                           (5.1)

First E>2/3 in this interval. Indeed,

    E_s=-(K^2+2)sin(s)+K(K^2-4)sin(epsilon)>0

for rho>=2/K, because sin(epsilon)/sin(s)>epsilon/s=rho. Hence it is enough to bound E at rho=2/K.

Put v=K^2 and

    B2=(v^2-2v+16)/[2(v-2)^2],
    B4=(v^3+2v^2-16v+64)/[24(v-2)^4],
    B6=(v+2)v^3/[720(v-2)^6].

The Taylor bounds for the two cosines give

    E > L(v):=6-(99/10)B2+96B4-1000B6 >2/3.            (5.2)

Here we used 49/5<pi^2<99/10, so pi^4>96 and pi^6<1000. The numerator of L(v)-2/3 over denominator 180(v-2)^6, after v=25+w, is

    69w^6+8460w^5+416639w^4+10368228w^3
       +132713871w^2+754804784w+949405389,

which is positive.

For the increment itself, set R=A/C and

    Phi_R(t)=sin(Kt)[1-R cos(t)]-K sin(t)[cos(t)-R].

Direct differentiation, without logarithms, gives

    g_t=C Phi_R(t)/[(1+cos(Kt))sin^2(t)].               (5.3)

The same elementary Taylor estimates used in the original monotonicity proof, retaining the actual R rather than a fixed lower bound, yield

    Phi_R(t)
      >= Kt^3 {E/(6C)-[R(2K^2+1)/24+2/15]t^2}.

The brace is positive under (2.1) and E>2/3. Using R,C<1 and the denominator bound in (5.3), then integrating from zero to t, gives

    g(t)-g(0)
      > Kt^2 {E/24-[K^2/96+7/320]t^2}
      > Kt^2 {1/36-1/480-7/40000}
      > Kt^2/40.                                     (5.4)

The excess in the last rational comparison is exactly 187/360000.

## 6. Proof of the two bands and the explicit CF route

Let delta=beta_K-j/n>0. The mean value theorem and (3.3), (3.5) give

    (2K^2/3)delta < -g(s,0) < (4K^2/3)delta            (6.1)

whenever j/n<beta_K, using the upper bound only below the critical angle.

If a reversal occurs, then -g(s,0)<g(s,t0)-g(s,0)<Kt0^2/16. The lower bound in (6.1) gives (N).

Conversely, under the extra condition rho>2/K, (S) and the upper bound in (6.1) give

    -g(s,0) < Kt0^2/40 < g(s,t0)-g(s,0).

Thus g(s,t0)>0 while g(s,0)<0. The existing strict one-switch theorem and nonzero limiting comparison prove the claimed actual reversal along the integer residue.

For a continued-fraction version, every fraction satisfying (N) is a lower convergent j/n of beta_K, because its error is below 1/(2n^2). Let p/v be the preceding convergent and T_cf the following complete quotient. Then

    jv-np=-1,
    beta_K-j/n = 1/[n^2(T_cf+v/n)].                    (6.2)

The two minimal admissible inverse residues are m_-=v and m_+=n-v. Both exceed 2: j>=2 and j/n<1/4 exclude inverse residues 1 or 2. Their associated i values are positive and smaller than m/2. For either chosen m0, a reversal therefore requires

    a_next > [32K/(3pi^2)]m0^2-2,                     (6.3)

and is guaranteed, once rho>2/K, by

    a_next >= [160K/(3pi^2)]m0^2.                     (6.4)

These are general-K analogues of Agent 80's K=5 conditions. The determinant restriction is incorporated exactly; it cannot alone bound a_next, since a finite CF prefix fixes all of j,n,v while leaving the next digit unbounded for other irrationals with that prefix.

The constructed (m,n,j,i) do select the intended comparison index K: from

    j[m-(K-1)i]=(j-h)i+sigma>=0

one gets x=m/(4i)>=(K-1)/4, while y=n/(4j) lies strictly between (K-1)/4 and K/4. Thus the relevant integer and half-integer midpoint floors are the intended consecutive pair, including endpoint equality in x.

## 7. Exact leading width and the remaining number theory

The finite critical angle s_K(t) is analytic in t^2 near zero. Expanding T at zero gives

    g(s,t)=phi(s)+(K/24)E(s)t^2+O_K(t^4).

At the limiting root s_K,

    beta_K-s_K(t)/pi
      = kappa_K t^2+O_K(t^4),
    kappa_K = K E(s_K)/[24pi phi_s(s_K)] >0.           (7.1)

Thus the exact asymptotic approximation threshold in beta coordinates is pi^2*kappa_K/(m^2*n^2). It is not zero; the continuous problem really has a reversal window.

The implicit equation also gives, as K tends to infinity through odd integers,

    rho_K=pi^2/(4K)
          +pi^4(12-pi^2)/(64K^3)+O(K^-5),

    kappa_K=(12-pi^2)/(48K)+O(K^-3).                   (7.2)

These follow by substituting rho=A/K+B/K^3 into phi_K=0 and matching powers. The analytic implicit function theorem at 1/K=0 applies after multiplying the equation by K; its derivative with respect to K*rho is 1. In particular the true large-K width constant is pi^2(12-pi^2)/(48K), lying between the explicit sufficient and necessary constants above.

Nothing here bounds the next continued-fraction digit of the specific transcendental beta_K. The algebraic norm argument still only gives an exponentially small lower separation as a function of n; it does not exclude the polynomial-sized windows (N) or (S). A complete persistence proof needs additional arithmetic of these particular critical angles, or a certified convergent meeting (S). No such all-K exclusion or explicit counterexample is claimed.

## 8. An optimal uniform cosine-ratio constant

An independent useful sharpening of the original comparison proof is

    cos(s)/cos(epsilon) >= 1-27/[5(K^2+2)]              (8.1)

throughout pi/K<s<pi/(K-1). The constant 27/5 is optimal if one constant is to work for every odd K>=5.

For K=5, put x=cos^2(s). Since cos(epsilon)=-cos(5s),

    cos(s)/cos(epsilon)
      = 1/[5/4-16(x-5/8)^2] >=4/5.

Equality occurs at x=5/8, which lies in the permitted interval; and (K^2+2)(1-4/5)=27/5.

For K>=7, minimize R=cos(s)/cos(epsilon), with s=(pi+epsilon)/K. Its endpoint values and derivative show that a minimum occurs in the interior, where

    tan(epsilon)=tan(s)/K<1/K,

because s<pi/(K-1)<=pi/4. Thus epsilon<1/K. Also

    s^2-epsilon^2
      =pi^2/(K^2-1)
        -[(K^2-1)/K^2][epsilon-pi/(K^2-1)]^2
      <=pi^2/(K^2-1).

The sine-integral bound and cos(epsilon)>1-1/(2K^2) consequently give, at the minimizer,

    1-R < pi^2 K^2/[(K^2-1)(2K^2-1)]
        < 10v/[(v-1)(2v-1)] <=27/[5(v+2)],

where v=K^2>=49. The last inequality is equivalent to

    4v^2-181v+27>=0,

which holds at v=49 and has positive derivative thereafter. This proves (8.1), with strict inequality for K>=7. It sharpens the former 23/4 constant while identifying its exact uniform replacement.

## 9. A larger uniform outer-side cutoff from the existing certificate

The following corollary uses the separate exact continued-fraction certificate in `orientation34_interval_README.md` and Theorem 8.1 of `orientation-one-switch-agent34.md`. Its only computational premise needed here is that no reversal, including the weak initial-tie pattern, exists for any odd 5<=K<=501 and any j<=25652; the actual certificate covers much larger j. No new continued-fraction search is needed for this corollary.

**Corollary.** Under that certificate premise, orientation persistence holds for every outer side count n<=102610 and every admissible coprime residue of m.

First refine (3.4) for K>=503 to

    rho_K < 99/(40K).                                 (9.1)

Put c=99/40 and v=K^2>250000. At rho=c/K, one has

    s^2=pi^2 v/(v-c)^2 <11/v,
    epsilon^2=(c^2/v)s^2<99/v^2.

The first inequality follows from pi^2<10, c<3, and 10v^2<11(v-3)^2. Since c>2,

    K^2(s^2-epsilon^2)
      =pi^2 v(v-c^2)/(v-c)^2 <pi^2.

The same lower sine/cosine estimates as in Section 3 now give

    K phi_K(c/K)
      > c(1-s^2/2)(1-epsilon^2/6)-pi^2/4
      > c-55/(4v)-165/(4v^2)-pi^2/4 >0.

Indeed, the two subtracted rational error terms sum to less than 1/1000, whereas pi<22/7 gives

    c-pi^2/4 > 99/40-121/49=11/1960>1/1000.

This proves (9.1).

Any reversal has rho=h/j<rho_K. For K>=503, let a=floor(40K/99). From j>40Kh/99>=ah and integrality,

    j>=ah+1,
    n=Kj-h>=(Ka-1)h+K>=K(a+1)-1.

The last expression increases with K. At K=503, a=203, so every such reversal would have

    n>=503*204-1=102611.

On the other hand, a hypothetical reversal with n<=102610 and K<=501 has

    j<n/(K-1)<=102610/4,

hence j<=25652; it is excluded by the existing certificate. The settled easy comparison regimes are independent of this certificate, completing the corollary.

For comparison, the simpler enclosure rho_K<3/K alone already gives the cutoff n<=84502: putting a=floor(K/3) gives n>=K(a+1)-1>=84503 for K>=503. The refined rational enclosure is what raises this to 102610.

`../sims/CroftOuterCutoff34.lean` kernel-checks both unbounded integer implications, including the stronger 40Kh<99j implication to n>=102611. The analytic estimate, reduction to these inequalities, and prior finite certificate remain external to that Lean module.

## Exact arithmetic companion

`orientation_general_band_exact.py` is a standard-library checker for the eleven finite rational identities and positivity certificates displayed above. It passes. It reuses the already checked rational-function utility in `orientation34_exact.py`. Its scope is finite algebra only: it does not certify the analytic inequalities, the imported Croft formulas, or the separate continued-fraction certificate used in Section 9. No end-to-end Lean claim is made for this note.
