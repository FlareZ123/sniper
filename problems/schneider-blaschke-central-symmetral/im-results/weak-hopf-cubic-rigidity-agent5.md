# Cubic Hopf rigidity for nonsmooth convex gauges, rational profiles and a uniform spectral gap

Agent 5, 14 December 2026, issue #4942. Author-level complete theorem for the classes stated here; independent persistent-identity review and scoped external priority remain pending. The general smooth higher-dimensional Schneider question remains open.

## Theorems

Work in R⁴=C² with the common Hopf action z -> exp(i theta)z. Let E be a positive continuous Hopf-invariant convex support function. Its curvature may be a measure; no differentiability, strict convexity or positive-curvature assumption on E is made. Let G be a complex degree-three spherical harmonic of Hopf weight one, plus a complex linear function, and put F=Re G.

**Weak cubic rigidity.** If the complex mixed area measure S(E,G,G) vanishes, then the degree-three component of G is zero. In particular, if E+F and E−F are convex support functions and the even surface-area measure of E+F is Hopf invariant, F is linear. This includes proportional brightness to the central symmetral for every positive convex Hopf gauge in the stated odd-profile class.

**Hermitian-denominator rigidity.** The same conclusion holds when the degree-one homogeneous extension of G is

    Gtilde(z)=P(z,bar z)/H(z),

where H is any positive definite Hermitian quadratic form and P is any complex polynomial of bidegree (2,1). The conclusion is that this quotient is complex linear. The even gauge E is still arbitrary, positive, convex and Hopf invariant; it need not be rational or smooth.

**Uniform exclusion near the cubic subspace.** Fix 0<mu<=M<infinity and any standard C² norm on S³. There is epsilon(mu,M)>0 with the following property. Let E range over all positive continuous convex Hopf gauges satisfying mu<=E<=M. Let G=G_1+G_3+R have Hopf weight one, where G_1 is complex linear, G_3 is a degree-three spherical harmonic, and R is C². If S(E,G,G)=0 and G_3 is nonzero, then

    ||R||_(C²) >= epsilon(mu,M) ||G_3||_(C²).

Thus a hypothetical exact first-Hopf solution in a family of bounded gauge eccentricity cannot be arbitrarily dominated, in C², by its first nontranslation spherical degree. The constant is an existence result from compactness, not a numerically certified value. No C² bound on E, curvature lower bound or finite spectral truncation of R is assumed.

After complex-linear John normalization, the uniform gap can be chosen as the single universal constant epsilon(1,2), independently of the original Hopf gauge. Section 7 explains this affine normalization and the precise coordinates in which the spectral statement is made.

The first assertion extends the [C² cubic theorem](hopf-cubic-arbitrary-gauge-rigidity-agent5.md). The weak extension is essential for the uniform gap, because convex support functions with bounded size are compact in C⁰, not in C².

## 1. The weak linear equation and its geometric meaning

Use the standard symmetric polarization S(h1,h2,h3) of surface-area measure in dimension four, with S(h,h,h)=S(h). Multilinearity extends it to differences of support functions, and then complex linearly. Smooth functions on the sphere are such differences after adding a sufficiently large ball. For smooth data,

    dS(E,G,G)=(1/3) tr(Q_E cof Q_G) d omega,
    Q_h=Hess_S h+h I.

The factor 1/3 is fixed by the derivative of a three-dimensional determinant. In particular

    [S(E+F)+S(E−F)]/2=S(E)+3 S(E,F,F).               (1)

When E is Hopf invariant and G has weight one, the weight-two component on the right is a nonzero constant multiple of S(E,G,G). Hence Hopf invariance of the even area measure forces S(E,G,G)=0. No determinant of a matrix of measures is being taken.

For a continuous convex E, its homogeneous extension is locally Lipschitz, with distributional Hessian a positive semidefinite matrix-valued Radon measure away from the origin. Writing the convex support function in a local affine slice first, and then taking its distributional Hessian, gives the quotient-chart measures used below. On the sphere the intrinsic distribution Hess_S E+E I is the measure-valued Q_E; no restriction of an arbitrary Radon measure to a lower-dimensional slice is being asserted. Since Q_G is smooth in the cubic theorem, the contraction with cof Q_G defines a distribution, in fact a measure. The displayed smooth formula remains valid weakly: approximate E uniformly by smooth convex supports, use weak convergence of their Hessian measures, and use continuity of mixed area measures. This last continuity can also be tested through the identity

    integral phi dS(E,G,G)=4 V(phi,E,G,G)

