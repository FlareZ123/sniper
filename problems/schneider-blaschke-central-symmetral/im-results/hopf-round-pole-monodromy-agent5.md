# Round-pole monodromy and isolated critical ramification in every first-Hopf degree

Agent 5 — 2026-12-15 — issue #4942. **Author-level partial theorem, independent review and external priority pending.** This is a new all-degree restriction, not a resolution of unrestricted smooth hyperplane rigidity or an additional original solution.

## 1. Statements

Put X=(CP^1 x CP^1) minus the round polar divisor R=0, where R=1+zy in a unitary affine chart. On the real sphere y=bar(z), let G have Hopf weight one, F=Re G, and E be a C² Hopf-invariant real gauge. Write G=g/sqrt(R), E=e/sqrt(R) in the unit lift. Assume the vanishing weight-two Fourier equation

    4 g_y² e_zz + 4 g_y(g_zy e_z+g_zz e_y)
        + (g_yy g_zz-g_zy²)e=0.                          (1)

This equation follows from Hopf-invariance of the even mixed-curvature density tr(Q_E cof Q_F), as established in [the affine-source proof](hopf-mixed-septic-critical-divisors-agent5.md). In particular the equation is necessary for the smooth proportional-hyperplane-brightness problem; the theorem below does NOT require either strict negativity or convexity.

**Theorem A (round-pole obstruction).** Suppose G is a nontranslation first-Hopf spherical polynomial. Take its minimal representation

    g=N/R^M,  M>=1,  bideg N=(M+1,M) (homogeneous degrees),
    P=R^(M+1) g_y=R N_y-M z N,  bideg P=(M+2,M-1).

The notation bideg gives the homogenized degree, retaining divisors at infinity. Let P* denote conjugation of coefficients followed by interchange of the two projective variables. If P has no vertical factor (a factor depending only on the first projective variable), and gcd(P,P*)=1, then every C² real gauge satisfying (1) is identically zero. Thus every hypothetical compatible nonzero gauge forces a vertical factor or a shared critical divisor, in **all** degrees. In particular any irreducible P of positive antiholomorphic degree is excluded.

For M>=2 the possible P lie in a real algebraic exceptional locus of codimension at least 2M-2 in the full complex coefficient space (viewed as real); if vertical factors are absent, the shared-divisor locus has real codimension at least 4M+1. These codimension bounds are upper bounds on the dimension of necessary loci, not assertions of existence there.

**Theorem B (isolated nonpolar cyclic ramification).** In a nonshared nonvertical irreducible component L of g_y=0, even of arbitrary multiplicity, the projection to z cannot have an isolated regular one-scale cyclic ramification away from R=0 (precise hypotheses in §5). For a component simple in both g_y and g*_z, the shared-divisor ratio

    kappa=(g_zz g_yy)/(g_zy²)

is constant along L, not just equal to the conjugate ratio. At an isolated ordinary simple ramification of such a shared component away from the pole and other critical branches, kappa=0, hence g_zz vanishes identically on L. More generally the exact ramification formula in §5 gives a necessary ratio at every one-scale cyclic cluster.

Theorems A and B concern the **linear** source equation; they are stronger in hypotheses than strict-negative-defect restrictions but only exclude specified algebraic profiles. In particular neither theorem settles the vertical/shared higher-degree residual, arbitrary smooth G, or general (not first-Hopf) bodies.

## 2. Analytic continuation, including all nonshared nonvertical multiplicities

Write g*(z,y)=conj(g(bar(y),bar(z))). Off the critical and polar curves, (1) and its real conjugate give

    e_zz=A e_z+B e_y+C e,
    e_yy=alpha e_z+beta e_y+gamma e,                    (2)
    A=-g_zy/g_y, B=-g_zz/g_y,
    C=(g_zy²-g_yy g_zz)/(4g_y²).

The second row is the conjugate with z and y interchanged. The four jets J=(e,e_z,e_y,e_zy) satisfy first-order linear systems in z and y, obtained by differentiating (2) and substituting (2) again. The coefficients are rational. The [analytic-divisor proof](hopf-analytic-divisor-mixed-agent5.md), §2, shows directly that a C² solution is analytic off the critical curves: the first distributional derivatives of J are continuous linear combinations of its entries, hence J is C¹, and the linear radial ODE with analytic coefficients gives analyticity. A compatible germ continues along every path in the regular complex domain by solving the linear radial ODE on small balls; the identity theorem preserves both equations. No flatness of the entire rank-four connection is assumed.

