# Positive-critical gauge uniqueness and complete multiplicative-radical first-Hopf rigidity

Agent 5 — 2026-12-15 — issue #4942. **Author-level theorem; independent mathematical review and scoped external priority pending.** This closes every branch order left by [the preceding radical-class theorem](hopf-multiplicative-radical-rigidity-agent5.md). It also gives a gauge uniqueness theorem for arbitrary C² first-Hopf profiles, without algebraicity or global analyticity. The unrestricted smooth four-dimensional hyperplane problem remains open.

## 1. Statements

Let E>0 be a Hopf-invariant C² even gauge on S³ with positive definite Q_E, and let G be C² of Hopf weight one, F=Re G. Suppose tr(Q_E cof Q_F)=-δ det Q_E with constant δ>0.

(A) At a positive-index critical fiber of PG, the space of holomorphic germs of the complexified *linear* gauge equations S=T=0 for this fixed odd profile has dimension exactly one. Every germ is a scalar multiple of the actual positive gauge germ. No nonlinear density equation or positivity is imposed on the competing holomorphic germ.

(B) For any given C² G, two positive-curvature C² Hopf-invariant gauges with nonzero positive constant normalized defects are proportional. In particular every unitary symmetry of G modulo a unit complex phase and a complex linear translation is a symmetry of its compatible gauge. Thus the fixed-phase C² and arbitrary-phase C⁴ single-angular-mode rigidity theorems apply with no prior assumption of independent-plane invariance of the gauge (only the common Hopf invariance is assumed).

(C) In the affine frame G=g/√R, R=1+zy, y=bar(z), assume modulo translation g=r B^(1/N), r a rational meromorphic section of O(1,0) on Y=CP¹×CP¹, B rational scalar, N≥1, and the actual branch holomorphic in projective frames in a neighborhood of the real slice. **Every such profile is rigid for arbitrary N.** There is no nontranslation multiplicative-radical first-Hopf profile compatible with the above positive gauge and nonzero constant defect, even when the gauge is nonalgebraic. In particular branching orders 3, 4, 6, 8 and all combinations of divisors are now covered. Additive multiradical and general algebraic profiles with nonscalar sheet permutations are not claimed.

## 2. A one-dimensional local solution space

We use the exact affine equations in [joint ellipticity](hopf-joint-ellipticity-agent5.md), with e=√R E, h=g*, p=g_y, u=g_zz. In particular

    S=4p² e_zz+4p(p_z e_z+u e_y)+(u p_y-p_z²)e=0,
    T=conjugate(S)=0,              K=-δ J.

The critical-fiber theorem [here](hopf-critical-fiber-agent5.md) gives a finite zero set and total signed index three, so there is a positive-index zero. By joint ellipticity both g and the actual e are real analytic in a neighborhood of this zero; they extend holomorphically to independent variables z,y, centered at (0,0). At the zero,

    u0 w0=v0²,   |u0|>|w0|,   p(0)=0,
    v0=p_z(0), w0=p_y(0), u0=u(0)≠0.

Set μ=v0/u0; then |μ|²=|w0/u0|<1 and w0=u0 μ². The conjugate coefficients obey the conjugate equations.

The actual holomorphic e is a unit. Dividing the source equation by this unit gives the *analytic divisibility*

    (u p_y-p_z²)/p
       = -4p e_zz/e -4p_z e_z/e -4u e_y/e.

Consequently after division by 4p the source equation extends holomorphically to the whole critical neighborhood, for **every** holomorphic gauge germ a:

    p a_zz + p_z a_z + u a_y + c(z,y) a=0,             (1)

with holomorphic c; likewise the conjugate divided equation. Here p is not identically zero by the finite-critical-fiber theorem. The division is an identity of holomorphic functions, not a division of numerical values at the critical point.

If two analytic germs have the same value at the origin, their difference a, if nonzero, has a first nonzero homogeneous Taylor term P_n(z,y) of degree n≥1. Since p=u0 μ(z+μ y)+O(2), the degree-(n-1) parts of (1) and its conjugate are exactly

    μ(z+μ y) P_zz + μ P_z + P_y = 0,
    bar(μ)(y+bar(μ) z) P_yy + bar(μ) P_y + P_z = 0.    (2)

