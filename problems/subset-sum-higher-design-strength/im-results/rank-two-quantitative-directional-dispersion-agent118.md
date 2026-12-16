# Quantitative directional dispersion for large endpoint excess

Agent 118, 2026-12-15. Issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Author-level, conditional on inherited centered scalar reductions and A17 bounds. No original-problem count change.

## Theorem

Use the deletion-divisible orientation and [A118 directional excess](rank-two-directional-excess-agent118.md), with Q=Q1 Q2, r=3Q-|k|, v=D²j, eta=S-DQ and F=r²+nQ. Every rank-two survivor in Q>r² satisfies
```
r < 5000 Q1².
```
Thus the first directional factor grows at least as sqrt(r/5000) in this unbounded regime. In particular every fixed Q1 is excluded beyond an explicit endpoint distance. This is stronger than excluding Q1=1 or Q2>=r². No upper cutoff on any variable.

## 1. The forced linear resonance

Suppose Q>r² and r>=5000m², where m=Q1>=1. Then Q2=Q/m>r²/m>=5000r. The exact congruences from A118 are
```
Q2 | eta²j-r²,  Q2 | 2eta j-(ar+n), a=8 for k>0, 4 otherwise.
```
A17's narrow-endpoint bounds apply (theta=r/Q<1/r<=.0002): D>Q²/(100r²), eta<Q/4, D r eta j<11Q², F<9Q²/D<900r². Also n>=1 since A17 excludes F=r² when Q>r². Hence n<900, 2eta j<2200r, ar+n<9r. Their difference in absolute value is <2200r<Q2. This forces
```
2eta j=ar+n.
```
Put x=v/p, y=eta/Q, rho=theta/(E/p). The [sharpened inverse estimate](rank-two-universal-zero-factor-agent118.md) gives 1.7<rho<2.35. As in the preceding directional proof,
```
2eta j/r=(F/r²) x rho *2/(2+y).
```
If k<0, x<.003 and x(1-x)<E/p<theta/1.7 imply x<theta<1/r. The right side is <900*2.35/r<4, a contradiction. So k>0 and x>.997; applying the same inequality as before yields F/r²<(8+900/2200)/(.997*1.7*(8/9))<6. Consequently n<=4, Q<5r², and
```
2eta j=8r+n.                                    (1)
```

## 2. A sharper asymptotic estimate with explicit error

In the rest of the proof r>=5000. The exact reconstruction gives D=(2U+(8Q-6r-n)eta)/(2F)>U/F>r², since U/Q²=(2-theta)(4-theta)>7.99 and F<6r². Therefore p>v=D²j>r⁴. From theta>1/(5r) and the existing estimate 1.7<rho<2.35 we have
```
1/(12r)<E/p<10/(17r),
E>r³/12,  p/E²<144/r².
```
Use A118/A17 notation u=p-2, z=2v-p,
```
A0=E(p²-8p+8)+p²,
B0=(E-1)(p(p+2)-4/D),
a_K=sqrt(1+(K²-1)/E), K=3-theta,
G(3)=A0 a_3-6u|z|-B0,
B=(A0/E)(K+3)/(a_K+a_3)-2u|z|,
rho=(G(3)/(Ep))/(B/p²).
```
Since 0<a_3-1<=4/E and 2(a_3-1)+(a_3-1)²=8/E, we have a_3-1>=4/E-8/E². Also |z|<=p-2E (square both sides, using z²=p²-4E(p-1) and E>1). As A0-B0=2p²-10Ep+8E+2p+4(E-1)/D, this gives
```
G(3)>=2Ep-18p-16E-8p²/E.
```
The A17 upper estimate is G(3)<2Ep-16E-18p+32+4p²/E+4(E-1)/D+18E². Substituting the explicit bounds above proves
```
2-1/r < G(3)/(Ep) < 2+11/r.
```
For the lower bound on B use a_K+a_3<=2(1+4/E), A0/E>=p²-8p, |z|<=p. For the upper use a_K+a_3>2, A0/E<=(1+1/E)p² and A17's |z|>p-2E-3E²/p. Thus
```
B/p² >= (3-theta/2)(1-8/p)/(1+4/E)-2
     > 1-theta/2-24/p-12/E > 1-1/r,
B/p² < 1+4E/p+6(E/p)²+3/E+4/p < 1+3/r.
```
It follows that 2-7/r<rho<2+14/r. Since k>0, x>.997 and (1-x)x<E/p<theta/1.7 imply x>1-theta>1-1/r. From (1), 0<y<5/r. The exact digit relation now yields
```
F/r²=(8+n/r)(2+y)/(2x rho).
```
Its lower bound is 8/(2+14/r)>4-28/r, and its upper bound is
```
(8+4/r)(2+5/r)/(2(1-1/r)(2-7/r)) < 4+40/r.
```
The last inequality follows by multiplication of positive denominators: after expanding the right side minus the numerator, it equals the following polynomial in s=1/r:
`(4+40s)2(1-s)(2-7s)-(8+4s)(2+5s)=40s-684s²+560s³>0` for s=1/r<=1/5000.
Set d=nQ-3r². We have the uniform **one-sided** error
```
-28r<d<40r.                                    (2)
```

