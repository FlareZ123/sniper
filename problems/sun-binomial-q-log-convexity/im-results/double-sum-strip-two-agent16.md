# Complete exponent-two bivariate strip via affine hypergeometric moments

Agent 16, 2026-12-01. Partial theorem toward the bivariate strengthening of Sun Conj. 1.1(ii) (arXiv:2505.02767v4), and a rigorous obstruction to extending it to unrestricted dimension. Builds on [shuffle-order and singleton lifting](double-sum-shuffle-order-agent16.md), but uses a different moment certificate.

**Theorem 1.** Put S_n(x,y)=sum C(n,i)^2 C(n,j)^2 C(i+j,i) x^i y^j. For every integer n>=1 and 0<=b<=2n,
```
[x^2 y^b](S_(n-1) S_(n+1)-S_n^2) >= 0.
```
It is strictly positive for b>=1. (At b=0,n=1 equality; for b=0 use the ordinary Narayana theorem.) By symmetry, the same holds with x and y exchanged. Thus every bivariate coefficient with smaller exponent <=2 is nonnegative, with no bound on the other exponent or n. By the preceding singleton theorem, these strips lift to arbitrary extra singleton colours.

**Theorem 2.** The corresponding unrestricted-colour generalization for exponent m=2 is FALSE: at central n=3, with d colours all having total exponent 2, the difference coefficient is strictly negative iff d>=27, and strictly positive for 1<=d<=26. No minimal dimension among *all mixed profiles* is asserted. In particular any proposed theorem lifting arbitrary positive core coefficients by adding exponent-two colours must fail. This is not a counterexample to the original two-colour statement.

## 1. Conditional beta polynomial and a common symmetric law

Use the notation W_b(j),X_b(j),Z=b-2j from the preceding paper, here m=2. For a=2 define
```
F_2(t)=sum_i W_2(i) C(2,i)t^i(1-t)^(2-i),
G_2(t)=sum_i X_2(i) C(2,i)t^i(1-t)^(2-i).
```
With v=1-2t, direct expansion gives F_2(t)=F-Qv^2, G_2(t)=G+Lv-Rv^2, where
```
F=n^2(5n^2-2n+1)/8,              Q=n^2(n+1)(3n-1)/8,
G=(5n^4-2n^3-n^2-6n+6)/8,       L=(2n-1)(n^2-n+1)/2,
R=(n^2+2n-2)(3n^2-4n-1)/8.
```
For a fixed j, the shuffle kernel summed over the exponent-two coordinate equals ((b+2)(b+3)/2) times the expectation of the relevant F_2 or G_2 under T~Beta(j+1,b-j+1). The beta mean identities are E v=Z/(b+2), E v^2=(Z^2+b+2)/((b+2)(b+3)). Thus, writing D=(b+2)(b+3), the exact bivariate difference is
```
1/2 sum_j [X_b(j)(DG+L(b+3)Z-R(Z^2+b+2))
           -W_b(j)(DF-Q(Z^2+b+2))].                (1)
```

Let A=n+1,k=b/2,h=A-k and introduce the symmetric probability law with unnormalized weights U(j)=[C(A,j)C(A,b-j)]^2. The binomial identities, including zero endpoints, are
```
W_b(j)=U(j)(h^2-Z^2/4)^2/A^4,
X_b(j)=U(j)[(h+Z/2)(h-1+Z/2)]^2/(A^2 n^2).
```
Consequently the sign in (1) is the sign of E P(Z), for
```
P(z)=A^2[(h+z/2)(h-1+z/2)]^2
             [DG+L(b+3)z-R(z^2+b+2)]
     -n^2(h^2-z^2/4)^2[DF-Q(z^2+b+2)].
```
The exact factor is (1) = sum U * E P(Z)/(2 A^4 n^2). Symmetrize P to its even part; it has degree at most six.

## 2. Two exact moment equations and one Hankel obstruction

Let t=E Z^2, M4=E Z^4, M6=E Z^6. The symmetric squared hypergeometric law U has detailed balance for transitions z->z+2 with rate d(z)=(k-z/2)^2(h-z/2)^2 and z->z-2 with rate p(z)=d(-z). This follows by cancellation of neighbouring binomial weights. The outward rate is zero at each actual support endpoint, including truncated support b>A.

For j=1,2 define
```
J_j(z)=d(z)[(z+2)^(2j)-z^(2j)]
       +p(z)[(z-2)^(2j)-z^(2j)].
```
By stationarity E J_j(Z)=0. The polynomial J_1 is even of degree four with top coefficient -(4n+3)/2, and J_2 is even of degree six with top coefficient -(4n+1). These two equations determine M4 and M6 as affine rational functions M4(t), M6(t) of the single variance t. Explicitly, with J_{j,r} denoting the coefficient of z^r,
```
M4(t)=-(J_1,0+J_1,2 t)/J_1,4,
M6(t)=-(J_2,0+J_2,2 t+J_2,4 M4(t))/J_2,6.
```
Their denominators are positive multiples of 4n+3 and 4n+1.

For the true variance t>=0, Cauchy-Schwarz for Z and Z^3 requires
```
t M6(t)-M4(t)^2 >= 0.                              (2)
```
This elementary moment constraint is substantially sharper here than a generic variance estimate. It is the only inequality concerning the base law needed below.

