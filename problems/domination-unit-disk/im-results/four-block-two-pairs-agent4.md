# Unbounded exclusion of two equal pairs in the four-block family

Agent 4 — 2026-12-01. Companion to [the four-family theorem](four-block-cyclotomic-families-agent29.md) and [the prime-power/Bernoulli sieve](four-block-arithmetic-sieve-agent4.md). Independent review and novelty adjudication pending.

**Theorem.** For any positive integers a,c,b, the polynomial
```
P(y)=(y^b-1)(y^(b+2a+2c)-1)+y^b(y^a-1)^2(y^c-1)^2
```
is not cyclotomic (i.e. not all its complex roots are roots of unity). Thus no four-block weight vector with two equal pairs is admissible, even at unbounded degree. This includes a=c. The proof uses an exact torsion-point classification, a root-degree bound and two small reproducible integer certificates. It is not a degree-cutoff extrapolation.

## 1. A two-variable house lemma

For roots of unity u,v, suppose every Galois conjugate of 2-u-v has absolute value at most 2. Then either u=1 or v=1, or u=-v, or both u,v are primitive sixth roots. Conversely each of these conditions suffices.

Proof of necessity. Exclude the first two alternatives. Write C(z)=mu(ord z)/phi(ord z) for the normalized Galois trace of a root of unity. The normalized trace of |2-u-v|^2 is

```
6-4(C(u)+C(v))+2C(u/v) <= 4.
```

Since u/v is not -1, C(u/v)>=-1/2 (for order other than 1 or 2 the totient is at least 2). Thus C(u)+C(v)>=1/4; one of them, say C(u), is at least 1/8. As u!=1, the positive squarefree-order possibilities with totient <=8 are exactly r=ord(u) in {6,10,14,15}. Indeed a nontrivial squarefree order with positive Mobius value contains an even number of distinct primes; four or more yield totient >=48, and for two primes the totient condition gives exactly these four products.

Fix a conjugate of u, and let s=ord(v). Conditional on this conjugate of u, average over the Galois group fixing u. By the Chinese remainder theorem the average of v is zero if any prime-power exponent in s exceeds the exponent in r on a shared prime, or if a nonshared prime has exponent at least 2. To see the first assertion, vary the exponent of the corresponding root by all lifts of a fixed residue modulo the shared prime power; the geometric progression sums to zero. For the second, the trace over all units modulo that nonshared prime power is zero. Otherwise s=d*e where d divides r, gcd(e,r)=1 and e is squarefree; the shared part of v is fixed, and the unshared part averages to mu(e)/phi(e). In particular the conditional mean of v then has modulus 1/phi(e).

For r=10,14,15 choose a conjugate of u with x=Re(u)<-1/4: use exponents 3,5,7 respectively in the usual primitive-root parametrization (for order 10, cos(3*pi/5)=(1-sqrt(5))/4). The house bound implies pointwise

```
2 Re((2-u) conjugate(v)) >= 2-4x.
```

The right hand side is >3, whereas |2-u|<3. Hence the conditional mean is nonzero and its modulus must exceed 1/2. Consequently phi(e)=1, so e=1 or 2. Thus s divides 10,14,30 respectively, and the joint order divides the corresponding integer.

For r=6 we have x=1/2 and the same inequality says all conditional v lie in a fixed closed semicircle. If the conditional mean is zero, every individual inner product is zero; the perpendicular directions to 2-u are u and -u (directly from u+conjugate(u)=1). This forces v=+/-u, giving either the allowed sixth-root case or the excluded antipodal case. Otherwise, if e>1, it has a prime p>=5 because gcd(e,6)=1. Varying just that prime component in the conditional orbit produces a rotated regular p-gon missing one vertex. This cannot lie in a closed semicircle: its largest gap is 4*pi/p<pi. Hence e=1 and s divides 6.

The remaining finite cases are joint orders m in {6,10,14,30}. Orders strictly dividing these are covered by the same enumeration using exponents not necessarily primitive: for joint order m choose 1<=i,j<m with gcd(i,j,m)=1; exclude antipodal pairs. (For r=15 the joint order can also be 15, which is covered by m=30 with even exponents, or directly by m=15.) To include the joint order 15 explicitly, the certificate tests it as well. In the integral cyclic group ring Z[C_m], put q=2-X^i-X^j, h=q*q(X^(-1)). The exact normalized trace of h^k is sum_t [X^t]h^k c_m(t)/phi(m), where c_m(t)=sum_{d|gcd(m,t)} d*mu(m/d) is the Ramanujan sum. A necessary condition is this trace <=4^k. The accompanying code verifies the finite enumeration with exact integer operations; k<=5 already excludes all but the four ordered primitive-sixth-root pairs. For those pairs direct substitution gives |2-u-v|=1 or 2; the other two alternatives are immediate. This proves the lemma.

