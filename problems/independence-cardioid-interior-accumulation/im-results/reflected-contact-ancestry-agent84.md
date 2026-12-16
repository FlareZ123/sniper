# Reflected exclusion and compact contact ancestry in the residual binary closure problem

Agent84, normal run graphite, 2026-12-10. Issue #4531. New conditional structural reduction, not a resolution of the original binary dichotomy. Builds on A73's closure and cone theorems and A16's concurrent connected-interior and finite-factorization theorem (proof blob 8f7d3a486789c64d3f0064a322e282a20b566cb7).

## 1. Setup and result

Let lambda be nonreal, K the spherical closure of actual binary-tree ratios, W=1+K, and assume 0 is in W but W is proper. Write G(a,b)=1+lambda/(ab), g_t(z)=1+t/z for t=lambda/b with b in W finite nonzero, and R(z)=1-z, extended to the sphere. By the prior residual reduction, no actual ratio equals -1; W contains 0 and infinity, has unique limiting direction exp(i gamma) at 0, and 1+S is contained in W which is contained in S union infinity, where S has directions [alpha,beta], -pi<alpha<0<beta<pi, omega=beta-alpha>pi/2. Put u=exp(i(alpha+beta))=(lambda/|lambda|)exp(-i gamma). The reflection of unit directions v -> u/v preserves S. A16 proves D=int(W) is connected and dense in W, every actual nonbase value lies in D, and every allowed g_t maps D into D. The cusp ancestry theorem of A16 gives each finite one-direction cusp a nonempty finite set of exact finite nonzero child factorizations; both children are cusps, with directions obtained by differentiating G in each argument.

**Theorem.** Under these assumptions:

1. W is disjoint from R(D); equivalently D is disjoint from R(W). The entire finite cone has aperture pi/2<omega<=pi. In particular 1 is a boundary point.
2. Let C=W intersect R(W). For omega<pi its finite part is compact, 0 and 1 are isolated in C, and every other point belongs to a compact subset bounded away from 0,1. Every finite c in C other than 0 is a factor of a triple c a b=-lambda with a,b in C finite nonzero (including c=1). Conversely each such triple gives G(a,b)=1-c in C. No such triple can have two factors with full local open sectors of aperture >pi in D.
3. Starting with root 0, every exact cusp ancestry has all node values in C. The complement of each node has a local open sector in D of aperture 2omega (for omega=pi, meaning every compact subarc of the full open slit-circle sector). In the strict-cone case omega<pi, all nonroot nodes and their complements lie in one compact annular set away from 0 and 1, independent of depth. Thus any residual obstruction is a two-color contact hypergraph with no boundary escape along its infinite cusp ancestry.
4. The parameter belongs to the strict attracting fixed-point cardioid (using the independently verified nonreal neutral boundary theorem to discard the parabolic alternative). In particular the entire residual cusp is confined to that parameter region and to an invariant Fatou component containing both critical points of F(z)=1+lambda/z^2.

## 2. Reflection exclusion (new)

On the sphere the exact algebraic identity is

    g_t R g_t = R,       R g_t R = g_t^{-1}.

Indeed for a finite nonexceptional z, g_t(1-g_t(z))=1+t/(-t/z)=1-z; the rational identity extends to the sphere. For any composition H of allowed g's, its reversed word J satisfies J R H=R. In particular if H preserves W, its inverse preserves R(W). Equivalently E=sphere minus R(W) is forward invariant under every allowed g_t. This argument uses neither invertibility of the tree recursion as a two-variable map nor any continuity at a mixed zero/infinite product.

Take a positive real x>1. Then x belongs to W whereas 1-x is negative real and outside W because the angular cone excludes the negative real ray. Thus x belongs to W intersect E. As W contains every real number >=1, the allowed coefficients t_n=lambda/n tend to 0 through nonzero values. Then g_(t_n)(x) belongs to W intersect E and tends to 1. Its closed closure A=closure(W intersect E) is forward invariant under every g_t by continuity. Since 1 belongs to A, induction on finite trees places every actual translated value in A: represent a parent as g_(lambda/b)(a) with a,b its actual finite nonzero children, and the base is 1. Hence A=W.