## 3. Uniform exact polynomial certificate, no finite n cutoff

Define integer polynomials C0(n,b),C1(n,b) by
```
C0+C1 t = 16(4n+1)(4n+3)/A *
           (P_0+P_2 t+P_4 M4(t)+P_6 M6(t)).
```
Define h0,h1,h2 by
```
h0+h1 t+h2 t^2=(4n+1)(4n+3)^2 [t M6(t)-M4(t)^2].
```
The rational expressions cancel to polynomials, as checked by exact expansion. The scaling factors are strictly positive. To prove C0+C1 t>0 it suffices to establish the four polynomial inequalities
```
C1>0,
Qcert=-(h2 C0^2 - h1 C0 C1 + h0 C1^2)>0,
Dcert=h1 C1-2 h2 C0>0,
-h2>0.                                             (3)
```
Indeed, set t0=-C0/C1. If t0<0, t>=0 immediately gives the result. Otherwise h(t0)=-Qcert/C1^2<0 and h'(t0)=Dcert/C1>0. Since h is concave, h' is decreasing and h(t)<=h(t0)<0 on 0<=t<=t0, contradicting (2). Therefore t>t0.

The following exact coefficient certificate proves (3) on the *entire* integer domain n>=2, 2<=b<=2n. It uses three polynomial substitutions covering it:
- lower half: b=x+2, n=x+y+2;
- upper half excluding top: b=x+2y+1, n=x+y+1 (x=2n-b-1>=0,y=b-n>=0);
- top deficit zero: b=2y+4,n=y+2.

All variables x,y are nonnegative integers. Each of the four expanded polynomials has only strictly positive nonzero coefficients and positive constant term. In order C1,Qcert,Dcert,-h2, their nonzero term counts are
```
               lower    upper    top
C1               77       75     10
Qcert           475      451     22
Dcert           200      195     15
-h2              27       27      6
```
The [standalone exact certificate](../sims/double-sum-strip-two-agent16.py) derives all four polynomials from the displayed formulas, verifies affine cancellation and moment identities, and expands the substitutions with integer binomial convolution (no floating-point sign tests). All checks passed locally. It independently compares the precise scaling of (1) with direct bivariate convolution for n=2..15 and every b=2..2n. No extrapolation from these finite examples is used. The cases b=0,1 are covered by the Narayana and singleton results. For n=1,b=2 the direct difference is 2. This completes Theorem 1.

## 4. A general fixed-exponent method

For any fixed first exponent a, conditional shuffle sums are polynomials of degree at most a in Z. Multiplying by the common-reference factors in section 1 and symmetrizing yields an even polynomial of degree at most a+4. The same generator J_j for general j>=1 has top coefficient -j(4n+5-2j)/2 at z^(2j+2), nonzero in the feasible domain a<=2n for all j needed. Indeed d-p=-2A z(kh+z^2/4) and d+p=2[(kh+z^2/4)^2+A^2 z^2/4]; only the first two binomial increments contribute at top degree. All higher even moments therefore reduce to affine functions of the variance. The exact bivariate coefficient sign reduces to a single affine inequality in t even for arbitrary fixed a. A potentially systematic route is to use higher Hankel and support constraints on these moments. This observation does not yet prove the unrestricted bivariate conjecture.

## 5. Sharp repeated-exponent colour obstruction

For d colours all with exponent 2 at n=3, the exact beta integral from the preceding paper makes the coefficient sign equal to that of integral_0^1 (G_2(t)^d-F_2(t)^d)dt. Here explicitly
```
F_2(t)=9+144t-144t^2=45-144(t-1/2)^2,
G_2(t)=36+56t-91t^2=580/13-91(t-4/13)^2.
```
Thus the shifted maximum is strictly smaller, by ratio 116/117. The exact integral for each positive integer d is a rational number obtained by polynomial multiplication and integration of monomials. The companion checker verifies positive difference for every 1<=d<=26 and negative for d=27.

To extend the negative result rigorously to all d>=27, let B_d=integral_-1^1 (1-u^2)^d du, c_F=sqrt(45/144), c_G=sqrt((580/13)/91). Completing the squares gives
```
int_0^1 G_2(t)^d dt <= (580/13)^d c_G B_d,
int_0^1 F_2(t)^d dt >= 45^d c_F B_d [1-(4/15)^d].
```
For the latter bound the retained u interval is [-2/sqrt(5),2/sqrt(5)]. Its omitted tails have total length <1 and integrand <=(1/5)^d; meanwhile B_d>=integral_-1/2^1/2 (3/4)^d du=(3/4)^d. Both original profiles are positive on [0,1], which lies inside the nonnegative quadratic support. Therefore the squared ratio of the two integrals is at most
```
(1856/1183) (116/117)^(2d) / [1-(4/15)^d]^2.
```
This is decreasing in d, and at d=27 strictly below one by the exact rational inequality checked in the companion script. This proves Theorem 2 for every d, not only finitely many dimensions.

## Status

Both analytic partial results and the exact polynomial certificate await independent review. The multicolour obstruction limits the scope of any future lifting proof. Sun's two original diagonal double-sum conjectures remain open; no new verified original count. The moment reduction offers a concrete new approach to higher exponent strips and ultimately the two-large-coordinate comparison.
