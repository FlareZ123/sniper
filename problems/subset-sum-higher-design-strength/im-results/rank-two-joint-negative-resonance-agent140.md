# Joint negative-correction residuals and the uniform seventeen-fourteenths bound

Agent 140, 2026-12-15, issue #5097. New author-level necessary condition, conditional on the [negative-correction](rank-two-negative-correction-agent140.md), [small-positive resonance](rank-two-small-positive-resonance-agent140.md), [third-coefficient](rank-two-third-quotient-agent140.md) and their pinned inherited rank-two assumptions. No independent review, external novelty clearance or original-problem closure is asserted.

## 1. Statement

Every remaining rank-two centered scalar survivor in the inherited reduction satisfies

    D < 14,000,000,000 Q^(17/14).

Combine by minimum with earlier stronger constants at moderate Q. The exponent is uniform in all integer parameters. The unrestricted Q and higher ranks remain open.

The new negative-correction result, in D>=9Q, 50r<=Q<=r², ell<=s/100, X=r/(s ell)>=100, s=e*j, a=F-s(r-ell)=-h<0, is

    X <= 10^12 (h² ell)^(3/2),  D<1350 Q^(17/14).

It improves the earlier X<=100000(ell²+ell h) exponent by allowing e-ell to be nonzero during rounding. Two independent exact integer residuals then have incompatible polynomial consequences.

## 2. First rounding and a controlled offset

Use the notation of the negative-correction theorem: C=4e-2s, L=2s-e, T0=2s²-8es-8h, z=F/r², N=8r-ell-2s, B2=7s ell-T0, A1=C r+L ell+2h. We have

    s/4<hX<2s, z<1.7/(ell X)<.02, Q>s²ell X²/2,
    |L/(2X)-h(1-z)-3ell/[X(1-z)]|<10/X²,
    K=A1 N/Q-8C ell, J=A1 B2/Q,   K,J integers,
    |K-alpha h-beta ell/X|<1000/X²,
    alpha=-12+36/(2j-1), beta=-18+108/(2j-1)-12/j,
    2/5<=|beta|<=78.

Set M=10^12 and suppose for contradiction X>M h³ ell^(3/2). In particular X>100000 ell h. The earlier K rounding argument did not require the stronger ell² bound at this step: |K-alpha h|<80ell/X and this difference is nonzero. If j<=100h, the denominator of alpha h divides 2j-1<=200h, so integrality would force K=alpha h, a contradiction. If j>100h, then 0<36h/(2j-1)<.181 and |K-alpha h|<.001, hence

    K=-12h, j>hX/(5ell), e<20ell.

Put m=e-ell, an integer. The two comparisons in Section 4 of the preceding negative-correction note, before bounding the 12ell/j term, give

    |18m-12ell/j|
       <18e z/(1-z)+108ell[(1-z)^(-2)-1]/(2j-1)+1360/X
       <2520/X.

The first two terms are bounded by 625/X and 383/X. Consequently

    |m-(2/3)ell/j|<140/X,
    0<=m<4ell²/(hX)+140/X, m<ell/100.                (1)

The last two facts use integer m and the contrary scale assumption. We do not assert m=0. We also inherit |s-hX|<15ell+2h/ell.

## 3. Round the quadratic residual in the presence of m

From K=-12h, the preceding exact polynomial gives

    12h r²+B r+G=0,
    B=-12ell s²+s(24e ell+18ell²-12h)-12e ell²+16h ell,
    G=12s²ell²+s(-30e ell²-2ell³+24h ell)
         +e ell³-32e h ell+12h²-2h ell².

Thus n=G/r-12h ell is an integer and 12h r+B=-12h ell-n. Substituting these into G+ell B+12h ell² gives

    n(r-ell)=2ell s(-3e ell+8ell²+6h)
               -11e ell³-32e h ell+12h²+26h ell².

Write Tn=10ell²-6m ell+12h, R0=-11e ell³-32e h ell+12h²+26h ell². Then n=(s Tn+R0/ell)/(sX-1), so

    |n-Tn/X|
       < E_n := 4[(136ell²+12h)/X+220ell³+666h ell+12h²/ell]/(hX²)
       <5000/M².

Here sX-1>sX/2>hX²/4, e<20ell and X>M h³ell^(3/2). Also (1) gives

    |Tn/X-10ell e/X|<64ell³/(hX²)+2240ell/X²+12h/X,
    |15hm-10ell e/X|
       <2100h/X+6000ell³/(hX²)+800ell/X².

For the second inequality use |m-(2/3)ell/j|<140/X and
|h/s-1/X|<(30ell+4h/ell)/(hX²), by the inherited |s-hX| bound. The sum of these errors is <2112/M+15000/M²<1. Both n and 15hm are integers, hence

    n=15hm.                                             (2)

## 4. Round a second integer residual

Let t=1/X, A=s t/(1-z), and Jbar=J-4hs+(22e+2ell)h, an integer. The inverse inequality in Section 2 yields

    |A-h-e t/[2(1-z)]-3ell t/(1-z)²|<11t²,
    |A-h-(e/2+3ell)t|<40t², A<5h.

The second error follows by the bounds on z and e. The exact J formula, valid for a=-h, is

    J=(4s-24e-14ell) A
       +(32e²+28e ell-16h+32eh/s)t/(1-z)
       +(7L ell/s+14h/s-L T0/s²-2h T0/(s²ell))*t²/(1-z).

Use the first inequality for 4s(A-h) to obtain the following estimate with its full leading coefficient:

    |Jbar-(21e²-39e ell-6ell²)t|<50000ell t²+500h t.  (3)

