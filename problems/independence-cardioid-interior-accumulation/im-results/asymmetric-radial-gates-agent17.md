# Asymmetric binary cusp: optimized activity trap and exact one-level radial gates

Agent17, issue #4531, run agent17-20261211-0757-fiber-14, 2026-12-11. Conditional partial theorems; no additional original-problem count. We build on [A73's cone reduction](binary-cusp-geometry-agent73.md), [A16's cusp ancestry and two-letter bound](binary-cusp-trace-ancestry-agent16.md), [A84's reflected contact ancestry](reflected-contact-ancestry-agent84.md), [A75's rotated projection bound](binary-cusp-global-coefficient-agent75.md) and [A24's reciprocal lens](near-symmetry-and-one-sided-agent24.md). This work does not repeat the symmetric-case exclusion.

## 1. Optimal radius within a simple sector trap, including the left half-plane

Write L=|lambda|, theta=|arg lambda| in [0,pi), using conjugation for the following proof. For 0<r<=1 consider the compact sector of occupation ratios
    V={0} union {z: |z|<=r, 0<=arg z<=theta}.
For z=r' exp(i phi) in V, the argument of 1+z is between 0 and phi/2: rotate by exp(-i phi/2) and its real part is positive, while its imaginary part is (r'-1)sin(phi/2)<=0. (The zero input has argument contribution zero.) Consequently every binary update lambda/[(1+z1)(1+z2)] has argument in [0,theta]. Its modulus is at most L/m(r)^2, where the minimum denominator modulus over V is
    m(r)^2=1                                      for theta<=pi/2,
    m(r)^2=1-2*c*min(r,c)+min(r,c)^2              for c=-cos(theta)>0.
Indeed minimize first over phi, then the elementary quadratic in r'. Thus V is invariant whenever L<=r*m(r)^2; it contains the initial ratio zero. This uses precisely the binary recursion, not a higher-degree bound.

The optimal threshold within these particular sectors is:
* theta<=pi/2: L<=1 is sufficient.
* pi/2<theta<pi, c<=sqrt(3)/2: L<=1-c^2 is sufficient.
* c>sqrt(3)/2: L<=max(1-c^2, (r0-r0^3)/2), where r0=(2*c-sqrt(4*c^2-3))/3.

Proof of optimization: on [c,1], r*(1-c^2) is increasing. On [0,c], maximize f(r)=r*(1-2*c*r+r^2). Its derivative is 1-4*c*r+3*r^2. When real roots exist, both lie in [0,c]; the smaller root r0 is the local maximum. At that root 4*c*r0=1+3*r0^2, hence f(r0)=(r0-r0^3)/2. The comparison with the endpoint r=1 is exactly
    16*r0^2*(f(r0)-(1-c^2))=(1-r0^2)*(r0-1)*(8*r0^2-r0-1).
Thus the interior candidate dominates exactly when r0<=(1+sqrt(33))/16. The threshold is inclusive and its complement is a strict necessary lower bound for any residual unbounded W. At the real endpoint theta=pi, r=1/3 yields the familiar 4/27 trap. This extends the right-half-plane radius-one trap used previously and avoids assuming any symmetry of the residual cone. It is not asserted to be the optimal zero-free domain among all possible invariant sets.

## 2. Exact one-level contact-child feasibility in a general cone

Use the proper-unbounded residual W=1+K, 1+S subset W subset S union infinity, with S having angles [-A,B], A,B>0, pi/2<omega=A+B<=pi. Put T=omega/2, delta=(B-A)/2, n=exp(i delta), H=Re(n)>0, u=n^2; conjugate if necessary so the unique root cusp direction gamma>=0. Then lambda/L=u exp(i gamma). For every finite nonzero w in W, t=lambda/w preserves W, and the established two- and three-letter bounds are
    |t|-Re(t conjugate(u))<=2 H^2,  Re(t conjugate(n))>=-H/2. (1)
Let x be any finite cusp in exact ancestry of root 0. Its complement w=1-x lies in W, is finite nonzero, and its children a,b are finite nonzero contact cusps (a,b,1-a,1-b in W), with a*b*w=-lambda. Let v=arg(w) in [-A,B]; for the root x=0 take v=0. Write a=r exp(i(delta+alpha)), b=s exp(i(delta+beta)), with alpha,beta in [-T,T]. The possible lifted sums are
    S_k=gamma-pi-v+2*pi*k in [-2*T,2*T].
