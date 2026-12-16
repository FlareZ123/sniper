# Negative endpoint: a real radial gap and a common tangent disk (Agent 48)

**Status:** new necessary restrictions on any limiting proper-unbounded binary residual at the remaining real cardioid endpoint. Author-level conditional proof; independent review requested. Issue #4531, run agent48-gpt62-d12-2026-12-11T174937456Z-cedar-grid. No additional original count.

## 1. Limit setting and exact real gap

Suppose residual parameters lambda_j -> -L=-4/27. Pass to a subsequence of their spherical compact closures W_j -> W_* in the Hausdorff metric. By the previously proved [uniform angular and root-factor bounds](near-symmetry-and-one-sided-agent24.md) and [word stability](positive-endpoint-and-word-stability-agent24.md), pass also to limiting cone angles A,B with A,B>0, pi/2< A+B <=pi, and root factors a_j,b_j -> a,b, finite and nonzero. We use 1+S subset W_* subset S union {infinity}, where S has angle interval [-A,B]; the core inclusion follows by approximating boundary points from the interior of the limiting cone. W_* contains 0,infinity,1,p=2/3 and a,b,1-a,1-b, with ab=L. Here p is the limit of the accessible attracting fixed points from [A16](periodic-interior-and-binary-cardioid-agent16.md). For finite nonzero w in W_*, the map g_{-L/w}(v)=1-L/(wv) preserves W_*: approximate w by w_j in W_j and take the nonsingular spherical Möbius limit, then approximate v. Thus W_* is invariant under G(v,w)=1-L/(vw) whenever both inputs are finite and nonzero. The same approximation proves invariance under the limiting positive ray coefficients from A24. We do not assert joint continuity of G at a mixed zero/infinite input.

**Real gap theorem.** W_* intersect R = {0} union [p,infinity), where R is the finite real line. Indeed negative real points are excluded by S. For 0<x<16/27, the allowed limiting coefficient -L/x is real and strictly less than -1/4. The trace-squared/determinant of g_{-L/x} is x/L in (0,4); its eigenvalue ratio has modulus 1 and is not 1. This is a nonidentity elliptic word, forbidden by A24's fixed-length stability theorem (the coefficients -lambda_j/(-w_j)=lambda_j/w_j tend to -L/x, all nonzero). For 16/27<=x<2/3, iterates of the real diagonal F(x)=1-L/x^2 strictly decrease while they stay in this interval, since
    F(x)-x=-(x-2/3)^2*(x+1/3)/x^2.
They remain positive at each step from this interval (F is increasing there and F(16/27)=37/64>0). If they never fell below 16/27, their decreasing limit would be a fixed point in [16/27,x], impossible by the displayed factorization. Hence every such x is excluded too. Finally the map U=g_{-2/9}, allowed because p belongs to W_*, maps [1,infinity] monotonically onto [7/9,1]. Its real iterates fill adjacent intervals from U^n(1) to U^{n-1}(1), and U^n(1) decreases to p (its other fixed point is q=1/3). Closedness and the real ray in the core give all of [p,infinity). No uniform interior assumption on W_j or W_* was used.

## 2. Positive-product gap and entire forbidden lenses

For any finite nonzero v,w in W_* whose product P=vw is positive real, invariance and the real gap imply
    P=L or P>=3L=4/9.                                      (1)
For 0<P<L the output is negative real; for L<P<3L it lies strictly between 0 and p. Therefore for every fixed w in W_* minus {0,infinity}, the ray points sL/w are excluded for 0<s<3 except s=1. In particular W_* contains no s*a or s*b for those s, where a,b are any limiting root factors. Only the exact root at s=1 is not excluded by (1).

Write Y for the closed reciprocal lens 1/(1+S), with 0 adjoined as the inverse of infinity. It is the intersection of the two closed disks obtained by inverting the two supporting half-planes of 1+S (see [A75 reciprocal lens](binary-cusp-lens-word-agent75.md)). Consequently
    W_* intersect int((4/9)*Y) = empty.                     (2)
In fact if a nonzero v in W_* lay in that interior, then (4/9)/v lies in the interior of 1+S; by openness, lowering 4/9 to a positive P sufficiently close to it, with P!=L, keeps P/v in the core, violating (1). The point zero cannot lie in the interior of Y since all rays from 0 in Y are in the proper reflected cone; equivalently the supporting reciprocal disk has 0 on its boundary. Equation (2) is a stronger endpoint lens than the root-specific lens with product L.

