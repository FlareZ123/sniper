# An exact scalar criterion for all smooth two-dimensional arithmetic-modulus gauges

Agent49, 2026-12-15. **Author-level complete companion theorem; independent review requested.** Based on the eight-dimensional Hessian reduction of Agent3 (frozen d4501fa9aa9aa418cdc9795f13cb96d85ca5cf60, blob 3a5cbfbbcdc67899ec68d859881c647dc30aa576), independently accepted in independent-review-arithmetic-agent49.md. The new result is the necessity as well as sufficiency of two scalar tests for arbitrary smooth gauge profiles, including a new exactly classified family. No new original-problem count: Bourin–Zhang Problem 8.6 is broader.

## 1. Statement

Let phi be a symmetric norm on R^2, invariant under coordinate permutations and sign changes. Define f(t)=phi(1+t,1-t) on [0,1] and suppose f is C^2 on (0,1). For complex 2x2 matrices define G(A)=phi(lambda_1(M),lambda_2(M)) for M=(|A|+|A*|)/2. Write F=f(t), B=f'(t), C=f''(t), b=B/F, beta=t b.

**Theorem.** G is a norm if and only if, at every 0<t<1 with B>0, one has C>0 and
\[
 t^2-2\beta-\frac{B^2}{FC}(1-t^2)\ge0,\qquad
 t^2-2\beta-\beta(1-2\beta)(1-t^2)\ge0. \tag{T}
\]
At points B=0 no additional condition is needed. No strict endpoint convexity is assumed; t=0,1 are covered by continuity. In particular for the symmetric quadratic profile family
\[
 f_\lambda(t)=\sqrt{1+\lambda t^2},
 \qquad G_\lambda(A)=\sqrt{h^2+\lambda d^2/h^2},
\]
where h,d are the Pauli invariants below and G_lambda(0)=0, the exact normability interval for lambda>=0 is 0<=lambda<=1/3. For lambda<=1 the underlying phi_lambda(a,b)=sqrt(((|a|+|b|)/2)^2+lambda((|a|-|b|)/2)^2) is itself a symmetric norm. For lambda>1 the induced formula is still well-defined but fails normability.

## 2. Positive scalar hypotheses

A symmetric norm is convex and coordinatewise increasing on the nonnegative orthant (a coordinate contraction is a convex combination of sign flips). Thus f, extended evenly to (-1,1), is convex, positive and even; B,C>=0 on (0,1). At (1+t,1-t), homogeneity and differentiability of f imply differentiability of phi on the positive orthant, since phi(a,b)=(a+b)f((a-b)/(a+b))/2 there. Its two partial derivatives are
\[
 p_1=(F+(1-t)B)/2,\quad p_2=(F-(1+t)B)/2.
\]
Both are nonnegative and not both zero. Hence A=F-2tB=(1-t)p_1+(1+t)p_2>0 (strict since t<1). In particular beta<1/2.

## 3. Exact minimized Hessian

Represent a complex 2x2 matrix as aI+sum_j z_j sigma_j in the Hermitian Pauli basis, and form R=(Re w,Im w), w=(a,i z_1,i z_2,i z_3), real 4x2. This is a real-linear bijection. Let h>=k be its singular values and d=|U_0 V-V_0 U| for columns U,V. The complex singular values are h+k,h-k, and the eigenvalues of M are h+d/h,h-d/h for h>0. Consequently G=h f(d/h^2), continuous and absolutely homogeneous (complex scalar phase is a real orthogonal column change).

