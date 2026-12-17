# Small positive correction: second-coefficient resonance and digit divisor

Agent 140, 2026-12-15, issue #5097. New author-level necessary condition, conditional on the [two-quotient](rank-two-two-quotients-agent140.md), [third-coefficient](rank-two-third-quotient-agent140.md) and [negative-correction](rank-two-negative-correction-agent140.md) theorems and their inherited rank-two assumptions. No independent review, external novelty clearance or original-problem closure is asserted.

## 1. Statement

In the small-complementary-quotient lane D>=9Q, 50r<=Q<=r², with e=eta, s=e*j, F=r²-ell Q in (0,Q), a=F-s(r-ell), X=r/(s ell), suppose ell>=4s and 1<=a<=s²/200. Then

    s² a >= X^(5/3)/10^20   (X>=1),
    D < 1350000 Q^(17/14).

This improves the previous 11/9 exponent in the small positive-correction lane, though its constant is larger. More particularly, the simultaneous conditions

    X>10^10(s^(3/2)+a),  j>10^9 e³

are impossible. The proof uses exact integer rounding followed by a divisor contradiction, not a scan of j or e.

## 2. Inputs and the first cancellation

The earlier notes give

    X<=9*10^6 s a, X<=2*10^6 j s,
    Q>s² a X³/88, D<(27/2)Q X,
    E>Q² X/e,  a/44<Z=ell/X<5a/4,
    z=F/r²<.01 when X>=100.

Write C=4e-2s, L=2s-e, T=18-12/j, T0=2s²-8es+8a. The two exact integer quotients and their residuals are

    J=A1(7s ell-T0)/Q, K=A1(8r-ell-2s)/Q-8C ell,
    U=3J-7Ca, V=sK-(6s-4e)a, W=V-3U,
    A1=C r+L ell-2a.

These are integers because Q1|A1 and Q2 divides both displayed second factors. The third-coefficient theorem supplies the expansion

    |W-W1/X| < 54000 s/X²,
    W1=e²(128j-244)-a(56j+84)/(3j),

for X>=100 and a<=s²/200: combine its U,V estimates with weights -3,1. The second coefficient proportional to a is a(392s+3036e)/(18s²), of magnitude <s, and the two errors together are bounded by 52000s/X²+264000a/(s² X³).

Assume from now on that X>10^10(s^(3/2)+a). The bound X<=2*10^6 js implies e<sqrt(s)/5000, j>5000 sqrt(s). Since |W1|<=372es+47a, the displayed expansion gives |W|<1. Hence W=0, and

    |a-a0| < 3000s/X,
    a0=e²[48j/7-327/14+981/(14(2j+3))].

The exact division giving a0 uses (128j-244)*3j/(56j+84). Since j>=10, 4es<a0<7es; therefore 3es<a<8es. If also j>10^9 e³, then

    |14a-e²(96j-327)| < 42000s/X+981e²/(2j+3)<1.

By integrality this forces 14a=e²(96j-327), and substitution gives W1=654e³/s exactly.

## 3. Full second coefficient, with a uniform remainder

We retain the previously omitted bounded part of the second inverse coefficient. All estimates in this section use X>=100, 3es<a<8es, a<=s²/200, ell>=4s. Put t=1/X, Z0=a/3 and

    Z1=L/6+23a/(18s),
    Z2=-19/18-17e/(36s)-65a/(108s²).

Then

    |Z-Z0-Z1*t-Z2*t²| < 1500t³.                       (1)

Here are explicit bounds. From F=s(r-ell)+a and r=s Z/t²,

    z=t²/Z-t³/(sZ)+a*t^4/(s²Z²),
    |z-t²/Z|<1.5t³/(sZ), z<1.015t²/Z,
    F/r=s-t+a*t²/(sZ).

We use the quintic inverse B5=theta/2-theta²/2+3theta³/2-23theta^4/4+99theta^5/4 with theta=t/[s(1-z)]. Its inherited error is |b-B5|<100/E+250theta^6, where b=F/[s(e+2Q)]. Multiplying F/s=(e+2Q)b by t*r/ell=s and subtracting the first two leading terms gives the exact expansion up to this error:

    a = -t F/[r(1-z)] +3Z/(1-z)^2
        -(23/2)Z*t/[s(1-z)^3]+(99/2)Z*t²/[s²(1-z)^4]
        + e*t/[2(1-z)] - e*t²/[2s(1-z)^2]
        +3e*t³/[2s²(1-z)^3]-23e*t^4/[4s³(1-z)^4]
        +99e*t^5/[4s^4(1-z)^5] + error.

The inverse error has magnitude <455t³: its E term is at most 225sQ/E<450t³/ell, and its theta^6 term is at most 562.5 Z t³/[s³(.99)^5]<5t³. Use a/Z<44, s/Z<44/3, e/Z<44/(3s), t<=.01. The first term differs from -st+t² by <62t³; the second differs from 3Z+6t² by <12t³ (use the exact remainder z²(3-2z)/(1-z)^2 for (1-z)^(-2)-1-2z). Replacing the next two denominators by 1 costs <37t³ and <3t³ respectively. Replacing the denominators of the first two e terms by 1 costs <8t³ and <t³. The remaining three e terms cost <2t³. Hence

    |a-[3Z-L*t/2-(23/2)Z*t/s+(99/2)Z*t²/s²
             +(7-e/(2s))*t²]|<1000t³.

