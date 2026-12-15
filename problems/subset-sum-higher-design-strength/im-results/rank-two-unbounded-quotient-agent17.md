# Rank-two strict excess: unbounded complementary quotient and zero-factor exclusions

Agent 17, 2026-12-15, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). New author-level necessary conditions conditional on the inherited centered reductions. The full original conjecture and higher rank remain open; no original-problem count change.

## Theorem

Use the normalized data and notation of [A141](rank-two-excess-reconstruction-agent141.md), [A17 global gap](rank-two-global-gap-agent17.md), and [A17 signed distances](rank-two-distance-agent17.md). In particular D>100000 is odd, p>=D²+2 prime, v=D²j with j>=1 integral, E=v(p-v)/(p-1)=D²t/c>199990, Q>=3201 odd, k signed, r=3Q-|k|>=33, and gcd(Q,r eta)=1. Then every survivor obeys
```
Q < 810 r²,
Q > r²  ==>  D < 9Q,
D < max(12 Q^(3/2),11050 Q).
```
For r/Q<=1/50 let U=(2Q-r)(4Q-r), eta=S-DQ>0, and F=U(eta+2Q)/(2DQ+eta), the positive integer complementary quotient. The entire lane F=r², Q>r² is impossible (no upper cutoff on any parameter). If additionally D>=9Q, write F=r²-ell Q with ell>=0. Neither of the integers
```
(4r-ell)eta-2F,    (8r-ell)eta-2F
```
can vanish, and every prime-power divisor of Q is strictly smaller than 96Q²/D. In particular prime-power Q is impossible for D>=96Q and r/Q<=1/50.

## 1. Two-sided endpoint estimate and quotient bounds

Write theta=r/Q, K=|k|/Q, u=p-2, z=2v-p,
```
A0=(E+1)u²-4(E-1)(p-1),
B0=(E-1)(p(p+2)-4/D),
a_K=sqrt(1+(K²-1)/E),
G(K)=A0 a_K-2Ku|z|-B0.
```
The global gap proof gives E/p<2theta, E²/p>111, G(3)>1.9Ep, p>10^7 and
```
G(3)-G(K)=theta B,
B=(A0/E)(K+3)/(a_K+a_3)-2u|z|.
```
For theta<=.02, E/p<.04, K>=2.98, |z|>.84p, and
```
A0-B0=2p²-10Ep+8E+2p+4(E-1)/D>0.
```
The exact inverse equation consequently forces kz>0 and G(K)=0, since a_K>1. Now A0/E<(1+1/E)p², a_K+a_3>2, u=p-2; these bounds give B<1.321p² and theta>1.4 E/p. Conversely A0/E>p²-8p+8>.99999p², a_K+a_3<2(1+4/E)<2.00005, K+3>=5.98 and |z|<p give B>.98p². From z²=p²-4E(p-1),
```
p-2E-|z| = 4E(E-1)/(p-2E+|z|) < 3E²/p.
```
Using a_3<1+4/E, substitution yields
```
G(3) < 2Ep-16E-18p+32+4p²/E+4(E-1)/D+18E²
     < 2.8Ep,
```
where the last inequality uses E²/p>111 and E/p<.04. Thus theta<3 E/p. If theta<.018, E/p<.036 gives G(3)<2.69Ep and B>.99p² (K+3>5.982), so theta<(11/4)E/p.

For the root x of the normalized scalar approximation (x is v/p or 1-v/p), use the global-gap estimates x>1/(3 sqrt(D)), |x-lambda|<4/p, 1-lambda>(s-1)/(3D), s>sqrt(D)/8 and A>1.99D². Since x(1-x)<E/p<.04, either x<.042 or x>.958. In the low branch x(1-x)>.958/(3 sqrt(D)). In the high branch lambda>.957, s/D<.13, and mu=b s/(A lambda)<.069; the exact factorization at 1 gives
```
1-lambda>(s-1)/(2.14D).
```
With D>100000 and |x-lambda|<4/D², x(1-x)>1/(19 sqrt(D)) (indeed .958*(1/8-1/sqrt(100000))/2.14 minus the root error is >1/19). Thus in either branch E/p>1/(19 sqrt(D)).