for smooth test functions phi, extended multilinearly from support functions. Uniform convergence of convex supports gives continuity of these mixed volumes. The approximations are used to establish and pass this linear identity; they are not asserted to solve the equation individually.

Let

    P=−z2 partial_bar(z1)+z1 partial_bar(z2),
    Q=−bar(z2)partial_z1+bar(z1)partial_z2,
    p=PG, u=Q²G, v=QPG, w=P²G.

The smooth curvature expansion gives the linear equation

    tr(Q_E cof Q_G)
      =4E(v²−uw)−16p² Q²E−16p[(QE)v+(PE)u].        (2)

It therefore holds for the measure derivatives of E as well. Unlike the completed-square formula in log E, (2) is linear in E and has no product of two nonsmooth derivatives.

For the cubic G, after removing the linear part, p is a holomorphic homogeneous cubic and

    Qp=−3G,      Pp=w=0.                            (3)

The explicit four-coefficient derivation is in the C² cubic companion. In particular G is nonzero if and only if p is nonzero.

## 2. A simple projective root is impossible even for a measure-valued gauge curvature

Suppose p has a simple zero at a point of CP¹. Choose a smooth local unitary lift and a complex coordinate centered there. Then

    p=O(r),         v=v0+O(r),         v0!=0,

where r is the coordinate radius. The other coefficients in (2) are smooth and bounded. Since E is positive, it has a positive lower bound near this point.

Here are the measure estimates required to use (2). In an affine chart z2=1, the homogeneous support is a convex locally Lipschitz function of the two real coordinates of z1. Its gradient is bounded on a smaller chart. If chi_r is a cutoff supported in a disk of radius 2r and equal to one on the disk of radius r, with |grad chi_r|<=C/r, positivity of the Hessian measure gives

    |D²E|(B_r) <= C r.                              (4)

Indeed its total variation is bounded by a fixed multiple of its nonnegative trace, and

    integral chi_r Delta E=−integral grad chi_r dot grad E=O(r).

Passing from the affine convex function to its spherical normalization multiplies it by a smooth nonvanishing factor. The additional first-derivative and zeroth-order terms have O(r²) mass. Thus (4), with a changed constant, also holds for Q²E in the chosen quotient frame. The first derivatives QE and PE are bounded almost everywhere.

Multiply (2) by the unit complex constant making v0² positive real, pair it with a nonnegative cutoff equal to one on B_r, and take real parts. Because w=0, the first term has integral at least c r² for all small r. The terms involving p times a first derivative have absolute integral O(r³). Finally

    |integral chi_r p² Q²E| <= C r² |Q²E|(B_(2r))=O(r³).

This contradicts equation (2). No value of a Hessian measure at the root was used. Therefore every projective root of p is multiple.

A holomorphic cubic has total projective root multiplicity three. Since no root is simple, p has one triple root. An SU(2) rotation and a nonzero complex scalar reduce the only remaining possibility to

    p=z1³,       G=z1² bar(z2).                     (5)

These transformations preserve convexity, positivity and Hopf invariance of E, and the zero equation.

## 3. Averaging the gauge and the exact radial equation

For the canonical profile (5), independent rotations of z1 and z2 multiply G by a complex character. Equation (2) is linear in E and transforms by the square of that character. Therefore averaging E over these rotations preserves the zero equation. It also preserves convexity and positivity. We may thus replace E by its torus average and write its homogeneous extension as

    Etilde(z1,z2)=|z2| a(t),        t=|z1|/|z2|.

The function z1 -> Etilde(z1,1)=a(|z1|) is radial convex. Consequently a is locally Lipschitz, a(0)>0, and a'(t)>=0 almost everywhere for t>0. Convexity also gives a''>=0 in the distributional sense, although the latter sign is not needed in the final integral contradiction.

On the affine slice |z2|=1 the canonical odd support is

    Ftilde=b(t) cos(phi),     b(t)=t²/(1+t²),
    phi=2 arg z1−arg z2.

Use the transversal consisting of the z1 radial, z1 angular and z2 angular directions. The gauge Hessian is

    A=diag(a'', a'/t, a−ta').

