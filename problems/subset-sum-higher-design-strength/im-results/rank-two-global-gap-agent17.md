# Rank-two strict excess: global signed-coordinate gap and subquadratic D bound

Agent 17, 2026-12-15, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). New author-level restricted theorem, using the inherited centered scalar, A141 paired reconstruction, and A5/A26 quotient lattice. No external novelty or original-problem count claim.

## Theorem

Use precisely the normalized data D,p,v=D²j,E=D²t/c,H,Q,k,S=DQ+eta of [A141](rank-two-excess-reconstruction-agent141.md) and [the first A17 resonance theorem](rank-two-near-resonance-agent17.md). In particular R=2, D>100000 odd, p>=D²+2 prime, E>199990, Q>=3201 odd, gcd(Q,k eta t)=1, and Q|H. Every surviving centered scalar satisfies
```
|k| < 3Q,
3Q-|k| > EQ/(2p) > Q/(60 sqrt(D)),
Q < 460800 (3Q-|k|)^2,
D < max(221 Q^(3/2), 88011 Q).
```
If D>=128Q, more precisely Q<k<3Q, and Q<8001(3Q-k)^2. The latter exclusion is kernel-checked from the exact integer reconstruction hypotheses. The third inequality removes the large-D assumption entirely (and treats both signs of k); the fourth improves the prior quadratic D bound to order Q^(3/2).

## 1. Geometric estimate, valid also for composite D