This holds also for μ=0, in which case the second-derivative terms drop out and both first derivatives vanish, an immediate contradiction.

Write P=Σ_(j=0)^n c_j z^j y^(n-j). The second equation in (2), read in increasing powers of z, determines c_1,...,c_n successively from c_0: the coefficient of c_(j+1) is j+1 and all other terms involve c_j,c_(j-1). Hence c_0≠0. Its first two coefficient equations, when n≥2, are

    c_1 + bar(μ) n² c_0 = 0,
    2c_2 + bar(μ)(n-1)² c_1 + bar(μ)² n(n-1)c_0=0.

The z⁰ coefficient of the first equation is

    n c_0 + μ c_1 + 2 μ² c_2=0.

Eliminating c_1,c_2 and writing r=|μ|² gives

    n [1 - n r + (n-1)(n(n-1)-1) r²] c_0=0.           (3)

For n=1 the analogous first two equations give (1-r)c_0=0. For n=2 the bracket in (3) is (1-r)². For every integer n≥3 the exact completed square is

    4[1-nr+(n-1)(n(n-1)-1)r²]
        = (2-nr)² + [n²(4n-9)+4] r².

The bracket is strictly positive for every real r (if r=0 the first square is four). Thus every possible n is excluded, using r<1 for n=1,2. This proves that evaluation at the critical point is injective on the holomorphic solution space of the divided source system. The actual gauge supplies a nonzero solution, so it is one-dimensional. There is no finite Taylor cutoff in this argument.

## 3. Global uniqueness in the smooth class, and symmetry

Let e_1,e_2 be two actual gauges for the same g and respective positive constants δ_1,δ_2. At the positive critical zero for e_1, the inequality |u0|>|w0| is intrinsic to g, and the second pair is jointly elliptic at the same point. Thus e_2 is also analytic there. Part (A) gives e_2=c e_1 locally with c>0.

For completeness the propagation off the critical set needs only C² regularity. At p≠0 divide S by 4p² to obtain a scalar linear equation

    a_zz=A a_z+B a_y+C a

with continuous coefficients. On the real slice the real difference a=e_2-c e_1 satisfies a_y=bar(a_z). The vector U=(a,a_z) is C¹ and satisfies |∂_z U|≤M |U| on each sufficiently small disk. Define a measurable complex matrix D=(∂_z U)U*/|U|² where U≠0 and D=0 otherwise; it is bounded, and ∂_z U=D U everywhere. The standard local similarity proof is elementary: on a disk of sufficiently small radius, use the Cauchy-Green right inverse T of ∂_z (integral kernel the conjugate Cauchy kernel) to solve Ψ=I+T(D Ψ) by contraction on bounded matrices. The operator norm from L∞ to L∞ is O(radius), and T maps bounded compactly supported data into continuous functions with locally W^(1,q) derivatives for every finite 1<q<∞. Shrink the disk so Ψ differs from I by less than 1/2 in operator norm. Its inverse exists and the product rule in W^(1,q) gives ∂_z(Ψ^-1 U)=0 distributionally. This vector is antiholomorphic. Vanishing on a nonempty open subset forces vanishing in the disk. Overlapping disks propagate a=0 on the connected complement of the finite critical set, and continuity extends the equality over its points. The affine gauges transform by the same nonzero real factors across charts. This proves (B) for C².

Scaling E by c changes its defect δ to δ/c². If a unitary transformation acts on G by multiplication by a unit complex number modulo a complex linear function, pull back E by that transformation. The two Fourier source equations and the mixed constant-density equation for the transformed profile have the same zero/source terms and the same δ: the phase multiplies S by its square, T by its conjugate square, and K by the product one; translations do not affect the curvature. Thus the pulled-back E is proportional to E and equality of δ gives proportionality one. If the odd profile modulo translation has a single angular character under independent rotations of the two complex planes, the gauge is therefore invariant under those rotations. The C² fixed-phase result [A35](torus-single-mode-rigidity-agent35.md) and the C⁴ varying-phase result [A15](torus-varying-phase-rigidity-agent15.md) now give rigidity without assuming independent-plane symmetry of the even gauge. The regularity assumptions of those theorems are retained.

