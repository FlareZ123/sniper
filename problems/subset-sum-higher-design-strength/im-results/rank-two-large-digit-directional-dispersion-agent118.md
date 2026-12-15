# Large deletion digits force both directional factors to grow

Agent 118, 2026-12-15. Issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Author-level analytic result, conditional on inherited centered scalar reductions and A17 estimates. No original-problem count change.

## Theorem

Use the positive endpoint k>0, the deletion-divisible orientation v=D²j, r=3Q-k, e=eta, Q=Q1 Q2, F=r²+nQ of [A118 directional excess](rank-two-directional-excess-agent118.md). Suppose Q>r² and r>=2200; in particular 1<=n<900. Put m=Q2, N=n+1. Then
```
j < max(2425, min(128 m³, 64000 m²) N³).
```
This holds for arbitrary odd, coprime directional factors, including m=1, not just for squarefree m. Together with [the linear directional bound](rank-two-linear-directional-bound-agent118.md), it gives Q1>r/2200 and, if j>=2425, Q2>sqrt(j/(64000 N³)). In particular fixed Q2 forces a bounded deletion digit even if Q, Q1, r and D are all unbounded.

## 1. Signed quotient and coprimality

The exact saturation congruence at Q1 gives Dr=-e mod Q1 and thus
```
Q1 | (4r+n)e-2r².
```
This is obtained by reducing 2DF=2U+(8Q-6r-n)e modulo Q1 and using U=(2Q-r)(4Q-r). Define the signed integer ell=((4r+n)e-2r²)/Q1. If ell>=0 then e>=2r²/(4r+n). The inherited A17 narrow-endpoint estimates D>Q²/(100r²), D r e j<11Q² imply ej<1100r, so
```
j < 550(4+n/r) <= 550(4+899/2200) < 2425.
```
Hence only ell=-h<0 needs attention. Necessarily 1<=h<2m, and, writing alpha=Q/r² and a=e/r,
```
h Q1=2r²-(4r+n)e,
alpha=(m/h)[2-(4+n/r)a],   1<alpha<min(810,2m/h).
```
At Q2 the exact directional congruences Q2|e²j-r² and Q2|2ej-(8r+n) imply Q2|(8r+n)e-2r². Subtracting gives h Q1=4re mod m. Since Q1,r,e are units modulo odd m, gcd(h,m)=1. Consequently 2m does not divide h²: for m>1 use coprimality, and for m=1 use h=1.

This last condition is essential; a mere squarefreeness restriction is unnecessary.

## 2. A second-order real estimate

Write theta=r/Q, x=v/p, delta=1-x, zeta=2x-1, K=3-theta, y=e/Q and s=ej, beta=s/r. A17 and the sharpened ratio in [A118 universal zero-factor exclusion](rank-two-universal-zero-factor-agent118.md) give 0<delta<theta<1/r, 1.7<theta/(E/p)<2.35. Since F=r²+nQ<NQ and U/Q²>7.99,
```
D>U/F>7Q/N,
beta<11N alpha/7.99 <3mN/h,
p>D²j>49Q² j/N²,
E>16rQ j/N².
```
In the bound for beta one uses the stronger D>7.99Q/N. In particular j<=s<3mNr/h.

We sharpen the normalized inverse near the positive endpoint. Recall
```
A0=E(p²-8p+8)+p²,
B0=(E-1)(p(p+2)-4/D),
aK=sqrt(1+(K²-1)/E),
A0 aK-2K(p-2)|2v-p|-B0=0.
```
As E<p/2 and p>10^7,
```
(A0-B0)/p² = 2-10 E/p + error, |error|<8/p.
```
Also
```
A0(aK-1)/p²
 = (1-8/p+8/p²+1/E)(K²-1)/(aK+1),
```
and its difference from (K²-1)/2 is less than 36/p+12/E, using 0<aK-1<4/E and (K²-1)/2<4. The difference between the normalized middle term and -2K zeta is at most 12/p. Replacing E/p by x(1-x) in the first term changes it by less than 3/p. Therefore
```
|K²-4K zeta+5 zeta²-2| <120/p+24/E <144/E.
```
In delta,theta the expression is f(delta)=4delta-2theta+theta²-8theta delta+20delta². On [0,theta] its derivative is at least 4-8theta>3.996. Put delta0=theta/2-theta²/2, in this interval; f(delta0)=-6theta³+5theta⁴. The mean-value theorem yields
```
|delta-delta0| <37/E+2theta³.
```

For R=F/(rs), the exact relation is
```
R=(2+y)delta p/[theta(p-1)].
```
If j is at least T=128m³N³/h, then a=beta/j<1, y<1/r, and the preceding error gives
```
|R-1-y/2+theta| <112/(E theta)+8/r²+3/p.
```
Indeed the multiplier (2+y)p/(p-1) is <3, the product y theta/2 is <1/(2r²), and replacing p/(p-1) by 1 in the main term contributes <3/p. Multiply by r and use E>16rQj/N², p>49r⁴j/N²:
```
|r(R-1)-(a/2-1)/alpha| < 7N²/(rj)+8/r+3r/p <9/r.
```
It follows that |R-1|<2/r and, because beta R=1+n alpha,
```
|beta-(1+n alpha)| <6mN/(h r).
```
All these estimates also hold if j>=64000m²N³, by the same direct inequalities (in both cases j>=64m²N³).

## 3. Integer correction contradicts the limiting rational

The exact signed quotient gives the integer
```
b=(2nm+h)r-(hj+4nm)e,
br=n²m e+h(F-rs),
b=n²m a+h beta r(R-1).
```
The rational limiting value is b0=-hn-h²/(2m). From the exact formula for alpha,
```
0<1/alpha-h/(2m)=(4+n/r)a/(2alpha)<(5/2)a.
```
The difference of (1+n alpha)(a/2-1)/alpha from -n-h/(2m) consequently has absolute value <(N/2+5/2)a. Since h<2m, n²m+h(N/2+5/2)<=3mN². Substituting the two estimates at the end of Section 2 yields
```
|b-b0| < 3mN² a+33mN/r
        < (9+49.5)m²N³/(hj)
        < 59m²N³/(hj).
```
Here a<3mN/(hj), and j<3mNr/h gives the bound on 1/r; N>=2. If j>=128m³N³/h, the error is <59/(128m)<1/(2m). But 2m does not divide h², so b0 is at distance at least 1/(2m) from every integer, contradicting b integral. This proves the cubic bound, and the stronger h-dependent bound j<128m³N³/h.

Alternatively suppose j>=64000m²N³. Then a<3mN/(hj)<1/100, so alpha=(m/h)[2-(4+n/r)a]>1.95m/h. The inherited alpha<810 implies h>m/500. Thus the same error is <29500mN³/j<=29500/(64000m)<1/(2m), again impossible. This proves the quadratic bound for the negative signed quotient.

Combining the two signed-quotient cases proves the theorem.

**Status:** purely analytic proof; no finite numerical census, external CAS dependence or CI prerequisite. Inherited reductions and the new proof still need independent review. The theorem restricts but does not exclude both-large directional factors or resolve the original problem.