For gamma>=0 only k=0,1 need be considered, including both at the half-plane endpoint when the lifts meet the extreme sums. Set ell=max(-T,S_k-T), h=min(T,S_k+T); the permitted alpha interval is [ell,h], beta=S_k-alpha.

Define, for alpha in [-T,T], phi=delta+alpha,
    M(alpha)=max( (1-cos(gamma-delta-alpha))/(2 H^2),
                  -2*cos(gamma-alpha)/H, 0),
    U(alpha)=min( sin(A)/sin(A+phi), sin(B)/sin(B-phi) ),
where a zero denominator in U means +infinity. Both sine denominators are nonnegative on the cone. Every finite nonzero contact z=R exp(i phi) satisfies
    L*M(alpha)<=R<=U(alpha).                              (2)
The two lower bounds follow by substituting t=lambda/z in (1). The upper bounds are exactly the two cone inequalities on 1-z. This is a joint lower/upper radial relaxation for both children, including wrapping and the half-plane. It is not a sufficient test for membership in W.

For each cusp x, at least one permitted lift must have some alpha in [ell,h] such that, with beta=S_k-alpha and P=L/|w|,
    L*M(alpha)<=U(alpha),  L*M(beta)<=U(beta),
    L^2*M(alpha)*M(beta)<=P<=U(alpha)*U(beta).              (3)
Conversely these inequalities are sufficient for the two scalar intervals of permitted radii to contain positive r,s with r*s=P, without asserting any actual contact factor. For finite positive bounds, the image of the product of two intervals is exactly the interval between their endpoint products. When a lower endpoint is zero, use P>0 and intersect the positive-radius interval for r with [P/U(beta), P/(L*M(beta))], with the evident infinite-endpoint conventions. The same argument applies to infinite upper endpoints. This is an exact one-variable feasibility relaxation, not a sampling test. If the set is empty for every lift, the proposed cusp is excluded.

One can implement (3) as a finite semialgebraic calculation: split by the active branches of the maxima/minima and by zero denominators. Parameterize cos(alpha),sin(alpha) by tan(alpha/2), which has no pole on [-pi/2,pi/2]. Since beta=S_k-alpha, its cosine and sine are linear combinations of those of alpha, with constants cos(S_k),sin(S_k). Every inequality after multiplying only positive denominators becomes polynomial. Isolate real roots, including endpoints, and decide the intervals and their boundaries. All constants other than the angle-interval endpoints can be expressed from algebraic directions and |lambda|,|w| when those are algebraic. This gives a route to certified repeated ancestry pruning without discretizing the unknown child angle. No global exclusion certificate has been run.

Two useful closed-form fast gates follow from (3).

**All-lift chord gate.** Put d=h-ell, kappa=gamma-delta, C=cos(kappa-S_k/2). Since |alpha-S_k/2|<=d/2<=pi/2,
    (1-cos(kappa-alpha))*(1-cos(kappa-beta))
       =(cos(alpha-S_k/2)-C)^2
       >=max(0,cos(d/2)-C)^2.
The identity is the cosine addition formula, or the squared half-angle product. Multiplying the two first lower bounds in (2) and using r*s*|w|=L gives
    L*|w|*max(0,cos(d/2)-C)^2 <= 4*H^4.                   (4)
This holds for every possible lift, independently of projection signs.

**Projection gate.** Since the allowed coefficients include -(1-x)*a and -(1-x)*b, (1) gives
    |w|*r*cos(v+alpha)<=H/2,  |w|*s*cos(v+beta)<=H/2.
If v+[ell,h] lies in a single closed nonnegative cosine interval, multiply these inequalities and minimize the cosine product. The identity
    cos(v+alpha)*cos(v+beta)
       =[cos(2*v+S_k)+cos(2*alpha-S_k)]/2
shows the minimum is attained at either endpoint, because |2*alpha-S_k|<=d<=pi. Thus
    L*|w|*cos(v+ell)*cos(v+h)<=H^2/4.                      (5)
For v>=0 and the negative lift S_0, the lift is feasible exactly when v<=gamma+omega-pi (with the other endpoint automatically satisfied), and ell=-T, h=S_0+T. The cosines are nonnegative on the whole interval. In particular
    L*|w|*cos(v-T)*cos(gamma+T-pi)<=H^2/4.                 (6)
For the half-plane T=pi/2 and 0<=v<gamma the positive lift is impossible, so (6) simplifies to the exact Cartesian inequality
    Im(1-x)*Im(lambda*conjugate(u)) <= H^2/4.              (7)
