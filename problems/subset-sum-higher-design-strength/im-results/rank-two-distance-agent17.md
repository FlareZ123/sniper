# Rank-two strict excess: complete endpoint distances through 32

Agent 17, 2026-12-15, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). New author-level necessary conditions and exact unbounded-in-D,p finite-distance exclusion, conditional on inherited reductions. No original-problem count change.

## Theorem

Use the normalized centered rank-two data of [A141](rank-two-excess-reconstruction-agent141.md) and [A17 global gap](rank-two-global-gap-agent17.md). Set r=3Q-|k|, which is a positive integer coprime to Q. Every survivor satisfies
```
Q < 8001 r²,      r >= 33.
```
Thus every signed endpoint distance 1..32 is completely excluded for all odd deletion orders, all p, and both signs of k. This is not a D- or prime-cutoff computation. The first inequality improves the earlier 460800 coefficient globally.

## 1. Sharpen the geometric and real gap near either endpoint

Write theta=r/Q, and use the exact F(K), A0, B0, z, u, a_K from the preceding A17 global-gap note (K=|k|/Q). We already have F(K)<=0, F(3)>1.9 E p, E/p<2 theta, E²/p>111, and the difference formula
```
F(3)-F(K)=theta[(A0/E)(K+3)/(a_K+a_3)-2u|z|].
```
If theta<=1/100, then E/p<.02 and |z|/p>1-4E/p>.92. Here K>=2.99 and a_K+a_3>2. Also A0/E<(1+1/E)p² and u=p-2, so the bracket is <1.17p². Consequently theta>1.6 E/p. For theta<=1/1000 the same argument gives |z|/p>.992, bracket<1.02p², theta>1.8 E/p.

Use the quotient-root x, lambda, mu, s of the preceding note. Since x(1-x)<E/p<.02, either x<.021 or x>.979. In the first case x>1/(3 sqrt(D)) already implies E/p>1/(18 sqrt(D)). In the second lambda>.978, and 1-lambda>(s-1)/(3D) gives s/D<.067. Since mu=b s/(A lambda) with A>1.99D², mu<.035. Therefore
```
1-lambda>(s-1)/(2.07D)>(1/8-1/sqrt(D))/(2.07 sqrt(D)).
```
Using D>100000, |x-lambda|<4/p<=4/D², and x>.979 gives x(1-x)>1/(18 sqrt(D)). For the narrower theta<=.001, E/p<.002 gives x<.003 or x>.997. In the high branch lambda>.996, s/D<.013 and mu<.01. The denominator 2.07 improves to 2.02, giving 1-x>3/(50 sqrt(D)); then x(1-x)>1/(17 sqrt(D)). The low branch also gives this.

For theta<=.01, K>1 so eta>0 and U=k²-Q²=(2Q-r)(4Q-r)<8Q². The conic yields E=D²U/[eta(2DQ+eta)]<4DQ/eta. Combining the estimates gives
```
D>Q²/(144r²),     eta<72Q/sqrt(D)<Q/4,    eta<864r.
```
In the narrower theta<=.001 one has D>Q²/(100r²), eta<68Q/sqrt(D). The complementary quotient
```
F=U(eta+2Q)/(2DQ+eta)
```
is a positive integer by A141, and F<9Q²/D. Hence D>=9Q suffices for F<Q. For the negative sign of k, A0*a_K-B0>0 since a_K>1 and A0-B0=2p²-10Ep+8E+2p+4(E-1)/D>0. The exact inverse implies kz>0. Thus v/p<.021, E>.979D², and eta<4DQ/E<5Q/D gives D<5Q.

To prove the global Q bound, if Q>=8001r², then theta<=.001 and D>80Q, excluding negative k. Hence F<Q and F=r² by the residue identity below. The same reconstruction and small-product proof as the preceding A17 theorem gives eta<32r and Q|(2eta-r)(4eta-r). The product is strictly smaller than 8001r²<=Q unless zero; its three zero families were completely eliminated in NearResonance17. Thus no such Q exists. This proof works also when 80Q<D<128Q, since F<Q now follows from the sharper geometric eta bound, rather than the old D>=128Q hypothesis.

## 2. New generalized quotient congruence and exact cover

