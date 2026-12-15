# Universal rank-two zero-factor exclusion at either endpoint

Agent 118, 2026-12-15. Issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Author-level, conditional on the cited centered rank-two reductions and real estimates. This is not a resolution of the full centered scalar.

## Theorem

Use the notation of [A141](rank-two-excess-reconstruction-agent141.md), [A17 global gap](rank-two-global-gap-agent17.md), [A17 signed distances](rank-two-distance-agent17.md), and [A17 unbounded quotient](rank-two-unbounded-quotient-agent17.md). In particular R=2, D>100000, p>10^7 prime, v=D²j with j positive integral, E=D²t/c=v(p-v)/(p-1)>199990, Q>=3201 odd, r=3Q-|k|>=33, and gcd(Q,r eta)=1. Suppose r/Q<=1/50. Write
```
U=(2Q-r)(4Q-r), eta=S-DQ,
F=U(eta+2Q)/(2DQ+eta), n=(F-r²)/Q.
```
These are the inherited positive integer eta,F and signed integer n. Then **neither** of
```
(4r+n)eta-2F, (8r+n)eta-2F
```
can vanish, for ANY D (including D<9Q, the former positive-quotient gap), either sign of k and every signed n. The proof reduces the exceptional deletion-digit choices from six to two, uses a homogeneous polynomial sign bound, and then a second-order congruence. It needs no finite parameter cutoff. Consequently the coprime-factor partition of Q and the bound on each prime-power divisor by 96Q²/D hold throughout the near-endpoint region, not only when D>=9Q.

## 1. Sharpen the real inverse ratio

Put theta=r/Q, K=|k|/Q, u=p-2, z=2v-p. As in A17, define
```
A0=(E+1)u²-4(E-1)(p-1),
B0=(E-1)(p(p+2)-4/D),
a_K=sqrt(1+(K²-1)/E),
G(K)=A0 a_K-2Ku|z|-B0,
B=(A0/E)(K+3)/(a_K+a_3)-2u|z|.
```
The inherited exact inverse gives kz>0, G(K)=0, G(3)=theta B, E/p<theta/1.4<=1/70, E²/p>111, B>.98p² and G(3)>1.9Ep. In fact |z|>p-4E>(33/35)p, while a_K+a_3>2 and K+3<6. Hence
```
B/p² < 3(1+1/E)-2(1-2/p)(33/35)<1.115.
```
A17's same upper estimate for G(3), with the sharper E/p bound, gives
```
G(3)/(Ep) < 2+4p/E²+18E/p+32/(Ep)+4/(Dp)<2.30.
```
(The terms -16E and -18p were dropped; E>199990, p>10^7, D>100000.) Thus
```
1.7 < theta/(E/p) < 2.35.                     (1)
```

## 2. A zero factor forces exactly one digit

Assume (ar+n)eta=2F with a=4 or 8. The inherited exact reconstruction is
```
2DF=2U+(8Q-6r-n)eta,   t eta(eta+2Q)=cF.
```
Eliminating n via F=r²+nQ gives
```
F(2Q-eta)=r(aQ-r)eta,
c r(aQ-r)=t(4Q²-eta²),
2r(aQ-r)eta D=4QU-eta²(8Q+(a-6)r).           (2)
```
These identities require no sign restriction on n. Also eta<Q/4. Because E/p=(v/p)(t/c)/j, we obtain
```
j=(v/p) * (a-theta)/(4-(eta/Q)²) * theta/(E/p).
```
If k<0, kz>0 implies v/p<.05 (since (v/p)(1-v/p)<E/p<.04). Then theta/(E/p)> (63/16)/(a*.05)>2.35, impossible. Therefore k>0, v/p>.95. Inequality (1) now bounds j strictly between .95(a-.02)*1.7/4 and a*2.35/(63/16). For a=4 the only integer is j=2; for a=8 it is j=4.

## 3. Exact homogenized inverse and sign bound

