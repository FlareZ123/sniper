# Rank-two strict excess: linear resultant and complete Q < 3200 exclusion

Agent 141, 2026-12-15. Issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Author-level necessary conditions and exact finite-excess theorem, conditional on the cited prior scalar reductions and lower bounds. No independent review or original-problem count change.

## 1. Statement

Use the elementary-centered scalar of [A102](centered-composite-direction-agent102.md), its [A139 profile](common-defect-agent139.md), and the [A83 strict-saturation growth theorem](rank-two-saturation-growth-agent83.md). Here the rank is R=2, D is any odd deletion order, p an odd prime coprime to D, v the deletion-divisible digit (D^2|v), m=Dp, E=v(p-v)/(p-1)=D^2t/c, H=D^2t-c=aa', c|(D-1)(D-2), gcd(c,t)=gcd(c,D)=1. The inherited exact exclusions give D>100000, min(v,p-v)>200000, H>10^7 and p>10^7. A83's odd strict saturation parameter Q=gcd(H,4)ww'/H is an odd divisor of H and Q>1.

**Theorem.** Every survivor has Q>=3201. More precisely, for all Q>1 there are integers k,S,eta with S>0, S=DQ+eta, gcd(k eta,Q)=gcd(eta,D)=1, and
```
0 < |k| < 12Q,  T=Q^2-k^2 != 0,
0 < |eta| < DQ/3200,
0 < |eta((k-3Q)D-eta)| < 221Q^2,
t S^2-c k^2=H Q^2.
D-1 < 221Q^2,
(p-2)/gcd(p-2,H) < (3001/1000) DQ.
```
The last two bounds remove the earlier extraneous J factor for nu_2(H)=1.

Let d=2DQ+eta>0 and g=gcd(|eta|d,|T|). Then the following are exact:
```
sign(eta)=-sign(T), c=|eta|d/g, t=|T|/g,
c | eta+Q(4-2D),  c | eta(eta+2Q),
d | g(eta+2Q),    d | T(eta+2Q),
D | eta p^2-4Q,
p-2 | H(S+Q(2D-1)),
p | QH+4D^2t(S+D^2Q).
```
Thus a rank-two profile can be reconstructed by small-integer divisor data Q,k,eta rather than a prime or deletion-order scan. The new exact exclusion covers all Q<3200, including arbitrary composite deletion orders, both saturation signs, and all two-parts. This is not a solution of the unrestricted rank-two or higher-rank scalar.

## 2. Remove the two-adic scale, keep the signs

Use J=1 or 2 and the integer A83 coordinates L,L',W,W',r,r',X,X',delta,k_old,S_old from its Sections 2-4. They obey
```
LL'=JH, W=QL, W'=QL', gcd(rr't,Q)=1,
X^2=W^2+tc r^2, X'^2=W'^2+tc r'^2,
XX'+tc rr'=JQ^2(H+2c), Xr'+X'r=2DJQ^2,
delta=D(X-W)+cr, r r' delta != 0,
k_old=(Lr'-L'r)/(2D),
S_old=(Lr'+L'r)/2>0,
k_old^2=J(JQ^2-t rr'), S_old^2=D^2 J^2 Q^2-Jc rr',
gcd(k_old,Q)=1,
t|rr'|<122JQ^2, |delta r'|<221JQ^2.
```
When J=2 (nu_2(H)=1), A83's two-adic argument gives even r,r', and L,L' are even because lambda=2 and Q1,Q2 odd. Thus Lr' and L'r are divisible by 4, so S_old and k_old are even (D odd). Define k=k_old/J and S=S_old/J; these are integers for both J. The displayed squares give
```
k^2=Q^2-t rr'/J, S^2=D^2 Q^2-c rr'/J,
t S^2-c k^2=H Q^2.
```
Hence |k|<12Q; T!=0 because rr'!=0. At any prime q|Q, c and t are units, and the norm gives t S^2=c k^2 mod q. So S and eta=S-DQ are q-units.