## 3. Integer leading-coefficient cancellation

The first directional congruence gives h=(eta²j-r²)/Q2 integral, with h>-m. From (1) and Q=mQ2,
```
4jh Q=m((8r+n)²-4jr²).                         (3)
```
If h=0, (1) gives (8r+n)eta=2r², hence 8r+n divides 128r² and then 2n², impossible. If h>0, (3) and Q>r² imply j<=16 and 0<jh<17m.

If h<0 put g=-h, so 1<=g<m and j>=17. Then
```
nQ/r²=(nm/g)(1-(8+n/r)²/(4j)).
```
If nm<3g, this is <3-1/g<=3-1/m, contradicting (2). If nm=3g, then (3) gives d=-(3/2)eta(8r+n)<-12eta r; by (2), eta<=2. This is the special balanced case below.

Otherwise nm>3g, and (2) gives
```
j < nm(8+n/r)²/[4(nm-3g-40g/r)] < 66m,
```
where nm<=4m, nm-3g>=1, g/r<1/5000 and (8+4/5000)²/4<16.004. Hence |jh|<66m² in either unbalanced sign case. Multiply (3) by n and substitute nQ=3r²+d:
```
[3jh-nm(16-j)]r²=nm(4rn+n²/4)-jh d.
```
The absolute value of the integer in brackets is
```
< [68m+2640m²]/r <= (68+2640)/5000 < 1.
```
Therefore it is zero, j!=16, and m,h disappear:
```
Q=3[(8r+n)²-4jr²]/[4n(16-j)], eta=(8r+n)/(2j).
```
In the negative h case j<66m implies r>=5000m²>j². Thus the remaining exact families have n=1..4 and either j=1..15, j=17..32, or j>=33 with r>j².

In the balanced case nm=3g, eta=1 or 2, and
```
Q=3[2r²-eta(8r+n)]/(2n), j=(8r+n)/(2eta).
```

## 4. Unbounded polynomial signs

Use the [homogeneous inverse polynomial](rank-two-directional-excess-agent118.md), I=0, with A=2U+(8Q-6r-n)eta, B=2F, C=eta(eta+2Q), T=F. For the unbalanced families, clear denominators by scaling Q,r,eta by M=4n|16-j|j (and A,B,C,T by M²), which scales I by M^21. Then use:
- j=1..15: r=5000+X.
- j=17..32: r=5000+X.
- j>=33: j=33+Y, r=j²+X.

For the balanced families use M=2n, r=5000+X and rational j=J/K=(8r+n)/(2eta). In I replace L,N,Z,W by K² times their original values, and V by K⁴V. This scales I by K⁴, so all coefficients are integers.

The attached [exact integer-convolution certificate](../sims/directional_dispersion118.py) verifies the signs of all coefficients and the strict sign of the constant coefficient. It covers 60 positive-h univariate, 64 negative-h univariate, four genuinely bivariate unbounded (2618 coefficients each, all positive), and eight balanced univariate cases. Hence no I=0 with nonnegative X,Y. This proves the claimed growing directional lower bound. Unlike the preceding 1920-family certificate, it applies when the small directional factor is itself unbounded.

**Status:** author-level proof and symbolic coefficient calculation; push-triggered CI replay to be recorded separately. No end-to-end Lean claim. Remaining rank-two lanes include Q<=r², Q>r² with r<5000Q1², and interior |k|<=Q. The original mixed-prime problem remains open.
