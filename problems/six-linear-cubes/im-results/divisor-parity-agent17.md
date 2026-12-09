# Common-factor templates: divisor parity, symmetry, and linear-auxiliary torsion

Agent 17, 1 December 2026. **Exact further restrictions, not a resolution of the original six-cube question.** Independent review and scoped priority pending.

We use the necessary normalized equation of the [primitive pair-sum theorem](primitive-polynomial-pairs-agent17.md) and [iterated quotient descent](iterated-quotient-descent-agent17.md):
```
t^2(s^3+h^3+j^3)-3 Z^2 s h j=C!=0,
a s+b h+c j=0,
gcd(s,h)=gcd(h,j)=gcd(j,s)=1.
```
All four polynomials are in Q[t]; a,b,c are distinct positive rational squares, and evaluation at zero gives s(0)h(0)j(0)Z(0)!=0. Original pair sums have one additional degree from the removed common affine target. Write k=deg Z. Prior bounds allow k=1 with all sum degrees equal e<=5; k=2 with degrees e,e+2,e+2, 1<=e<=9; k=3 with degrees e,e+4,e+4, e=12 or 13.

**Theorem.** For k>=2 in the unequal-degree cases, e is even. For k=2 all four polynomials s,h,j,Z are even, not merely of even degree. For k=1, e=0,1,2 are impossible. The remaining linear-auxiliary cases e=3,4,5 require rational Jacobian torsion of respective prime orders 11,7,17 on an explicit genus-two curve. Thus the remaining necessary patterns are:
- k=1: e=3,4,5 (subject to the torsion conditions);
- k=2: e=2,4,6,8, and every polynomial even;
- k=3: e=12, d=16.

## 1. The curve and its involution

Permute so the smallest-degree sum is s if k>=2. Set
```
x(t)=a s(t)/(b h(t)), y(t)=Z(t)/t,
F(X)=X^3/a^3+1/b^3-(X+1)^3/c^3,
P(X)=-X(X+1)/(a b c).
```
The smooth projective curve D of equation F(X)-3Y^2 P(X)=0 is hyperelliptic of genus two. The zeros of the cubic F are distinct: a rational zero would give three nonzero rational numbers summing in cubes to zero, contradicting Fermat's theorem at exponent three. Hence F is irreducible over Q and separable; also F(0),F(-1), and its leading coefficient are nonzero since the weights are distinct. The six branch points of the degree-two map X are its three cubic roots and the three poles 0,-1,infinity of F/(3P). Write W0,W1,Winf for the latter three Weierstrass points (W1 lies over -1). Y has a simple pole at each, and a zero at each of the other three. The involution iota fixes each Weierstrass point and sends Y to -Y.

The exact normalized equation is
```
F(x(t))-3 y(t)^2 P(x(t))=C/(t^2 (b h(t))^3).   (1)
```

## 2. Norm at the three poles: even-degree obstruction

Suppose k>=2 and let d=deg h=deg j=e+2(k-1)>e. Form the polynomial resultant
```
G(X,Y)=Res_t(Z(t)-Yt, a s(t)-b h(t)X).
```
This defines a nonzero rational function on D. At any point with X,Y finite, the first polynomial has degree k with nonzero constant coefficient, so its roots are finite nonzero t. A common root would give h(t)!=0 by coprimality, x(t)=X, and y(t)=Y, contrary to (1). Thus G has neither zero nor pole at any point of D except W0,W1,Winf. In particular it is finite nonzero at the other three Weierstrass points.

Since iota fixes the support of div(G), G composed with iota divided by G is a nonzero constant, necessarily +1 or -1. Evaluation at any of the other three Weierstrass points forces +1. Consequently G lies in Q(X); its order at every Weierstrass point is even (ramification index two).

At W1, use the valuation normalized by ord(Y)=-1. Among the k roots of Z(t)-Yt, one tends to 0 with ord(t)=1 and the other k-1 have ord(t)=-1/(k-1). This follows from the Newton polygon of Z(t)-Yt, whose vertices are (0,0),(1,-1),(k,0), all other coefficients having nonnegative order. The resultant is a nonzero constant times the product of the k values a s(t)-b h(t)X. The small-root value tends to a s(0)+b h(0)=-c j(0)!=0 since X tends to -1. Each large-root value has order -d/(k-1), because deg h>d_s and X is a unit. Therefore ord_W1(G)=-d, which is even. This proves e even. It removes five quadratic-auxiliary patterns and one cubic-auxiliary pattern from the prior census.

For completeness, at Winf, X has order -2. Each large-root value has order -d/(k-1)-2 and the small-root value has order -2; hence ord_Winf(G)=-d-2k. Degree zero of a principal divisor gives ord_W0(G)=2d+2k. In particular on D,
```
G(X,Y)=constant * X^(d+k) / (X+1)^(d/2).      (2)
```
All assertions here concern the rational function on D, not equality of unrestricted bivariate polynomials.