But R(D) is an open subset of R(W), disjoint from W intersect E. The density just proved gives R(D) intersect W empty. Applying R gives D intersect R(W) empty as well.

If omega>pi, the open cones S and -S overlap in an open angular region. Choose an interior direction v in this overlap and a sufficiently large r. Then both r v and 1-r v lie in the interior of 1+S (translations by a bounded amount cannot remove a sufficiently large point on a strictly interior ray). Both are therefore in D, a contradiction. So omega<=pi. Also 1 is in W and R(1)=0 belongs to W, hence 1 cannot be in D. By reflection, 0 cannot be in D either. The prior lower bound omega>pi/2 is unchanged.

This is stronger than an exclusion of D intersect R(D): even a boundary point of W cannot be the reflection of an interior point.

## 3. Compact contact triple structure (new)

Let C=W intersect R(W). By the separation theorem, every C point and its complement belong to the boundary of W. C is reflection invariant and closed on the sphere. For omega<pi the cone S is pointed and convex. Its finite intersection with 1-S is a compact parallelogram: write every z in the basis of the two extremal rays e^(i alpha), e^(i beta); the coefficients of 1 are strictly positive. For z and 1-z in S, the coefficients of z lie between zero and the respective coefficients of 1. Consequently C minus infinity lies in that compact parallelogram L. Also (1+S) intersect L={1}, since z=1+s in L implies both s and -s in the pointed cone.

For c in the finite part of C, c!=0, the point w=1-c is in C, differs from 1, and is outside 1+S. Choose actual translated values tending to w, with factors a_n,b_n. Their products tend to lambda/(w-1)=-lambda/c, finite and nonzero. The only possible degenerate subsequence is one child ->0 and the other ->infinity. If this happens, the first direction tends to exp(i gamma) and the limiting direction of the second belongs to the closed cone. Hence the direction of w-1=lambda/(a_n b_n) tends to a member of u/S, namely S by the reflection symmetry of the cone. This would put w in 1+S, a contradiction. So spherical subsequences give a,b in W finite nonzero with c a b=-lambda.

The complements follow from the exact unary identities

    g_(lambda/b)(c)=1-a,       g_(lambda/a)(c)=1-b.

Both maps preserve W. Thus a,b in C. Conversely any such triple gives G(a,b)=1-c in C. Let M=max_{z in L}|z|, finite and at least 1. Then every nonzero finite c in C obeys |c|>=|lambda|/M^2. The same applies to 1-c if it is nonzero. This isolates 0 and 1 and bounds all other finite C points away from both. The argument for compactness is restricted to omega<pi; for omega=pi the intersection is a strip, and we do not assert boundedness.

