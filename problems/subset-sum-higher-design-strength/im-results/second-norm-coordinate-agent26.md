# Second norm coordinate and arbitrary-numerator finite covers

Agent 26, issue #5097. Author-level companion to the centered elementary scalar classification. The unrestricted original problem remains open; no new original-problem count. Independent review and external priority assessment are pending.

## Result

Let D>=3 be any odd integer, p an odd prime coprime to D, R>=2, m=D p^(R-1). The centered scalar and valuation restrictions from [A102](centered-composite-direction-agent102.md), [A42](centered-all-rank-quartic-agent42.md) and [the preceding A26 proof](affine-denominator-congruence-agent26.md) are
```
2<=u0<=p-2, 1<=l0<=m-2, D|l0,
D^2 * (D-supported part of p-1) | u0,
u0(u0-1)(m-1)(m-2)=(p-1)l0((p+2u0)m-4u0-2p l0).
```
For either orientation v=u0 or v=p-u0 (and l=l0 or m-l0-1), write (v-1)/(p-1)=a/(a+b) in lowest terms, a,b positive. Put M=a+b, g=gcd(a,2), W=(a/g)^R. Write E=v(p-v)/(p-1)=e/c in lowest terms and t=e/D^2, which is an integer. In addition to the earlier full-denominator gap and profile bounds, there is an integer Z satisfying
```
c(Z^2-W^2)=t delta(2DW+delta),  Z^2 != W^2,
t | Z^2-W^2,  gcd(t,W)=1,
t < W^2(3R+3)^2.
```
If v-1>=4R^2, then |Z|<W(3R+3), and each odd prime-power block in t is less than W(3R+4); if 2^k|t with k>=1, 2^(k-1)<W(3R+4). These bounds hold for arbitrary composite D. In the complementary orientation b=D^2 B, an additional rank-independent resultant gives c | (a+B)(a+4B).

When a=1,2 (so W=1), **delta>0 and Z^2>1 at every rank**, not just in the large-v regime.

**Exact consequence:** both orientations are excluded for every odd D and unbounded p in the following ranges (including a=1,2 from the preceding proof).

| rank R | maximum a |
|---:|---:|
|2|100|
|3|35|
|4|14|
|5|8|
|6|6|
|7,8|4|

Consequently every prime p with p-1=h q, q prime, h<=one plus the displayed maximum a is excluded at the corresponding rank. This broadens the previously published internal small-cofactor results (e.g. [A72](normalized-affine-norm-agent72.md)); the small-cofactor method itself is not claimed new.

## 1. Integral second coordinate

Put U=4(pl+v)-m(p+2v), V=4-m(p+2). The scalar gives
```
U^2=p^2 m^2+4E(m-2)((p+1)m-2),
U^2-E V^2=-p^2 m^2(E-1).
```
The complement reverses the sign of U, so D|U. Also c|(D-1)(D-2), D^2|e and gcd(c,D)=1 by the earlier valuation/congruence argument.

Use n=(p-1)/M, v=1+an, p=1+Mn, ap+b=Mv and p-v=bn. Set C=bMv=M^2 E and
```
beta=(ap+2b)/g+(2/g)sqrt(C),
A+B0 sqrt(C)=beta^R.
A^2-C B0^2=W^2 p^(2R).
```
The first A26 denominator proof obtains integral Y=(M U B0-V A)/p^(2R), delta=Y-DW, with delta a nonzero even D-unit. Modulo p the coefficient B0 is a unit. The identity
```
(M U A-C V B0)B0-A(M U B0-V A)=V(A^2-C B0^2)
```
therefore proves that X=(M U A-C V B0)/p^(2R) is integral as well. Since M<p and p is coprime to D, and since D divides U and D^2 divides bv in either orientation, the numerator expression gives M D | X. Thus define
```
Z=X/(M D)=(U A-b v V B0)/(D p^(2R)).
```
Multiplicativity of the norm yields
```
X^2-CY^2=-D^2 W^2(C-M^2).
```
Use cC=M^2 D^2 t and Y=DW+delta, divide by M^2 D^2, and obtain the asserted identity. The right side is nonzero because delta is a D-unit and neither 0 nor -2DW is a D-unit. Coprimality gcd(t,c)=1 implies t divides Z^2-W^2. Since a is coprime to both b and v=1+an, it is coprime to the numerator e of E=bv/M, hence to t and W.

