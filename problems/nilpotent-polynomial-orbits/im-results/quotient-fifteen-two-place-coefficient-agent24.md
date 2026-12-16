# Two-place coefficient growth at normalized quotient fifteen

**Status:** author-level exact proof, independent review requested. Companion to Q3, not a resolution of the original question or a new counted solution.

## Theorem

Let a,k,c be integers, |a|>=2, k!=0, q=a-1, B=1+aqk. Suppose
```
a^15 = 1+qB+(k-1)B(B-1)+cB(B-1)(B-a).
```
For both signs of a,k,c, if c!=0 then:
* |a| >= 2^21 implies |c| > |a|;
* |a| >= 2^54 implies |c| > |a|^2 (stronger than the earlier three-halves bound at 2^66).

Consequently, using the existing c=0 exclusion, any solution at |a| >= 2^54 has |k| < 1.1 |a|^(7/3). This strengthens the earlier fourth-root growth, but does not by itself improve the universal base cutoff 2^136.

## 1. Polynomial and height

Use A,K,C as indeterminates for a,k,c, R14=1+A+...+A^13,
```
D=(A-1)(1+C A(A-1)), E=1+(A-1)(C-1), L=D+AE,
F=A D K^3+(A E-D) K^2-E K-R14.
```
The terminal equation is equivalent to F=0 by the adjacent identity R14(a)=k(ak-1)(1+q(k-1+cB)). From the [previous uniform bound](quotient-fifteen-uniform-coefficient-agent24.md), |k| <= (11/10)x^3|c|^(-1/3) for x=|a|>=256, c!=0. Indeed |ak-1|>=(x-1)|k| and the last factor has magnitude at least (x|q|^2-3|q|-1)|c||k|; then |R14(a)|<=x^14/(x-1). Cubing and elementary inequalities for x>=256 give the bound. Also |q|>=(99/100)x.

## 2. Two local monic quadratics

The coefficient ring for all truncated series is Z[C]. For positive integers N,M, at A=0 take the integral truncated series T solving
```
T L + A^2 T^2(L+D) + A^4 D T^3 = R14 mod A^N.
r0=1+A^2 T,
Q0=D K^2+(E+ADT)K+T(L+A^2 DT).
```
The recursion is integral since L(0)=-1. Direct expansion gives F=(AK-r0)Q0 mod A^N. At a solution AK-r0 is -1 modulo a, hence a unit modulo a^N. Thus a^N divides Q0(a,k,c); the leading coefficient D is itself a unit there. Normalize Q0 to monic in K in the truncated ring.

At the other place let q=A-1, T1=A(1+CAq), U=AE-D. There is a unique truncated r1=-1+... solving
```
T1*r1^3+U*r1^2-E*q*r1-R14*q^2 = 0 mod q^(M+1).
```
The derivative with respect to r1 at q=0,r1=-1 is 1, so each recursive coefficient is integral. Put
```
g=R14/r1, f=(E+qg)/r1, e=(qf-U)/r1 mod q^M.
```
Division uses the integral inverse of r1 (constant -1). The root equation implies e=T1 mod q^M. Therefore F=(qK-r1)(eK^2+fK+g) mod q^M. Both qK-r1 and e are units at q=0, so q^M divides the evaluation of the corresponding monic quadratic Q1. All local identities and normalizations are checked by the replay.

## 3. Integral coefficient CRT

For each supplied finite integral polynomial E2(A,C), deg_A E2<N+M, build H=E2 K^2+H1 K+H0. Each Hj equals the matching coefficient of E2*monic Q0 modulo A^N and of E2*monic Q1 modulo (A-1)^M. For local residues b0(A),b1(q) the exact glue is
```
Hj=b0(A)+A^N t(A-1),
t(q)=(b1(q)-b0(q+1))*(1+q)^(-N) mod q^M.
```
The inverse is the integral binomial expansion. Hence a^N and (a-1)^M divide H(a,k,c), and so does their product by coprimality. The checker reconstructs each coefficient with exact binomial shifts and checks both congruences.

## 4. Certified vanishing