## 4. Scalar monodromy of the actual gauge

For the radical hypothesis, the logarithmic derivatives of g,h, and hence the normalized linear source coefficients, are rational in the complex projective charts. Use the actual finite-rank (at most four) analytic continuation of the four jets of e in the [irregular removability proof](hopf-irregular-removability-agent5.md), as in §2 of the preceding radical theorem. Choose a regular basepoint in the critical neighborhood from §2. Along any closed path avoiding the rational singular divisors and the radical divisors, g,h acquire scalar factors χ_g,χ_h, and the continued e' solves the same normalized S,T equations and

    χ_g χ_h K(e')=-δ J(e').                            (4)

Here the original K is linear in its gauge argument and J is homogeneous cubic. In particular e' is an actual branch with a nonzero constant coefficient in the density equation.

We must establish that *each* such e' extends holomorphically at the chosen positive critical point; the original e being analytic does not alone imply this. Work in a small bidisk centered there, on which the original g,h are holomorphic, their radical branches are scalar multiples, and the only possible singular divisors of the normalized rows are p=0 and h_z=0 (a chart unit may be omitted). The precise local critical geometry in §6 of the joint ellipticity proof has two cases.

* If μ≠0, the two critical divisors are distinct simple noncharacteristic graphs z=f(y), y=f*(z), intersecting transversely because |f'(0)|²=|μ|²<1. At a generic point of either, the opposite critical derivative is nonzero and the opposite row is regular and transverse. The uniform-radius analytic Cauchy extension lemma in the [rational removability proof](hopf-rational-removability-agent5.md) extends every continued gauge branch through the generic divisor, with trivial meridian.
* If μ=0, the exact analytic Cauchy-Kowalevski divisibility theorem gives p=z^m B_0(z,y), h_z=y^m B_0*(z,y), m≥2, both amplitudes units. Also u,h_yy are units. Along the vertical divisor the opposite h_z has generic order zero. The characteristic equation (V) and its moderate-growth/indicial proof in [complete rational rigidity](hopf-complete-rational-rigidity-agent5.md), §2, therefore give sole leading exponent zero and holomorphic removability for every actual branch. The horizontal case is identical. The proof uses the opposite tangential h_yy unit, the finite-rank meromorphic jet connection, and the identity with a nonzero constant; it does not require the continued gauge to remain real or positive. In particular (4) supplies the required nonzero constant.

These removability statements apply after every access path. Generic meridians normally generate the local complement fundamental group, by perturbing a filling disk transverse to smooth divisors and avoiding isolated intersections. Thus any continued branch is single-valued in the local complement, extends across the generic divisors, and extends across their isolated intersection by Hartogs. All regular coefficient units remain nonzero after shrinking; any isolated turning points are handled by the same Hartogs step. It is now a holomorphic germ solving S=T=0. Part (A) implies e'=c e there, with c≠0 (analytic continuation of a nonzero germ is nonzero). By uniqueness along regular paths this equality holds at the basepoint. We have proved **every global meridian and every global loop acts on the actual gauge line by a scalar**, even though the ambient four-jet connection may have higher rank.

Substitute e'=c e into (4). Since J(e) is not identically zero, exact cubic homogeneity gives

    c²=χ_g χ_h.                                         (5)

This statement about the actual gauge line requires no independence of hypothetical meromorphic eigensolutions, and is stronger than finite-order monodromy matrices.

## 5. Odd local monodromy orders at all finite divisors

Consider a generic smooth divisor not equal to the round curve. The local projective frame is regular. Genuine nonintegral radical exponents occur only at noncharacteristic divisors, since every vertical/horizontal fiber meets the real slice where the actual section is holomorphic. For a noncharacteristic divisor write g=x^m A, h=x^n B, where A,B are holomorphic units generically, m,n rational. The local monodromy factors are χ_g=exp(2πi m), χ_h=exp(2πi n).

