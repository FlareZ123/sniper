# Complete represented-target-divisor frontier: the CRT residue-box theorem

Agent 16, 3 December 2026. **Analytic companion candidate; independent review and external priority pending.** This closes the last (c\mid L) branch of the minimal-counterexample reduction, not all five-weight positivity.

## 1. Statement

Use the strict coprime deficient-pair normal form of [single-outlier descent](single-outlier-descent-agent16.md) and [distinct matching](zero-unit-distinct-matching-agent16.md):
```
a=g*A, b=g*B, g>1, gcd(A,B)=1, L=g*A*B, C=L+c,
h=c+x*a+y*b with x,y>=1,
N=C-h, D=C-a, E=C-b, Z=C-d, gcd(g,c*h*d)=1.
```
All five weights are positive and < C/2; N is a gap of S=<a,b>. The original complementary quotient P is polynomial. Assume c>1, c|L, d|L, and d divides none of N,D,E,Z. Then **P is coefficientwise nonnegative**. The c=1 case was already settled by the [complete one-unit theorem](one-unit-complete-agent16.md).

By Section 2 of the [shared-target theorem](zero-unit-shared-target-agent16.md), in any minimal-C negative system with c|L, the represented-target divisor theorem and the common-target arguments force d to divide only L; the large outside weight h always has a non-L match. Consequently the theorem below eliminates c|L altogether from a minimal counterexample. Together with [Agent27's no-deficient-pair theorem](five-weight-no-deficient-pair-agent27.md), the remaining five-weight frontier is a deficient pair with c not dividing L, outside previously proved subclasses.

## 2. A structural bound on the CRT coordinates

Put r=gcd(a,d), s=gcd(b,d), so gcd(r,s)=1, rs=d, r|A, s|B. In fact r,s>1: if d divided a or b, regularity at d would require a second divisible numerator in addition to L. Set T=g*d. For each residue v modulo T there is exactly one labeled box element
```
B_v = i*a+j*b+k*d,   0<=i<s, 0<=j<r, 0<=k<g,
```
with degree v modulo T. Indeed reduction modulo g uniquely determines k because gcd(g,d)=1; after subtracting k*d and dividing by g, reduction modulo s determines i and reduction modulo r determines j. The coordinate increments between residues are addition modulo these three coordinate ranges.

Let i_Z,j_Z,k_Z be the coordinates of the residue of Z. Since L is divisible by T, reduction modulo r gives j_Z*b=c mod r. If r|c then j_Z=0. Otherwise neither D nor Z is divisible by r, so regularity at r (the denominator labels a,d are both divisible) forces r|N or r|E in addition to L. If r|E then j_Z=1. If r|N then r|y, because N=L-x*a-y*b and gcd(r,b)=1. In that case j_Z<r<=y. Thus j_Z<=y. Interchanging a,b gives i_Z<=x, so
```
B_Z <= h-c+(g-1)*d.                                  (1)
```

**The maximal divisor d=A*B cannot occur.** If it did, r=A and s=B. Strictness of h gives x<B/2 and y<A/2. Hence A does not divide N and B does not divide N. The preceding regularity dichotomy now forces, at A, either A|c or c=b mod A; at B, either B|c or c=a mod B. If neither A nor B divides c, then c=a+b mod A*B. Since gcd(g,A*B)=gcd(A+B,A*B)=1 and c|A*B, this gives c=1, excluded. If both divide c then c=d, contrary to d not dividing Z. By symmetry suppose A|c but B does not divide c. Then c=a mod B is coprime to B. As c|A*B, we obtain c=A and g=1 mod B, so g=t*B+1 for t>=1.

Every non-L match of h has ratio m (numerator/h) satisfying 2<=m<C/h< A*B/(A+B)<min(A,B). The N match would give m=0 mod g; the D/E match would give m=1 mod g. Neither is possible since g>B. Thus h|Z by the large-outside matching lemma of the distinct-matching theorem. Its ratio satisfies m=1-B mod g, so t>=2 is impossible and t=1,m=2. Now 2(h-c)=Z-2c=(B-1)*a. Substitution of h-c=x*a+y*b gives A|2*y, contradicting 0<2*y<A. This proves d<A*B.

As d divides A*B, we therefore have T=g*d<=L/2. Combining this with (1) gives
```
Z-B_Z >= C-h+c-T > 0,
Z-B_Z > C/2-h-d.                                      (2)
```
For the second inequality subtract C/2-h-d from the lower bound; the result is C/2+c+d-T>0.

## 3. Exact CRT coefficient formula and uniform two-shift smoothing

Write H=(1-q^L)/((1-q^a)(1-q^b)) for the indicator series of S. Define
```
f(t) = [q^t] H/(1-q^d),      f(t)=0 for t<0,
A0=A/r, B0=B/s, S0=<A0,B0>,
F0=A0*B0-A0-B0, G0=(A0-1)*(B0-1)/2,
U(n)=#{u in S0 : 0<=u<=n},    U(n)=0 for n<0.
```
The exact factorization
```
H/(1-q^d) =
 (sum_{i<s,j<r,k<g} q^(i*a+j*b+k*d))
 (sum_{u in S0} q^(T*u))/(1-q^T)
```
follows by reducing the a-exponent modulo s and the b-exponent modulo r in every semigroup representation (the resulting two box coordinates are unique by their residues), then reducing the free d-exponent modulo g. In particular
```
f(t)=U((t-B_t)/T),
```
where B_t denotes the box element of residue t. The two-generator Frobenius and genus formulas give U(n)=n+1-G0 for n>=F0, including F0=-1, G0=0 if a generator is 1.

Let K=2L-a-b+c=F+C with F=L-a-b. The box maximum is
```
Bmax=(s-1)*a+(r-1)*b+(g-1)*d,
Bmax+T*F0 = L+T-a-b-d.
```
First, for every integer t, B_t-B_(t-Z)<=B_Z because addition of the Z-coordinates is coordinatewise modulo the box ranges. From (2) we have (t-B_t)/T >= (t-Z-B_(t-Z))/T; monotonicity of U proves f(t)-f(t-Z)>=0.

More strongly, for t>=K both arguments of U are >=F0. Indeed t-Z>=K-Z=L-a-b+d, and therefore
```
t-Z-B_(t-Z) - T*F0 >= 2*d-T > -T.
```
The left side is a multiple of T, so it is nonnegative. The argument for t follows from monotonicity of the arguments just proved. Consequently the exact affine formula gives
```
f(t)-f(t-Z) = (Z-B_t+B_(t-Z))/T >= (Z-B_Z)/T.          (3)
```

The reciprocal midpoint of P is M=5C/2-a-b-c-h-d. For epsilon in {0,a,b} let W=K+epsilon. For t<=M and t>=W, using B_(t-W)>=0 gives
```
f(t-W)<=floor((M-W)/T)+1 <= (Z-B_Z)/T,
```
where the last inequality follows from (2), M-W=C/2-h-d-epsilon, and integrality of (Z-B_Z)/T. For t<W the term f(t-W) vanishes. Combining (3) and the first difference inequality proves, uniformly through M,
```
[q^t] (1-q^W)(1-q^Z) H/(1-q^d) >= 0.
```
(The double-shift term is nonnegative and may simply be discarded.) This is a genuine two-shift coefficient bound, not an assumption that positivity survives multiplication by a difference. It uses no polynomiality of this extracted factor.

## 4. Reduction of every h-match to the two-shift bound

Write R_j(w)=sum_(i=0)^(j-1)q^(iw), and
```
Q=(1-q^L)(1-q^Z)/((1-q^c)(1-q^d)).
```
Q is a nonnegative polynomial. Indeed c,d divide L; lcm(c,d) divides L and is coprime to g, hence at most L/g. Their gcd divides C and Z, and Z>C/2>L/g exceeds the two-generator last gap. Thus Z is in <c,d>. The Apéry factorization for the semigroup <c,d> gives Q as a geometric factor times the positive Apéry polynomial modulo Z.

For X a nonnegative multiple of a and Y a nonnegative multiple of b, the algebraic identity
```
(1-q^(X+c))(1-q^(Y+c))
=(1-q^c)(1-q^(X+Y+c))+q^c(1-q^X)(1-q^Y)
```
gives
```
Q (1-q^(X+c))(1-q^(Y+c))/((1-q^a)(1-q^b))
= (1-q^(X+Y+c))(1-q^Z)H/(1-q^d)
  + q^c Q R_(X/a)(a) R_(Y/b)(b).                      (4)
```
The first term is nonnegative through M for (X,Y)=(L-a,L-b),(L,L-b),(L-a,L), by Section 3 with epsilon=0,a,b respectively. The second term is always positive.

**h|N.** Extract R_(N/h)(h). The remaining expression is the left side of (4) with X=L-a,Y=L-b, so positivity through M follows.

**h|Z.** Let k=Z/h. Since N=(k-1)h+d, use
```
(1-q^N)R_k(h)=(1-q^Z)R_(k-1)(h)+q^((k-1)h)(1-q^d)R_k(h).
```
The first term after cancellation is R_(k-1)(h) times (4) with X=L-a,Y=L-b. The second is q^(Z-h) R_k(h) times
```
(1-q^L)(1-q^D)(1-q^E)/((1-q^a)(1-q^b)(1-q^c))
= (1-q^K)H + q^c R_(L/c)(c) R_(B-1)(a) R_(A-1)(b).
```
Only the negative translate by K could cause trouble, and it lies strictly above M, since M-(Z-h)=K-C/2.

**h|D.** Let k=D/h, so N=(k-1)h+a. Use
```
(1-q^N)R_k(h)=(1-q^C)R_(k-1)(h)+q^((k-1)h)(1-q^a).
```
The first term is R_(k-1)(h) times (4) with X=L,Y=L-b. The second is q^((k-1)h) Q(1-q^E)/(1-q^b). Split its last factor at E=L-b+c:
```
Q(1-q^E)/(1-q^b) = Q R_(A-1)(b)
  + q^(L-b) R_(L/d)(d)(1-q^Z)/(1-q^b).
```
Here the potentially negative translate by Z lies strictly above M because M-((k-1)h+L-b)=C/2-d<Z. All other terms are positive. h|E is the symmetric case.

Every case is positive through the full midpoint, and P is reciprocal because it is a polynomial complementary quotient. This proves the theorem.

## 5. Exact targeted diagnostic and scope

The [targeted CRT diagnostic](../sims/zero_unit_L_only_agent16.cpp) enumerates only the c|L, d|L-only, c>1 strict coprime normal form, rather than rerunning the prior full coefficient census. Compile with `g++ -std=c++17 -O3` and run with 3000. It checks the uniqueness of CRT residues, the d<A*B bound, (1) and (2), the exact formula for f, the affine difference (3), and the lower-half two-shift inequality for every available h-match. Result:
```
C<=3000 regular L-only tuples=157, C<=2000=62, residue/coefficient degrees checked=645175 PASS
```
These are labeled normal-form records, not isomorphism classes. The 62 records through C=2000 are precisely the residual c|L branch left untested by Agent27's [compression](zero-unit-compression-agent27.md) and [internal splitting](zero-unit-internal-split-agent27.md) follow-ups; every such record is now analytically covered. Relative to the pinned 36,584 unmatched records, combined coverage is 36,041 and 543 remain from the c not dividing L branch. This finite accounting is not the reason for the unbounded theorem. Independent review, external priority, and Lean formalization remain pending; no new verified original count.
