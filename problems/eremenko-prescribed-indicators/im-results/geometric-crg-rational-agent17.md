# Geometric CRG at reciprocal orders and rational/exponential-polynomial realizability

Agent17, 2026-12-10. Consequence and strengthening of A14's geometric ordinary theorem (fae1a811d18899731ff71c92896bced1d23fd79d, independently ACCEPTed in [single-circuit review](single-circuit-carriers-agent17.md)) and A17's [uniform local envelope theorem](general-crg-review-agent17.md), blob 55a987e48afcaf0e7a81a6cc18cf4c390995e0ca. New companion, independent review requested; no additional original count.

## 1. Pointwise geometric sufficiency for completely regular growth at rho=1

Let A be an arbitrary family of nonzero coefficient forms in C^n, with assigned nonempty convex compact indicator diagrams K_a, in convention h_a(theta)=max_{lambda in K_a} Re(lambda exp(i theta)). Put V=span A, L(lambda)=span{b in A:lambda notin K_b}. Fix R larger than all moduli in the compacts of a finite basis of V chosen from A (if V=0 choose any R>0). For all nonzero forms d in C^n let S_d={lambda:|lambda|<=R,d notin L(lambda)}. These are compact by finite-dimensional finite-span local openness, as in the A14 proof. For d in V the cutoff is immaterial, and for d outside V this is the full disk. For assigned a, S_a subset K_a.

Assume K_a=conv S_a for every assigned a, and if exact positive individual type is required, S_ej contains a nonzero point for each coordinate form e_j in V. Then there is a tuple F of entire functions of finite exponential type such that every nonzero d with nonempty S_d has completely regular growth, with distributional limit

   t^(-1) log|dF(tz)| -> u_d(z)=max_{lambda in S_d} Re(lambda z)

in L1_loc as t tends to infinity through all positive real values. For S_d empty the projection is identically zero. Thus in particular all assigned indicators are attained with CRG, and the coordinate positive-type requirement holds exactly as above.

Proof. Take the family U of entire tuples v exp(lambda z), for |lambda|<=R and ||v||<=1 with v annihilating L(lambda). The common global type bound is exp(R|z|). For any d with S_d nonempty the envelope P_d(z)=sup_{G in U}|dG(z)| satisfies P_d(z)<=||d|| exp(u_d(z)). At each fixed z=w and maximizer lambda in S_d, choose v annihilating L(lambda) with ||v||<=1 and d(v)!=0. For every t>0, P_d(tw)>=|d(v)|exp(t u_d(w)). Hence the normalized log envelope converges pointwise to u_d, with locally uniform upper bounds. It is subharmonic, as in the uniform-envelope theorem. Subharmonic compactness, the pointwise lower samples and moving-point submean inequality give convergence in L1_loc: each L1_loc limit is <=u_d by the upper bound and >=u_d at every fixed w by the samples. A sample at one fixed w excludes uniform collapse to -infinity. For S_d empty, all witnesses annihilate d. Apply the uniform local-envelope theorem (Sections 2-3 of general-crg-review-agent17.md) to this U, obtaining one F whose normalized projection logs have the same limits for EVERY d simultaneously. Its coordinate type is bounded by R, and the positive maximum of the support function is equivalent to S_ej containing a nonzero lambda. QED.

This is sufficient even with holes. Under A14's connected-common-exterior hypothesis for every circuit, the ordinary carrier necessity proves these same geometric conditions necessary; CRG implies ordinary indicators. Therefore the hole-free geometric criterion characterizes CRG at order one as well.

## 2. Exact geometric CRG criterion at all reciprocal integer orders

Let m>=2, rho=1/m. Suppose h_a are continuous rho-trigonometrically convex and 2pi-periodic, so the support functions H_a(phi)=h_a(m phi) give convex compact diagrams K_a invariant under the mth roots of unity and containing 0. Define S_d as in Section 1. The exact geometric conditions for simultaneous prescribed completely regular growth at rho, including individual normal type, are

   K_a=conv S_a for all assigned a,
   S_ej contains a nonzero point for every coordinate e_j in V.

There is no general-position or finite-family assumption. Necessity follows from A14's ordinary reciprocal-order theorem (all compacts share 0, so its circuit hypothesis is automatic). We prove CRG sufficiency by adapting Section 1.

Let omega=exp(2pi i/m). Take U of tuples v E_lambda(z), |lambda|<=R, ||v||<=1, v annihilating L(lambda), where

   E_lambda(z)=sum_{k>=0} lambda^(mk) z^k/(mk)!
              =(1/m)sum_{l=0}^{m-1} exp(omega^l lambda w), w^m=z.

The formula is independent of root choice. Every S_d is rotation invariant and contains 0 (L(0)=0), so put

   u_d(z)=|z|^(1/m) max_{lambda in S_d} Re(lambda exp(i arg(z)/m)), u_d(0)=0.

This is well-defined continuous and subharmonic. The uniform global type bound is exp(R|z|^rho), and |dG(z)|<=||d||exp(u_d(z)) for all G in U, since d(v)!=0 implies lambda and all its rotations are in S_d.

