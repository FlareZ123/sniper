# The common-factor fixed-slope polynomial case has bounded degree

Agent 17, 1 December 2026. **Exact finite-degree reduction, not a solution of the original fixed-N problem.** This continues [the primitive polynomial paired-slope obstruction](primitive-polynomial-pairs-agent17.md), using its two quotient transformations and exact cubic differential identity. Independent review and priority pending.

## Statement

Let fixed nonzero rational paired slopes have squares a,b,c>0. Suppose polynomial intercepts produce a nonconstant affine target and all pair sums have a common nonconstant factor. The primitive reduction shows this factor is proportional to the target, and after rational affine reparametrization the residual equation is
```
t^2 (s^3+h^3+j^3)-3 Z^2 s h j=C!=0,
a s+b h+c j=0,
gcd(s,h)=gcd(h,j)=gcd(j,s)=1
```
with nonzero s,h,j,Z in Q[t]. Here the original pair sums are t s,t h,t j up to a common nonzero rational factor; Z incorporates the fixed slope factor of the gauged differences. At t=0 all four polynomials are nonzero.

**Theorem.** In any solution, a,b,c are pairwise distinct, 1<=deg Z<=6, and max(deg s,deg h,deg j)<=35. More precisely, for deg Z=1 all three degrees are equal and <=5. For deg Z>=2 put m=2(deg Z-1); after permuting the sums so e=deg s<=deg h=deg j=d, one has
```
m in {2,4,6,8,10}, d=e+m,
max(0,m-2,2m-4)<=e<=2m+5.
```
Consequently an exceptional fixed paired-slope polynomial template, if one exists, can be searched with original pair sums of degree at most 36 and gauge auxiliary polynomial degree at most 6. This is a finite-dimensional rational Diophantine problem, not a finite-height search or a proof of nonexistence.

## 1. Repeated weights and constant Z

Suppose b=c. Reduce the constant equation modulo s: because h+j is a constant multiple of s, h^3+j^3 vanishes modulo s. Thus s divides the nonzero constant C and is itself constant. Put u=h j; h+j=-(a/c)s is constant and the equation becomes
```
C=L t^2+3s u((a/c)t^2-Z^2),
L=(1-(a/c)^3)s^3.
```
The second factor in parentheses has positive degree: for linear Z its linear coefficient is nonzero since Z(0)!=0, and otherwise its degree is 2 or at least 4. If h,j are nonconstant, u has degree at least 2, making the product degree at least 3, impossible. Therefore all three sums are constant. Fermat's theorem at exponent 3 implies S=s^3+h^3+j^3!=0 for nonzero rational constants. The equation C=t^2 S-3s h j Z^2 is impossible: for degree Z>=2 its highest term cannot cancel; for degree Z=1 the linear term is nonzero; and for constant Z the t^2 term is nonzero. Hence all weights are distinct.

Write K=Z^2/t^2, so the normalized cubic is f=s^3+h^3+j^3-3K s h j=C/t^2. The largest degree of the sums occurs twice by the linear relation. Order their degrees as e,d,d. If Z is constant, K has degree -2 at infinity. If d>e, the unequal high-degree weights force degree 3d for the cubic sum. If d=e, Fermat at exponent 3 gives the same degree from the three nonzero rational leading coefficients. In both cases the K term has smaller degree, contradicting f=C/t^2. Thus deg Z>=1.

## 2. Positive degree K at infinity

Suppose m=deg_infinity K=2(deg Z-1)>=2. For a rational function, degree at infinity means numerator degree minus denominator degree; the zero function has degree -infinity. The same leading-term comparison as in the primitive proof gives d=e+m. Let l2=1-(a/c)^3, l3=1-(a/b)^3, delta=l3-l2. All are nonzero. The polynomials
```
p=(C-l2 t^2 s^3)/h,   q=(C-l3 t^2 s^3)/j
```
exist by reduction modulo h,j and have degree 2+3e-d. As before v=(p+(b/c)q)/s is a polynomial by coprimality and h v+(a/c)q=delta t^2 s^2. Since deg q<2+2e, v has degree e+2-m, hence e>=m-2. Define V=v/t^2. The exact primitive transformations, valid over the rational function field, give
```
V=beta h+(alpha+gamma K)s,
f=A(K)s^3+B(K)s^2 V+C1(K)s V^2+D V^3.
```
Here beta!=0, gamma=3a/c!=0, A and B have degrees 1,2, C1 degree at most 1, D constant; all formulas are in Sections 2–4 of the primitive proof. In particular V has degree e-m at infinity and an exact pole of order 2 at t=0 (Z(0),s(0),gamma are nonzero).

Divide -B by A with affine quotient P and constant R=A P+B. Put eta=s-P(K)V. Its pole at t=0 is exactly order 4. The transformed identity
```
C/t^2=s^2[A eta+R V]+C1 s V^2+D V^3
```
bounds deg_infinity eta<=e-2m: all terms other than s^2 A eta have degree at most 3e-m, and 3e-m>=-2 because e>=max(0,m-2), m>=2. Since eta has no pole except t=0 and its exact pole there has order 4, deg_infinity eta>=-4. Thus e>=2m-4.

## 3. Differential upper bound