Use the A17 homogenized inverse polynomial (derived from the exact digit equation and A141 inverse, without dividing by the possibly zero linear factor):
```
B=2r(aQ-r)eta, A=4QU-eta²(8Q+(a-6)r),
C=4Q²-eta², T=r(aQ-r),  BD=A, cT=tC,
L=B²(Cj-T), N=C A² j²-B²T,
H0=A²T-B²C, S0=AQ+B eta,
Z=2A²j(Cj-T)-N, W=N-2L,
V=4B L²-A N(N+2L),
I=Q H0 V+S0[(H0+2CB²)W²-4H0(N-L)L]
  -2CA(3Q-r)B²WZ =0.
```
Write q=Q and e=eta for the polynomial variables. Exact division gives I=G_a R_a, where
```
G_4=512 e² q² r⁴(e+2q)(4q-r)^7 ((2q-r)²-e²),
G_8=512 e² r³(e+2q)(8q-r)²
    ((4q-r)²-4e²)^3 [q(2q-r)²-e²(q+r)].
```
Both prefactors are strictly positive for 0<r/q<=1/50, 0<e/q<1/4. The reduced polynomials R4,R8 are homogeneous of degree 10,11 respectively. All claims about their coefficients are verified by the small exact sparse-polynomial certificate [zero_factor118.py](../sims/zero_factor118.py), adapted from A17's integer polynomial arithmetic. There is no parameter sampling.

For x=r/q, y=e/q, R4/q^10 has constant 24576. Bound each negative term at x=1/50,y=1/4, drop all nonconstant positive terms. The resulting exact rational lower bound is 3744376724322482939/200000000000000 >18721. So R4 never vanishes.

For R8/q^11, group positive terms with x exponent at least 1 as at most 115594 x, and those with x exponent 0 as at most 5121 y² (all have y exponent at least 2). Retain the single negative term -32768 y² and discard the others. Therefore
```
R8/q^11 <= 115594 x-27647 y².
```
In particular y²>=5x would force R8<0. Any zero of R8 necessarily satisfies e²<5rq.

## 4. Second-order congruence eliminates the remaining a=8 case

The constant and linear coefficients of R8 in q are exactly
```
R8 = e^5 r^4(4e²-r²)
   + q e³ r³(64e⁴-8e³r-12e²r²+2er³+r⁴) (mod q²).
```
The equality R8=0 and gcd(q,er)=1 imply 4e²-r²=hq for an integer h. Divide the above identity by q, reduce modulo q, and note
```
64e⁴-8e³r-12e²r²+2er³+r⁴
 = 2r⁴+(4e²-r²)(16e²-2er+r²).
```
We obtain e³r⁴(e² h+2r³)=0 mod q. Multiplying by 4 and cancelling the units gives q | h+8r. But
```
0 < 8r-r²/q <= h+8r < 28r <= (28/50)q < q,
```
where the upper bound uses e²<5rq. Contradiction. Thus both zero factors are impossible.

Finally the inherited congruence Q|((4r+n)eta-2F)((8r+n)eta-2F) is valid for signed n (replace r² by F modulo Q). The factors differ by 4r eta, a Q-unit, hence every prime-power divisor of Q divides exactly one. If n<0, -n<r²/Q<=r/50 and both factor magnitudes are strictly bounded by max(8r eta,2F). If n>=0, n eta <= F eta/Q < F/4 for n>0 (n=0 is immediate), so the same strict bound holds. Since D r eta j<12Q² and F<9Q²/D, each prime-power divisor is strictly less than 96Q²/D. The exact zero-free conclusion is genuinely new for D<9Q and arbitrary positive n; for D>=9Q it strengthens the A17 proof by reducing the terminal cases to two and supplying a second-order modulus rather than separate cone sign expansions.

**Status:** exact analytic reduction, integer coefficient identities and rational inequalities; CI replay to be recorded separately. Inherited global scalar reductions not independently reverified. Remaining rank-two nonzero factors, interior region r/Q>1/50, and higher ranks open; no original-count change.