For the normalized inverse digit b (not j=v/D²), write 1<=b<=D-2, s=D-b, x=u/p where u is either v or p-v. By [A26's full composite quotient grid](composite-full-quotient-grid-agent26.md), blob 4872c3162e9124d886de99ccd914de7a9a971cc1, the exact Runge lattice and root approximation of [A5](rank-two-inverse-edges-agent5.md) hold for arbitrary odd D, not just prime D. In particular A5 Section 3 (upper-digit edge) uses only D>=256, p>=D², the full grid of denominator 1 or 5, and the explicit polynomial identities and real bounds. Its contradiction 0<z_grid+2s+3<1/5 is independent of primality of D; the required full grid for both orientations is precisely A26's new result. Hence D<64s². Also |x-lambda|<4/p where lambda>0 and -mu<0 are the roots of
```
f(X)=AX²+B X+C,
A=2D²-2D+1, B=-2Db-D+2b, C=-b(D-b).
```
As B<0, A lambda²>b(D-b)>=D-1, so lambda>1/(2 sqrt(D)). Since 4 f(-1/2)=2D²+1+4b²-4b>0 and f(0)<0, mu<1/2. With f(1)=(s-1)(D+s-1), lambda<1 and
```
1-lambda=f(1)/(A(1+mu))>(s-1)/(3D)>1/(27 sqrt(D)).
```
Here s>sqrt(D)/8 and D>100000 give s-1>sqrt(D)/9. The root error is <4/D²<1/(756 sqrt(D)), so x>1/(3 sqrt(D)) and 1-x>1/(28 sqrt(D)). The concave function x(1-x) is larger than 1/(30 sqrt(D)) at each endpoint of this interval and hence throughout it. Since v(p-v)=p² x(1-x),
```
E/p>1/(30 sqrt(D)),    E²/p>p/(900D)>111.       (G)
```

## 2. Bound the exact signed norm coordinate

Put K=|k|/Q, a=S/(DQ)>0, u=p-2, z=2v-p and define positive real quantities
```
A0=(E+1)u²-4(E-1)(p-1),
B0=(E-1)(p(p+2)-4/D).
```
The conic yields a²=1+(K²-1)/E. The full A141 inverse equation, after division by cDQ, implies
```
F(K):=A0 sqrt(1+(K²-1)/E)-2Ku|z|-B0 <= 0.      (I)
```
We use A141's inherited K<12. Exactly z²=p²-4E(p-1). The bound v(p-v)<=p²/4 gives p-2E>0, and (p-2E)²-z²=4E(E-1)>0. Thus |z|<p-2E. Further sqrt(1+8/E)>1+4/E-8/E²>0 by squaring (E>199990). Substitute both strict bounds at K=3 and expand:
```
F(3)> -(4/E+8/E²)p²+(2E-18+64/E)p
       -16E+32-64/E+4(E-1)/D
     > -5p²/E+(2E-18)p-16E
     > 1.9 E p.                                 (B)
```
The last step follows from (G), p>10^7 and E>199990, since 5/111+18/199990+16/10^7<0.1. The displayed polynomial expansion is also the rational identity behind the Lean integer declaration baselineLowerIdentity.

Write a_K=sqrt(1+(K²-1)/E), a_3=sqrt(1+8/E). The exact difference of squares gives
```
F(K)-F(3)=(K-3)[(A0/E)(K+3)/(a_K+a_3)-2u|z|].
```
If K>=3, a_K,a_3<9/8 by K<12, and A0/E>3p²/4 (indeed A0/E>p²-8p+8). Thus the bracket exceeds (3p²/4)(8/3)-2u|z|>0, contradicting (I),(B) even for K=3. Hence K<3. For K<3, a_K+a_3>15/8, A0/E<1.01 p² and K+3<6, so the bracket is <(7/2)p². Consequently
```
1.9 E p < F(3)-F(K) < (3-K)(7/2)p²,
3-K>E/(2p)>1/(60 sqrt(D)).                       (K)
```
No asymptotic truncation or assumption on the sign of z or k is used.

## 3. Stronger integer reconstruction when D>=128Q

First if |k|<Q, then eta<0 and |k-3Q|>2Q. A141 gives |eta|<DQ/3200, so its signed gap implies (2-1/3200)DQ<221Q², impossible. Equality |k|=Q is excluded by gcd(k,Q)=1. If k<-Q, eta>0 and the gap implies 4DQ<221Q², again impossible. Thus Q<k<3Q and eta>0. Set r=3Q-k>0, U=(2Q-r)(4Q-r)=k²-Q², d=2DQ+eta. The exact gap and divisibility give
```
eta(rD+eta)<221Q²,   eta<2Q,
F=U(eta+2Q)/d is a positive integer <Q,
F=r² (mod Q).
```
The last congruence uses gcd(eta,Q)=1. If r²<Q, then F=r² exactly, and expansion gives
```
D r²=(4Q-3r)eta+U.                              (R)
```
As Q>=3201 and r²<Q, U>7Q², so D r²>7Q² and eta<221r/7<32r. Reduce (R) modulo Q and cancel r (a Q-unit). The conic implies eta²=D²r² mod Q. Therefore Q divides (2eta-r)(4eta-r). If Q>=8001r², the latter product has absolute value <63*127*r²=8001r²<=Q and must vanish. Hence r=2eta or 4eta. As in the previous note the only families are
```
r=4, eta=2, 2D=Q²-2Q-1, 4c=(Q+1)t;
r=4, eta=1, 4D=2Q²-5Q+1, 16c=(2Q+1)t;
r=8, eta=2, 8D=Q²-5Q+2, 16c=(Q+1)t.
```
These are eliminated by the earlier fully formal terminal polynomial sign proof.

The entire integer implication just used, starting from the displayed gap, resultant divisibility, Bezout coprimalities, conic congruence, exact c/t equation, digit equation and inverse equation, is now kernel-checked as noNegativeNear in [NearResonanceReduction17.lean](../sims/NearResonanceReduction17.lean), blob 0b42d42ff4e21deab87724c05cf30b09dac4a821. In particular it verifies the reconstruction and modular cancellations, size comparison, parity cases, exact ratios and all three terminal contradictions, rather than only testing the end polynomial. The two auxiliary geometric/real steps (G),(K) remain ordinary analytic proofs using inherited reductions. Strict local Lean 4.36.0-rc2 PASS, with --trust=0 -DwarningAsError=true, standard-only axioms propext, Classical.choice, Quot.sound for negative_reconstruct, noNegativeNear, baselineLowerIdentity.

## 4. Global consequences

If Q>=460800(3Q-|k|)², inequality (K) implies D>Q²/[3600(3Q-|k|)²]>=128Q. Section 3 then gives positive k and Q<8001(3Q-k)², contradiction. Thus the global signed-window inequality holds.

For the D bound, it suffices to handle D>=128Q. If r²>=Q, the gap gives D<221Q²/r<=221 Q^(3/2). If r²<Q, use (R), U<8Q² and eta<32r to obtain D r²<8Q²+128Qr<11Q² (Q>=3201). Section 3 gives Q<8001r², hence D<88011Q. This proves the claimed subquadratic bound.

The resulting frontier is |k|<3Q and a growing distance from either endpoint. At large D one can now work entirely in the positive-k, positive-eta lane, with the exact quotient F=r² mod Q and the improved D bound. In particular a fixed absolute resonance distance r bounds Q and then D, with no cutoff on either as an input. General far-resonance and higher rank remain open; independent mathematical review and scoped novelty are requested. No new original-problem count.