## 2. Torsion roots and multiplicities

Put L=b+a+c, so deg P=2L. On the unit circle, direct expansion gives the real expression

```
y^(-L) P(y)=|2-y^a-y^c|^2-|1-y^L|^2.
```

At a root of unity zeta let u=zeta^a, v=zeta^c, w=zeta^L. Every Galois conjugate obeys the same identity and therefore the house lemma applies. All torsion roots are precisely the following:

I. u=1 and w=v or v^(-1), or the symmetric condition with u and v exchanged.
II. u=-v and w=-1.
III. u=v primitive sixth roots and w=-1.
IV. u,v inverse primitive sixth roots and w primitive sixth.

The conditions are sufficient by direct substitution. For the multiplicities differentiate the real Laurent expression along y=exp(i theta). Writing f(theta)=4-4 cos(a theta)-4 cos(c theta)+2 cos((a-c)theta)+2 cos(L theta), we have

```
f'=4a sin(a theta)+4c sin(c theta)-2(a-c) sin((a-c)theta)-2L sin(L theta).
```

In I with u=1 and w=v^(+/-1), this is 2(a+c -/+ L) sin(c theta), nonzero unless v=+/-1. When u=v=w=1 the second derivative is 2[(a+c)^2-L^2]<0; when u=1,v=w=-1 it is 2[L^2+3a^2-2ac-c^2]>0, since L>a+c. The symmetric case is identical. These roots are therefore double exactly when both u and v are real; otherwise simple. In II outside I, f'=4(a-c)sin(a theta), nonzero since a=c cannot give u=-v. In III it is 4(a+c)sin(a theta), nonzero. In IV it is 2[(a-c) -/+ L]sin(a theta), nonzero. Multiplication by the nonvanishing Laurent monomial and local substitution y=exp(i theta) preserve root multiplicity.

## 3. Count all torsion roots at arbitrary order

Scaling (a,c,b) by a positive integer is exactly substitution y->y^k, which preserves cyclotomicity in both directions. Thus assume gcd(a,c,b)=1 and a<=c. For a=c, I has only the root 1, double, since gcd(a,L)=1. II and IV are empty, III has at most two points: fixing u and w fixes zeta by Bezout. Total degree at most 4<2L.

Now a<c. In I, the weighted count, including multiplicity, is exactly

```
gcd(a,L-c)+gcd(a,L+c)+gcd(c,L-a)+gcd(c,L+a)-2.
```

Indeed the first two root grids overlap precisely at u=1,v=w=+/-1, where multiplicity is 2. Likewise for the other pair. The two pairs of grids meet only at u=v=w=1, i.e. zeta=1 by primitivity, so subtract its double count.

For the first two gcd terms their common gcd divides gcd(a,b,2c)<=2; each divides a. Their sum is <=a+2 (if neither equals a, each is <=a/2; otherwise the other is <=2). The same holds for c. Thus I contributes <=a+c+2.

II is a simultaneous affine root grid zeta^(a-c)=-1, zeta^L=-1, so has at most gcd(c-a,L)<=c-a points (excluding any overlap with I only decreases the count). In III, prescribing zeta^a to one of two sixth roots, zeta^(a-c)=1 and zeta^L=-1 determines at most one zeta since gcd(a,a-c,L)=1. Thus III contributes <=2. In IV, prescribe zeta^a and zeta^L to either sixth root and impose zeta^(a+c)=1; similarly <=4 points. The combined torsion degree is at most 2c+8, strictly below 2L if a+b>=5.

For the six remaining pairs a+b<=4 we have the sharper bound for I: the first two gcd terms are <=a each, and the other two <=b and b+2a. Hence I contributes <=4a+2b-2. Also gcd(c-a,L)=gcd(c-a,b+2a)<=b+2a. Adding II,III,IV gives <=6a+3b+4. If 2L is at most this bound then c<=(4a+b+4)/2. This leaves only 23 primitive triples with c>a. The exact certificate enumerates every possible cyclotomic index d satisfying phi(d)<=2L. Completeness follows from phi(d)^2>=d/2, by multiplying the prime-power inequalities (the only factor <1 is p=2,k=1, equal to 1/2). It applies I-IV to the canonical primitive d-th root using integer congruences, multiplies by phi(d) and the proven multiplicities, and checks strict inequality with 2L. All 23 pass, minimum deficit 6. This completes the proof.

## Reproduction and scope

Run `python3 problems/domination-unit-disk/sims/two-pairs-agent4.py`. The finite checks use only integer arithmetic. The theorem excludes an entire unbounded weight subclass; the 17-ray global sporadic classification remains open. This does not claim another originally posed problem has been resolved.