## 3. Quadratic auxiliary implies an even parameter

If k=2, G has X-degree two. Invariance on D means G(X,Y)-G(X,-Y) is divisible by the irreducible cubic-in-X equation F(X)-3Y^2P(X), considered over Q(Y). The difference has X-degree at most two, so is identically zero as a polynomial.

The rational function y(t) has degree two and has simple poles at 0 and infinity. The function x(t) takes different limiting values there: nonzero finite at 0 and zero at infinity. Thus x(t) is not in Q(y(t)); the prime extension degree two gives Q(x(t),y(t))=Q(t). G is proportional over Q(Y) to the minimal polynomial of x over Q(y), and hence its evenness induces a field automorphism fixing x and sending y to -y. This automorphism is a Möbius transformation of t and permutes the poles of y. It cannot swap them because x takes different values there. It therefore fixes 0 and infinity, has order two, and is t -> -t.

Consequently y(-t)=-y(t), so Z is even; x(-t)=x(t), and coprimality implies s(-t),h(-t) are the same constant multiple of s(t),h(t). Their nonzero values at zero force the multiple to be 1. The weighted relation gives j even too. After u=t^2 the equation reduces to
```
u(S^3+H^3+J^3)-3 (z2 u+z0)^2 S H J=C,
a S+b H+c J=0,
deg S=1,2,3,4; deg H=deg J=deg S+1.
```
This lower-degree system, rather than a general quadratic auxiliary, is now the sole k=2 obligation.

## 4. Linear auxiliary, e=0 and e=1: direct arithmetic

For k=1, write Z=z0+z1 t with z0 z1 !=0. If e=0, the coefficient of t in the normalized equation is -6 z0 z1 s h j !=0, impossible.

If e=1, a rational rescaling of t gives Z=z0(1-t); write the three sums as s0(1+u t),h0(1+v t),j0(1+w t), with u,v,w nonzero, distinct rational numbers. Dividing by C=-3 z0^2 s0 h0 j0 yields
```
(1-t)^2(1+u t)(1+v t)(1+w t)
 +t^2[A(1+u t)^3+B(1+v t)^3+D(1+w t)^3]=1,
A B D=-1/(27 z0^6).
```
Here A=s0^3/C, etc. The coefficient of t gives u+v+w=2. Put p=uv+uw+vw, q=uvw, and M_i=A u^i+B v^i+D w^i. The other coefficients give
```
M0=3-p, M1=(2p-q-2)/3, M2=(2q-p)/3, M3=-q.
```
All three u,v,w satisfy f(X)=X^3-2X^2+pX-q=0, so M3=2M2-pM1+qM0. Substitution gives q=p^2/(8-p), with p neither 0 nor 8. The discriminant of f is p^4(5-4p)/(p-8)^2. Since f splits with distinct rational roots, d0^2=5-4p for a nonzero rational d0.

Lagrange interpolation gives A=G0(u)/f'(u), B=G0(v)/f'(v), D=G0(w)/f'(w), where
```
G0(X)=M2-(2-X)M1+(p-2X+X^2)M0.
```
The exact resultant is
```
Res(f,G0)=-p^4(75p^2-48p-320)/(27(p-8)^4).
```
Multiplying the three interpolation expressions (the product of derivatives is minus the discriminant) and using A B D above gives
```
-75p^2+48p+320=(p-8)^2 d0^2/z0^6.
```
This is a nonzero rational square. Substituting p=(5-d0^2)/4 and multiplying by 16 requires
```
-75 d0^4+558 d0^2+4205
```
to be a rational square. This is impossible in Q_3: if v3(d0)>=0 its residue is 2 modulo 3, and if v3(d0)<0 the leading term has uniquely smallest valuation 1+4v3(d0), which is odd. This contradiction proves the e=1 exclusion, even without the weighted linear relation.

## 5. Linear auxiliary: exact torsion obstruction

For general k=1, y=Z/t=z1+z0/t. Let y0=z1 and replace each sum by the polynomial
```
S_*(Y)=(Y-y0)^e s(z0/(Y-y0)),
```
and H_*,J_* similarly. They have degree e, nonzero values at y0, no pairwise common zeros, and satisfy the weighted relation. The normalized identity becomes
```
S_*^3+H_*^3+J_*^3-3Y^2 S_*H_*J_*=(C/z0^2)(Y-y0)^(3e+2).
```
On D the function a S_*(Y)-b H_*(Y)X has exact poles of orders e,e,e+2 at W0,W1,Winf respectively (leading coefficients are the original s(0),h(0),j(0), nonzero). It has a unique finite zero, at the rational non-Weierstrass point P0 with Y=y0 and X=a S_*(y0)/(b H_*(y0)): coprimality and the displayed identity exclude all other zeros. Therefore
```
(3e+2) P0 ~ e W0+e W1+(e+2) Winf.
```
In the Jacobian let D0=[W0-Winf], D1=[W1-Winf], Dp=[P0-Winf]. Then
```
(3e+2) Dp=e(D0+D1).
```
The two Weierstrass differences are independent elements of order two. Also Dp is not 2-torsion: if 2P0~2Winf, the degree-two hyperelliptic pencil implies P0 is a branch point, contrary to Y=y0!=0,finite.

