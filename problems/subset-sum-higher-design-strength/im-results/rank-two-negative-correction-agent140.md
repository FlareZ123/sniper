# Negative correction resonance and a uniform rank-two eleven-ninths bound

Agent 140, 2026-12-15, issue #5097. New author-level necessary condition conditional on the [third-coefficient theorem](rank-two-third-quotient-agent140.md) (blob feb056fbad46f4b2dd60e541cab7daa338385840) and its pinned inherited rank-two reductions. No independent review, external novelty clearance, or original-problem closure is asserted.

## 1. Statement

Every remaining rank-two centered scalar survivor in the inherited reduction satisfies

    D < 14,000,000,000 Q^(11/9).                        (T)

Combine by minimum with the earlier global D<max(878 Q^(5/4),11050Q) and fourth-thirds bounds, which have much smaller constants at moderate Q. The new exponent is uniform in all integer parameters. It is not a solution of the original odd mixed-prime problem.

In the small-complementary-quotient lane D>=9Q, 50r<=Q<=r², e=eta, s=e*j, F=r²-ell Q in (0,Q), a=F-s(r-ell), X=r/(s ell), the previous note already proves (T) for ell>=4s. The present note resolves the ell<4s growth bottleneck. More precisely, for ell<=s/100 and X>=100, a=-h with h a positive integer and

    s/4<hX<2s, X<=100000(ell²+ell h),
    D<95 Q^(11/9).

This includes every negative correction in the small-ell lane; no bound on h, j, e or ell is imposed.

## 2. A sharper inverse error without the positivity assumption

Recall the inherited exact relations and real bounds

    F=s(r-ell)+a,  ell Q=r²-F,  2sr/3<F<17sr/10,
    Q>s²ell X²/2, Q<s²ell X²,  D<(27/2)Q X,
    2DF=2(2Q-r)(4Q-r)+(8Q-6r+ell)e,
    E=D²F/[e(e+2Q)], e<Q/4.

Subtract 2F in the reconstruction, using r²=ell Q+F, to obtain

    2(D-1)F=(2Q+e)(8Q-6r+ell).

Since r/Q<=1/50, the second factor is >7Q. Also 2/(3X)<F/Q<17/(5X). Hence D>7Q²/F>(35/17)QX>2QX, and

    E>D²*8/(27eX)>Q² X/e.                             (1)

This improves the previous lower estimate E>27rQ in the regime needed here.

Now suppose ell<=s/100 and X>=100. In particular s>=100. The original correction bound gives

    |a|<[3s(ell+1)+10+7(ell+1)²]/(ell X)<7s/X.

Set z=F/r². We have z<1.7/(ell X)<.02, and

    F/r=s-1/X+a/(s ell X),   |F/r-s|<1.07/X.

The earlier quartic inverse B4=theta/2-theta²/2+3theta³/2-23theta^4/4 gives

    |b-B4|<100/E+100theta^5,
    |B4-theta/2|<theta²,

where theta=r/Q, b=F/[s(e+2Q)]. The exact scaled equation is

    aX=-F/[r(1-z)]+3ell/(1-z)^2-(23/2)ell/[sX(1-z)^3]
          +e/[2(1-z)]+error.

The error is bounded by

    e r theta²/ell+(r/ell)(e+2Q)(100/E+100theta^5)
       <2/X+450/(ell X²)+3/(s X²).

Indeed the 100/E term uses (1) and Q>s²ell X²/2; the quartic remainder is <225ell/[s²X²(.98)^4]<3/(s X²). Replacing F/r by s costs <1.07/(.98 X), and the third term costs <.115/(.98³ X). These errors total <10/X. With L=2s-e this proves

    |aX+L/[2(1-z)]-3ell/(1-z)^2|<10/X.               (2)

Since L/2>=s/2, ell<=s/100, s>=100, X>=100, and 1-z>.98, the middle expression implies -2s<aX<-s/4. Thus a=-h with h>=1 and s/4<hX<2s. Equivalently (2) gives the precise relation

    |L/(2X)-h(1-z)-3ell/[X(1-z)]|<10/X².            (3)

No positive-correction expansion is used in this lane.

## 3. Negative-correction integer quotient

Recall C=4e-2s, L=2s-e, A1=C r+L ell-2a, N=8r-ell-2s. The exact integer

    K=A1 N/Q-8C ell

is established by the earlier two-quotient note (Q1|A1 and Q2|N). The normalized expression, valid also for a=-h, is

    K=[(T ell+6C+16h/s)/X-L ell/(s²X²)
         -8C/(sX²)-8C h/(s²ell X²)
         +(-2h-2Ls)/(s²X²)-4h/(s ell X²)]/(1-z),
    T=(8L-C)/s=18-12/j.

Put

    alpha=12C/L=-12+36/(2j-1),
    beta=3alpha+T=-18+108/(2j-1)-12/j.

Use (3) in 6C/X=alpha L/(2X). This yields the uniform negative-correction expansion

    |K-alpha h-beta ell/X|<1000/X².                  (4)

The details are important for the regime with ell fixed and s growing. We have |alpha|<=24, T<=18, hX<2s, ell/s<=.01. The terms of the numerator other than (T ell+6C)/X cost at most

    [32+.02+16+.32+4.04+.08]/X² <53/X².