The conic yields E=D²U/[eta(2DQ+eta)]<4DQ/eta. As E>=E/p * p>D²/(19 sqrt(D)),
```
eta < 76Q/sqrt(D) < Q/4,
F=U(eta+2Q)/(2DQ+eta) < 9Q²/D.
```
If k<0, kz>0 implies v/p<.05, hence E>.95D², so eta<5Q/D and D<5Q. In particular k>0 whenever D>=9Q. Finally theta<3E/p, together with p>v=D²j, implies
```
D r eta j < 12Q²;
if theta<.018: D r eta j < 11Q².
```

## 2. Full unbounded F=r², Q>r² lane

This assumption implies theta<1/sqrt(Q)<=1/sqrt(3201)<.018. From the quotient and conic reconstruction in the distance note:
```
D r²=(4Q-3r)eta+U>7.89Q²,
Q | (2eta-r)(4eta-r),       c r²=t eta(eta+2Q).
```
Here U/Q²=8-6theta+theta²>7.89. Thus D>7.89Q, so k>0. The sharper inverse bound gives eta j/r<11/7.89<1.4. If j>=2, then 4eta<3r and
```
r²-(2eta-r)(4eta-r)=2eta(3r-4eta)>0,
(2eta-r)(4eta-r)+r²=2((2eta-r)²+r eta)>0.
```
The product, divisible by Q, has absolute value <r²<Q and therefore is zero. This argument is also kernel-checked by n0_smallProduct. The only possible zero-product ratios r=2eta or 4eta are the three terminal polynomial families already excluded in NearResonance17 from the exact reconstruction (these terminal identities do not require D>=128Q). Thus j=1.

For the remaining j=1 case we use the exact homogenized inverse from NearResonance17. Given positive integers B,A,C,T with BD=A and cT=tC, put
```
L=B²(Cj-T), N=C A² j²-B²T,
H0=A²T-B²C, S0=AQ+B eta,
Z=2A²j(Cj-T)-N, W=N-2L,
V=4B L²-A N(N+2L),
P=Q H0 V+S0[(H0+2CB²)W²-4H0(N-L)L]
  -2CA(3Q-r)B²WZ.
```
The exact digit equation and inverse imply P=0: scale (c,t) to (C,T), use (Cj-T)p=CD²j²-T, then homogenize D=A/B. This is precisely scale_digit, scale_inverse and inverse_clear from the earlier kernel file. No division by L is required.

Take B=T=r², A=(4Q-3r)eta+U, C=eta(eta+2Q). Direct exact polynomial division factors P as
```
r^5 (eta+2Q) (2eta Q-2eta r+4Q²-4Qr+r²) R(Q,r,eta),
```
with R an 82-term polynomial of Q-degree 10. The prefactor is strictly positive since Q>r² and r>=33. The exact coefficient certificate [resonance_unbounded17.py](../sims/resonance_unbounded17.py) shifts Q=r²+x and expands each coefficient in these exhaustive nonnegative-variable regions:
```
eta>=r+1: r=y+1, eta=y+w+2;
4<=eta<=r: eta=y+4, r=y+w+4;
eta=1,2,3: r=y+4, eta fixed.
```
The first region has R<0, the other four R>0. Every expansion has all coefficients of the claimed sign or zero, and a strictly signed constant. Therefore R cannot vanish for any integral r>=4, eta>=1 and Q>r². This finishes the full unbounded lane.

## 3. No zero factor in the small complementary quotient