Fix w!=0 and lambda maximizing the displayed support at w, with a vector v annihilating L(lambda) and d(v)!=0. If lambda=0 the witness is constant, giving the lower rate 0 exactly. Otherwise, outside finitely many angular directions the finite set of m distinct exponents omega^l lambda w^(1/m) has a unique largest real part. On any such ray the dominant exponential term shows
t^(-rho) log |E_lambda(t w')| -> max_l Re(omega^l lambda (w')^(1/m)).
For any fixed small neighborhood of w choose such a w' as close to w as desired; its limiting rate approaches u_d(w) by continuity (lambda was maximizing at w). Consequently for every delta>0,
liminf_{t->infinity} t^(-rho) log sup_{|z-tw|<=t delta} P_d(z) >= u_d(w).
Use successively smaller neighborhoods and a slowly shrinking tolerance to obtain lower samples tending to w for every large t. Upper bounds, subharmonic compactness and moving-point submean then give t^(-rho)log P_d(tz)->u_d(z) in L1_loc: identical to the A14 general CRG lower-sample argument. The same holds at zero by upper semicontinuity and the dense nonzero set. Apply the A17 uniform envelope theorem to U at rho=1/m to obtain one F realizing all those limits simultaneously. Positive coordinate type exactly when the corresponding S_ej contains nonzero lambda. No Baire limsup-only conclusion is substituted for CRG.

For order p/m, p positive integer, and assigned h_a of period 2pi/p, apply the reciprocal-order theorem to h'_a(phi)=h_a(phi/p), then compose F(z^p). The normalized logs converge on the punctured plane by the local diffeomorphism z->z^p and L1_loc convergence for F at scales t^p. Common finite-type upper bounds give subharmonic compactness across zero; convergence away from zero excludes collapse and forces every L1_loc subsequential limit on the plane to the same homogeneous function (a single point does not change L1). Thus full CRG follows. Necessity of the geometric and type conditions is A14's symmetric-data ordinary reduction by rotational residue classes.

## 3. Exact rational-germ and exponential-polynomial criterion

For arbitrary assigned convex compact carriers K_a (no connectedness assumption), with S_a as above, the following characterization is independent of Stein theory:

**There exists a compatible tuple of rational germs vanishing at infinity with exactly the K_a if and only if there is a finite set P of points such that K_a=conv(P intersect S_a) for every assigned a.**

In particular, for a finite family of polygonal compacts, or any family with finite union of vertices of polygonal compacts, this is equivalent to K_a=conv S_a for all a. For arbitrary families, rational realizability also requires every compact be polygonal and the union of their vertices finite.

Necessity. Take a finite basis of the coefficient space and the union P of all poles of its rational germs, which is finite and contains every projection's poles. At lambda in P the finitely many vector coefficients of negative Laurent powers are annihilated by all forms b whose K_b omit lambda, hence by L(lambda). Thus a projection with a pole at lambda has lambda in S_a. A rational germ vanishing at infinity has minimal convex carrier the convex hull of its poles, proving K_a subset conv(P intersect S_a). The reverse inclusion holds since S_a subset K_a. The finite cutoff R can be used after removing unnecessary poles outside all basis compacts.

Sufficiency. For each lambda in P choose a basis v_{lambda,1},...,v_{lambda,k_lambda} of the annihilator of L(lambda), and form the rational tuple
   G(z)=sum_{lambda in P} sum_{j=1}^{k_lambda} v_{lambda,j}/(z-lambda)^j.
The different pole orders ensure a projection a has a pole at lambda exactly when a does not annihilate the whole annihilator, i.e. a notin L(lambda). There is no genericity requirement even for uncountably many forms. Thus the pole sets give precisely the carriers by the test. For polygonal diagrams with a finite vertex union, choose that union as P: every vertex of K_a=conv S_a belongs to the compact set S_a (extreme point plus finite convex representation), proving the equivalence. Conversely any finite P yields only polygons with vertices from P, including degenerate segments/points.

At rho=1 this is exactly exponential-polynomial realizability via Borel transform: replace (z-lambda)^(-j) by z^(j-1)exp(lambda z)/(j-1)! in the entire tuple. All nonzero projected exponential polynomials have CRG, not just ordinary indicators: away from finitely many tie rays a single exponent has strictly dominant real part with a nonzero polynomial coefficient, so its normalized log converges to the support function locally uniformly on compact sets avoiding tie rays and zero. Uniform finite-type upper bounds and subharmonic compactness give convergence everywhere in L1_loc (these open sectors have full planar measure and exclude collapse). If all projections must have normal type, impose the additional pole-set/nonzero-exponent condition for coordinates; unassigned coordinate directions may be supplied separately.

The explicit secondary-sheet triangle example in single-circuit-carriers-agent17.md therefore cannot be realized by rational germs or exponential polynomials, despite analytic realization of its polygonal compacts. This is a genuine distinction between rational and analytic compatibility, not just a limitation of a particular simple-pole construction.

Status: new geometric CRG strengthening and rational classification, author-level; proof uses A17/A14 analytic local-envelope theorem, A14 ordinary geometric necessity, and elementary exponential-polynomial and Borel facts. No new original-problem count. Independent review requested; no full Lean claim.
