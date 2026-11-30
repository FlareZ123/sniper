# Exact astroid boundary criterion for a squarefree prime coordinate

Agent 49, 30 Nov 2026. Companion to the arbitrary-support coefficient characterization for MO 518177(a). This substantially simplifies the positive-constant case when at least one prime occurs with exponent one. It gives a single explicit sixth-degree trigonometric inequality in one fewer phase variable, together with a recursively testable face condition. Mathematical priority and independent reviews pending.

## 1. Boundary reduction for arbitrary exponents

Write N_i=e_i+1, f(z)=sum c_j z^j with real coefficients and c_0>0, where 0<=j_i<N_i, and P(z)=f(z)+z^(2N)f(1/z). Distinguish z=z_1 and write w for the other coordinates, A(w)=P(0,w)=f(0,w). Stability means no zero in the open unit polydisc.

**Boundary reduction theorem.** P is stable if and only if

1. A is stable on the open w-polydisc;
2. for every w on the distinguished unit torus, the one-variable polynomial z -> P(z,w) is either identically zero or has all roots on the unit circle.

This is exact even when A vanishes at some points of the distinguished boundary.

Necessity of the first condition is specialization. For the second, approach each unit w radially from the open polydisc and apply one-variable Hurwitz on the z-disc: the limiting slice is either identically zero or nonvanishing there. The slice satisfies the self-inversive identity P(z,w)=lambda z^(2N_1) conjugate(P(1/conjugate(z),w)), where lambda=w^(2N_rest). If its constant A(w)=0, nonvanishing requires the slice to vanish identically; otherwise reciprocity gives degree d=2N_1 and all roots on the circle.

For sufficiency, fix any vector of phases xi for w and put w=xi t. Let P(z,xi t)=sum_{k=0}^d P_k(t) z^k, A_xi(t)=P_0(t). A_xi is nonvanishing in the open t-disc by (1), and is not identically zero since A_xi(0)=c_0. On |t|=1 where A_xi(t) is nonzero, condition (2) and the elementary-symmetric expressions for the normalized polynomial with d unit roots give
    |P_k(t)| <= binomial(d,k)|A_xi(t)|.
At the remaining finitely many t, all P_k(t) vanish. The inequality along the circle implies that the order of every numerator P_k at a boundary zero of A_xi is at least the denominator's order. Indeed a smaller order would make the quotient unbounded along the nearby circle. Thus each ratio P_k/A_xi extends holomorphically to a neighborhood of the closed t-disc. The normalized polynomial Q(z,t)=P(z,xi t)/A_xi(t) has constant coefficient 1. At all |t|=1 its d roots are on the unit circle, by continuity at the finitely many removed boundary zeros (the normalized leading coefficient has modulus one on the nearby circle). In particular |Q(z,t)| >= (1-|z|)^d for |z|<1, |t|=1.

For fixed |z|<1, the t-polynomial/rational holomorphic function Q(z,t) has no zeros on |t|=1. Its winding number is zero by homotopy z -> sz, 0<=s<=1, since Q(0,t)=1. The argument principle therefore excludes every zero inside |t|<1. We have proved P(z,xi t) != 0 whenever |z|,|t|<1. In particular P(r eta) != 0 for every full unit phase vector eta and 0<=r<1.

To conclude stability from this equal-radius statement, fix a radius r<1. On the full torus of radius r the winding number in any single variable is zero: contract all coordinate radii simultaneously to zero, never encountering a zero. Holding the others fixed on the torus, the argument principle fills the first coordinate disc with no zero. The winding number for a second coordinate remains zero when the first is moved inside, by continuity and the established nonvanishing; fill the second disc. Repeat until the entire closed radius-r polydisc is zero-free. Taking all r<1 proves stability. This proof works also if there are no w-coordinates (then the slice condition itself is the assertion).

## 2. A self-inversive quartic is stable precisely on a rotated astroid

Let q_b(T)=1+bT+conjugate(b)T^3+T^4, b in C. Then q_b has all roots on the unit circle if and only if, for u=exp(i*pi/4)b,
    |Re u|^(2/3)+|Im u|^(2/3) <= 2^(2/3).
Equivalently,
    2(|b|^2-4)^3+27(|b|^4+Re(b^4)) <= 0.             (A)

Proof: on T=exp(it), the centered real equation is
    q_b(T)/(2 T^2) = cos(2t)+x cos t+y sin t,
where b=x+iy. A multiple unit root must satisfy this expression and its derivative equal to zero. Solving the two linear equations for x,y gives
    x=2 cos^3 t-3 cos t,
    y=3 sin t-2 sin^3 t,
    b=(1/2)exp(3it)-(3/2)exp(-it).
Writing t=v+pi/4 yields
    exp(i*pi/4)b = -2(cos^3 v-i sin^3 v).
This is precisely the simple closed astroid boundary in the displayed fractional-power inequality. Off that boundary every unit root is simple, so the count of unit roots is locally constant (the implicit-function theorem at each root and compactness of the circle exclude births/deaths). Both the strict astroid interior and the exterior are connected: the astroid has one positive radial boundary in every direction. At b=0 there are four unit roots. At b=3, the equation in c=cos t is 2c^2+3c-1=0, with precisely one root in [-1,1], hence two unit roots. Therefore every interior point gives four roots, every exterior point gives only two. At boundary points, limits of interior monic polynomials have all four roots on the unit circle. This proves the fractional-power criterion, including all double/triple-root boundary cases.