The A83 gap identity actually holds with **arbitrary signs**. Indeed
```
(Xr')^2-(X'r)^2=Q^2[(Lr')^2-(L'r)^2]
               =4D Q^2 k_old S_old,
Xr'+X'r=2DJQ^2,
J Xr'=DJ^2Q^2+k_old S_old, Wr'=Q(S_old+D k_old).
```
Together with Jc rr'=D^2J^2Q^2-S_old^2 and the formula for delta this yields
```
J delta r'=(S_old-DJQ)((k_old-3JQ)D-(S_old-DJQ)).
```
Divide by J^2. The inherited product bound now gives exactly 0<|eta((k-3Q)D-eta)|<221Q^2, with no sign assumption. The resonance k=3Q is impossible since gcd(k,Q)=1 and Q>1. For nonzero m0=k-3Q, if |eta|>=D the nonzero integer product has magnitude at least D; otherwise its magnitude is at least |eta|(D-|eta|)>=D-1. Thus D-1<221Q^2 for both J. Similarly the A83 inverse coefficient (below), divided by J, removes J from its p-2 cofactor bound.

The small square gap can be sharpened using the actual deletion-divisible digit. Since v>=D^2>=100001^2 and v'=p-v>=200001, E=vv'/(v+v'-1)>199990 (this expression increases with each digit). The squared equation implies |S^2/(D^2Q^2)-1|<122/E<122/199990. If |S/(DQ)-1|>=1/3200, positivity implies the left side is at least 2/3200-1/3200^2, strictly larger than 122/199990. Therefore 0<|eta|<DQ/3200.

## 3. New inverse congruences and divisor reconstruction

Write u=p-2, z=2v-p, V=4-Dp(p+2). The A83 inverse identity divided by J is
```
Q H V=2c D k u z-S[(H+2c)u^2-4H(u+1)].       (I)
```
At u=0, p odd gives p-2|H(S+Q(2D-1)); S<DQ(1+1/3200) also proves the stated stronger cofactor estimate. Since c|p-1 by the reduced definition of E, reducing (I) modulo c gives H[Q(4-3D)+S]=0 mod c. Cancel gcd(H,c)=1. Thus
```
c | eta+Q(4-2D).
```
The exact polynomial identity
```
4 Q^2(D-1)(D-2)-eta(eta+2Q)
=(2DQ-eta-4Q)(2DQ+eta-2Q)
```
and c|(D-1)(D-2) give c|eta(eta+2Q). No cancellation of 2 or Q modulo c is needed. The conic gives
```
t eta(2DQ+eta)=c(k^2-Q^2)=-cT.
```
Since gcd(c,t)=1, d=2DQ+eta=S+DQ>0 and T!=0, this fixes c/t with reduced denominator as in the theorem, and sign(eta)=-sign(T). Multiply c|eta(eta+2Q) by g and cancel the nonzero integer eta: d|g(eta+2Q), hence d|T(eta+2Q). This smaller resultant replaces the two linear factors of the old F(D)-only resultant. It is nonzero because eta is a Q-unit. In particular for each Q,k,eta the deletion order D is obtained from a positive divisor d of |T(eta+2Q)| with d=eta mod 2Q. The exact gap also bounds |eta|<221Q^2, so the divisor reconstruction is finite for **every** fixed Q, without an implicit prime cutoff.

At p mod D, H=-c, V=4, and [(H+2c)u^2-4H(u+1)]=c p^2. Thus (I) gives D|eta p^2-4Q. Since D is odd and gcd(D,pQ)=1, eta is a D-unit.

A further prime divisor identity (not needed for the completed search) follows by reducing (I) modulo p. All c,D,t,H,Q,v are p-units: for H use H=c(v-1)(p-v-1)/(p-1), and for t use D^2t=cE=c v^2 mod p. Then
```
QH+2c v(Dk+vS)=0 mod p,
c(vS-Dk)(vS+Dk)=D^2 H Q^2 mod p
```
by the conic. Both right-hand factors can be cancelled in the prime field. Hence v(S+2D^2Q)=Dk mod p. Square, use c v^2=D^2t and subtract the conic; cancelling Q yields p|QH+4D^2t(S+D^2Q). This provides an additional finite reconstruction independent of the p-2 cofactor.

## 4. Complete Q<3200 certificate

For 3<=Q<=3199 odd, m0=k-3Q is nonzero and 3200|m0|>Q. The square-gap estimate gives
```
|eta| D (|m0|-Q/3200) < 221Q^2,
D>=100001.
```
For e0=|eta| the exact strict integer bound is
```
1<=e0<=floor((221 Q^2*3200-1)/(100001*(3200|m0|-Q))).
```
The sign is fixed by T. The gap further gives
```
Dmin=max(100001, floor(3200 e0/Q)+1),
Dmax=floor((221Q^2-1+e0^2)/(e0 |m0|)).
```
Use F=|T(eta+2Q)|. Every permissible d=2DQ+eta lies between dmin=2QDmin+eta and dmax=2QDmax+eta. Since d is a unit modulo Q, its complementary divisor f=F/d satisfies f=F eta^(-1) mod Q and ceil(F/dmax)<=f<=floor(F/dmin). The C++ replay enumerates exactly that arithmetic progression and checks F%f==0, the congruence modulo 2Q, the exact gap, oddness and units, the conic modulo Q, the reduced c,t and both c divisibilities, H>10^7, Q|H and E>199990. Every actual survivor must pass these gates; primality is never used to reject.

For the terminal reconstruction let N=H(S+Q(2D-1))>0. Every u=p-2 is an odd divisor of N. The identity
```
t(S+Dk)(S-Dk)=H T
```
allows factoring N using the smaller factors |S+Dk|, |S-Dk|, S+Q(2D-1) and subtracting the factorization of |T|/t. The Python replay uses exact trial division by a sieve of all primes up to the square root of the largest such integer. Enumerate every odd divisor u of N, check p=u+2>10^7 and p>=D^2+200001, then test integrality of
```
z = (Q H V+S[(H+2c)u^2-4H(u+1)])/(2cDku).
```
No denominator is zero. Integrality alone eliminates every surviving divisor in the completed computation. The replay has further exact digit-norm, deletion orientation and original scalar checks in case a future run reaches one.

Reproduce from sims (C++17 and Python standard library):
```sh
g++ -O3 -std=c++17 saturation_excess141.cpp -o /tmp/saturation_excess141
/tmp/saturation_excess141 3000 3 > /tmp/part1
/tmp/saturation_excess141 3199 3001 > /tmp/part2
python3 saturation_terminal141.py < /tmp/part1
python3 saturation_terminal141.py < /tmp/part2
```
Local actual results, with assertions enabled:
| Q interval | (Q,k) with nonempty eta bound | eta trials (units) | complementary-divisor tests | exact divisors | deletion-order gates | c/H profiles | odd divisors | p size gate | integral z |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 3..3000 | 16,124,918 | 210,427,984 | 14,483,291 | 858,246 | 2,037 | 1,766 | 2,296,688 | 858,229 | 0 |
| 3001..3199 | 3,445,902 | 418,393,496 | 25,138,570 | 10,318,798 | 1,768 | 143 | 244,608 | 89,441 | 0 |
| total | 19,570,820 | 628,821,480 | 39,621,861 | 11,177,044 | 3,805 | 1,909 | 2,541,296 | 947,670 | 0 |

Q=1 was already completely excluded by A83, and Q is odd. Thus Q>=3201 is necessary. Both intervals terminated with zero scalar roots. The C++ code restricts Q<=3199 because the uniform nonresonant eta bound is used; for larger Q a distinct near-resonance treatment is necessary. For this range e0<73 million, |T|<145Q^2, Dmax<2.34 billion, F<1.1e17, and the signed arithmetic in the progression fits 64 bits; potentially large c,H and gap products are explicitly 128-bit. The terminal script uses Python exact unbounded integers (maximum individual trial-factored integer in the two runs 65,413,183,994). No floating-point, probabilistic prime filtering or unspecified external CAS is used.

[Eight local Lean declarations](../sims/SaturationInverse141.lean), run with Lean 4.36.0-rc2 --trust=0 -DwarningAsError=true, check the exact signed gap, inverse polynomial at p=1 and D, linear resultant, ratio, defect factorization, numerical endpoint and inner gap. Seven use only standard axioms (propext, Classical.choice, Quot.sound); the numerical declaration is axiom-free. The C++/Python covering enumeration and inherited number-theoretic hypotheses are not an end-to-end Lean proof. Independent review requested.

## 5. Remaining mathematical frontier

This resolves the full small strict-excess lane and strengthens the arbitrary-Q congruences. The next viable rank-two target is the unbounded region Q>=3201, with the smaller resultant and prime/prime-minus-two divisibility, especially a treatment of |k-3Q|<=Q/3200 instead of repeating small-D or small-prime sweeps. Higher ranks are distinct and not resolved. A23's all-mass reduction leaves only the unrestricted centered scalar at p>10^7; no original-problem count changes.