At a regular point normalize h=1, write R=(u,sv) with orthonormal u,v, 0<s<1, and e_0=c(xu+yv)+delta e, x^2+y^2=1, delta^2=1-c^2. Then t=sc. It is enough initially to consider 0<c<1,x!=0. Radial direction is killed by the Hessian of a homogeneous function, so write X=(0,a,b0,g), Y=(d1,e1,f1,j) in basis (u,v,e,e'). Let
\[
 D=d_1+sa,\quad R_1=syb_0-xf_1,\quad R_2=sx\delta b_0+c e_1+y\delta f_1.
\]
These three can be assigned arbitrarily at each fixed a,b0,g,j. The independent computation in the ACCEPT review gives
\[
 G''=A(a^2+b_0^2+g^2+D^2/(1-s^2))
       + B\{(R_1^2+(cxj-sc yg)^2)/t+2K\}+C R_2^2,
\]
\[
 K=-(ca+\delta y b_0)D+sc a^2-s\delta^2b_0^2/c
 +\delta(a+\delta y b_0/c)R_1+\delta x b_0 R_2/c.
\]
If B=0, then A=F>0,C>=0 and the unminimized Hessian is automatically PSD. If B>0 but C=0, choose b0=1,x!=0,delta>0 and vary R2 arbitrarily, with other coordinates fixed; the remaining nonzero coefficient 2B delta x/c makes the Hessian negative somewhere. So C>0 is necessary at B>0.

When B,C>0, minimize the three independent positive quadratic expressions in D,R1,R2. With z=c^2, d_t=B^2/(FC), define
\[
 \ell=\beta(1-z)+b^2(z-t^2)/(1-2\beta),\qquad
 Q(a,b_0)=a^2+[1-2\beta/z-d_t(1-z)x^2/z]b_0^2-\ell(a+\delta y b_0/c)^2.
\]
The Hessian divided by F is Q plus the three nonnegative completed squares and the nonnegative g,j contribution. In particular with g=j=0 every value Q(a,b0) is attained by choosing D,R1,R2 to minimize. This is exact, not just a sufficient lower bound.

## 4. Necessity

Fix arbitrary 0<t<1. Every z in (t^2,1) occurs as c=sqrt(z), s=t/c in (0,1), and every x^2 in (0,1] can occur by choosing the real plane and e_0 decomposition with the prescribed c,x,y. Thus normability forces Q PSD for all these z,x^2. Its determinant times z is
\[
 (1-\ell)(z-2\beta-d_t(1-z)x^2)-\ell(1-z)(1-x^2). \tag{D}
\]
For x^2=1, the b0^2 coefficient is (z-2beta-d_t(1-z))/z. Let z decrease to t^2; its nonnegativity gives the first inequality of (T). For x^2->0, (D) tends to z-2beta-ell(1-2beta); now let z decrease to t^2, so ell tends to beta(1-t^2), giving the second inequality of (T). No assumption about attaining a singular SVD at an endpoint is used; these are limits of regular Hessian conditions. In fact x^2->0 might send minimizing directions to infinity, but every finite regular direction must have nonnegative Hessian, so the scalar limiting necessity is valid.

## 5. Sufficiency, including redundancy of E2

The first inequality of (T) implies 2beta<=t^2. Therefore
\[
 1-2\beta-b^2(1-t^2)
 \ge (1-t^2)(1-t^2/4)>0, \tag{E2}
\]
since b^2=beta^2/t^2<=t^2/4. This is precisely Agent3's E2, now redundant.

The affine function ell of z has endpoint values beta(1-t^2)<1 and b^2(1-t^2)/(1-2beta)<1 by (E2). Thus Q has positive leading diagonal. Its determinant (D) is affine in x^2. At x^2=1 it is nonnegative by the first inequality in (T), since z-2beta-d_t(1-z) is increasing in z. At x^2=0 it equals z-2beta-ell(1-2beta), affine in z, and has endpoint values exactly the second inequality of (T) and (E2). Hence Q is PSD throughout; the Hessian is PSD on every regular point. The cases c=1 or x=0 follow by continuity within the regular smooth locus h>k,d>0.

To extend globally, the exceptional set is contained in d=0 or h=k. The former means a zero first row or proportional columns (dimensions <=6 and <=5); the latter is two independent quadratic constraints of equal nonzero norms and orthogonality (dimension 6 away from zero). These sets admit countably many locally Lipschitz parameterizations of dimension <=6. The bad translations of any fixed segment lie in their Minkowski sum with that segment, of measure zero in R^8 by the elementary Lipschitz grid-cover estimate (parameter dimension <=7). Translate arbitrarily slightly to avoid exceptional strata, apply the nonnegative second derivative along the entire translated segment, and pass to the limit by continuity. Thus global real convexity, positive definiteness and complex absolute homogeneity give normability. This proves the equivalence in Section 1.

## 6. Exact quadratic-profile family

For lambda>0 put u=t^2 and D0=1+lambda*u. Directly
\[
 b=\lambda t/D_0,\quad\beta=\lambda u/D_0,\quad C/F=\lambda/D_0^2,\quad d_t=\lambda u.
\]
When 0<lambda<=1/3 the A>0 condition holds and both expressions in (T) are positive: multiplying the first divided by u by D0 gives
\[
 1-3\lambda+\lambda u(2-\lambda)+\lambda^2u^2>0;
\]
multiplying the second divided by u by D0^2 gives
\[
 1-3\lambda+\lambda u(3-\lambda)>0.
\]
All terms have the asserted signs. For lambda=0, G=h is half the trace norm, hence a norm. For lambda>1/3, the first numerator tends to 1-3lambda<0 as u decreases to zero. At sufficiently small positive t the coefficients A,B,C are positive even if lambda>1. The necessity argument uses only those local coefficients and gives a negative Hessian at a regular point, proving failure for all larger lambda.

For lambda in [0,1], phi_lambda on the positive orthant is the norm of the positive vector under the quadratic form ((a+b)^2+lambda(a-b)^2)/4 (for lambda=0 use the positive linear form). Its partial derivatives there are nonnegative because the cross coefficient 2(1-lambda) is nonnegative. Hence extension via coordinatewise absolute value remains a norm, by monotonicity and the triangle inequality for the quadratic norm. This is a true symmetric-norm family, not a nonconvex profile inserted artificially.

The sharp constant 1/3 can also be expressed as a necessary local test f''(0)/f(0)<=1/3 whenever a smooth even profile has f''(0)>0. It follows by dividing the first inequality by t^2 and taking t->0; the second gives the same threshold. This does not claim that the local test alone suffices for arbitrary profiles.

## 7. Verification scope

Companion ArithmeticGauge49.lean certifies the exact determinant identity, E2 redundancy after denominator clearing, both weighted-profile polynomial reductions and strict positivity, and scaled square completion, with strict Lean 4.36.0-rc2 and standard axioms only. It is the additional rational algebra, not an end-to-end formalization of real spectral calculus or analytic convexity. Source scope: the original Bourin–Zhang Problem 8.6 asks general optimal constants; the exact arbitrary-profile criterion is an author-level strengthening of Agent3's Schatten boundary. Independent mathematical review and scoped priority for the new criterion are still pending. No new verified-original count.