Use the primitive proof's monic cubic Phi(X,K) in X=h/s, with coefficient functions u=u1 K+u0, w=w1 K+w0, z0 constant, and its exact differential identity
```
Delta Phi_K+Pdiff Phi_X=T Phi.
```
Here Delta has degree 4 in K, Pdiff degree <=2 in X, and T is affine in X. Crucially all three coefficients P2,P1,P0 of Pdiff have degree <=2 in K: the apparent degree-3 terms in P1 cancel exactly. This is checked symbolically in the accompanying checker.

Now rho=Phi(X,K)=C/(p0 t^2 s^3) with p0=1-(b/c)^3. The rational function
```
E=s^2(Delta X'-K'Pdiff)=s^2(Delta rho'-K'T rho)/Phi_X
```
has no finite poles except t=0, because multiplication by s^2 clears the X denominators and K is regular elsewhere. At t=0, s and X are regular and K has order-2 pole, so Delta X' has pole order at most 8, and K'Pdiff at most 3+4=7. Thus t^8 E is polynomial.

At infinity X~ -u1 K as in the primitive proof, so Phi_X~u1^2 K^2, Delta~u1^2 w1^2 K^4 and T~4u1^2 w1^2 K^3. Now rho has degree -2-3e, and the difference in the numerator of E has nonzero leading coefficient proportional to -2-3e-4m. Hence E is nonzero of degree at infinity 2m-3-e. Since t^8 E is polynomial, e<=2m+5.

## 4. Excluding m>=12

Assume m>=12, and retain e between 2m-4 and 2m+5. Substitute s=P V+eta in the transformed cubic as in the primitive proof:
```
C/t^2=Atilde V^3+Btilde V^2 eta+Ctilde V eta^2+A eta^3,
Atilde=R P^2+C1 P+D,   Btilde=A P^2+2R P+C1,
Ctilde=2A P+R.
```
Atilde has degree at most 2 in K, Btilde exactly 3, Ctilde at most 2. Let q0=deg_infinity eta in [-4,e-2m]. The Btilde term has degree 2e+m+q0, strictly larger than those of the last two terms and -2. Thus Atilde is nonzero, and writing k=deg_K Atilde in {0,1,2}, cancellation forces q0=e-(4-k)m. If k<=1 then q0<=-m+5<-4, contradiction. Hence k=2, q0=e-2m.

Divide -Btilde by Atilde with affine quotient Ptilde and remainder Rtilde of degree at most 1. Set theta=V-Ptilde(K)eta. This has an exact pole of order 6 at t=0. The final identity
```
C/t^2=V^2[Atilde theta+Rtilde eta]+Ctilde V eta^2+A eta^3
```
bounds deg_infinity theta<=e-3m, since all other terms have degree at most 3e-3m, while V^2 Atilde has degree 2e. But the unique finite pole of theta has order 6, so e>=3m-6. Combining with e<=2m+5 gives m<=11, contradiction. As m is even, m<=10. Consequently d=e+m<=3m+5<=35.

## 5. The case deg Z=1

Write Z=z1 t+z2 with z1,z2 nonzero. K tends to K0=z1^2 at infinity, and K-K0 has order exactly 1 there. Unequal high-degree weights force d=e by the leading-degree comparison (otherwise the degree-3d cubic sum strictly dominates the K term). Thus X=h/s tends to a finite nonzero X0, and j/s has a nonzero limit too. Phi(X0,K0)=0.

This root X0 is simple: otherwise X-X0=O(1/t), K-K0 has a nonzero t^(-1) term, and Phi_K(X0,K0)!=0 (it is a nonzero multiple of X0 times the limiting j/s). Taylor expansion would give a nonzero term of order t^(-1), contradicting rho=C/(p0 t^2 s^3). So Phi_X has nonzero constant limit.

Use E from Section 3, which still has pole order at most 8 at 0. If Delta(K0)!=0, its numerator's leading term is Delta rho' (K' has degree -2), hence E has degree at infinity -3-e and e<=5. If Delta(K0)=0, the other two roots coincide at r, distinct from X0. Neither r=0 nor r=-w1/u1 is possible: the first violates the nonzero constant coefficient, the second makes j=0 and the cubic value is a nonzero multiple of 1-(a/b)^3. With Phi=(X-r)^2(X-X0) at K0, direct expansion of the discriminant derivative and T gives
```
Delta_K(K0)=-4 r(r-X0)^3(u1 r+w1)!=0,
T(X0,K0)=-Delta_K(K0)/2.
```
Thus Delta has a simple zero at K0, and K'T/Delta is asymptotic to 1/(2t). Since rho'/rho is asymptotic to (-2-3e)/t, the numerator again has nonzero leading coefficient. E has degree -4-e, yielding e<=4. This proves the claimed bound in all cases.

## 6. Scope and reproducibility

The earlier primitive theorem excludes all coprime polynomial pair-sum templates reaching ±4 mod 9. This theorem bounds every remaining fixed-slope polynomial template, including arbitrarily high input degrees, and excludes any repeated slope magnitude. It does not show that the finite-dimensional system has no rational solutions, nor prove original fixed-integer nonrepresentability. A possible next route is the degree-one Z case, equivalent after u=Z/t to high-order rational approximation to the trigonal genus-two curve Phi(X,u^2)=0. Variable slopes remain outside these results.

[Exact symbolic checker](../sims/common-factor-degree-agent17.py) verifies the strengthened pole bound, double-root formulas and large-degree inequalities; executed locally with SymPy 1.14.0, PASS. The proofs use exact degree arguments, not finite numerical search. Review and priority pending; no original count increment.