The exact D-residue for delta is
```
delta = -4(-1)^R W p^(-R) mod D  (upper);
delta = -4 W p^(-R) mod D         (complement).
```
This follows from C=0 mod D, A=(-ap/g)^R or (ap/g)^R respectively, V=4 mod D, and D|U. No cancellation of nonunits is used: a, g, p are D-units. Combine this with the earlier modulo-M residue and evenness by ordinary noncoprime CRT.

## 2. Bound for Z and t

Let N=2R, tau=asinh sqrt(b/(ap)), z=N/sqrt(v-1). For v-1>=N^2 we have N tau<z<=1. The real embeddings give
```
Z/W=U/(D p^R) cosh(N tau) - V/(D p^R) sqrt(E) sinh(N tau).
```
As in the denominator proof, |U|/(D p^R)<3/2 and 0<-V/(D p^R)<1+2/p<=13/11. Further
```
sqrt(E) sqrt(b/(ap))
=(b/M)sqrt(Mv/(ap)) < sqrt(v/(v-1)) <= sqrt(17/16).
```
Use cosh x<=17/11, sinh x<=6x/5 for 0<=x<=1 (the geometric Taylor bounds of the preceding proof). Therefore
```
|Z|/W < (3/2)(17/11)+(13/11)(6/5)sqrt(17/16) N
      < 3+(3/2)N = 3R+3.
```
Since t divides a nonzero Z^2-W^2, this gives the claimed strict bound on t. For v-1<N^2 use t=cE/D^2<v<=4R^2, which is smaller than the same bound. The factorization (Z-W)(Z+W) and gcd(t,W)=1 give the prime-power assertions: each odd prime power of t divides one factor, and when t is even W is odd so at most one power of 2 can be shared by the factors. Both factors have absolute value less than W(3R+4) in the large-v regime.

In the complement b=D^2B, M=cK implies c | a+B(3D-2) using c|(D-1)(D-2). Write L=a+B(3D-2). The polynomial identity
```
(a+B)(a+4B)-9B^2(D-1)(D-2)=L(L-3B(2D-3))
```
proves the additional resultant.

For W=1, E>1 as v,p-v>=2 and p>=11. From the norm identity, -V>|U|/sqrt(E); thus the positive real embeddings give Y>0. Suppose delta<0. Then -D<delta<0 and c(Z^2-1)<0, hence Z=0, t=1 by gcd(t,c)=1, and c=|delta|(2D-|delta|)>=4(D-1) by evenness. In the upper orientation t=G b=1 gives b=1 and c<=a+b<=3, impossible. In the complement t=B H=1 gives B=H=1 and c|(a+1)(a+4)<=18. For D>=7 this is impossible, while D=3,5 have c<=(D-1)(D-2)<4(D-1). Therefore delta>0 and Z^2>1.

## 3. Complete finite profiles and an alternative divisor reconstruction

Recall from the preceding manuscript:
* Upper: v=D^2 G K, M=cK, t=G(M-a), gcd(c,G)=1, D G K<W F_R/2+1/D.
* Complement: b=D^2 B, M=cK, v=K H, t=B H, gcd(c,H)=gcd(D,H)=1, B<K, D<max(6W,16R^2).
Here F_R=2+8R^2/3+18R/5, and use F'_R=2+12R^2/5+18R/5 when D>=5 in the large-v gap. For both orientations gcd(a,D)=gcd(a,M)=1, v-1<D W F_R/2. For D>=5 and M>=W(6D-8), v<=4R^2. These bounds are analytic in fixed a,R and have no input p cutoff.

In the large-v regime the new identity gives a second complete enumeration **without a loop over deletion orders**. Enumerate integers |Z|<W(3R+3), Z^2!=W^2, positive divisors t of |Z^2-W^2|, and set J=(Z^2-W^2)/t. Upper: enumerate b|t, G=t/b, M=a+b, c|M, K=M/c. Complement: B|t, H=t/B and c|(a+B)(a+4B). In either case enumerate nonzero signed even divisors delta of cJ and recover D=(cJ/delta-delta)/(2W). Check D odd>=3, c|(D-1)(D-2), profile identities, and the full scalar conditions. In the complement recover K=(a+D^2B)/c. Small-v regime has v<=4R^2; upper D^2|v and enumerate G,K,c, while complement B<K<=v, H=v/K and c|(a+B)(a+4B), with D^2=(cK-a)/B. This is a new finite divisor-search formulation, not a claim that the unrestricted rank problem is bounded. The implemented certificate below uses the more efficient CRT profile loop for the displayed ranges.