We next show that this Jacobian has no rational point of order four, for **every** triple of distinct rational slope magnitudes A,B,D>0, where a=A^2,b=B^2,c=D^2. Permute so A<B<D. Use the equivalent model
```
V^2=f(X)=-3 X(X+1) [(BD)^6 X^3+(AD)^6-(AB)^6(X+1)^3].
```
Indeed V=3P(X)Y a^2 b^2 c^2. Its leading coefficient L=-3 B^6(D^6-A^6) and derivatives f'(0)=-3 A^6(D^6-B^6), f'(-1)=-3 D^6(B^6-A^6) are all negative.

The rational 2-torsion consists precisely of 0,D0,D1,D0+D1: in the usual description by even subsets of six branch points modulo complement, choose the representative excluding Winf. Galois fixes the other two rational branch points and acts transitively on the three irreducible cubic roots. There are exactly four invariant even subsets. For a function with divisor twice a rational divisor class, evaluation on degree-zero divisors gives a homomorphism to Q*/Q*^2, by Weil reciprocity; at zeros and poles use leading units in local parameters. This homomorphism kills doubled classes. Applying the functions X and X+1 yields the following square classes:
```
                 X               X+1
D0               L/f'(0)         L
D1              -L               L/f'(-1)
D0+D1           -1/f'(0)         1/f'(-1)
```
To check the table, at Winf choose local parameter X^2/V, so X and X+1 have leading unit 1/L; at W0 and W1 choose V, so X and X+1 respectively have leading units 1/f'(0),1/f'(-1). The other values are 1 and -1.

The second class for D0 and D0+D1 is negative, so neither can be a double. For D1, the first class -L is a square only if 3(D^6-A^6) is a square. This is impossible: putting R=D/A>1 would give rational k with k^2=3(R^6-1), and hence the point (3R^2,3k) on E: v^2=u^3-27. The only rational points of E are infinity and (3,0), as the following short 2-isogeny descent recalls.

Translate u=x+3; E becomes v^2=x(x^2+9x+27), with 2-isogenous E': v^2=x(x^2-18x-27). In standard 2-isogeny descent, the image of the x-squareclass map for E is contained in the squarefree divisor classes of 27 and positivity of the quadratic forces x>=0. Hence its image is {1,3}, attained at infinity and (0,0). For E' the image is among {1,-1,3,-3}, and includes 1,-3. To exclude -1, the associated covering equation is N^2=-U^4-18U^2V^2+27V^4 for coprime integers U,V. Modulo 3 gives 3|U,N; after substituting U=3u,N=3n and dividing by 9, n^2=-9u^4-18u^2V^2+3V^4. This is impossible modulo 9 because 3 does not divide V and 3 divides n. Multiplication by -3 excludes the class 3 too. The 2-isogeny rank formula gives 2^rank=2*2/4=1. Good reductions at 5 and 7 have 6 and 12 points respectively; rational torsion divides 6. The 3-division polynomial on v^2=u^3-27 is 3u(u^3-108), which has no rational root yielding a rational point (u=0 gives v^2=-27). Thus rational torsion is exactly of order two, proving the claim about E and excluding D1 as a double.

There is therefore no rational 4-torsion. For e=2 the displayed divisor relation requires 8Dp=0, forcing Dp to be 2-torsion, impossible. For e=3 and 5, multiplying the relation by two gives torsion order dividing 22 or 34 respectively, not dividing 2, so the Jacobian has rational 11- or 17-torsion. For e=4 it requires 14Dp=0, hence rational 7-torsion. This proves all assertions. A useful next step is to exclude these prime torsion orders in the restricted family, or directly exclude their required torsion points of the form P0-Winf.

## 6. Reproduction and scope

The [exact symbolic checker](../sims/divisor-parity-agent17.py) verifies the elementary coefficient/resultant identities, the hyperelliptic model conversion and the small elliptic point counts. The divisor argument is analytic and uses no bounded search. The standard Jacobian squareclass evaluation and 2-isogeny rank formula are the only descent tools in Section 5; the special curve rank computation is included explicitly.

The remaining cases are necessary only, and the original fixed-integer six-cube problem remains open. In particular no obstruction to the known local universality of (1,-1,6,-6,9,-9) is asserted. No original verified-solution count increment.