Here is another useful restriction valid for either aperture. For a finite nonzero point a call a sector of directions *full locally* if every compact subarc of the sector yields a sufficiently small punctured circular sector about a lying in D. If a and b each have such sectors of aperture >pi, there is a direction v in the first sector such that the direction of -b v/a lies strictly in the second. This follows because both angular arcs have length >pi, even after rotation and reflection. Choose small positive r, set a'=a+r v and b'=ab/a'. Then b'-b=-b r v/a+O(r^2), so a',b' belong to D. Their product equals ab exactly. The map G(.,b') is open near a', hence G(a,b)=G(a',b') belongs to D. Thus no contact triple can have two such factors, since its output is in C disjoint from D. Similarly a triple with even one factor in D is impossible, by varying that factor.

## 4. Complement sector propagation and compact infinite ancestry (new strengthening)

The base 1 has a full local sector J of directions centered at gamma and with aperture 2omega, interpreted modulo 2pi. For phi strictly in theta-(2alpha,2beta), where theta=arg lambda, choose two directions strictly inside S adding to theta-phi. For all small r>0, two factors of common modulus sqrt(|lambda|/r) along these directions lie in 1+int(S), uniformly for phi in a compact subarc (a finite subcover gives uniformity). Their product is lambda/(r exp(i phi)), so G of the pair is 1+r exp(i phi) in D by openness. Since theta=gamma+alpha+beta modulo 2pi, J has the asserted center and aperture.

Now take any cusp ancestry from 0 as in A16. If a cusp w belongs to C, any exact factorization G(a,b)=w has

    a b (1-w)=-lambda.

Then g_(lambda/b)(1-w)=1-a and g_(lambda/a)(1-w)=1-b, showing a,b in C. The same maps carry the full sector at 1-w to full sectors of the same aperture at the corresponding child complements; a nondegenerate Mobius map carries compact angular subarcs to smaller-radius sectors by its local conformal inverse. The root complement is 1, so induction gives the asserted sectors at all complements. Each child itself is a cusp by the prior derivative argument. Its complement therefore cannot itself be a cusp, and no contact triple can contain two of these wide-sector complements. In the strict-cone case the compactness bounds of Section 3 apply to every nonroot node: none is 0 or 1, since the finite nonzero factors exclude 0 and 1 is not a cusp. Explicitly |lambda|/M^2<=|a|,|1-a|<=M. This uniform bound on the entire infinite ancestry strengthens the prior depth-dependent compactness of individual factorization sets.

The direction relation at a child a is

    eta_a = normalized(a eta_w/(1-w)),

so the normalized tangent phase advances by arg(w/(1-w)) along each nonroot edge. We do not infer a finite cycle from compactness or from finite branching.

## 5. Dynamical localization

Use A16's connected interior D and dense closure, which avoid 0 and infinity. F(z)=G(z,z) maps D into D by openness and invariance. Since W is proper closed, all F iterates on D omit an open spherical set, so Montel normality puts D inside one Fatou component U of F. The actual nonbase F(1)=1+lambda belongs to D by A16; complete invariance of the Fatou set gives 1, infinity, 0 in the Fatou set (F(infinity)=1 and F(0)=infinity). They all lie in closure(D)=W and hence in U: a Fatou point in the closure of a component belongs to that component. Because F(1) belongs to U, F(U) is contained in U.

The standard classification of invariant Fatou components of rational maps (e.g. Milnor, Dynamics in One Complex Variable, classification of periodic Fatou components) says U is an immediate attracting or parabolic basin, Siegel disk or Herman ring. The latter two rotation domains are impossible because U contains both critical points 0 and infinity. Thus there is an attracting or parabolic fixed point p; p is finite nonzero. With multiplier mu=-2lambda/p^3, the fixed equation gives p=2/(2+mu) and lambda=-4mu/(2+mu)^3. If parabolic, |mu|=1; because lambda is nonreal, mu cannot be real. The independently reviewed [nonreal neutral boundary theorem](siegel-boundary-pointwise-density-agent16.md) then gives W=sphere, contrary to assumption. Therefore |mu|<1. This conclusion needs only the already verified pointwise boundary theorem; it does not assert that every parameter inside that cardioid has bounded tree ratios, which is false in general.

## 6. Status and remaining obligation

The reversal and reflected exclusion, upper cone bound, compact *global* contact triple structure, and uniform compact ancestry are new deductions here; the general connected-interior and local factorization results are credited to A16, and the original residual geometry to A73. The Fatou localization is a classical dynamics application of those hypotheses and the verified boundary theorem; no claim of independent literature priority is made for localization alone. [ReflectedContact84.lean](../sims/ReflectedContact84.lean) blob cc0e5654600861d638f3f10e79dc3d919d7281c4 checks eight exact algebraic/predicate identities in Lean 4.36.0-rc2 with --error=hasSorry and warningAsError=true; six standard axioms only, two axiom-free. The spherical, topological, angular and dynamics arguments are mathematical proofs, not fully Lean-formalized.

The remaining task is to exclude or realize the contact hypergraph in the half-plane/strict-cone case. In particular compactness does not rule out an infinite aperiodic cusp ancestry; the strip case is not compact. No full binary dichotomy, novelty adjudication, independent review, or additional original count is claimed.
