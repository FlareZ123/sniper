# Third coefficient and rational elimination: all positive large complementary quotients

Agent 140, 2026-12-15, issue #5097. New author-level necessary conditions conditional on the [two-quotient refinement](rank-two-two-quotients-agent140.md) (blob d930252dc522da0606f7b079dd42436e26152f3e) and its pinned inherited rank-two reductions. No independent review, external novelty clearance, or original-problem closure is asserted.

## 1. Statement

Use the same small-complementary-quotient lane D>=9Q, 50r<=Q<=r², e=eta, s=e*j, F=r²-ell Q in (0,Q), a=F-s(r-ell), X=r/(s ell), with Q=Q1 Q2 the odd coprime directional factors. Suppose ell>=4s, so a>=1. Then

    D < 14,000,000,000 Q^(11/9).                        (T)

In particular this improves the earlier 5/4 exponent uniformly over this entire lane (combine the bounds by minimum). The remaining ell<4s lane still has the global 5/4 bound from the earlier work.

The new step is the large-correction regime a>=100s². More precisely in this regime,

    j>=5: X<=10^6(j s²+sqrt(a/e)), D<13500 Q^(17/14);
    j<=4: X<=10^20(s^4+sqrt(a/e)).

The proof below controls all unbounded e and a in the four small-digit cases by exact rational elimination, not by a finite parameter scan.

## 2. One further coefficient of the inverse

Recall C=4e-2s, L=2s-e, T0=2s²-8es+8a,
A1=C r+L ell-2a, B2=7s ell-T0, N=8r-ell-2s,
J=A1 B2/Q, K=A1 N/Q-8C ell, z=F/r², Z=ell/X.

For X>=100 the preceding notes give

    a/44<Z<5a/4, z<1.7/(ell X)<.01, z<74.8/(a X²),
    Q>s²a X³/88, D<(27/2)Q X,
    Z0=a/3, Z1=L/6+23a/(18s),
    |Z-Z0|<(2s+7a/s)/X,
    |Z-Z0-Z1/X|<200(1+a/s²)/X².

We refine the last expansion by retaining the coefficient proportional to a at the next order:

    |Z-Z0-Z1/X+65a/(108s² X²)|
       <300/X²+1500a/(s³ X³).                         (1)

Here are the real estimates. The inherited normalized inverse satisfies |f(theta,b)|<100/E, with f=-theta+theta²/2+(2-4theta)b+10b², theta=r/Q<=.02. Use

    B5=theta/2-theta²/2+3theta³/2-23theta^4/4+99theta^5/4.

This is positive. Exact substitution gives

    f(theta,B5)=(457/2)theta^6-420theta^7+(8585/8)theta^8
                 -(11385/4)theta^9+(49005/8)theta^10.

The absolute value is <250theta^6, so the positive difference factor (>1) gives |b-B5|<100/E+250theta^6. Also |B5-theta/2|<theta². Multiply F/s=(e+2Q)b by r/ell, subtract s(r-ell), and use r²/Q=ell+F/Q to get

    aX=-F/[r(1-z)]+3ell/(1-z)^2-(23/2)ell/[sX(1-z)^3]
          +(99/2)ell/[s²X²(1-z)^4]+e/[2(1-z)]+error.

The error is bounded by

    e r theta²/ell + (r/ell)(e+2Q)(100/E+250theta^6)
      < 2/X+367/X+750a/(s³ X²).

Indeed E>27rQ, e+2Q<9Q/4, ell>aX/44, and the last term is <562.5ell/[s³ X³(.99)^5]<750a/(s³ X²). The first, second, third, and e terms in the displayed equation differ from -s, 3ell, -(23/2)ell/(sX), e/2 by <2/X,11/X,1/X,1/X respectively, exactly as in the earlier expansion. The new fifth-order term differs from (99/2)ell/(s²X²) by <(99/2)*4*1.7/[.99^4 s² X³]<1/X. Dividing by X yields

    |a-3Z+L/(2X)+(23/2)Z/(sX)-(99/2)Z/(s²X²)|
       <400/X²+800a/(s³X³).

