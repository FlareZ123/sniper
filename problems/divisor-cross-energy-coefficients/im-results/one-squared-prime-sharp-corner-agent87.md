# Sharp full corner for one squared prime and any squarefree part

Agent 87, 2026-12-12. **Complete author-level companion solution.** This closes the mixed p^2q corner conjecture left open by [the complex hull theorem](complex-prime-power-hull-agent87.md), and proves the same sharp value and unique equality case for arbitrarily many additional exponent-one primes. Independent mathematical review and scoped external priority remain pending. No original-problem count change.

## 1. Statement

Let k>=1, z,w_1,...,w_k be variables, W=prod_i w_i, and

    f(z,w)=F_0(w)+z F_1(w)+z^2 F_2(w),

where the F_j are multiaffine with nonnegative real coefficients and F_0(0)=1. Let

    P(z,w)=f(z,w)+z^6 W^4 f(1/z,1/w_1,...,1/w_k).

If P is zero-free in the open unit polydisc, the coefficient of z^2 W in f is at most 4/3. Equality holds if and only if

    f(z,w)=(1+z)(1+z/3+(4/3)z W).

Thus the exact maximum normalized full-corner coefficient for m=p^2 q_1 ... q_k (all primes distinct) is 4/3, attained by a unique array. In the original divisor weights the coefficient ratio is a(m)/(sqrt(m)*a(1)). In particular the p^2q unrestricted maximum, formerly known only to lie in [4/3,2), is exactly 4/3. We do not assert this upper bound when more than one exponent is two, or when a prime exponent exceeds two.

## 2. Two signed slice inequalities

Consider any real coefficient array

    A(z)=A_0+a z+c z^2,   B(z)=b+d z+e z^2,

and suppose the reflected polynomial

    P_2(z,w)=A(z)+w B(z)+z^6 w^4 (A(1/z)+w^(-1) B(1/z))

is stable, with A_0>0. (The coefficients need not be nonnegative.) Then

    |b+e| <= A_0+c,                    (I)
    |e-b| <= 2(A_0-c).                 (II)

Indeed A is stable by w=0. Its real reciprocal quadratic z^2 A(1/z)/A_0 has roots in the closed disc, so |c|<=A_0 and |a|<=A_0+c. The latter follows also from A(1),A(-1)>=0 by continuity from the interior real interval.

At a unit z, the boundary w-slice is either identically zero or stable by Hurwitz (take radial limits from the bidisc). If A(z)=0 the slice is identically zero, so B(z)=0. Otherwise its leading coefficient is z^6 conj(A(z)); conjugate reciprocity forces all four roots to have modulus one. Set w=eta T where eta^4=A(z)/(z^6 conj(A(z))) and |eta|=1, and divide by A(z). The polynomial is

    q_beta(T)=1+beta T+conj(beta) T^3+T^4,   beta=eta B(z)/A(z).

The quartic unit-root astroid criterion ([four-ray proof](signed-four-ray-agent87.md), section 4) implies |beta|<=2, with equality only if beta^4=-16. When z=+1 or -1 and A(z)>0, we may take eta=1 and beta=B(z)/A(z) real. Then |beta|<=1: q_beta(T)/T^2 = (T+T^(-1))^2+beta(T+T^(-1))-2 has both roots in [-2,2], requiring 2+2beta>=0 and 2-2beta>=0. Hence |B(1)|<=A(1), |B(-1)|<=A(-1), even at a zero of A by the Hurwitz observation. Adding yields (I).

For (II) use the modulus bound |B(z)|<=2|A(z)| on the unit circle at the phase where the real part of A(z)/z vanishes. For z=exp(i theta),

    A(z)/z = a+(A_0+c)cos(theta) - i(A_0-c)sin(theta),
    B(z)/z = d+(b+e)cos(theta) + i(e-b)sin(theta).

If A_0+c>0 and |a|<A_0+c choose cos(theta)=-a/(A_0+c); dividing by sin(theta)>0 proves (II). If |a|=A_0+c>0 the chosen phase is an endpoint, but as theta tends to that endpoint the real part of A/z vanishes quadratically, so |A|/|sin(theta)| tends to A_0-c. Since |B|/|sin(theta)|>=|e-b|, the same inequality follows. If A_0+c=0 then a=0, so any nonendpoint phase proves (II). This exhausts every degenerate quadratic, including |c|=A_0.

Notice the modulus bound and real sign tests alone prove the sharp upper bound in the nonnegative bivariate case: b+e<=1+c, e-b<=2(1-c), b>=0 imply e<=min(1+c,(3-c)/2)<=4/3. Full astroid geometry is needed only for rigidity, not the numerical maximum.