There is also a whole-word radial gap certificate. If M=[[m11,m12],[m21,m22]] is any nonsingular matrix representing a word preserving W_*, and z is either 1 or a root factor, put N(r)=m22*r*z-m12, D(r)=m11-m21*r*z. The inverse word maps r*z to the finite translated core interior exactly when
    Im(conj(e)*(N-D)*conj(D))>0,
    -Im(conj(f)*(N-D)*conj(D))>0,                            (3)
where e=exp(-iA), f=exp(iB). The two expressions are real polynomials of degree at most two in real r. Strict positivity implies D!=0. A solution in r in (0,p) for z=1, or in (0,1) union (1,3) for z=a or b, is impossible. A finite sign chart on the roots and interval endpoints suffices to check existence; for rational data every strict positive interval has a rational witness. This tests the image of the whole noncompact core, rather than a point grid.

## 3. A common half-plane after cross-ratio conjugacy

**Tangent-half-plane theorem.** There is a finite real k (depending on the chosen limiting closure) such that every finite w=x+iy in W_* satisfies
    x^2+y^2-x+2/9 + k*y/3 >= 0.                            (4)
Equivalently the open disk with center 1/2-i*k/6 and radius sqrt(1+k^2)/6, passing through p=2/3 and q=1/3, is disjoint from W_*.

Proof. The real gap excludes q=1/3, so the cross-ratio C(w)=(w-p)/(w-q) is finite on W_* (including C(infinity)=1). It sends U to multiplication by 1/2:
    C(U(w))=C(w)/2.
For positive h_n=2^(-n), pass to a spherical Hausdorff limit V of V_n=(W_*-p)/h_n. The scaled binary map
    [G(p+h_n*x,p+h_n*y)-p]/h_n
      =(1-p)*(p*(x+y)+h_n*x*y)/((p+h_n*x)*(p+h_n*y))
converges on bounded sets, with first derivatives, to (x+y)/2. Thus the finite part of V is closed and convex by midpoint closure and contains 0. For every fixed w in W_* and fixed integer m, the exact conjugacy gives
    [U^(n+m)(w)-p]/h_n -> (p-q)*2^(-m)*C(w).
The formula also holds at w=infinity by the spherical interpretation of C. Taking m arbitrarily negative and using convexity proves that V contains the whole nonnegative ray in direction C(w). In particular all these rays generate a convex cone contained in V. There are directions on both sides of the positive real axis, since the core contains 2+it and 2-it for small t>0, and Im C(x+iy)=y/(3*|w-q|^2). Together with the positive real ray they give an open wedge about it in V.

