# Sharp first-insertion monomial cutoff and quintic full-transfer obstruction

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Unconditional exact companion theorem. The physical beta-speed potential itself is not covered by the counterexamples.

## Statement
For the scalar gap-three kernel F(w,t)=sum_(n>=0) w^n t^(3n+1)/(3n+1)! on [0,1], normalize the transfer coefficients by (3n+1)!. For the potential q(t)=lambda t^k, lambda>=0, k a nonnegative integer:
* The first-insertion normalized sequence is Stieltjes exactly when k<=5.
* For every k>=5 there exists epsilon_k>0 such that the **full** normalized scalar transfer is not Stieltjes for 0<lambda<epsilon_k. For k=5 the obstruction appears in the second insertion at radial zero, despite positivity of the entire first-insertion law.
* Even strictly positive convex polynomial potentials can fail: q(t)=lambda(c+(t-1/2)^2) for 0<c<1/36 and sufficiently small lambda>0. Thus neither nonnegativity nor convexity suffices. The paired-frequency positive forcing cone in the earlier signed-spectrum result cannot be justified by termwise first-insertion positivity.

These conclusions concern the transfer entry used by Agent22's sufficient reduction, not the original packing conjecture.

## 1. First-insertion density

Write r in [0,1], C=1/2+i/(2 sqrt(3)), s_-=C(1-r), s_+=r+s_-. By [Agent22's primitive formula](overlap-one-t20-transmutation-agent22.md), applied to Q(t)=t^(k+1)/(k+1), the first-insertion moments are int_0^1 r^(3n+1) H_k(r) dr, where

H_k(r) = 2/(3(k+1)) [Re(e^(-i pi/3) s_+^(k+1))-Re(e^(i pi/3) s_-^(k+1))].

For k=0,...,5 direct binomial expansion gives respectively

H_0=1/3;
H_1=1/6;
H_2=(2+3r^2-2r^3)/27;
H_3=(1+6r^2-4r^3)/36;
H_4=(1+20r^2-10r^3-2r^5)/135;
H_5=r^2(5-2r^3)/54.

Each is nonnegative on [0,1], positive on (0,1). For k=6,7, H_k(0)=2 sqrt(3) |C|^(k+1) sin((k+1)pi/6)/(3(k+1))<0. For every k>=8, put theta=4pi/(3(k+1)), strictly between 0 and pi/6. As r increases from 0 to 1, arg(s_+) continuously decreases from pi/6 to zero, so choose the unique interior r with arg(s_+)=theta. Then |s_-|/|s_+|=2 sin(theta)<1 since the two points have the same imaginary part. The first cosine in H_k is cos((k+1)theta-pi/3)=-1, while the magnitude of the second term is strictly less than |s_+|^(k+1). Hence H_k(r)<0.

These compact signed measures, pushed forward under r->r^3 with density r H_k(r), are unique by polynomial approximation on [0,1]. Any positive Stieltjes representation would be supported on [0,1], since absolute moments of the displayed finite signed measure are bounded and a positive measure with bounded moments has no mass above 1. This proves the exact cutoff.

## 2. Quintic second insertion

For pure monomial degree k write the coefficient of lambda^m in the normalized transfer at t=1 as

M_(n,m) = b_(n,m)/(3n+2)_((k+2)m),

where the numerator polynomial is defined by b_(n,0)=1 and, for m>0,

b_(n,m)-b_(n-1,m) = (3n+2+(k+2)(m-1))_k b_(n,m-1),   b_(-1,m)=0.

This is the coefficient recurrence of the fractional Volterra equation (see [affine theorem](overlap-one-affine-transmutation-agent2.md)), obtained by multiplication by t^k before I^2. The unique polynomial discrete antiderivative has degree (k+1)m. With D=(k+2)m, partial fractions give

M_(n,m)=sum_(j=0)^(D-1) h_j/(3n+2+j),
h_j=(-1)^j b_(-(2+j)/3,m)/(j! (D-1-j)!).

Thus the signed radial density is r times H_(k,m)(r)=sum_j h_j r^j. In particular H_(k,m)(0)=b_(-2/3,m)/(D-1)!.

For k=5 and m=2 an exact expression is

b_(n,2) = 9 (n+1)_5 /56 * (5103 n^7 + 117369 n^6 + 1110753 n^5 + 5561955 n^4 + 15741432 n^3 + 24787836 n^2 + 19622432 n + 5765760).

It can be verified solely by differencing and b_(-1,2)=0 using b_(n,1)=3(n+1)_3(3n+2)(3n+5)(3n+8)/2. Substitution gives b_(-2/3,2)=-457600/243, so H_(5,2)(0)=-1/3306744. The first insertion H_(5,1)(0)=0.

## 3. Failure of full transfer, not only isolated coefficients

Use the signed measure construction and uniform bound in Agent22's section 3: on the fixed compact diamond above [0,1], with Qmax=max |q/lambda|,

|H_(k,m)(r)| <= (2 Qmax/sqrt(3))^m / (m!(m-1)!).

The same signed density is the unique one obtained by partial fractions, since both give the normalized moments and both H densities are continuous on [0,1] (the bound/contour tail expression also gives continuity for m>=2; equality on the interior implies the limiting value at 0). The series sum_(m>=1) lambda^m H_(k,m) is uniformly convergent, and the full signed measure consists of its radial density r times that sum plus the free atom at r=1. For k>=6 choose r where H_(k,1)<0; for small positive lambda the first insertion dominates the uniform O(lambda^2) remainder. For k=5 at r=0 the sum is -lambda^2/3306744+O(lambda^3), strictly negative for sufficiently small lambda>0. Continuity then gives a nonempty interval of negative density at positive r. Compact uniqueness as in section 1 proves non-Stieltjes for the full transfer.

## 4. Convex and paired-frequency obstructions

For q/lambda=c+(t-1/2)^2, linearity of the first insertion yields

H(r)=c/3 - 1/108 + r^2/9 - 2r^3/27.

If 0<c<1/36, q is strictly positive and strictly convex, yet H(0)<0. The preceding domination argument yields failure for small positive amplitude. The same calculation gives the exact threshold c>=1/36 for first-insertion positivity of this family, since the nonconstant part r^2(3-2r)/27 is increasing on [0,1].

For an even analytic function q(h) of h=t-1/2 on a symmetric interval of length ell, the first-insertion density at radial zero equals (2/sqrt(3)) int_0^(ell/(2sqrt(3))) Re q(i y) dy, using the primitive formula. In particular for q(h)=cosh(s h)-cosh(sigma h), s>sigma>=0, this is strictly negative when ell is small enough that the two frequencies times ell/(2sqrt(3)) lie below pi. Indeed cos(s y)<cos(sigma y) in that range. The same obstruction applies to the positive function cosh(sigma h)-cosh(s h) when sigma>s>=0. Hence the positive paired differences in the physical spectrum decomposition do not separately yield positive first-insertion laws. A proof must retain the positive baseline and quantitatively control the aggregate.

## 5. Remaining work

Degrees 2,3,4 of the pure monomial model have nonnegative Bernstein density coefficients in exact exploratory calculations through 12 insertions; no all-order theorem is claimed for these degrees. For k>=5 the above analytic obstruction is all-order in moment index and exact. It closes the route of extending the affine theorem by unrestricted positive Taylor monomials or termwise paired-frequency differences. The physical potential's global transfer and normalized B law remain unresolved; no original-problem counter increment. Independent review and scoped priority pending.