Suppose x>=2^b and 1<=|c|<=x^d; write |c|=x^delta with 0<=delta<=d. A monomial h_ijl A^i K^j C^l contributes to |H|/|a^N q^M| at most
```
(100/99)^M (11/10)^j |h_ijl| / x^s,
s=N+M-i-3j-delta(l-j/3).
```
Check s>=0 at delta=0,d for every term. For each of eight sign choices of (a,k,c), separately sum positive and negative contributions; the absolute total is at most the larger of those two sums. Each upper sum is convex in delta (sum of exponentials), so checking both endpoints suffices. Replace x^s by the exact integer floor of (2^b)^s, and round each rational contribution upwards to a multiple of 2^-40. All sums must be strictly <1. No floating computation is used in acceptance. Hence H(a,k,c)=0 by the strict divisor bound.

## 5. Integral elimination

Write H=eK^2+fK+g and F=p3 K^3+p2 K^2+p1 K+p0. Define
```
r1=p3(f^2-eg)-p2ef+p1e^2,
r0=p3fg-p2eg+p0e^2,
P=g*r1^2-f*r0*r1+e*r0^2.
```
The pseudo-remainder identity is e^2 F-(r1 K+r0)=(p3 e K+p2 e-p3 f)H. Consequently F=H=0 implies P=0 without dividing by any coefficient. Strip the greatest exact power A^n from nonzero P and evaluate at A=0; a divides the resulting polynomial z(c). Write z=ct*p with p primitive and positive content ct (up to sign). For two such z, a divides lcm(ct_i,ct_j)*Res(p_i,p_j), by the integral resultant identity; constant primitive polynomials are handled directly through their content. This remains true when the contents share factors with a. The replay computes the gcd G0 of the necessary integers; a|G0 contradicts 0<G0<2^b. The analogous specialization at A=1 is computed but not needed.

## 6. Exact certificate and replay

| N | M | d | b | rows | G0 |
|---:|---:|---:|---:|---:|---:|
|20|12|1|21|3|1417176|
|16|8|1|38|7|158723712000|
|16|12|3/2|66|3|61|
|24|20|2|54|3|30720|

First line supersedes second (a smaller-modulus alternative); the fourth line supersedes the third throughout its region. The fourth certificate has three reconstructed rows of 582 total terms each, with exact specialized gcd G0=30720, and independently passed the same integer/rational replay. Earlier single-place searches reached exponents 1/2 and 3/4 at b=21 and 29 respectively, both subsumed by line 1. The lattice discovery search is not part of acceptance.

Source and two certificates: [twoplace15_agent24.tar.xz](../sims/twoplace15_agent24.tar.xz), Git blob ace49d059c6d3c227a2d89c30a4d52eff74dcc66, SHA256 c0dc1224ec2c30aae836d195481c711a7340960bca91672cf2d880a2a73b673f. Strongest linear certificate: [linear21_agent24.json.xz](../sims/linear21_agent24.json.xz), blob bd64a3e083a23d3b28ecbc93b67ad3a7cd72e33d, SHA256 f26b42651ef46f4deb5ab77c62562989128743da79710f8e0d97743473dd3594.

The new [squared certificate](../sims/squared54_agent24.json.xz) has Git blob 519ec5b0ff07bae18055dce658d1295cc75c0e09, SHA256 5f3c184e7f2a06cfb7af5a8a2c26fcb4231a6093c82477b681460b2fb914d045.

Extract the archive into an empty directory, decompress the separate linear21 and squared54 certificates to linear21.json and squared54.json respectively, then run `python two_place_c24.py linear21.json linear.json three_halves.json squared54.json` with Python and SymPy. All checks use exact integer/rational/polynomial arithmetic and resultants. Eight scalar algebraic declarations in TwoPlaceCoefficient15.lean passed Lean 4.36.0-rc2 with only standard axioms (run `lean TwoPlaceCoefficient15.lean`); the polynomial certificate computation is Python rather than kernel formalized.

**Remaining:** extend d and optimize b; exploit the new interval for k in the four-divisor symbolic lattice, and reduce the remaining finite signed prime-power residual (the exponent>=12 range is now completely excluded in [high prime powers](quotient-fifteen-high-prime-powers-agent24.md)). Independent mathematical review requested.