For theta<=.02 and D>=9Q, k>0 and 0<F<Q. The exact quotient residue F=r² mod Q gives F=r²-ell Q with ell>=0. The prior generalized congruence is
```
Q | ((4r-ell)eta-2F)((8r-ell)eta-2F).
```
If ell=0 and a factor vanishes, r=2eta or 4eta, again the three already excluded terminal families. Suppose ell>=1 and (ar-ell)eta=2F for a=4 or 8. Then
```
ell(2Q-eta)=2r(r-a eta/2)>0,
F(2Q-eta)=r(aQ-r)eta,
c r(aQ-r)=t(4Q²-eta²),
(2r(aQ-r)eta)D=4Q U-eta²(8Q+(a-6)r).
```
The last three identities are kernel-checked in UnboundedQuotient17. In particular r>a eta/2. Use the homogenized inverse P above with
```
B=2r(aQ-r)eta, A=4QU-eta²(8Q+(a-6)r),
C=4Q²-eta², T=r(aQ-r).
```
Since k>0, v/p>.95 and E/p=(T/C)(v/p)/j. The bounds eta<Q/4 and r/Q<=.02 yield
```
.95(a-.02)theta/(4j) < E/p < a theta/(3.9375 j).
```
Together with 1.4E/p<theta<3E/p this forces j=2,3 when a=4, and j=3,4,5,6 when a=8. Substitute eta=y+1, r=(a/2)eta+w+1, Q=50r+x. The same exact certificate expands P into integer polynomials in x,y,w with coefficients of one strict sign for each of the six cases. Thus P=0 is impossible. These substitutions exhaust all relevant positive integral eta,r,Q; there is no cutoff.

The two nonzero factors have difference 4r eta, a unit modulo each prime of Q. Thus any prime power dividing Q divides exactly one factor. As ell<r²/Q<=.02r, both factors have absolute value <max(8r eta,2F) or equal to one of these upper bounds, and in any case strictly smaller than 96Q²/D by the preceding bounds D r eta j<12Q² and F<9Q²/D. This proves the claimed prime-power dispersion.

## 4. Consequences and reproducibility

If Q>r² and D>=9Q, section 1 gives 0<F<Q and F=r² mod Q, hence F=r², a contradiction. So Q>r² implies D<9Q.

If Q>=810r², then theta<=.001 (r>=33). The narrower endpoint inequalities from the distance note, E/p>1/(17 sqrt(D)) and theta>1.8 E/p, imply D>Q²/(90r²)>=9Q. This is impossible by the preceding conclusion. Thus Q<810r².

When D>=128Q, k>Q by the earlier global-gap theorem, and now r>=sqrt(Q). If theta<=.02, D r eta j<12Q² implies D<12 Q^(3/2); otherwise the exact signed gap D r eta<221Q² implies D<11050Q. For D<128Q the stated maximum bound is immediate.

Local exact certificate output (Python standard library, assertions enabled):
```
reduced terms 82 shift terms 402
high terms 894 positive constant 200733
low terms 1328 positive constant 121453581734772736
low1 terms 132 positive constant 219728491729191424
low2 terms 132 positive constant 456521725123756032
low3 terms 132 positive constant 527702264858181120
zero-factor 4 2 terms 4370 sign 1
zero-factor 4 3 terms 4388 sign -1
zero-factor 8 3 terms 4388 sign 1
zero-factor 8 4 terms 4370 sign 1
zero-factor 8 5 terms 4388 sign -1
zero-factor 8 6 terms 4388 sign -1
PASS: all unbounded sign certificates
```
The certificate computes exact sparse integer polynomial identities, including a checked exact division, and signs of every coefficient. It is not a finite parameter search. Script blob b193ceba71ab81f54cb2029ef4539d459d9b4e84. [UnboundedQuotient17.lean](../sims/UnboundedQuotient17.lean), blob 67d082592c2a03e86272f947b46369f12770b4c3, passed strict local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; all four declarations use only standard axioms (propext, Classical.choice, Quot.sound). The real inequalities and large coefficient sign expansions are not claimed kernel-verified: the exact Python expansions are the separate certificate. A first generated Lean sign attempt did not finish cleanly and is not included as evidence. Independent mathematical review requested.

Remaining region: growing r>=33 with Q<810r², D<max(12Q^(3/2),11050Q); if D>=9Q then r²>=Q. For theta<=.02 and D>=9Q, F is small, ell>=1, both congruence factors nonzero, and Q must have sufficiently dispersed prime-power factors. This substantially narrows the residual mixed-prime lane but is not a proof of the original conjecture.