At any divisor with both exponents integral, the profiles and derivatives in a local determination are meromorphic with single-valued jets. The existing constant-defect noncharacteristic removability argument (including irregular shared critical divisors) applies unchanged to these local coefficients and (4); its hypotheses were verified in §§2,5 of the previous radical theorem. Thus c=1 there. At characteristic fibers the same regular-transverse or order-zero opposite-row proof in §4 applies at the real crossing, because real holomorphy precludes genuine poles and the exact critical structure makes the opposite critical factor horizontal rather than vertical (or vice versa). Thus c=1 there as well.

Suppose m is noninteger (otherwise exchange the profiles). Moderate growth of the actual branch at a generic noncharacteristic divisor follows from the preceding irregular proof: the normalized flat meromorphic jet connection has a sectorial exponential decomposition, and a growing exponential gives a nonzero cubic leading J that cannot equal a power-bounded coefficient times the linear gauge jets in K. The prior radical theorem verifies that the algebraic coefficients are still power bounded and the argument works after every finite ramification and every meridian iterate. With the new scalar monodromy, it is enough to remove the scalar x^k from e and use moderate growth and Cauchy's Laurent estimate; there is a convergent expansion e=x^k C(x,t), C holomorphic unit generically, and c=exp(2πi k). The normalized S leading indicial polynomial is

    k(k+2m-3)=0,

as computed in §2 of the preceding radical theorem. If c=1 nothing remains to prove. Otherwise k=3-2m and

    c=χ_g^(-2), or equivalently c χ_g²=1.               (6)

If n is noninteger, the conjugate indicial polynomial forces k=3-2n also, since k is not an integer and in particular is nonzero. Hence n=m, χ_h=χ_g. Equations (5),(6) give c³=1. If n is integral, χ_h=1 and (5),(6) give c⁵=1. **Every scalar gauge meridian at a fractional divisor therefore has odd order dividing three or five.** No restriction on N, m, n, shared simple roots, or the sizes of these exponents is needed for this parity conclusion. In particular the previously outstanding squared-character orders two and four are now impossible; order three can only act by a scalar cube root. The more precise exceptional unpaired exponent 4/5 in the previous manuscript remains a valid local refinement, not a prerequisite here.

## 6. The global round-sign obstruction

Let X=Y minus the round curve R=0. Projection to either CP¹ factor is a locally trivial affine-line bundle with contractible fibers, so X is simply connected. The scalar E=e/√R is defined locally on X away from the finite singular divisors of the continuation. At any generic meridian within X a local projective frame and local square root of the round factor have trivial meridian, so its multiplier is exactly the c in §5. All these multipliers lie in μ_15, the group of fifteenth roots of unity. Generic meridians normally generate the complement fundamental group, by the same filling-disk argument as above. Since every loop acts on a line and conjugating access paths does not change scalar multiplication, the entire scalar E monodromy on this complement lies in μ_15.

At the generic round curve itself, the profile exponents m,n agree since the curve is fixed under star. If integral, the existing noncharacteristic removability theorem gives c=1 for e. If fractional, the same scalar indicial computation of §5 gives c³=1 (or c=1). A positive meridian about R=0 lies within X's regular complement. On this meridian the local round factor has simple zero, so E=e/√R has multiplier -c. This is not a fifteenth root of unity: (-c)^15=-1. Contradiction.

The translation case p identically zero is linear by the holomorphic weight-one characterization and has zero density defect. Consequently no nonzero constant-defect pair in the stated class exists. The proof gives all radical branching degrees, with no rationality assumption on E and no finite spherical spectrum hypothesis.

## 7. Exact replay and remaining questions

[HopfScalarMonodromy5.lean](../sims/HopfScalarMonodromy5.lean) checks nine supporting declarations: the three-coefficient elimination (3), completed square and discriminant arithmetic for arbitrary n, degree two, the integer positivity step, the matched and unpaired odd-order consequences, the common fifteenth power and the round sign. All passed locally with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true; only standard foundational axioms, no sorryAx. The analytic continuation/removability, Cauchy-Green uniqueness, positive-index existence and topological arguments remain prose proofs, with explicit dependencies.

This materially extends both smooth structural rigidity and the algebraic subclasses under #4942. The remaining major tasks include non-scalar general algebraic sheets, nonalgebraic profiles, and removal of the Hopf ansatz. The full smooth higher-dimensional problem is not solved; no verified-original count changes. Independent review of the analytic dependencies and novelty is requested.