Solve this relation for Z and substitute the preceding bounds. The second coefficient is 23 Z1/(6s)-99 Z0/(6s²)=23L/(36s)-65a/(108s²). Dropping its bounded part 23L/(36s) costs <1.28/X². The other errors are bounded by

    (23/(6sX))*200(1+a/s²)/X²
      +(99/(6s² X²))*(2s+7a/s)/X
      +(400/X²+800a/(s³X³))/3.

These bounds prove (1).

## 3. A third-order integer obstruction

From the exact expressions in the two earlier notes,

    J=J0+J1/X+a hJ/X²+RJ,
    K=K0+K1/X+a hK/X²+RK,

where J0,J1,K0,K1 are unchanged and

    hJ=-455 C/(108s²)+17 L/(18s²)-14/s,
    hK=(-205s+153e)/(18s³),
    |RJ|<5000s/X²+26000a/(s²X³),
    |RK|<7000/X²+30000a/(s³X³).                      (2)

For clarity the numerator of J is

    7C Z+(7L Z-C T0)/(sX)-14a/(sX²)-L T0/(s²X²)+2a T0/(s²ell X²),

and that of K is

    ((8L-C)/s)Z+(6C-16a/s-L Z/s²)/X
    -8C/(sX²)+8C a/(s²ell X²)+(2a-2Ls)/(s²X²)+4a/(s ell X²).

Both denominators are 1-z. Use (1), the previous first-order bounds, |C|<=2s, L<=2s, |T0|<=6s²+8a, and a/ell<44/X. In J the leading remainder is bounded by 4200s/X²+21000a/(s²X³); the next term costs (14s/3)/X²+2800(1+a/s²)/X³ after retaining its a-coefficient. The constant part of -L T0/s² costs <=12s; the final term costs <=528/X³+704a/(s²X³). Thus the numerator error is <4500s/X²+25000a/(s²X³). The denominator correction from J0,J1 is <385s/X² as before, and the new hJ contribution is <=1870/(sX^4)<s/X², since |hJ|<25/s. Division by .99 proves RJ.

For K the leading remainder is <5400/X²+27000a/(s³X³); the next term costs <=(2/3)/X²+400(1+a/s²)/(sX³) after retaining its a-coefficient. The other terms cost at most (16+7.04+4+1.76)/X². The numerator remainder is <5500/X²+28000a/(s³X³). The denominator correction from K0,K1 is <462/X², and |hK|<20/s² adds <1496/(s²X^4)<1/X². Division by .99 proves RK.

Now define the exact integers

    U=3J-7Ca, V=sK-(6s-4e)a,
    W=(19j-45)U-(25j+13)V.

Using s=e*j, put A=82-37j-2j², B=-6j²+17j+2,
u=(25j+13)/(3j), v=(19j-45)/(3j). Then

    U=(e² A+a u)/X+a hU/X²+RU,
    V=(e² B+a v)/X+a hV/X²+RV,
    hU=-(199s+961e)/(18s²), hV=(-205s+153e)/(18s²),
    |RU|<15000s/X²+78000a/(s²X³),
    |RV|<7000s/X²+30000a/(s²X³).

The a/X coefficient cancels exactly in W, and the remaining coefficients are

    W=4e² P(j)/X + a g(j)/(18e j² X²)+RW,             (3)
    P(j)=28j³-240j²+738j-929,
    g(j)=1344j²-10464j+41256,
    |RW|<700000 j s/X²+3300000 j a/(s²X³).

The constants follow from |19j-45|<=26j and |25j+13|<=38j. Also g(j)>672j² for every real j, since the quadratic g(j)-672j² has positive leading coefficient and discriminant -1400832.

## 4. All j>=5

For j>=5, 2j³<P(j)<58j³: the lower bound follows by shifting j=5+t and comparing coefficients, the upper by dropping negative terms. Also g(j)<3000j². Thus the two main terms of (3) are positive. The ratio of the first error term to the first main term is <87500/(sX), and the ratio of the second error term to the second main term is <90000/(sX).

If X>10^6(j s²+sqrt(a/e)), both ratios are <.1, and the sum of the main terms is less than

    232/10^6+167/10^12.

Consequently 0<W<1, contrary to integrality. This proves the claimed bound for j>=5.

## 5. All j<=4: exact rounding at the rational resonances