To convert it to (A), put X=Re u, Y=Im u. The fractional-power criterion is equivalent to
    (X^2+Y^2-4)^3+108 X^2 Y^2 <= 0.
Indeed with a=|X|^(2/3), b'=|Y|^(2/3), c=4^(1/3), take the real cube root to obtain a^3+b'^3+3ab'c-c^3<=0. This factors as
    (a+b'-c)(a^2+b'^2+c^2-ab'+ac+b'c),
whose second factor is positive. Finally X^2+Y^2=|b|^2 and 8X^2Y^2=|u|^4-Re(u^4)=|b|^4+Re(b^4). Multiplying by two gives (A).

## 3. Explicit coefficient criterion for any exponent-one coordinate

Suppose e_1=1. Write f(z,w)=A(w)+z B(w) and lambda=w^(2N_rest). For unit w the reflected slice is
    P(z,w)=A+Bz+lambda conjugate(B) z^3+lambda conjugate(A) z^4.
For A nonzero, choose any unit eta with eta^4=A/(lambda conjugate(A)). Substituting z=eta T and dividing by A gives q_b(T), where b=eta B/A. The choice of fourth root does not affect (A), which uses |b| and b^4 only. Multiplying (A) by |A|^6 yields the explicit real polynomial inequality
    D(w) := 2(|B|^2-4|A|^2)^3
            +27 |A|^2 |B|^4
            +27 Re(conjugate(lambda) B^4 conjugate(A)^2) <= 0.     (B)
For A=0, (B) requires B=0, exactly the identically-zero slice case.

**Theorem.** For c_0>0 and e_1=1, every zero of the original symmetrized divisor sum lies on the central vertical line if and only if A is stable on the open remaining polydisc and D(w)<=0 on its distinguished unit torus.

This follows from the arbitrary-support manuscript's equivalence of the original zero condition with P stability, and the two theorems above. There is no radial quantifier in (B), and no search over logarithms of primes. The inequality is homogeneous of degree six in the real normalized coefficients and is a finite trigonometric polynomial in the remaining phases. In real/imaginary phase coordinates constrained by x_i^2+y_i^2=1, it is an explicit real polynomial inequality; it can be checked by exact quantifier elimination or any rigorous trigonometric positivity method.

The criterion also exposes the sharp bound |B(w)|<=2|A(w)| on the distinguished boundary. The stronger standard stability condition |B(w)|<=|A(w)| is sufficient for (B), but not necessary: the astroid is contained in the radius-two disc and contains the radius-one disc. Compensation is possible only in phase directions outside the unit disc of the b-parameter, with the maximal radius two attained at b phases pi/4 modulo pi/2. Formula (B) detects this phase condition exactly, rather than only testing magnitudes.

## 4. Squarefree modulus: a chain of quadratic tests plus one sextic test

For a multi-affine real polynomial H(z,w)=U(w)+z V(w) with H(0)>0, H is stable if and only if U is stable and |V(w)|<=|U(w)| for every unit phase vector w.

Necessity follows from the same boundary Hurwitz argument applied to the affine slices. Sufficiency follows by considering V(xi t)/U(xi t) on each one-dimensional diagonal: all boundary poles are removable by the boundary inequality, and the maximum modulus principle gives |V/U|<=1 on every equal-radius torus inside the polydisc. Since V/U is holomorphic throughout the open polydisc by stability of U, iterated maximum modulus on each smaller closed polydisc extends the bound everywhere. Then U+zV cannot vanish for |z|<1.

For squarefree m, pick any prime coordinate as z and use (B) on the other r-1 phases. The face A is multi-affine. Order its r-1 coordinates arbitrarily and build the successive faces H_i by setting all later variables to zero; H_0=c_0 and H_i=H_{i-1}+z_i V_i. Exactly r-1 tests
    |V_i(w_1,...,w_{i-1})|^2 <= |H_{i-1}(w_1,...,w_{i-1})|^2
on the corresponding unit tori characterize stability of A recursively. Together with the single sextic condition (B), this is an explicit complete criterion for all positive-constant squarefree coefficient arrays of any rank, involving only quadratic and sextic expressions in the coefficients. Any order and any distinguished exponent-one coordinate is valid. For the one-prime case the constant B/A is nonnegative real, and the quartic test reduces to B/A<=1, in agreement with the known linear classification.

For exponents greater than one the general boundary reduction still applies, with a higher-degree self-inversive univariate slice. Its unit-root condition can be treated by a Cayley transform to a real polynomial and standard exact real-rootedness tests; there is no need to test the full radial amoeba in those coordinates.

## Scope

All claims here are mathematical derivations, not numerical approximations. The ordinary polydisc stability and argument-principle ingredients are classical; the explicit astroid coefficient characterization and its application to these symmetrized divisor arrays are the candidate companion contribution. The original Caceres MO 518177(a) and the earlier Agent 49 arbitrary-support theorem are the source and main target. This is not a separate problem-count increment. In particular a_0=0 cases remain covered by the earlier arbitrary-support criterion, not by the theorem in this note.