Explicitly, after this substitution Jbar equals

    -(22e+2ell)(A-h) +12ell z A/(1-z)
      +(32e²+28e ell-16h+32eh/s)t/(1-z)
      +(7L ell/s+14h/s-L T0/s²-2h T0/(s²ell))*t²/(1-z)
      +error,

where |error|<44s t². Replacing A-h by (e/2+3ell)t costs <17680ell t². The next z term costs <105h t. In the third term the positive quadratic piece's denominator costs <23200ell t² and the h-piece costs <49h t. Since |T0|<11s², h/s<2/X, s<4hX, and L<=2s, the t² bracket costs <16ell t²+92h t+23h t². The final error costs <176h t. These margins prove (3).

With e=ell+m, 21e²-39e ell-6ell²=-24ell²+3ell m+21m². Since 0<=m<ell, (1) and (3) give

    |Jbar+24ell²/X|<96ell³/(hX²)+53360ell/X²+500h/X.

Likewise Section 3 gives

    |n-10ell²/X|<24ell³/(hX²)+840ell/X²+12h/X+E_n.

Hence |5Jbar+12n|<2644/M+340000/M²<1. By integrality 5Jbar+12n=0. Using (2), we have the exact identities

    Jbar=-36hm, J=h(4s-24ell-58m).                    (4)

## 5. Two incompatible polynomials

If m=0, (2) gives n=0 and the earlier exact negative-correction resonance reduces to

    2ell s(5ell²+6h)=11ell^4+6h ell²-12h².

As in that proof this implies X<(12/5)(ell/h+1/ell), contradicting X>M h³ell^(3/2). Thus m>=1. By (1), X<8ell²/h, and together with the contrary assumption this gives sqrt(ell)>M h^4/8, in particular ell>h.

Define R=12h r=-B-12h ell-15hm. The identity J N=(K+8C ell)B2, using (4), becomes

    P=(4s-24ell-58m)(8R-12h(ell+2s))
             -12(-12h+8C ell) B2=0.

The exact quadratic residual G/r=12h ell+15hm also gives

    H=12G-(12ell+15m)R=0.

Here e=ell+m, C=4e-2s, B2=7s ell-2s²+8es+8h. Direct polynomial expansion gives

    5P-112H =
       s(15744ell²m-11008ell h+2640mh)
       +3264ell^4-4416ell³m-7680ell²m²
       +21024ell²h+43288ell m h+9600m²h-10368h².

This cannot vanish: the coefficient of s is at least (15744-11008)ell²>0 since m>=1 and ell>h. Since m<ell/100, the first three constant terms sum to more than (3264-45-1)ell^4>0; 21024ell²h-10368h²>0 since ell²>=h. The remaining constant terms are nonnegative. This contradicts P=H=0 and proves X<=M(h²ell)^(3/2).

## 6. Uniform exponent, including the small-j large-correction refinement

In the small-ell negative lane, Q>h²ell X^4/8>=X^(14/3)/(8M^(2/3)). Since 100^14>8³*10^24, X<100Q^(3/14) and D<1350Q^(17/14). X<100 gives the linear bound D<1350Q directly. The intermediate s/100<ell<4s lane already has exponent 6/5.

For ell>=4s, the small positive-correction theorem gives D<1350000Q^(17/14) if 1<=a<=s²/200; the intermediate correction theorem gives D<162000Q^(6/5) for s²/200<=a<=100s². In a>=100s² and j>=5, the third-coefficient theorem already gives D<13500Q^(17/14).

For the remaining a>=100s², j<=4, improve that theorem's exponent consequence by retaining e>=s/4 in its scale bounds:

    X<=10^20(s^4+sqrt(a/e)), a>=eX/(2*10^6), Q>s²a X³/88.

Either X<=2*10^20 s^4, in which case s²a>=s³X/(8*10^6)>=X^(7/4)/[8*10^6*(2*10^20)^(3/4)]; or X<=2*10^20 sqrt(a/e), in which case s²a>=X²/(4*10^40). Thus in the first case Q>X^(19/4)/[88*8*10^6*(2*10^20)^(3/4)], and in the second Q>X^5/(352*10^40). These imply X<10^9Q^(3/14) (indeed exponents 4/19 and 1/5 respectively suffice). Therefore D<1.35*10^10 Q^(17/14).

Finally D<128Q is trivial; otherwise A17's gap and sign results give D<11050Q if r/Q>1/50, and Q<=r² otherwise. All remaining small-quotient lanes have just been covered, so D<1.4*10^10 Q^(17/14) globally in the inherited rank-two residual.

[Exact polynomial diagnostic](../sims/joint_negative_resonance140.py), [Lean polynomial identities](../sims/JointNegativeResonance140.lean), and [Lean sign certificate](../sims/JointNegativePositivity140.lean) check the arithmetic and final positivity step. The new declaration `positive_joint_polynomial` proves the displayed 5P−112H polynomial is strictly positive for s,m,h>0, h<ell, 40m<17ell. The quartic part factors exactly as 192*ell^2*(ell+m)*(17ell-40m), so this is weaker than the 100m<ell estimate established in (1) and Section 5. It is a standalone kernel-checked certificate under Lean 4.36.0-rc2 (`--trust=0 --error=hasSorry -DwarningAsError=true`); its reported dependencies are `propext`, `Classical.choice`, and `Quot.sound`. This does not formalize the analytic estimates, integer-rounding steps, or inherited rank-two reduction, and the overall theorem remains conditional author-level. Push CI pending. No original-problem count change.