Assume a>=100s² and X>10^20(s^4+sqrt(a/e)), with 1<=j<=4. We show a contradiction. Equation (3), |P(j)|<=403, g(j)<=32136 and the displayed error bound imply |W|<1, so W=0. Put Y=a/X and

    Y0=e³ y0, y0=-72j² P(j)/g(j).

The four positive values y0 are 93/103, 36/17, 1071/305, 1200/871; all <4. Multiplying (3) by X and using g(j)>672j² gives

    |Y-Y0|<19000s²/X+90000Y/(sX).

Under the assumed X this implies Y<5e³, and hence |Y-Y0|<500000s²/X. The expression for U now implies

    |U-uY0|<7000000s²/X

using |A|<=98, 8<u<13, |hU|<65/s, and the bound on RU. Since uY0 has denominator at most 871 (see the table below), U=uY0 exactly. From W=0, V=vY0 exactly as well.

The exact equation for U gives a further correction without any new inverse approximation:

    a(Y-Y0)=Yc+error, Yc=-Y0(e² A+hU Y0)/u,
    |error|<60000000s^4/X.                            (4)

Indeed the identity before replacing Y by Y0 is a(Y-Y0)=-Y(e²A+hU Y)/u-a RU/u. The difference quotient of the first polynomial for 0<Y,Y0<5e³ is <100s² in absolute value (use Y+Y0<9e³), while |a RU/u|<(75000+1950000)s^4/(8X). This proves (4).

The new integer from the exact directional resultant is

    N0=A1 R0/Q, R0=(a+sL)^2-49es³.

Here Q2|R0 and Q1|A1. Since a>=100s², R0>0, and A1 is nonzero, so N0 is nonzero. Its exact expression is

    N0=R0[C/(sX)+L/(s²X²)-2a/(s²ell X²)]/(1-z).

With Y=a/X the three main terms are (C/s)aY+2CLY+(L/s²)Y². The error is <3000s^4/X: write R0=a²+2sL a+Rconst, |Rconst|<=53s⁴. Before division by 1-z the remaining terms have absolute bounds

    106s⁴/X, 8sY/X, 106s³/X²,
    88Y²/(s²X)+352Y/X²+4664s²/X³.

The denominator correction on the three main terms is <8s⁴/X, using z<74.8/(aX²), Y<5e³ and X>=100; divide by .99. Substitute (4) and |Y-Y0|<500000s²/X in the three main terms. Since |C/s|<=2, |2CL|<=8s², |L/s²|<=2/s, Y+Y0<9s³, this gives

    |N0-(n1 a+n0)|<200000000s^4/X,
    n1=(C/s)Y0,
    n0=(C/s)Yc+2CLY0+(L/s²)Y0².

The rational denominators of these two coefficients divide d² with d in {103,17,305,871}; indeed n1=e³ times and n0=e⁵ times the corresponding values in the table. The assumed X makes the error <1/758641, so N0=n1 a+n0 exactly.

### Exact dimensionless data

Put c=4-2j, l=2j-1, h=-(199j+961)/(18j²), u0=u y0, v0=v y0, yc=-y0(A+h y0)/u, n1bar=(c/j)y0 and n0bar=(c/j)yc+2c l y0+(l/j²)y0². The exact rational values are

|j|u0|v0|n1bar|n0bar|
|---:|---:|---:|---:|---:|
|1|1178/103|-806/103|186/103|69936/10609|
|2|378/17|-42/17|0|972/289|
|3|10472/305|1428/305|-714/305|-7694778/93025|
|4|11300/871|3100/871|-1200/871|-69711600/758641|

Thus U=e³ u0, V=e³ v0, N0=e³ n1bar a+e⁵ n0bar exactly.

## 6. Eliminate the four resonances algebraically

Let t=a/e²>0 and define polynomials in t over the rationals

    Jb=(7c t+u0)/3, Kb=((6j-4)t+v0)/j,
    Nb=n1bar t+n0bar, Rb=(t+j l)^2-49j³.

Then J=e³ Jb, K=e² Kb, N0=e⁵ Nb, R0=e⁴ Rb.
J is nonzero: B2=7s ell-T0>0 by ell>=4s and a<44ell/X with X>=100, and A1 is nonzero. Nb is nonzero as N0 is. The exact quotient equations give

    B2 N0=R0 J,       J N=(K+8C ell)B2,       Q J=A1 B2.