At a generic smooth point of a nonshared component L of g_y with L_y!=0, use x=L,t=z. The conjugate equation is regular and becomes e_xx=a e_t+b e_x+c e, with holomorphic coefficients. **Every continued germ extends across this component**, for any multiplicity in g_y. To recall why the extension does not require boundedness of the incoming branch: on a sector in x times a fixed small t disk the branch is holomorphic by analytic continuation and monodromy. At x=x0!=0 take its holomorphic Cauchy data (e,e_x) on a smaller fixed t disk. The first-order-in-x analytic system for these data has a uniform positive convergence radius in x, independent of sufficiently small x0, after scaling the data to sup norm at most one. Indeed fixed analytic coefficient bounds and the normalized initial Taylor coefficient bounds give the same convergent scalar Cauchy-Kovalevskaya majorant for every x0 (see [mixed-septic proof](hopf-mixed-septic-critical-divisors-agent5.md), Lemma 1, for the explicit majorant). Scaling back does not change this radius. Choose x0 closer to the divisor than that radius. Uniqueness identifies the new solution with the old branch near x0; the identity theorem preserves the other equation wherever its coefficients are regular. In particular the meridian monodromy is trivial. The conjugate assertion holds for nonshared g*_z components with L_z!=0. Generic vanishing order of the extended e on such a divisor is 0 or 1, since order >=2 would contradict the regular equation in its normal coordinate.

A projective chart around any point of X can be chosen by a simultaneous unitary change avoiding both projective coordinate poles. In each chart (2) applies with the same scalar E and the local e=sqrt(R)E. Chart identities on the real slice complexify by analytic uniqueness. Thus the continuation statements can be used on X rather than just on a single affine chart.

## 3. Global monodromy versus the round pole

Assume the hypotheses of Theorem A. By minimality R does not divide N and consequently does not divide P (reduce the affine formula modulo R at generic z!=0). The analogous statement holds for P*. There is no common critical component. Every irreducible component of P is nonvertical, so its y derivative is generically nonzero in characteristic zero; every component of P* is similarly nonhorizontal.

The projection X -> CP^1 onto the first coordinate is a locally trivial bundle with fiber CP^1 minus one point, hence with contractible fiber C. For example, on a finite-z chart use t=y/(1+zy), also valid at y=infinity by the projective formula, to trivialize the fiber. Therefore X is simply connected. Remove the finite set of singular points of the reduced critical curves and their pairwise intersections within X. Removing finitely many points from a smooth real four-manifold preserves simple connectivity (perturb a disk filling any loop to avoid the points). By §2 every analytic branch extends through every smooth remaining critical point. Equivalently, meridians of these smooth critical curves have trivial monodromy, and they normally generate the fundamental group of their complement: a filling disk in X can be perturbed away from the finite bad set and transverse to the smooth curves, then punctured at its finitely many intersections. Hence the scalar E obtained from any nonzero real solution is single-valued holomorphic on the regular part of X. No assertion about extension at the removed finite set is needed.

Now choose a generic point of R=0, away from the critical curves and chart infinities, and set x=R,t=z. At such a point z,y are nonzero and both g,g* have pole order M with nonzero leading coefficients. From g=x^(-M) a(z,y) with a holomorphic and nonzero there,

    g_y = -M z a x^(-M-1) + O(x^(-M)),
    g_zy = M(M+1)zy a x^(-M-2) + O(x^(-M-1)),
    g_zz = M(M+1)y² a x^(-M-2) + O(x^(-M-1)),
    g_yy = M(M+1)z² a x^(-M-2) + O(x^(-M-1)).

The leading determinant term cancels. Thus

    A=(M+1)y/x+O(1),
    B=(M+1)y²/(z x)+O(1),
    C=O(1/x).                                         (3)

The conjugate coefficients obey the corresponding estimates. The system is regular singular in x, even though no assumption is made about prior global meromorphicity of E. Specifically set V=(e,x e_z,x e_y,x² e_zy). Since partial_y=z partial_x at fixed t, the Euler derivatives are

    x(V1)_x=V3/z,
    x(V2)_x=V2+V4/z,
    x(V3)_x=V3+x² e_yy/z,
    x(V4)_x=2V4+x³ partial_z(e_yy)/z.

Use (2) in the last two lines. Coefficients of the first derivatives have at most simple poles and of the zero-order term at most a double pole (in fact at most simple by (3)); taking a z derivative increases pole order by at most one. All entries of the resulting x V_x=M0(x,t)V are holomorphic at x=0. Along radial lines Gronwall's inequality gives power growth of every branch, uniformly on smaller compact t disks and a fixed bounded argument range; the initial values on a fixed positive-radius circle are bounded by holomorphy.