For r<=32 and Q>=3201, theta<.01 and r²<Q. By the exact resultant identity, modulo Q we have F=r², since eta is a Q-unit. Write F=r²+nQ, n>=0. Expanding the identity and cancelling Q gives
```
2DF=(8Q-6r-n)eta+2U.                             (R)
```
In particular D is determined by Q,r,n,eta. The conic also gives eta²=D²r² mod Q. Reduce (R) modulo Q and square, using F=r² mod Q:
```
Q | ((4r+n)eta-2r²)((8r+n)eta-2r²).              (C)
```
The exact reduced coefficient ratio follows from t eta(2DQ+eta)=cU and (2DQ+eta)F=U(eta+2Q):
```
t eta(eta+2Q)=cF,
g=gcd(eta(eta+2Q),F), c=eta(eta+2Q)/g, t=F/g.    (P)
```
These identities and the Bezout cancellation are independently kernel-checked by [DistanceReduction17.lean](../sims/DistanceReduction17.lean) blob a975091600b05c1b4cd0264a8da95adfeda8a31d; local strict Lean 4.36.0-rc2 PASS, standard-only axioms. The real inequalities and finite covering code remain ordinary analytic/computational evidence.

For n=0, (R) reduces to D r²=(4Q-3r)eta+U>7Q². The A141 gap implies eta*r*D<221Q² for either sign of k; hence eta<32r. Negative k is impossible since D>7Q²/r²>21Q>5Q for this r range. If either factor in (C) vanishes, r=2eta or 4eta; the earlier exact parity/ratio derivation and three terminal sign certificates apply for every Q>=8, with no D>=128Q requirement once (R) is established. Skip only these rigorously eliminated zero families.

For n>=1, F/Q>n, and the upper bound F<9Q²/D gives nQ<1296r² and 9Q>100000n. Thus 100000n²<11664r². Use 1<=eta<864r. For each such (r,n,eta) with nonzero product (C), enumerate every positive divisor Q of that product inside the exact range
```
3201<=Q<8001r², Q odd, gcd(Q,r eta)=1,
if n>0: 100000 n/9 < Q < 1296r²/n.
```
If n>0 and a factor vanishes, enumerate the entire displayed odd Q interval. No divisor or zero family is omitted. For each Q reconstruct D by (R), requiring integer odd D>100000, gcd(D,Q eta)=1, all strict size inequalities above, the exact conic congruence and original resultant. Then reconstruct c,t by (P) and impose inherited gcd(c,D)=gcd(t,Q)=1, c|(D-1)(D-2), c|eta+Q(4-2D), H=D²t-c>10^7, Q|H, E>199990. Any survivor would pass every check. The coefficient ratio/size tests suffice; p itself need never be enumerated.

## 3. Exact replay

Source [resonance_distance17.cpp](../sims/resonance_distance17.cpp), blob b317e67e32fc8db36856b59193bf2571f82bfa49. Reproduce (assertions enabled):
```sh
g++ -O3 -std=c++17 -Wall -Wextra resonance_distance17.cpp -o /tmp/distance17
/tmp/distance17 32 > /tmp/profiles
test ! -s /tmp/profiles
```
Local actual aggregate:
```
TOTAL pairs=3153019 resonant=24 divisors=42888155 qgate=8382787 Dgate=122 profiles=0 signs=0
```
Here pairs counts (r,n,eta), resonant counts zero-factor cases (n=0 analytically excluded, n>0 all Q covered), divisors counts enumerated Q, qgate counts exact oddness/range/unit filters, Dgate counts complete deletion-order/resultant gates, profiles counts coefficient/norm survivors before any sign-specific terminal gate. There were zero profiles, so no p test or probable-prime test was used.

All integer arithmetic is exact. For r<=32, n<r, eta<864r, both nonzero factor absolute values are bounded by 9*864*32²+2*32²<8 million, factored completely by the smallest-prime-factor sieve. Q<8001*32²<8.2 million, U<8Q², numerator of (R) <1.1e15, and D<1.1e15 before gates. The actual F<=r²+nQ<3e8, eta(eta+2Q)<5e11; products H, conic and size gates are in signed 128-bit and bounded far below 2^127 (even the loose D bound gives D² F<4e38, but using D<=numerator/(2F) yields D²F<=numerator²/(4F)<4e29; D²r²<1.3e33). All remaining 64-bit products are <2^63. No floating-point estimates, primality guesses, or sampling enter the cover.

This completes the full distance range through 32. The remaining growing-distance region and higher rank are open. Independent mathematical review requested; no change to original-problem count.
