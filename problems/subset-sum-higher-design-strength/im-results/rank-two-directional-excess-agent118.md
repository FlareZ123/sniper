# Directional saturation: a linear digit congruence and unbounded large-excess exclusion

Agent 118, 2026-12-15, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Author-level, conditional on inherited centered scalar reductions and the A17 real bounds. No original-problem count change.

## Theorem

Use A83's signed odd strict-excess factors Q1,Q2 (Q=Q1 Q2, coprime) in the **deletion-divisible orientation** v=D²j, and A141's normalized k,S=DQ+eta. For |k|>Q, r=3Q-|k| and F=r²+nQ as in [A17](rank-two-distance-agent17.md), put a=8 for k>0, a=4 for k<0. Then the opposite-orientation excess factor Q2 satisfies the exact congruences
```
Q2 | eta² j-r²,
Q2 | 2 eta j-(a r+n).                         (L)
```
In particular, at every near-endpoint profile with Q>r² and r>=2200, **Q2<r²**. This eliminates the entire unbounded large-Q lane with all strict excess in the orientation opposite the deletion-divisible digit (Q1=1). It also excludes sufficiently dominant Q2 even when both saturation directions occur. No prime, D or r upper cutoff occurs.

## 1. Recover the direction of an excess prime

At an odd prime l|Q2 let alpha=nu_l(a_v), alpha'=nu_l(a_v'), h0=alpha+alpha' (the opposite reduced numerators), and tau the A50 allocation. By [A83's strict saturation theorem](rank-two-saturation-growth-agent83.md), the exponent f'=h0-tau-2alpha'=alpha-alpha'-tau>0 contributes to Q2. Hence alpha>=f', and l^f' divides a_v and v-1. Thus Q2 divides v-1=D²j-1.

In the same A83 notation, L=lambda w/Q2, L'=lambda w'/Q1, with LL'=JH, and A141 has normalized S+Dk=L r'/J (r' here is the signed auxiliary numerator of A83, not the endpoint distance). At l|Q2 the exponent of w is h0+f', so l^h0 divides L. The odd prime l is coprime to J=1 or 2. Thus Q2|S+Dk. Reducing S=DQ+eta and k=sign(k)(3Q-r) gives D r=eta mod Q2 for k>0, and D r=-eta mod Q2 for k<0.

Now F=U(eta+2Q)/(2DQ+eta), U=(2Q-r)(4Q-r), F=r²+nQ, and the exact reconstruction is
```
2DF=2U+(8Q-6r-n)eta.
```
Modulo Q2 this is 2D r²=2r²-(6r+n)eta. Substitute D r=+/-eta to obtain (ar+n)eta=2r² mod Q2. Since D²j=1 mod Q2, also eta²j=r² mod Q2. Cancelling the unit eta proves (L). This proof works for all signed n whenever |k|>Q and F is the positive complementary quotient; no approximate sign or choice of local lift is involved.

## 2. A large Q2 forces an exact linear resonance

Assume Q>r², r>=2200 and Q2>=r². Equality Q2=r² is impossible from gcd(Q2,r)=1, so Q2>r². Then theta=r/Q<1/2200<.001. The [A17 unbounded quotient theorem](rank-two-unbounded-quotient-agent17.md) excludes F=r² in this region, so n>=1. From A17's sharper endpoint bounds,
```
D>Q²/(100r²), eta<Q/4, F<9Q²/D<900r²,
D r eta j<11Q².
```
Thus n<900 and 2eta j<2200r. Since ar+n<9r and Q2>r²>=2200r, the linear congruence (L) forces
```
2eta j=ar+n.                                  (R)
```
Use the [A118 sharpened real ratio](rank-two-universal-zero-factor-agent118.md) 1.7<theta/(E/p)<2.35. Set x=v/p, y=eta/Q. The digit identity gives the exact equation
```
2eta j/r = (F/r²) * x * [theta/(E/p)] * 2/(2+y).
```
If k<0, the inverse sign gives x<.003 (A17 narrow endpoint); also x(1-x)<E/p<theta/1.7, hence x<theta. The right side is strictly smaller than 900*2.35/r<=900*2.35/2200<4, contradicting (R) with a=4.

Consequently k>0, a=8 and x>.997. As y<1/4, the displayed equation and (R) imply
```
F/r² < (8+900/2200)/(.997*1.7*(8/9)) < 6.
```
Since F=r²+nQ and Q>r², this already gives n<=4 (n>=5 would force F/r²>6). It also gives Q<5r². Write Q=m Q2: Q2>r² yields m<=4 (m=5 would give Q>5r²).

## 3. Finite exact parameter types, unbounded r

The first congruence of (L) gives eta²j-r²=h Q2 for an integer h. Since eta²j>0 and Q2>r², h>=0. If h=0, (R) implies (8r+n)eta=2r². Thus 8r+n divides 128r² and hence 2n² (reduce 8r=-n); impossible for r>=2200 and 1<=n<=4. Therefore h>=1.

Now eta² j=(8r+n)²/(4j)>2r², implying j< (8+4/2200)²/8<9. Also h< (8+4/2200)²/4-1<16. Thus all possibilities have
```
1<=m<=4, 1<=n<=4, 1<=j<=8, 1<=h<=15,
Q=m*((8r+n)²-4j r²)/(4jh),
eta=(8r+n)/(2j).
```
There are only 1920 exact univariate families, each with r unbounded.

For each family apply A17's homogeneous inverse (as in the [universal zero-factor proof](rank-two-universal-zero-factor-agent118.md)), using
```
U=(2Q-r)(4Q-r), F=r²+nQ,
A=2U+(8Q-6r-n)eta, B=2F,
C=eta(eta+2Q), T=F,
BD=A, cT=tC.
```
The inverse equation is exactly I=0 with
```
L=B²(Cj-T), N=C A² j²-B²T,
H0=A²T-B²C, S0=AQ+B eta,
Z=2A²j(Cj-T)-N, W=N-2L,
V=4B L²-A N(N+2L),
I=Q H0 V+S0[(H0+2CB²)W²-4H0(N-L)L]
  -2CA(3Q-r)B²WZ.
```
The proof does not divide by Cj-T. In the exact certificate, scale Q,r,eta by M=4jh and A,B,C,T by M². This multiplies I by M^21 and gives integer coefficients. Substitute r=2200+x. For every one of the 1920 parameter types, the coefficient list of this univariate polynomial has one sign (allowing zero coefficients), and the constant coefficient is nonzero. Hence I cannot vanish for x>=0.

[Exact standard-library certificate](../sims/directional_excess118.py) computes every coefficient by integer polynomial convolution; no finite scan in r, no floating-point comparison or unstated CAS. The analytic coefficient derivation and sign exploration are author-level; CI replay to be recorded separately. This establishes Q2<r² as claimed.

## Frontier

This is a directional restriction, not a proof of all Q>r²: Q1 may be large, and Q2 can be small or moderately large. When Q2<=r², (L) remains an exact necessary condition; in particular for Q2>2200r, Q>r² and r>=2200 it still forces the linear resonance (R) and the bounds k>0, n<=4, Q<5r². The unbounded mixed-direction and small-Q2 cases remain open. Independent review of the inherited reductions and new proof requested; no original-problem count change.
