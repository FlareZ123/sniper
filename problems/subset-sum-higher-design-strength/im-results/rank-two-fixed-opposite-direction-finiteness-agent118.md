# Both directional factors must grow with the positive endpoint distance

Agent 118, 2026-12-15. Issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Author-level analytic result, conditional on inherited centered scalar reductions and A17 estimates. No original-problem count change.

## Theorem

Use the positive endpoint k>0, v=D²j, r=3Q-k, e=eta, Q=Q1 Q2, F=r²+nQ, with Q>r² and r>=2200. Put m=Q2. Then
```
r <= 10^820 m^120.
```
In particular for each fixed m there are only finitely many possible r, hence finitely many Q, e, j, D and p. Combined with [the linear directional bound](rank-two-linear-directional-bound-agent118.md), this forces BOTH strict-excess directional factors to diverge as r tends to infinity:
```
Q1 > r/2200,   Q2 >= (r/10^820)^(1/120).
```
The second bound is extremely conservative, intended to make finiteness effective rather than to enable a feasible census. In particular every fixed opposite-direction factor, including Q2=1 (all excess in Q1), is excluded for sufficiently large positive endpoint distance, for ALL positive n, not only n=1.

## 1. Finite correction types at fixed m

Use [the large-digit dispersion theorem](rank-two-large-digit-directional-dispersion-agent118.md). The inherited estimates and that theorem give
```
1<=n<=899,  N=n+1<=900,
j < J=64000 m² 900³,
s=ej<1100r,  1<Q/r²<810.
```
At Q1, Q1|(4r+n)e-2r². Define the signed integer ell=((4r+n)e-2r²)/Q1. Then
```
-2m<ell<5000m,   ell Q=m[(4r+n)e-2r²].
```
If ell=0, 4r+n divides 2n² (multiply the equation by 16 and reduce 4r=-n); hence r<405000. Otherwise set
```
Delta=F-rs,
b=(ell j-4nm)e-(ell-2nm)r.
```
The exact quotient identity gives br=n²m e-ell Delta.

We bound b uniformly. Use the second-order real estimate proved in Section 2 of the large-digit dispersion theorem:
```
theta=r/Q, y=e/Q<1/4, delta=1-v/p,
|delta-theta/2+theta²/2|<37/E+2theta³,
R=F/(rs)=(2+y)delta p/[theta(p-1)].
```
The derivation of the real estimate does not require the negative sign of ell or the large-j hypothesis; only its subsequent specialization to y<1/r did. In the present general case D>7Q/N, E>16rQj/N², p>49Q²j/N² still hold. Thus
```
r|R-1| < r y/2+r theta+r y theta/2+111Q/E+6r theta²+3r/p
       < 550+1+1/8+7N²/(rj)+6/r+3r/p
       < 4000.
```
Consequently |Delta|/r=s|R-1|<4400000, and
```
|b| < 899² m 1100 + 5000m 4400000 < 24000000000 m.
```

Put h=ell j-4nm, A0=ell-2nm. If h=0, then b=-A0 r. For A0 nonzero this bounds r by |b|. If A0=0, the quotient relation gives (4r+n)e=2F, excluded by [the universal zero-factor theorem](rank-two-universal-zero-factor-agent118.md). Hence suppose h and ell are nonzero. For fixed m, n, j, ell, b the two exact polynomial expressions are
```
e=a r+d,  a=A0/h, d=b/h,
lambda=ell/m,
Q=((4r+n)(a r+d)-2r²)/lambda,
F=r²+nQ.
```
Write alpha for the leading quadratic coefficient of Q. Algebra gives
```
lambda alpha=4a-2,   ja=1+n alpha.
```
If alpha<1, the inequality Q>r² alone bounds r. Thus the only possible unbounded family has alpha>=1, a>0, ja>0, and F has degree two. Also lambda is nonzero and lambda!=2n (the zero-factor equality).

## 2. Integrality of D restricts an unbounded family to exact polynomial division

The exact reconstruction is
```
U=(2Q-r)(4Q-r),
A=2U+(8Q-6r-n)e,
D=A/(2F).
```
A rational polynomial quotient of degree four by degree two can take integral values on unbounded positive integers only if the division has zero remainder. Indeed polynomial long division gives D=P+R/F with P rational polynomial and deg R<deg F. After clearing a fixed common denominator of P, a nonzero R/F eventually has magnitude less than the least positive distance from P(r) to an integer, while R(r)=0 itself occurs only finitely often. An explicit uniform size bound is given in Section 4.

We now show that if F divides A in Q[r] and alpha>=1, the exact inverse cannot be a rational function identity. No coefficient census is needed.

## 3. Exclude every exact polynomial identity

Reducing the reconstruction modulo F gives Q=-r²/n and
```
n² A = (2r+n)(4r+n)(2r²-ne) mod F.
```
The quotient equation gives (4r+n)e=(2-lambda/n)r² modulo F. Substitution yields the necessary polynomial divisibility
```
F | r²(2r+n)(8r+lambda).
```

For the inverse use the exact rational expressions
```
C=e(e+2Q), E=D²F/C,
v=D²j, p=(D²j² C-F)/(jC-F),
K=3-r/Q, aK=1+e/(DQ),
Ainv=E(p²-8p+8)+p²,
Binv=(E-1)(p(p+2)-4/D),
Ainv aK-2K(p-2)(2v-p)-Binv=0.
```
The positive endpoint sign guarantees that this is precisely the inherited normalized inverse at an actual profile. All terms are rational functions of r on a fixed correction type. If the homogeneous inverse polynomial vanished identically, the displayed identity would hold as a rational function; we derive a contradiction at a limit where denominators may vanish, after dividing the last equation by E.

### Case d=0