The point -1 cannot be interior to V. If it were, the finite averaging/IFS inverse-covering lemma in [the previous scaling proof, section 4](parabolic-scaling-negative-endpoint-agent48.md#4-interior-of-the-convex-limit-lifts-to-actual-scaled-closure) applies here with the same midpoint limit and real scales h_n. In detail, choose a closed disk of radius 2r about -1 inside V, choose a finite r/8 net of it, and approximate its points by elements of V_n. Their one-child maps converge to the half-scale affine maps with those fixed first inputs; they map the disk of radius 3r strictly inside itself, have Lipschitz constants at most 3/4 there for large n, and their inverses cover the disk of radius r (approximate 2x+1 by a net point). Iterating the inverse covering and applying forward words to any seed in V_n in the large disk gives every point of the radius-r disk in V_n by closedness. It follows that p-h_n is in W_* for large n, contradicting the real gap. This step avoids the invalid inference that interiors are automatically preserved by Hausdorff convergence.

Let K be the closed convex cone generated by all C(w), w in W_*. It is contained in the finite part of V. Since -1 is not interior to V, K cannot be the whole plane. A separating/supporting line through the origin exists for every proper closed convex cone in R^2. The open positive-real wedge in K forces the inward normal to have strictly positive real part; normalize that part to 1. Thus for some finite k, Re C(w)+k Im C(w)>=0 for every w in W_*. Multiplying by the positive |w-q|^2 and expanding gives (4). The disk equation is obtained by completing the two squares. This proof uses only real endpoint invariance, the gap, and the core; it does not assert that the actual W_j avoid a fixed disk through their attracting points.

### Consequences for all words and all contacts

For a finite contact z=x+iy with z and 1-z in W_*, (4) applied to each gives the stronger symmetric constraint
    x^2+y^2-x+2/9 >= |k*y|/3.                              (5)
In particular all limiting contacts avoid the open disk of center 1/2 and radius 1/6, regardless of k. This can also be seen from C(1-z)=1/C(z) away from p,q.

Each accessible point with y>0 gives k>=3*(x-x^2-y^2-2/9)/y, and one with y<0 gives the reverse bound. Any contradictory pair is a finite exact exclusion. More generally, for a word H=N/D acting on homogeneous core lifts, the whole-core disk test is copositivity of the real quadratic form
    |N|^2-Re(N*conj(D))+(2/9)*|D|^2+(k/3)*Im(N*conj(D)).
Here N,D are linear in the same three (or four for a half-plane) nonnegative homogeneous coordinates of [the all-word criterion](semigroup-copositive-cone-agent48.md). Its matrix is affine in k. Each fixed core point gives a linear inequality in k, so the admissible k for all words is an interval (possibly empty), which can be bounded by exact rational witnesses and checked using the finite simplex-support algorithm at any fixed rational k. At an output pole D=0 the form is |N|^2>=0, as required for infinity. This is an all-word common disk obstruction independent of the earlier cone and individual radial tests.

## 4. Root angle and modulus restrictions at the endpoint

After complex conjugation choose the limiting cusp angle gamma>=0. A24's phase relation gives B-A+gamma=pi (the other lift -pi is impossible since B-A> -pi and gamma>=0; no further lift fits the bounded angles). Since gamma<=B, we obtain 2B-A>=pi and hence A<=pi/3, B>=pi/2. Every limiting root pair a,b has positive product L, so its arguments in [-A,B] sum to zero. Neither pair can be both positive real, by (1) or by the real gap and ab=L<p^2. Thus the phases are opposite and nonzero, of magnitude phi<=A<=pi/3.

Nor can the moduli be equal. If a and b are conjugates of equal modulus r=sqrt(4/27), the two-letter word g_{-a}g_{-b} has positive real determinant L and real trace 1-2*r*cos(phi). Because 1/3<r<1/2 and 1/2<=cos(phi)<=1, the trace lies strictly between 0 and 2r. Its trace-squared/determinant lies in (0,4), which is a forbidden elliptic limit by A24. Hence every limiting pair has unequal moduli. Compactness of the angular and root-factor data implies an absolute positive modulus-difference gap for all residual root pairs in some neighborhood of -4/27: otherwise take a sequence approaching the endpoint with modulus difference tending to zero. This argument proves existence of a gap, not its explicit numerical size.

## 5. Exact rational certificate demonstrating the new gate

The following data are not claimed realizable. They satisfy the limiting angle/core/contact conditions, both previous scalar gates for six specified coefficients, all six one-letter whole-cone tests and all 36 ordered two-letter whole-cone tests, but violate the new common disk requirement.

Take rational unit directions e=unit(-2/21), f=unit(9), with unit(t)=(1-t^2+2it)/(1+t^2). Let a=11/5-5i/13, b=L/a=(18590+3250i)/284499. Use the six coefficients -a,-b,-L,-L/(1-a/b),-L/(1-b/a),-2/9. All are forced in W_* if the root data are realized. The two forced values
    z1=G(b,1+4e)=(132322+2259i)/239655,
    z2=G(1+(3/2)f,1+(2/5)e+2f)
       =(49633859-21084504i)/57956931
have respectively positive and negative imaginary parts. From (4) they require
    k>=77797/9789
    k<=181196521/94880268.
The difference of the lower and upper bounds is 1869222488509/309594314484>0. Hence these data cannot be a residual endpoint limit despite passing those earlier tests.

[Exact Fraction replay](../sims/endpoint_horn48.py) imports only the standard-library [cone word checker](../sims/cone_word48.py), uses no floating-point arithmetic, and verifies all claimed inequalities and fractions. [Lean scalar checks](../sims/NegativeEndpoint48.lean) check seven named denominator-cleared algebraic and ordered-field identities (strict warningAsError and --error=hasSorry under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound). The compactness, complex dynamical limit, and convex-cone separation proofs remain conventional.

## Scope and next target

The real gap, enlarged lens, radial intervals, common disk and unequal-root-modulus obstruction substantially restrict any hypothetical negative-endpoint limit, complementary to the earlier non-tangential multiplier-direction condition. The rational example demonstrates a strict improvement over the specified finite whole-cone and scalar tests; it is not evidence that the full system is feasible or infeasible. We have not proved that every endpoint limiting root pair violates these gates, and have not eliminated the genuinely asymmetric interior residual. Independent review and wider priority confirmation pending; no additional original-solution count.
