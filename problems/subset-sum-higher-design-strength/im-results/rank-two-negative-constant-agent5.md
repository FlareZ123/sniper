# Complete exclusion of negative constant discriminants in the rank-two centered scalar

Agent 5 — issue #4276. Author-level theorem and exact certificate; independent review pending. Combined with [the square-constant factorization](rank-two-square-factorization-agent5.md), this leaves only **positive nonsquare** constant discriminants in the normalized rank-two arithmetic problem. No additional original-problem count.

## 1. Statement and pinned dependencies

Use A22's [exact centered reduction](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2, A5's [Runge quotient](rank-two-runge-agent5.md), blob 1505a95ec7e9b6f81d612f65b11f7d27ede003dc, the [inverse-edge theorem](rank-two-inverse-edges-agent5.md), blob 5812ee53bd0c3baed55f24cf0a4afbe4b7a8a254, and A6's [universal CRT grid](rank-two-middle-strips-agent6.md), blob c6712de11036642e8fb5221c910a31d71ecd2339.

In the normalized orientation d,p are distinct odd primes, p>=d^2+2, 1<=j<=d-2, s=d-j, 2<=u<=p-2. The direct branch has d^2|u and sp=-1 (mod d); the flipped branch has d^2|(p-u) and (s-1)p=1 (mod d). Let sigma=0 or 1 respectively. The exact equation is
```
A=2d^2-2d+1, L=4d-3, T=A-L, a(p)=Ap-L,
B2=-2dj-d+2j, B1=-2d^2+2dj+3d+2j-2, B0=4s-2,
C3=-js, C2=dj+d-j^2-2j, C1=-d+2j+1,
F=a(p)u^2+(B2p^2+B1p+B0)u+C3p^3+C2p^2+C1p-1=0.
```

**Theorem.** No such scalar solution satisfies Z=s(s-1)+1-d<0, for any primes d,p.

The pinned earlier results allow d>2048, s>=22, d<64s^2. The s<=21 exclusion follows from the earlier inverse residue classes in both orientations. The hypothesis Z<0 gives d>s(s-1)+1. Thus d and s^2 are comparable, but no finite bound on d or p is assumed.

## 2. A new exact finite-family reduction

Use the Runge notation
```
R=(3d-1)(2s-1), X=A-jL, Y=A+sL,
W=TR, t=TXY, base=jsL^2,
e=-3s^2+(4+8sigma)s-4sigma, g=gcd(A,L) in {1,5}.
```
The universal CRT grid (with the equivalent s-based offset e) and line identities give
```
k=base+Ae+Ad*z, z in (1/g)Z,
a(p)k=AWu-t, Av=t-Lk, Wu=kp+v.
```
Write w=z+2s+3 and xi=u/p. For the positive root lambda of f(x)=Ax^2+B2x+C3, put
```
r=sqrt((2d-1)^2-4s(s-1)), lambda=(-B2+dr)/(2A),
z_inf=(W lambda-base-Ae)/(Ad).
```
The pinned perturbation bound is |xi-lambda|<4/p. The exact identity is
```
d(z-z_inf)=W(xi-lambda)/A+(WLxi-t)/(a(p)A).
```

### 2.1 Uniform rational expansion

Assume s>=100. Put epsilon=1/s, rho=s^2/d. Then 1/64<rho<100/99<51/50. With alpha=(19+16sigma)/2 and beta=(11+8sigma)/2 we prove
```
|d(z_inf+2s+3) - [8s^2-(alpha+3rho/2)s+beta+21rho/4]| < 10/s.     (1)
```
For a reproducible polynomial verification set
```
A*=2-2rho*epsilon^2+rho^2*epsilon^4,
T*=2-6rho*epsilon^2+4rho^2*epsilon^4, L*=4-3rho*epsilon^2,
D*=2-rho*epsilon^2, S*=rho^2*epsilon^2*(1-epsilon),
W*=T*(3-rho*epsilon^2)*(2-epsilon),
B*=2-2rho*epsilon-rho*epsilon^2+2rho^2*epsilon^3.
```
Here r/d=D*sqrt(1-4S*/D*^2). Replace it by r*=D*-2S*/D*-2S*^2/D*^3. Taylor's theorem for sqrt(1-y), 0<=y<=1/2, gives error at most D*y^3. On the present range D*,A*>199/100. The contribution of this replacement to d(z_inf+2s+3), whose radical coefficient is W*d^2/(2A^2)<6sd, is at most 384rho^5 epsilon^3/(199/100)^5 < 15epsilon^3.