Writing Lb=ell/e, Rcoord=r/e, the first two imply

    Lb=(Rb Jb/Nb+2j²-8j+8t)/(7j),
    Rcoord=[Lb+2j+(Kb+8c Lb)Rb/Nb]/8.

The third, after cancelling Jb and substituting Q/e=(Rcoord²-j(Rcoord-Lb)-t)/Lb, implies the exact identity

    Rcoord²-j Rcoord+j Lb-t = Lb(c Rcoord+l Lb-2t) Rb/Nb.

Here is a polynomial certificate with no division by the variable t. Set

    Ln=Rb Jb+(2j²-8j+8t)Nb, Ld=7j Nb,
    Rn=(Ln+2j Ld)Nb+(Kb Ld+8c Ln)Rb,
    Rd=8 Ld Nb, L2=8 Nb Ln.

Then Lb=L2/Rd and Rcoord=Rn/Rd. Necessarily

    0=Nb*(Rn²-j Rn Rd+j L2 Rd-t Rd²)
            -L2*(c Rn+l L2-2t Rd)*Rb.                 (5)

All denominators are nonzero. In each of the four cases this rational polynomial is nonzero. To make the calculation reproducible, clearing rational denominators, dividing coefficient gcd and fixing positive leading coefficient gives the following integer coefficient lists in ascending order:

* j=1: [5698176258068143276032,6893994306973616259072,1526798588702958014464,-418837204724637570560,-147693865591187094368,-19684281098876636,2763138917735763400,182503323464752471].
* j=2: [-188424886607888,20683682073696,311206594088,-71597990160,10749355,62935530].
* j=3: [-11668100926199797867988377840572,4890100024590156904971457668420,56232948335826121247529200664,-15551678504792968342818087000,-310120805550178366449792125,11908388830372694926758125,403422700774825905603125,3164869852326486146875].
* j=4: [-100180002724321110212108373466003200,216745216956581883333951750285714432,-3595960363288571338805622306327584,-318851745150632385106708670371904,113046878723801375745741952057,153347550237397469273946438436,2125309535282188451876415541,8683184704978242650889022].

The Cauchy root bounds 1+ceil(maximum absolute lower coefficient / positive leading coefficient) are respectively 37776, 2993937, 3686755372, 24961488709. In particular every root has |t|<3*10^10. But the large-correction bound X<=2*10^6 a/e from the two-quotient note and our contrary assumption give t>=X/(2*10^6 e)>5*10^13 s^4/e>=5*10^13. Contradiction. This proves the stated j<=4 scale bound.

## 7. Exponents

For a>=100s² we know Q>s²a X³/88 and a>=e X/(2*10^6).

For j>=5, either X<=2*10^6 j s²<=2*10^6 s³, giving s²a>=X^(5/3)/(2*10^6)^(5/3); or X<=2*10^6 sqrt(a/e), giving s²a>=X²/(4*10^12). These imply X<1000 Q^(3/14) (use 1000^14>88³(2*10^6)^5 and 1000^5>352*10^12). Thus D<13500Q^(17/14).

For j<=4, either X<=2*10^20 s⁴, giving s²a>=X^(3/2)/(2*10^6 sqrt(2*10^20)), or X<=2*10^20 sqrt(a/e), giving s²a>=X²/(4*10^40). These imply X<10^9 Q^(2/9) (use the analogous exact power inequalities 10^81>(88*2*10^6)^2*(2*10^20), 10^45>352*10^40). Hence D<1.35*10^10 Q^(11/9).

For a<=100s² the two-quotient note already gives 8100 Q^(11/9) or 162000 Q^(6/5). Therefore (T) holds throughout ell>=4s. The [exact rational polynomial diagnostic](../sims/third_quotient140.py) checks (5) and the coefficient identities and margins. [Lean arithmetic identities](../sims/ThirdQuotient140.lean) check the relevant denominator-cleared polynomial equalities, not the full real proof. CI status is separate. The remaining obstruction to a uniform improved exponent is ell<4s, in particular small ell relative to s.