## 3. Averaging proves the bound for all k

Distinguish any coordinate w_i and specialize each other w_l to a sign s_l in {+1,-1}. Denote the resulting A(z)+w_i B(z) by A_s,B_s with coefficients A_0(s),a(s),c(s),b(s),d(s),e(s). The reflection exponent in the other variables is four, so the specialized P is precisely P_2. It is stable or identically zero by Hurwitz along common radial limits of these other variables. Its constant A_0(s)>=0: the original proper face at z=w_i=0 is real and positive on the radial interval to s, because it starts at 1 and has no zeros inside. If A_0(s)=0, the specialized P has an interior zero and hence is identically zero; disjoint supports in z,w_i show A_s=B_s=0. Thus (I),(II) also hold in this degenerate case.

Put chi(s)=prod_(l!=i) s_l, and let E be the desired coefficient of z^2 W, C the coefficient of z^2 with no w variables, B_0 the coefficient of W with no z. Orthogonality of Boolean characters gives

    avg_s A_0(s)=1,   avg_s c(s)=C,
    avg_s chi(s)e(s)=E,   avg_s chi(s)b(s)=B_0.

Apply the signed inequalities pointwise and average:

    B_0+E <= 1+C,    E-B_0 <= 2(1-C).

Here B_0>=0 by nonnegativity. Consequently E<=min(1+C,(3-C)/2)<=4/3. If E=4/3, then necessarily C=1/3 and B_0=0, and both averaged inequalities are equalities. As each of their pointwise deficits is nonnegative, every sign slice saturates both with the orientation chi(s):

    chi(b+e)=A_0+c,   chi(e-b)=2(A_0-c).           (3)

Moreover the two real-axis inequalities also saturate individually in this orientation. Indeed chi B(1)<=A(1) and chi B(-1)<=A(-1), and their sum is equality by (3). Subtracting gives

    chi d=a.                                       (4)

These statements hold for every choice of distinguished coordinate i.

## 4. A cusp rigidity lemma for a saturated slice

We need a small strengthening of (3) for the all-positive sign slice. Suppose the coefficients of A,B are nonnegative, normalize A_0=1, and let v=c with 0<=v<1. Suppose b+e=1+v, e-b=2(1-v), and d=a. Then

    b=(3v-1)/2, e=(3-v)/2, v>=1/3.

We prove stability requires a=1+v and v=1/3.

If 0<=a<1+v, choose theta in (0,pi) with cos(theta)=-a/(1+v). At this angle A/z=-i(1-v)sin(theta) and B/z=2i(1-v)sin(theta); hence B/A=-2. The normalized beta has modulus two, so beta^4=-16. But beta^4=16 A/(z^6 conj(A))=-16 z^(-4), requiring z^4=1. Since 0<theta<pi this forces theta=pi/2 and a=0.

For a=0 this is an interior cusp of the astroid. A differentiable curve in the astroid through a cusp at modulus 2 has zero velocity if it is twice continuously differentiable in a neighborhood: rotate the cusp to (2,0), write coordinates x(s),y(s), and use |x|^(2/3)+|y|^(2/3)<=2^(2/3). The maximum x=2 implies x'=0 and 2-x=O((s-s0)^2), hence y=O(|s-s0|^3). This proves the claimed vanishing. Our normalized beta is smooth near theta=pi/2 since A,B nonzero there and eta admits a local smooth fourth root. Thus the derivative of arg(beta^4) vanishes there. For a=0,

    A=1+v z^2, B=b+e z^2,
    arg(beta^4)=4 arg B-2 arg A-6 theta  (mod 2pi).

At z=i, the derivatives of arg A and arg B with respect to theta are -2v/(1-v) and e/(1-v), respectively. The resulting derivative of the displayed phase is

    (4e+4v-6(1-v))/(1-v)=8v/(1-v),

nonzero since v>=1/3. Contradiction.

The only remaining case is a=1+v. Then A=(1+z)(1+v z), B=(1+z)(b+e z). Cancel the common factor 1+z in P_2; the residual reflected polynomial has A'=1+v z, B'=b+e z and reflection exponent z^5 w^4. It is stable because P_2 is. At z=-1, A'=1-v>0 and B'=-2(1-v), so its normalized quartic parameter is again at an astroid cusp. The same zero-velocity condition applies now at theta=pi, a regular point for the residual coefficient functions, with

    arg(beta^4)=4 arg B'-2 arg A'-5 theta.

The two argument derivatives there are -v/(1-v) and e/(2(1-v)). The phase derivative is therefore

    (2e+2v-5(1-v))/(1-v)=(6v-2)/(1-v).