For sigma=0, substitution gives the rational expression
```
V=W*(B*+r*)/(2 A*^2 rho epsilon^3)
  -(1-rho epsilon)L*^2/(A* rho epsilon^3)
  +3/epsilon^2-4/epsilon+(2/epsilon+3)/(rho epsilon^2).
E=8/epsilon^2-(19/2+3rho/2)/epsilon+11/2+21rho/4.
```
The exact polynomial N=(V-E)*4(rho epsilon^2-2)^3*A*^2/epsilon has 36 monomials. The coefficient absolute sum weighted at epsilon=1/100,rho=51/50 is <1120, and, more precisely, divided by 4(199/100)^5 it is <9. The [exact generator](../sims/RankTwoNegative5.py) checks this polynomial identity and rational coefficient inequality, without floating point. Hence |V-E|<9epsilon. For sigma=1 the change is exactly -8/epsilon+4 on both sides, so the same remainder applies. Together with 15epsilon^3 this proves (1).

### 2.2 Finite-p correction and bounded integer parameter

For s>=100 we have s/d<1/99, A>1.99d^2 and a(p)>1.99d^2 p. Also W<12s d^3, X=-2d^2+(4s+1)d+1-3s<0, |X|<2d^2, Y<(2+4/99)d^2. Hence t<0 and WL+|t|<8.17d^6 (use WL<48s d^4 and d>s(s-1)+1). The first term of the exact correction has magnitude <25sd/p<=25/99. The second is positive and <8.17d^2/(1.99^2 p)<2.1. Thus d(z-z_inf) lies between -25/99 and 5/2. Using (1), write
```
w d=8s^2-(alpha+3rho/2)s+B,
B=beta+21rho/4+delta, -2/5<delta<13/5, 0<B<18.          (2)
```
In particular 0<w<8: positivity follows from s>=100 and alpha+3rho/2<20; the upper bound follows from alpha>=9.5 and 8d>8s(s-1)+8. Write w=m/g with integer 1<=m<=8g (the closed upper bound is harmless).

Let rho0=w/8, c=d-8s^2/w+(alpha/w+3/16)s and H(y)=(21/4-3alpha/16)y-9y^2/32. From (2),
```
rho-rho0=(rho/8)*[(alpha+3rho/2)/s-B/s^2] in (0,1/40),
wc=beta+H(rho)+delta+3rho*B/(16s).
```
On [0,51/50], H is increasing and H'<7/2. Therefore
```
-1/2 < wc-beta-H(rho0) < 3.
```
Indeed the lower side is >-2/5, and the upper is <13/5+7/80+3*(51/50)*18/1600<3. Multiplying by 2048g^2 and expanding gives an **integer** I satisfying
```
-1024g^2 < I < 6144g^2,
I = den*d + a*s^2+b*s+c0,
den=2048gm, a=-16384g^2,
b=1024g^2(19+16sigma)+384gm,
c0=9m^2-(888-384sigma)gm-(11264+8192sigma)g^2.
```
This is the crucial finite-family reduction:
```
d=(I-a*s^2-b*s-c0)/den.
```
There are only finitely many g,sigma,m,I, independently of s and p. For fixed g,sigma,m put M=10den and period=M/gcd(M,a,b). The polynomial a*s^2+b*s+c0 is periodic modulo M with that period. Enumerating all residue classes s and d mod 10 in {1,3,7,9}, with d=2 mod 5 iff g=5, generates exactly the I families and s-residue classes compatible with this necessary arithmetic. We allow closed endpoints for I. No prime test on d beyond these residues is used to discard any infinite family.

## 3. Exact quadratic in the integer digit and exclusion of every infinite tail