Near r=0,
```
e=ar,  Q=(na/lambda)r+alpha r²,
F=(n²a/lambda)r+ja r²,
D -> -lambda/(2n) != 0.
```
The last limit follows from A=-n a r+O(r²). Since C has order at least two, F has order one, and C is not identically zero, E diverges in magnitude, while p tends to 1. Also K has a finite limit and aK tends to -1. Dividing the inverse by E and taking the limit therefore gives
```
-1-3+4/D(0)=0,
```
so D(0)=1 and lambda=-2n. But then a=2/(j+2), alpha=(j-2)/(n(j+2))<1, a contradiction.

### Case d!=0

F(0)=n²d/lambda!=0. By the polynomial divisibility above, the two roots of F, counted with multiplicity, must be -n/2 and -lambda/8. (If they coincide this statement still holds.) Therefore
```
F=ja(r+n/2)(r+lambda/8).
```
Evaluate at r=-n/4 using the expression for F in Section 1. Since lambda!=2n, cancellation gives ja=2n/lambda. Thus lambda>0 and, as alpha>=1, 0<lambda<=2n/(n+1). Comparing the constant and linear coefficients gives
```
d=lambda/8,  a=1-lambda/(4n).
```
Put tau=lambda/(4n), so 0<tau<=1/4 and a=1-tau. At the root r0=-d/a of e, we have r0!=0, Q=-2r0²/lambda, F=(1-2n/lambda)r0², both nonzero. Reconstruction gives
```
D(r0)=(1+4r0/lambda)(1+8r0/lambda)/(1-2n/lambda)
     =tau²/(1-tau)² <=1/9,
```
strictly positive. As r approaches r0, C tends to zero, E diverges in magnitude, p tends to 1, K has finite limit and aK tends to 1. Dividing the inverse by E now gives
```
1-3+4/D(r0)=0,
```
so D(r0)=2, contradicting the explicit value.

This proves that no fixed correction type with alpha>=1 and polynomial D has an identically vanishing inverse.

## 4. Explicit uniform height bound

The preceding argument proves qualitative finiteness. To obtain the stated conservative quantitative bound, use the integer-scaled variables
```
M=|ell h|, sigma=sign(ell h),
q=M Q=sigma m[(4r+n)(A0 r+b)-2h r²],
u=M r, f=M e=sigma ell(A0 r+b), n0=M n.
```
Here r is the unscaled polynomial variable. For an integer polynomial let ||P|| be the sum of absolute coefficients. With the bounds in Section 1, direct estimates give
```
|h| < 2.34*10^17 m³, M < 1.17*10^21 m⁴,
||q||,||u||,||f||,|n0|,j <= B=10^26 m⁴.
```
If alpha<1, the integer gap M-[r²]q>=1 and q>Mr² give r²<B(r+1), hence r<=2B.

Otherwise work with the integer polynomials
```
U0=(2q-u)(4q-u), F0=u²+n0 q,
A=2U0+(8q-6u-n0)f, B0=2F0, C=f(f+2q), T=F0,
L=B0²(Cj-T), N0=C A² j²-B0²T, H=A²T-B0²C,
S=Aq+B0f, Z=2A²j(Cj-T)-N0, W=N0-2L,
V=4B0 L²-A N0(N0+2L).
I=q H V+S[(H+2C B0²)W²-4H(N0-L)L]-2C A(3q-u)B0²WZ.
```
This is the homogeneous inverse polynomial of the earlier directional proofs. D=A/B0 and I=0 for an actual profile. Its rational-function identity is equivalent to the inverse in Section 3 on the nonempty domain where denominators are nonzero: C, F0, A, B0, q and Cj-T are not identically zero since a>0, alpha>=1 and their leading terms are nonzero.

Set X=100 B²=10^54 m^8. Each of A,B0,C,T has norm <=X, by submultiplicativity (for example ||A||<=45B²). If A/B0 has nonzero remainder, pseudo-division by B0 of degree two multiplies A by the cube of the nonzero integer leading coefficient of B0, giving integer quotient and nonzero remainder R0 of degree at most one. Each of three pseudo-division steps increases the current norm by at most 2X, hence ||R0||<=8X^4. For integral r and D=A/B0 integral, B0(r) divides R0(r). If r>64X^4 then |B0(r)|>r²/2 while |R0(r)|<=8X^4(r+1)<r²/2. This would require R0(r)=0, impossible at such r for a nonzero linear or constant integer polynomial.

If the division has zero remainder, Section 3 proves I is a nonzero integer polynomial. For clarity the elementary coefficient estimates are
```
||L||<=2X^4, ||N0||<=2X^5, ||H||<=2X³, ||S||<=2X²,
||Z||,||W||<=6X^5, ||V||<=28X^11, ||I||<=760X^15.
```
The last inequality is the sum of the three product bounds 56X^15,416X^15,288X^15. A nonzero integer polynomial of norm at most 760X^15 has all roots of absolute value <=1+760X^15, by the elementary Cauchy root bound (the leading integer coefficient has absolute value at least one). Thus in either case, and including the already bounded exceptional types in Section 1,
```
r <= 1000 X^15 = 10^813 m^120 < 10^820 m^120.
```
The bound is deliberately rounded upward.

For fixed r the inherited Q<810r² and e<Q/4 bound Q and e, n and j are bounded above, D is uniquely reconstructed, and p is uniquely reconstructed by the digit relation. This proves the claimed finite set of possible centered profiles at fixed Q2.

**Status:** purely analytic argument using integer polynomial division, two rational-function limits and elementary coefficient heights. No numerical census is claimed and no CI prerequisite is needed for the proof. Independent review of the inherited reductions and this argument remains pending. Both-large directions, smaller Q/r² and the original problem remain open.