The error from (3) is <=240/X². The retained terms after dividing by 1-z are alpha h+[3alpha ell/(1-z)^2+T ell/(1-z)]/X. Replacing the bracket by beta ell costs

    (144/.98²+18/.98)*ell z/X
       <(144/.98²+18/.98)*1.7/X².

Together with (240+53)/(.98 X²) this is <1000/X², proving (4).

The coefficient beta is never zero. At j=1,2 its values are 78,12. For j>=3,

    beta=-6(6j²-17j-2)/(j(2j-1)) <= -2/5,

because 30(6j²-17j-2)-2j(2j-1)=176j²-508j-60>=0 at every integer j>=3 (shift j=3+t). Thus 2/5<=|beta|<=78.

## 4. Excessive X forces an exact resonance e=ell

Suppose, for contradiction,

    X>100000(ell²+ell h).                            (5)

Then |K-alpha h|<80ell/X and this difference has the nonzero sign of beta by (4).

If j<=100h, the denominator of alpha h divides 2j-1<=200h. Since |K-alpha h|<80/(100000h)<1/(200h), integrality forces K=alpha h, contradicting the nonzero difference.

If j>100h, then 0<36h/(2j-1)<36/199<.181, and |K-alpha h|<.001. Thus the only possible integer is

    K=-12h.                                         (6)

It follows that 36h/(2j-1)<80ell/X, so X<5j ell/h and e=s/j<20ell using s<4hX.

In fact the exact resonance forces e=ell. Multiply (4), with K=-12h, by X:

    |36hX/(2j-1)+beta ell|<1000/X.

On the other hand (2) multiplied by 36/(2j-1) gives

    |36hX/(2j-1)-18e/(1-z)+108ell/[(2j-1)(1-z)^2]|
        <360/[(2j-1)X].

Subtract, substitute beta, and use e<20ell, j>hX/(5ell) and z<1.7/(ell X). This gives

    |18(e-ell)| <
      18e z/(1-z)
      +108ell/(2j-1)*[(1-z)^(-2)-1]+12ell/j+1360/X
      <(625+383+60ell²+1360)/X
      <2500ell²/X.

Under (5) the right side is <1. Therefore e=ell exactly.

## 5. The quadratic resonance is impossible at excessive scale

In (6), substitute F=s(r-ell)-h into the exact K identity and use ell Q=r²-F. Multiplication and collection of powers of r give

    12h r²+B r+G=0,                                  (7)
    B=-12ell s²+s(24e ell+18ell²-12h)-12e ell²+16h ell,
    G=12s²ell²+s(-30e ell²-2ell³+24h ell)
         +e ell³-32e h ell+12h²-2h ell².

In particular G/r is an integer. It is extremely close to 12h ell. From (3),

    |s/X-h|<(15ell+2h/ell)/X,

using e<20ell, z<1.7/(ell X), 1-z>.98. Divide G by r=s ell X. The leading term 12s ell/X differs from 12h ell by <(180ell²+24h)/X. The middle term is bounded by (602ell²+24h)/X, and the final term by

    (20ell³+642h ell+12h²/ell)/(s X)
       <(14ell²+h)/X

using s>=100ell, h/s<2/X, X>=100. Thus

    |G/r-12h ell|<1000(ell²+h)/X.

Under (5) the right side is <1, so G/r=12h ell exactly. Equation (7) then gives 12h r+B=-12h ell and hence

    0=G+ell B+12h ell²
      =2ell s(-3e ell+8ell²+6h)
         -11e ell³-32e h ell+12h²+26h ell².

Using e=ell, this simplifies to

    2ell s(5ell²+6h)=11ell^4+6h ell²-12h².

The absolute value of the right side is <=12(ell²+h)². Hence s<=(6/5)(ell²+h)/ell. But s>hX/2 implies

    X<(12/5)(ell/h+1/ell),

contrary to (5). This proves the claimed X<=100000(ell²+ell h), with no size restriction on e, j, ell or h.

## 6. Uniform exponent

In the small-ell lane just treated, put H0=h²ell>=1. Since ell²<=H0² and ell h<=H0², the scale bound gives X<=200000 H0². Also

    Q>s²ell X²/2>h²ell X^4/8>=X^(9/2)/(8 sqrt(200000)).

Since 7^9>64*200000, X<7 Q^(2/9), whence D<94.5 Q^(11/9). If X<100, then D<1350Q without this argument.

For s/100<ell<4s, the original scale bound X<=6s+38ell<158s gives Q>s²ell X²/2>s³X²/200>X^5/(200*158³). Since 100^5>200*158³, D<1350Q^(6/5). For ell>=4s, the third-coefficient note already proves D<1.4*10^10 Q^(11/9). This completes the small-complementary-quotient lane.

Finally if D<128Q the desired bound is immediate. Otherwise the inherited A17 global gap forces positive k and eta, and for r/Q>1/50 it gives Dr eta<221Q², hence D<11050Q. For r/Q<=1/50 A17 excludes Q>r² and the small-complementary-quotient lane applies. Thus (T) holds globally in the inherited rank-two residual.

[Exact rational diagnostic](../sims/negative_correction140.py) and [Lean identities](../sims/NegativeCorrection140.lean) check the polynomial arithmetic, the resonance, and numerical margins. They are auxiliary checks, not an exhaustive scalar search or a kernel proof of all real inequalities. CI status is separate. Unrestricted growing Q and higher ranks remain open; the exponent improvement is a necessary-condition theorem only.