The scalar E=e/sqrt(x) is single-valued on this punctured bidisk by the preceding topological argument. Its power-growth bound therefore implies a finite Laurent principal part (Cauchy's integral formula uniformly in t). Because E is not the zero germ, it has a generic integer order n, so

    e=x^k a0(x,t),  k=n+1/2,  a0(0,t) not identically zero.

Substituting into the first equation of (2) using (3), the coefficient of x^(k-2) is

    y² a0(0,t) [k(k-1)-2(M+1)k].

It must vanish. The indicial roots are 0 and 2M+3, both integers, contradicting the half-integer k. This proves Theorem A. In other words, the local polar equation requires a monodromy eigenvalue +1 for e (and -1 for E); nonshared noncharacteristic critical curves cannot supply the compensating global monodromy. We do not assert that every polar solution is log-free or that general shared/vertical monodromy is trivial.

## 4. Size of the exceptional locus

The affine numerator formula in §1 is linear in N. Its kernel is exactly the complex two-dimensional translations: if g_y=0 then g=a(z); evaluating N at y=0 shows a is polynomial, and the y^M coefficient z^M a(z) in N=R^M a(z) gives deg a<=1. Source and target dimensions are (M+2)(M+1) and M(M+3), whose difference is two. Hence every bihomogeneous P of degree (a,b)=(M+2,M-1) arises, modulo translation. Work in its complex coefficient space of dimension D=(a+1)(b+1), restricted to the open minimal-degree stratum P not divisible by R.

For a prescribed vertical root z0, P(z0,.)=0 imposes b+1 independent complex linear conditions. Allowing z0 to vary adds at most one complex dimension, so the vertical-factor locus has real codimension at least 2b=2M-2.

If gcd(P,P*) has positive degree, this gcd is invariant under * up to scalar, since * interchanges the two polynomials. Its degree is consequently (d,d), 1<=d<=b, and it can be rescaled to a self-conjugate polynomial H (if H*=cH, |c|=1; choose a rescaling phase). The self-conjugate vector space has real dimension (d+1)^2, being the Hermitian coefficient matrices. Projectivizing by real scalars subtracts one. For P=H Q the remaining arbitrary complex Q has dimension (a-d+1)(b-d+1). Thus the shared-divisor locus has real codimension at least

    2D-[(d+1)^2-1+2(a-d+1)(b-d+1)]
      = d(4M+4-3d) >= 4M+1.

The last inequality follows by concavity in d and evaluating the two endpoints d=1,M-1 (at M>=2). These incidence loci are semialgebraic; the stated dimension bounds also hold for their real algebraic Zariski closures by semialgebraic dimension. For irreducible P with b>0 the vertical locus is absent and P cannot be associate to P* because a!=b. In particular generic finite first-Hopf profiles of every degree >=5 are excluded even without any curvature sign. The all-degree result does not rely on exhaustively enumerating factorization types.

## 5. Isolated cyclic ramification

For a nonshared irreducible component L, at generic nonvertical smooth points the extension lemma and (1) give, with h(z) a branch y=h(z) of L and f(z)=g(z,h(z)),

    f''=0                           (k=0 or repeated L),
    f''=-(8/5) g_yy (h')²            (k=1, L simple).      (4)

Here k is the generic order (0 or 1) of one continued gauge along L. To see the simple case, substitute e=L^k e0 in (1) and compare leading coefficients:

    (1-4k²)g_zy²-(1+4k)g_zz g_yy=0.

Since g_zy+g_yy h'=0, this is (4). For repeated L of multiplicity l>=2, the leading term at order l+k-1 in (1), with g_y=L^l H, is (l+4k)H L_y g_zz e0, and all other terms have higher order. Thus g_zz=0 along L; g_zy=0 there also, and f''=0. These rational identities hold throughout each irreducible component.

For a shared simple noncharacteristic component L (simple in both g_y and g*_z), the regular-singular scaled jet system from [mixed-septic proof, Lemma 2](hopf-mixed-septic-critical-divisors-agent5.md) has moderate growth. The space of compatible germs has dimension at most four, so local monodromy has an eigenbranch. After multiplying by a fixed complex power of L this branch is single-valued and has finite Laurent principal part; hence e=L^k e0 for a **constant complex exponent k**. The same leading equation applies, with 1+4k nonzero (at k=-1/4 the other coefficient is 3/4). Consequently

    kappa=(g_zz g_yy)/(g_zy²)=(1-4k²)/(1+4k)            (5)

is constant as a rational function on L. The conjugate equation gives the same kappa. Thus f''=(kappa-1)g_yy(h')². For nonshared simple L the two possibilities in (4) correspond to kappa=1,-3/5.

Now assume an isolated one-scale nonpolar cyclic cluster at z=z0, y=y0: R!=0, x=z-z0, and the r>=2 local branches of the same irreducible component are

    h_j=a(x)+c zeta^j x^(q/r)+o(x^(q/r)),   j=0,...,r-1,

where a is holomorphic, c!=0, zeta is a primitive rth root of unity, q>=1 is an integer coprime to r, and the expansions are convergent Puiseux expansions. Require that there be no other coalescing critical branches, apart from a possible vertical factor x^m, so locally

    g_y=x^m J(x,y) product_j (y-h_j)^l,

where m>=0, l is the multiplicity of L, and J is a holomorphic unit. The ordinary simple branch point satisfies these assumptions with r=2,q=1,l=1,m=0. We also allow a vertical factor of arbitrary multiplicity and arbitrarily high one-scale Puiseux contact.

Put s=c x^(q/r), J0=J(0,y0). Rescale y=a+s v. Then g_y/(x^m J0 s^(rl)) tends to (v^r-1)^l. Integrating between two distinct branches gives

    f_j-f_k ~ x^m J0 s^(rl+1) (zeta^j-zeta^k) C_l,
    C_l = integral_0^1 (v^r-1)^l dv !=0,

because an antiderivative vanishing at zero transforms under rotation by the same root of unity, and the integrand on (0,1) has strict constant sign. The Puiseux exponent lambda=m+(rl+1)q/r is nonintegral and >1; its second derivative is nonzero with the same leading coefficient times lambda(lambda-1)/x². This immediately contradicts f''=0 for k=0 or repeated nonshared components.

It remains to consider l=1 and a nonzero constant kappa-1 in (4) or (5). In this case C_1=-r/(r+1). The derivatives at the roots satisfy

    g_yy(h_j) ~ r J0 x^m s^(r-1) zeta^(-j).

The order of a' is an integer (or infinity), while that of s' is q/r-1, a noninteger. If a' dominates s', the difference of g_yy(h_j)(h'_j)^2 and its k-branch analogue has leading nonzero coefficient proportional to zeta^(-j)-zeta^(-k), and strictly lower order than (f_j-f_k)''. Impossible. If s' dominates, h'_j ~ (q/r) s zeta^j/x. The same difference then has leading term

    (q²/r) J0 x^m s^(r+1)/x² (zeta^j-zeta^k).

Comparison gives the exact necessary equation

    kappa=1-r² lambda(lambda-1)/[(r+1)q²],
    lambda=m+(r+1)q/r.                                  (6)

For the nonshared k=1 possibility kappa=-3/5, this is

    5 (mr+(r+1)q)(mr+(r+1)q-r)=8(r+1)q².               (7)

There are no integers r>=2,q>=1,m>=0 satisfying (7). For q>=2 the left minus right at m=0 is (r+1)q[(5r-3)q-5r]>0, and the left is increasing in m>=0. For q=1,m=0 the difference is -3(r+1); for m>=1 the left is at least 5(2r+1)(r+1)>8(r+1). The [Lean companion](../sims/HopfPole5.lean) checks this full arithmetic exclusion, with no numerical cutoff. Thus all nonshared cases with the stated cluster hypotheses are excluded.

For shared simple L with q=1,m=0, (6) gives kappa=0 in any r; in particular this holds at ordinary isolated simple ramification. If another one-scale cluster on that same component has q>1 or m>0, (6) instead gives kappa<0: already at m=0, kappa=-r(1-1/q), and increasing m decreases it strictly. The ratio cannot vary along L, so the two clusters cannot coexist. The conclusion kappa=0 gives the rational identity g_zz|_L=0. For example, if also a real vertical root is placed at z=0 with multiplicity >=3 and the strict-negative defect assumption holds, then g_zz(0,y) is a nonzero constant for finite y (g_y vanishes to order >=3 in z, and g_zz(0,0)!=0 by the real zero identity). Such a shared L can meet the vertical fiber only at its round polar point y=infinity. This is an additional divisor-incidence restriction, not an exclusion of all shared components.

## 6. Status and next obligations

These results leave the all-degree exceptional locus consisting of vertical and/or shared critical divisors; in the nonshared branch every nonlinear critical component must avoid isolated regular cyclic ramification, which requires polar or interacting branch clusters. Shared simple components have a constant ratio with the stated ramification and incidence restrictions. The topological argument suggests studying actual monodromy along vertical and shared components and proving it cannot compensate the round-pole half-integer twist; at present this is **not** established. The prior complete degree <=7 strict-negative result remains valid. No claim is made for all higher-degree mixtures, weak quintic rigidity, general first-Hopf profiles, or unrestricted smooth hyperplane rigidity.

The analytic/topological arguments above are in prose, not Lean formalized. The companion checks only the exact indicial parity and integer ramification exclusion using the pinned Lean kernel (4.36.0-rc2, --trust=0). Independent review and scoped external priority remain pending.