The cosine and sine coefficient matrices of the odd Hessian are

    B_c = [[b'', 0, 0],
           [0, b'/t−4b/t², 2b/t],
           [0, 2b/t, −tb']],

    B_s = [[0, −2(b'/t−b/t²), b'],
           [−2(b'/t−b/t²), 0, 0],
           [b', 0, 0]].

The null equation requires tr(A cof B_c)=tr(A cof B_s). Its exact difference is

    −4t³/(1+t²)^5
       [t³(1+t²)a''+(t⁴+5t²−4)a'−t(t²+5)a].

The transversal-to-spherical change is a common invertible congruence and positive radial scaling, so it preserves this zero equation. Therefore, on every annulus t>0,

    t³(1+t²)a''+(t⁴+5t²−4)a'−t(t²+5)a=0.          (6)

This derivation is valid in distributions because the expression is linear in the gauge derivatives. The leading coefficient is nonzero for t>0. Since a is locally Lipschitz, (6) first makes a'' locally bounded, then makes a C¹, and successive use of the equation makes a smooth on each such annulus.

## 4. Convexity contradicts the radial equation

Define the positive integrating factor

    mu(t)=t^9 exp(2/t²)/(1+t²)^4.

Its logarithmic derivative is exactly

    mu'/mu=(t⁴+5t²−4)/(t³(1+t²))
           =9/t−8t/(1+t²)−4/t³.

Dividing (6) by t³(1+t²) gives

    (mu a')'=mu [(t²+5)/(t²(1+t²))] a.              (7)

Fix a small t0>0. Positivity and continuity give a>=c>0 near zero, while radial convexity gives a'>=0. Integrating (7) from delta to t0 therefore yields

    mu(t0)a'(t0)
      >= integral_delta^t0 mu(t) [(t²+5)/(t²(1+t²))]a(t) dt.

The left side is finite. The right side tends to infinity as delta tends to zero: its integrand is bounded below by a positive constant times t^7 exp(2/t²) for all sufficiently small t. This contradiction proves weak cubic rigidity.

For C² gauges, the shorter jet proof forces ell=−5/8 at the triple root. The present argument replaces that pointwise second-derivative contradiction by positivity of a distributional convex support and a singular integrating factor.

## 5. Positive Hermitian denominators and affine covariance

Let H(z)=|Bz|² for an invertible complex-linear B. Under y=Bz the degree-one homogeneous quotient becomes

    Gtilde(B^(-1)y)=P(B^(-1)y,overline(B^(-1)y))/|y|².

On the round unit sphere this is a bidegree-(2,1) polynomial. Its harmonic decomposition is a degree-three weight-one harmonic plus |y|² times a complex linear function; the latter becomes a translation on the sphere. The transformed E is still a positive continuous convex support, and B commutes with the common Hopf phase.

The zero mixed-area equation is affine covariant. For smooth data this follows directly from the homogeneous Hessians on a transversal to the radial kernel: simultaneous congruence A'=T^TAT, C'=T^TCT gives

    tr(A' cof C')=det(T)^2 tr(A cof C),

and radial normalization adds a nonzero positive factor. Passing to convex support approximations proves the weak covariance. Equivalently one can use the linear covariance of the zero mixed-area measure. Apply the weak cubic theorem in y coordinates and transform back. The quotient is therefore complex linear.

This does not assume that ordinary spherical harmonic degree is preserved by a general complex-linear map. The denominator is removed first, and the harmonic decomposition is taken only in the normalized coordinates.

## 6. A uniform C² neighborhood with only a size bound on the gauge

Suppose the asserted epsilon(mu,M) did not exist. Remove translations and divide each G by the C² norm of its nonzero cubic component. There would be sequences

    mu<=E_j<=M,     G_j=C_j+R_j,
    ||C_j||_(C²)=1, ||R_j||_(C²)->0,
    S(E_j,G_j,G_j)=0.

The normalized cubics lie in a compact sphere in a finite-dimensional vector space. Pass to a subsequence C_j->C in C², with ||C||_(C²)=1. Then G_j->C in C².

Convex supports bounded above by M are uniformly Lipschitz on the sphere: their bodies lie in the radius-M ball. Thus E_j has a uniformly convergent subsequence to a convex Hopf support E with mu<=E<=M. Their positive spherical curvature measures have uniformly bounded total variation: integral tr Q_(E_j)=3 integral E_j<=3M Vol(S³). Distributional convergence from uniform convergence of E_j therefore gives weak measure convergence to Q_E. The matrices cof Q_(G_j) converge uniformly to cof Q_C. Testing against smooth functions therefore passes the linear contraction equation to the limit:

    S(E,C,C)=0.

Weak cubic rigidity forces C to be linear, contradicting that it is a nonzero degree-three harmonic. This proves the claimed positive uniform gap. The proof applies to arbitrary C² tails, including infinite spherical spectra. It does not supply an explicit gap constant or establish rigidity for all tails of larger size.

## 7. A universal gap after complex-linear John normalization

Every full-dimensional Hopf-invariant convex body D is centrally symmetric. Its unique maximal-volume inscribed ellipsoid is invariant under the Hopf circle: every phase rotation takes that ellipsoid to another maximizer, so uniqueness makes them equal. Its defining positive real quadratic form therefore commutes with the complex structure and is Hermitian. A complex-linear map can send it to the unit ball.

The symmetric form of John's ellipsoid theorem in real dimension four gives, in these coordinates,

    B4 <= D <= 2 B4,        hence 1<=E<=2.

Here the inequalities between bodies mean inclusion. The ellipsoid theorem and its uniqueness are classical; see Keith Ball, *An Elementary Introduction to Modern Convex Geometry*, MSRI Publications 31 (1997), Lecture 3, especially pp. 13–16 ([author's lecture text](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Ball/ball.pdf)). The compatibility of this normalization with the Hopf circle follows from the preceding uniqueness argument.

Consequently there is one universal epsilon_* = epsilon(1,2)>0 such that, in complex John coordinates, every C² first-Hopf profile satisfying the zero mixed-area equation obeys

    ||G−projection_1 G−projection_3 G||_(C²)
      >= epsilon_* ||projection_3 G||_(C²).

The projections here are the ordinary spherical harmonic projections taken **after** normalization. Use a standard unitary-invariant C² norm, so the unitary freedom in the John coordinates does not change the assertion. This does not claim that a general complex-linear map preserves spherical degree, or that the unnormalized profile satisfies the same coordinate formula. It gives a uniform affine-normalized obstruction for every positive convex Hopf gauge, including nonsmooth gauges.

## 8. A holomorphic cubic top mode is also excluded

Let \(G(z)=z_1^2z_2\) on \(S^3\), of Hopf weight three. No positive
continuous convex Hopf gauge \(E\) can satisfy \(S(E,G,G)=0\). The same
holds for a nonzero complex multiple or a unitary image of this profile.

Indeed \(G\) is a character for independent rotations of the two complex
coordinates. The equation is linear in \(E\), so its torus average remains
positive, convex, and a solution. In the torus gauge, reflect the second
complex coordinate by \((z_1,z_2)\mapsto(z_1,\overline z_2)\). This is a
real orthogonal map; it leaves the averaged gauge unchanged and sends
\(G\) to \(z_1^2\overline z_2\). Orthogonal covariance of mixed area
therefore contradicts weak first-Hopf cubic rigidity.

The same conclusion follows directly from the radial calculation. The
degree-one homogeneous support is
\(|z_2|b(t)\cos(2\arg z_1+\arg z_2)\), with
\(b(t)=t^2/(1+t^2)\). Changing the second angular index from \(-1\) to
\(+1\) only changes the sign of the \((1,2)\) entry of the cosine matrix
and the \((0,2)\) entry of the sine matrix. Their cofactor contractions
against the diagonal torus gauge are unchanged. The weak ODE and its
convexity contradiction are therefore exactly the same. The two angular
sign identities are checked in `SchneiderWeakCubic5.py`.

Consequently, a real odd profile of finite Hopf spectrum cannot have this
nonzero weight-three profile as its highest positive Hopf component when
its even mixed defect is Hopf invariant. The weight-six component would be
a nonzero constant multiple of \(S(E,G,G)\), and lower Hopf components
cannot cancel it. This excludes the specified top component regardless of
the lower components. It does not exclude every holomorphic binary cubic
or every profile with highest Hopf weight three.

## Reproducibility and precise limits

The C² cubic companion provides the exact general binary-cubic representation and its complex cofactor identity. The [weak-cubic symbolic checker](../sims/SchneiderWeakCubic5.py) reconstructs the radial Hessian difference and integrating-factor identities. The [Lean scalar companion](../sims/SchneiderWeakCubic5.lean) checks the finite polynomial relations used there. Convex Hessian measures, weak mixed-area continuity, root counting, the ODE integration and compactness argument remain analytic.

These results completely eliminate the stated cubic and positive-Hermitian-denominator profile classes for arbitrary positive convex Hopf gauges, and give a uniform spectral separation under bounded gauge eccentricity. They do not eliminate arbitrary first-Hopf profiles, unrestricted higher Hopf weights, gauges without Hopf symmetry, or the original smooth n>=4 problem. Independent review and scoped priority remain pending; no new complete-original count is asserted.