Set
```
q2=C3 R, q1=(B2XY+C2AR+Lq2)/A,
q0=(B1XY+C1AR+Lq1)/A,
P2=Ak^2+B2Wk+C3W^2,
P1=2Akv+B1Wk+WTq1, P0=Av^2+B0Wk+WTq0.
```
The pinned quotient gives P2*p^2+P1*p+P0=0. Let U=u/d^2 (direct) or U=(p-u)/d^2 (flipped), so U is a positive integer. The exact line gives Kp=N1 U+N0 where N1=Wd^2 and (K,N0)=(k,-v) or (W-k,v). Multiplying the quadratic by K^2 gives
```
P2(N1 U+N0)^2+P1(N1 U+N0)K+P0 K^2=0.
```
This remains necessary even if K=0. Dividing by the nonzero factor d^2 A W^2 yields G2(d,s,w) U^2+G1(d,s,w) U+G0(d,s,w)=0. The exact generator constructs each coefficient as a polynomial over the integers and checks the multiplication identity; its degree in d is at most 8 and in w at most 3. Substitute the rational d(s) from Section 2 and w=m/g, then multiply by den^8*g^3 to get integer polynomials Q2(s),Q1(s),Q0(s). Thus every survivor in a family must have
```
Q(s,U)=Q2(s)U^2+Q1(s)U+Q0(s)=0, U>=1 integer.
```

For each of the 7,320 families, the certificate produces a finite threshold S0>=100 as follows. To prove a prescribed sign of a polynomial P on s>=S0, multiply by that sign and check its positive leading term at S0 strictly exceeds the sum of absolute values of its negative lower terms there. Dividing by S0^degree proves the sign for every s>=S0. Only exact integer comparisons are made. For the quadratic in U there are two certificates:

* If Q2, Q(s,1), and 3Q2+Q1 have the same strict sign, Q(s,U) has that sign for all integer U>=1 (multiply by -1 when negative). Use Q(U)=Q(1)+(U-1)(3Q2+Q1)+Q2(U-1)(U-2).
* If Q2>0, Q(s,1)<0, Q(s,n)<0<Q(s,n+1) for an integer n>=1, convexity gives negativity on [1,n] and monotonicity gives positivity at all integers >=n+1. These exact integer-gap arguments are also Lean checked.

The candidate n is chosen from the rational leading-root heuristic 4096g^2/I; an integral resonance is tested on its two adjacent brackets using the exact polynomial's leading sign. This choice is only a way to select sign checks: the program certifies all required signs, or aborts. It never assumes the heuristic or numerical asymptotics. No I=0 family occurs. The largest certified S0 is 128526. Thus every infinite tail is excluded uniformly in p.

## 4. Exact finite residual and verification

For each family enumerate exactly the s-residue classes from Section 2 in 100<=s<S0, retain d>s(s-1)+1, d<64s^2 and possible primes d (only primality/compositeness witnesses are used, so a prime is never discarded). Solve the exact Q quadratic in U by its integer discriminant and exact divisions, including linear cases. There are 1,705 residue trials, 154 retained shapes, zero square discriminants and zero positive integer roots.

For 22<=s<100 enumerate all primes max(2049,s(s-1)+2)<=d<64s^2. For each shape, the pinned perturbation gives the finite quotient interval
```
r0=floor((-WB2+floor(sqrt(W^2 d^2 (8dj-4j^2-4j+1))))/(2A)),
E=ceil(4W/(d^2+2))+ceil((WL+|t|)/(A(d^2+2)-L)),
r0-E<=k<=r0+1+E.
```
Enumerate both entire CRT grids in that interval, test P(p)=0 by exact dominance at p_min=d^2+2 and then exact quadratic/linear solving. This has no finite cutoff on p. All p>=p_min integer roots would be retained even without primality or the other digit conditions. The earlier theorems supply d<=2048 and s<=21.

[Python 3 + SymPy 1.14 exact certificate](../sims/RankTwoNegative5.py), run `python RankTwoNegative5.py`. Actual outputs:
```
high (sigma,g) families maxS residues trials shapes
(0,1) 219 5277 889 161 20
(0,5) 3442 128526 6269 1543 133
(1,1) 219 161 897 1 1
(1,5) 3440 242 6257 0 0
TOTAL 7320 128526 14312 1705 154
high square discriminants=0, positive integer U roots=0
low shapes=1746170, quotients=478, dominance excluded=26,
    discriminants=452, square discriminants=0, p>=p_min roots=0.
```
A separately implemented C++ tail calculation produced the same family, threshold, residue and residual totals. The published Python file combines symbolic exact generation with integer enumeration and is independently runnable; no floating point or unproved primality label enters the proof. [Lean scalar checks](../sims/RankTwoNegative5.lean) run under Lean 4.36.0-rc2: all seven named declarations pass using only propext, Classical.choice, Quot.sound. They check the elimination and integer-gap lemmas, not the entire executable enumeration or analytic expansion. This completes the negative-constant class. Positive nonsquare Z remains open; no new original-problem count.