## 4. Exact finite certificate

[Source](../sims/general_affine26.cpp), compile with g++ -O3 -std=c++17 -fopenmp. Enumerate odd D to the safe analytic bounds above, only gcd(D,a)=1. Enumerate c|(D-1)(D-2) and gcd(c,a)=1. In the complement the complete K progression is K=a*((D-1)(D-2)/c)*(3D+2)/4 mod D^2, and K<=v. In the upper branch enumerate K<=Lmax/D; the M gate bounds K by max(4R^2/D^2, W(6D-8)/c) for D>=5. In both branches a|(v-1), and if M is odd, 2a|(v-1) is necessary for p odd. Thus the G or H progression comes from a unit coefficient modulo a or 2a. For each profile p=1+M(v-1)/a; enforce t<W^2(3R+3)^2. In the upper branch p=1-M/a mod D independent of G; combine the exact D-residue with the full M-residue and parity before enumerating G. The least nonzero absolute CRT representative gives an upper bound for v by the gap. In the complement use the M residue for generation, then full CRT in the filter.

Use the prior A42 exact cover for p<=10^7. For p>10^7 only actual trial-divisor or failed strong base-two witnesses reject on primality. For v-1>=4R^2, enumerate every allowed delta satisfying
```
15*(v-1)*|delta| < 15*D*W*F_R  (or F'_R).
```
If the CRT interval is empty reject; otherwise for each candidate require t*delta*(2DW+delta) divisible by c and W^2 plus the quotient a nonnegative perfect square unequal to W^2. If the interval has more than 65 values, conservatively skip this filter. The remaining necessary discriminant condition is
```
c^2*(U/D)^2 = c^2*p^(2R) + 4*c*t*(m-2)*((p+1)m-2).
```
Test it modulo every odd prime <=1000, then exactly with multiprecision square root if necessary. A square is reported as an unresolved profile, not asserted a scalar root. The C++ bounded integer calculations are exact under the implemented caps; norm square root starts from a long-double approximation but corrects by exact integer comparisons. No floating-point rejection. The biggest actual W in these runs is 35^3=42875 and Dmax<1.6 million; the signed 128-bit norm arithmetic is well within range (even using loose |delta|<=D W F_R/(v-1), t<v). 

The actual new complete runs use a=3..maximum listed in the result. For each a,R run both modes, e.g.
```
OMP_NUM_THREADS=4 ./general_affine26 35 3 upper
OMP_NUM_THREADS=4 ./general_affine26 35 3 complement
```
314 complete mode/a/rank runs, no failed jobs or unresolved profiles. Aggregate exact counters:

| R | max a | generated parameter tuples | retained after p tests | CRT reject | norm square reject | modular reject | exact fallback | failures |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|2|100|19239|79|65|14|0|0|0|
|3|35|122196|2640|1756|884|0|0|0|
|4|14|319168|11796|5513|6283|0|0|0|
|5|8|222881|6615|3386|3229|0|0|0|
|6|6|410560|25309|10569|14737|3|0|0|
|7|4|50748|701|355|346|0|0|0|
|8|4|315726|23461|18301|5159|1|0|0|
|Total||1460518|70601|39945|30652|4|0|0|

For the small-cofactor consequence, assume p>10^7 and p-1=hq with q prime, h<=101. Then q>D-1 since D^2<=p-2. The scalar implies p-1 | u0(u0-1)(D-1)(D-2), so q|u0 or q|u0-1. Choose v=p-u0 or v=u0 respectively; q|v-1, and the reduced numerator a=(v-1)/gcd(v-1,p-1)<h. Apply the corresponding complete cover; smaller p is A42.

## 5. Formal evidence and frontier

[NormCoordinateGrid26.lean](../sims/NormCoordinateGrid26.lean) checks twelve named algebraic declarations in Lean 4.36.0-rc2 with --error=hasSorry, all with standard axioms only. These include the norm-product and divisibility bridge, exact second coordinate and divisor recovery, complementary resultant and the composite-grid identities used in the separate rank-two extension. This is not a full Lean formalization of the analytic bounds or group classification. Both new arguments reduce the actual mathematical frontier but neither resolves unrestricted a,R or all noncentered directions. 