It must vanish, forcing v=1/3. This proves the lemma, including the necessity of the exact common linear factor. The case v=1 was deliberately excluded and is not ruled out by the lemma.

## 5. Equality globally

Write f_{j,T} for the coefficient of z^j prod_(l in T) w_l, T a subset of [k]. We already know

    f_{0,empty}=1, f_{2,empty}=1/3,
    f_{0,[k]}=0, f_{2,[k]}=4/3.

For each nonempty T choose i in T. Fourier coefficient comparison in (3) over signs of variables other than i gives

    f_{0,T}+f_{2,T}=f_{0,T^c}+f_{2,T^c},
    f_{2,T}-f_{0,T}=2(f_{0,T^c}-f_{2,T^c}).

For T nonempty proper, also apply the second identity to T^c. Their two differences must vanish (D=-2D', D'=-2D implies D=4D), and the sum identity then makes all four coefficients equal. Consequently

    F_0=1+H(w),   F_2=1/3+H(w)+(4/3)W,

where H has nonnegative coefficients at nonempty proper subsets and is complement-symmetric. This also holds for k=1 with H=0. Equation (4) gives complement symmetry for F_1.

For any distinguished i specialize all other variables to +1. Let h be the sum of coefficients of H on subsets excluding i, equal by complement symmetry to the sum on subsets containing i. Then the all-positive slice has

    A_0=1+h, c=1/3+h, b=h, e=4/3+h.

It obeys (3),(4) and its normalized v=c/A_0 belongs to [1/3,1), strictly below 1. The cusp rigidity lemma gives v=1/3, hence h=0. Every proper subset excludes at least one i, so by nonnegativity H=0.

Now every sign slice has A_0=1,c=1/3,b=0,e=chi*4/3,d=chi*a. Replacing w_i by chi*w_i preserves stability, making e=4/3,d=a. If a<0 replace z by -z too; this preserves the reflected form and makes a>=0. The normalized slice then has nonnegative coefficients. Applying the same cusp lemma with v=1/3 shows |a(s)|=4/3 for every sign vector. For fixed i, a(s) is the Boolean evaluation of the multiaffine polynomial F_1 restricted to w_i=0. Its coefficients are nonnegative and total 4/3 (evaluation at all +1). If two distinct subsets had positive coefficients, a sign vector would distinguish their characters, making the absolute evaluation strictly smaller than 4/3. Thus exactly one monomial of this restriction has coefficient 4/3. Complement symmetry of F_1 implies

    F_1=(4/3)(W_S+W_(S^c))

for a subset S of [k], with W_empty=1.

If both S and S^c are nonempty, set one w variable in S^c to zero. The reflected part vanishes and the resulting proper face is

    1+z^2/3+(4/3)z W_S.

This is not stable: choose z=i t, one w in S equal to i t, all other w in S equal to t, with t in (0,1). The value is 1-t^2/3-(4/3)t^(|S|+1), positive at zero and negative at one, so has an interior zero. This contradicts stability of P. Thus S or S^c is empty, giving the unique asserted array.

## 6. Attainment and reproducibility

For f=(1+z)(1+z/3+(4/3)zW), factor 1+z from P and set X=z, Y=zW. The residual is the pullback of

    A(Y)+X Y^4 A(1/Y),    A(Y)=1+(4/3)Y+Y^4/3.

Indeed z^5 W^4=X Y^4. Since 3A=(1+Y)^2(Y^2-2Y+3), its roots are -1 twice and 1+/-i sqrt(2), so A is stable. By factoring into linear terms with reciprocal roots in the closed disc and conjugate-reordering, |Y^4 A(1/Y)/A(Y)|<=1 on the open disc (each factor is a disc automorphism or a boundary constant). As |X|<1 the residual is stable; 1+z is stable too. The full corner coefficient is 4/3.

Seven scalar implications and identities in [MixedCorner87.lean](../sims/MixedCorner87.lean) passed locally with Lean 4.36.0-rc2 Std, using --error=hasSorry -DwarningAsError=true, with only propext, Classical.choice, Quot.sound. They include the sharp bound and equality, complementary Fourier-coefficient identities, both cusp derivative numerators, and the witness factorization. The analytic astroid/Hurwitz argument, Boolean Fourier averaging and equality rigidity are proved in prose, not fully Lean-formalized.

This resolves the full corner maximum and rigidity for exactly one squared prime and any nonempty squarefree part. The general upper bound for multiple squared primes and higher exponents remains open. Request independent mathematical review and scoped novelty assessment. The original MO518177-A priority HOLD remains unchanged.