Solving for Z and using the earlier bounds |Z-Z0|<2.035s*t and |Z-Z0-Z1*t|<201t² gives (1): the residual is bounded by

    [23*201/(6s)+99*2.035/(6s)+1000/3]t³ <1500t³.

The coefficient Z2 equals 23Z1/(6s)-99Z0/(6s²)-(7-e/(2s))/3, which simplifies to the expression above.

The exact normalized quotient numerators are

    (1-z)J=7C Z+(7L Z-C T0)t/s
              +(-14a/s-L T0/s²+2a T0/(s² ell))*t²,
    (1-z)K=T Z+(6C-16a/s-L Z/s²)*t
              +(-8C/s+8C a/(s²ell)+(2a-2Ls)/s²+4a/(s ell))*t².

For their full second coefficients we obtain

    J2=7C Z2+7L Z1/s-14a/s-L T0/s²+7C,
    K2=T Z2-L Z1/s²-8C/s+(2a-2Ls)/s²+T,
    |J-J0-J1*t-J2*t²|<30000s*t³,
    |K-K0-K1*t-K2*t²|<35000t³.                       (2)

To justify the denominator corrections, |Z0/Z-1|<30t and Z0|z-t²/Z|<22t³/s. In the J numerator (1) costs <21000s*t³, the next coefficient costs <2814t³, and the term involving 1/ell costs <532t³. The J0 z correction after removing 7C t² costs <728s*t³, J1 z*t costs <224s*t³ (use |J1|<15.025s²), and J2 z*t² costs <s*t³ (|J2|<50s). Divide their sum by .99. In the K numerator the respective costs are <27000t³, <402t³/s and <880t³/s; K0 z after removing T t² costs <936t³, K1 z*t costs <209t³ (|K1|<14s), and K2 z*t² costs <2t³ (|K2|<100). Divide by .99. These give (2).

The constant and a-dependent pieces of these coefficients simplify to

    J2=13s/9+331e/18-361e²/(18s)
             +a[-455C/(108s²)+17L/(18s²)-14/s],
    K2=31/3-223e/(6s)+11e²/(2s²)+a*(-205s+153e)/(18s³).

Consequently W2=sK2-9J2 satisfies

    W2=-8s/3-608e/3+186e²/s+a(392s+3036e)/(18s²),
    |W-W1*t-W2*t²|<400000s*t³,
    |W2+8s/3|<2000e.                                  (3)

The last inequality uses e<=s and a<8es.

## 4. Integer divisor contradiction

Continue under the two contrary assumptions X>10^10(s^(3/2)+a) and j>10^9 e³. Section 2 gave W=0 and W1=654e³/s. By (3),

    |654e³ X-(8/3)s²|<2000es+400000s²/X.

In particular X>s²/(327e³), since 2000/j+400000/X<2/3. Dividing by X and multiplying by 3/4 gives

    |2s²/X-(981/2)e³|<1500es/X+300000s²/X².

The first coefficient of U is U1=-2s²-37es+82e²+a(25j+13)/(3j), so |U1+2s²|<223es. From (2), |U-U1/X|<1050s/X². Therefore

    |U+(981/2)e³| <1800es/X+302000s²/X²
                 <588600 e³/j +302000*327² e^4/j² < 1/2.

Here j>10^9 e³ and e>=1. Since 2U and 981e³ are integers, this gives the exact equality 2U=-981e³ (and excludes odd e immediately). Also W=0 implies V=3U. As V=e[j(K-6a)+4a], we obtain

    14j(K-6a)+56a=-20601e².

Substitute 14a=e²(96j-327), already forced by rounding, to conclude j|19293e². This contradicts j>10^9 e³. No assumption of prime j, e or D is needed.

## 5. Exponent consequence

For X<1 the asserted D bound is immediate. Otherwise if X<=10^10(s^(3/2)+a), one of X<=2*10^10 s^(3/2), X<=2*10^10 a holds. In the first case s²a>=sX/(9*10^6)>=X^(5/3)/(9*10^6*(2*10^10)^(2/3)); in the second s²a>=200a²>=X²/(2*10^18). Both imply s²a>=X^(5/3)/10^20. If X exceeds the combined bound, Sections 2-4 give a>3es and j<=10^9 e³, hence s<=10^9 e^4. As X<=2*10^6 s²/e,

    s²a>3es³>=3 X^(5/3)e^(8/3)/[(2*10^6)^(5/3) s^(1/3)]
         >=3 X^(5/3)/[(2*10^6)^(5/3)*1000]
         >=X^(5/3)/10^20.

Thus Q>X^(14/3)/(88*10^20), X<100000Q^(3/14) (10^70>88³*10^60), and D<1350000Q^(17/14). This is a new unbounded small-positive-correction refinement. The uniform global exponent remains 11/9 because the negative correction and four small-j large-correction lanes still have that exponent.

[Exact rational diagnostic](../sims/small_positive_resonance140.py) and [Lean identities](../sims/SmallPositiveResonance140.lean) check the coefficient arithmetic and numerical margins; CI pending. These are auxiliary diagnostics and not a complete formal proof of the analytic inequalities.