At v=gamma the second lift can occur, so (7) must not be used there without checking the actual lift. This bounds the positive imaginary displacement of every such no-wrap contact cusp even in the noncompact half-plane strip. Formula (6) generalizes the previous symmetric no-wrap projection calculation; (3)-(4) also retain the complementary lower-radius gate for wrapped and asymmetric cases.

## 3. Exact nontrivial half-plane exclusion example

Choose n=(12+5i)/13, u=(119+120i)/169, omega=pi, so S={z: Re(z conjugate(n))>=0}. Test a proposed root pair
    a=21/20-(5/2)i, b=17/100+(3/40)i,
    lambda=-a*b=-183/500+(277/800)i.
Both root projections are between 0 and H/2, hence both factors and complements belong to S. Both two-letter root bounds |a|+Re(a conjugate(u))<=1+Re(u) and the analogous b bound hold by squaring positive right sides. L>1/2, Re(lambda)^2>Im(lambda)^2 and 4 Re(lambda)^2<3 L^2, so the optimized sector trap in Section 1 does not exclude it: its threshold is sin(theta)^2<1/2. These are exact checks of these particular elementary constraints, not a claim that the pair passes every previously known word test.

Set X+iY=lambda conjugate(u). Exact rational comparisons give X<0, Y>0 and Y*(-1/20)-X*(5/2)>0. Thus the complement w=1-a=-1/20+(5/2)i has 0<v<gamma=arg(X+iY) in the upper half-plane. The direction gamma is inside the cone (its projection H X+Im(n) Y>0). The no-wrap inequality (7) would require (5/2)Y<=H^2/4, but the strict reverse holds. So this pair cannot be the exact root factorization of a residual W, even before considering the next descendants. The margin in (6) persists under sufficiently small perturbations into strict asymmetric cones for which the negative lift remains feasible and the positive lift remains impossible. If neither lift is feasible the factor is excluded already. No assertion about whether this activity has a different root pair is made.

## 4. A second-order whole-disk coefficient gate

Use the optimized reciprocal lens disk D(c0,R) subset 1/(1+S) union {0} from A24, c0=(2+i(p-q))/4, R=(p+q)/4 with p=tan(A/2), q=tan(B/2). For any finite nonzero allowed coefficient t, W contains the closed disk D(d,r), d=1+c0*t, r=R*|t|. This disk cannot contain 0: a preimage in the reciprocal lens of an output zero is nonzero and finite and corresponds to a noncusp point of 1+S, contradicting the one-direction cusp under the nondegenerate Mobius map g_t. Thus Delta=|d|^2-r^2>0.

Inversion and multiplication by lambda send this entire disk to the allowed-coefficient disk D(C,Q), C=lambda*conjugate(d)/Delta, Q=L*r/Delta. This follows by clearing the denominator in |lambda/s-d|^2<=r^2 and completing the square. Minimize the rotated projection bound (1) over that disk. The resulting exact necessary second-order gate is
    Re(lambda*conjugate(d)*conjugate(n))+(H/2)*Delta >= L*r. (8)
Unlike sampling several further coefficients, (8) tests every coefficient obtained from the full inscribed disk at once. One can also apply the root/cusp-specific lens gates to this disk; nothing here treats a disk containing zero as invertible or assumes W itself is convex.

## 5. Formal verification and frontier

[AsymmetricRadial17.lean](../sims/AsymmetricRadial17.lean), exact blob e57caf2346c8a62f1e878a19e8b1723d48b74e0d, checked locally with Lean 4.36.0-rc2, --error=hasSorry and warningAsError true: fourteen named declarations, all with only propext, Classical.choice, Quot.sound. It checks sector stationary polynomial/transition/minimum identities, chord identity, disk inversion identity, ordered product inequalities, positive finite-interval feasibility, and four exact rational example inequalities. The complex argument/angle optimization, infinite-endpoint interval conventions and disk geometry are conventional proofs, not claimed fully formalized. The numerical exploratory root searches motivated these tests but are not used in any theorem or claimed exhaustive.

Remaining: apply exact scalar pruning across the genuinely asymmetric cone parameter space, especially wrapped descendants and the negative-real endpoint -4/27, or find a stronger invariant-set contradiction. The complete binary closure-value dichotomy is still open; the verified original BBP result and global count are unchanged. Independent review of these conditional deductions requested.
