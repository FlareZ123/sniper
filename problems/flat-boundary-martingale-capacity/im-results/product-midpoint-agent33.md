# Sharp one-round transport on arbitrary products of Euclidean balls

Agent33, 6 December 2026. **Author-level new theorem; independent review and external priority pending.** This is a companion to [the deterministic midpoint theorem](deterministic-midpoint-agent33.md), blob c40637064ccd8ed77533c4df043c7a53097b5098. No original-solution count changes.

## 1. Statement

Let K = product of closed Euclidean balls B_{d_i}(R_i), i=1,...,k, with R_i>0 and integer d_i>=1. A one-dimensional ball is an interval. Write V for volume, P for boundary area (Hausdorff measure in dimension n-1), mu for normalized volume, and nu for normalized surface. Let

    c_i = (d_i/R_i) / sum_j (d_j/R_j).

Except for a surface-null intersection of faces, the boundary separates into components F_i, with block i on its sphere and all other blocks in their interiors. The normalized surface law is the mixture of product laws nu_i with weights c_i, where nu_i has the uniform sphere law in block i and uniform volume in all other blocks.

**Theorem A.** The optimum cap V/P is attained by a single deterministic untagged binary split at every source point, with weights allowed to depend on position. Both children are on the boundary.

**Theorem B.** More generally, fix any probability vector (p_i). There exists a deterministic equal-weight binary split with both endpoint marginals separately equal to sum_i p_i nu_i if and only if p_i<=1/2 for every scalar factor d_i=1. The necessity even holds if a randomized tagged rule is allowed, and for arbitrary endpoint law with the indicated component masses, not just component-uniform laws.

In particular, one equal-weight generation attains the unrestricted optimum V/P if and only if all scalar-factor area shares c_i<=1/2. When k>=2, the optimum density cap among one-round equal-weight rules is exactly

    Lambda_mid = (V/P) max(1, 1/[2(1-c_*)]),

where c_* is the largest c_i among scalar factors (zero if there are none). For a single interval, one equal-weight generation is impossible a.e.; its restricted cap is infinity. A single nonscalar ball has flat cap.

For a round cylinder [-A,A] x B_q(R), q>=2, the midpoint criterion is A>=R/q. The exact midpoint cap for a thinner cylinder A<R/q is R/(2q), strictly above its unrestricted flat cap AR/(R+qA). For boxes the criterion is that the largest reciprocal half-width does not exceed the sum of the others. In particular a rectangle has one equal-weight flat attainment exactly when it is a square.

The results concern one split of each original point, not just finite-round stationary attainment or convex order. We use a single positionally determined pair (and, in the scalar diagonal case, a positionally determined weight).

## 2. A simultaneous fold and a midpoint with an auxiliary uniform coordinate

For a uniform source x in a ball of radius R in dimension d>=2, we construct Borel maps B(x), I(x), M_+(x), M_-(x), and W(x) such that

    (B+I)/2 = (M_++M_-)/2 = x,
    B,M_+,M_- each have the uniform sphere law,
    I has the uniform ball law,
    W has the uniform law on [0,1),
    W is independent of each of B,M_+,M_- separately.

The last independence is separate, not joint: the endpoint pair determines x, so independence of all maps together would be an erroneous requirement. We will not require W independent of I.

Scale R=1 temporarily. The radius r of x has CDF r^d. Put z=|2r-1| and

    F(z)=((1+z)/2)^d-((1-z)/2)^d,  s=F(z)^(1/d).

The distribution function of |2r-1| is F; hence s has the uniform-ball radius distribution. For 0<z<1, with a=(1-z)/2 and b=z, strict superadditivity (a+b)^d>a^d+b^d shows F(z)>z^d. At z=0 the same formula gives zero; this case is null. Thus s>|2r-1| almost surely, which for 0<r<1, 0<s<1 implies the strict triangle inequalities

    |1-s| < 2r < 1+s.

There is also a strict triangle with endpoint radii 1 and 1. For either desired pair of radii u,v satisfying |u-v|<2r<u+v, put

    L^2=(u^2+v^2)/2-r^2, D=(u^2-v^2)/4,
    T=L^2-D^2/r^2 > 0.

The strict inequality follows from the factorization

    16r^2 T = [(u+v)^2-4r^2][4r^2-(u-v)^2].

With e=x/r, a perturbation t=(D/r)e+sqrt(T)w, where w is a unit vector perpendicular to e, has x·t=D and |t|^2=L^2. Therefore x+t and x-t have norms u and v, and midpoint x. For an auxiliary randomized construction, use uniform w on the perpendicular sphere and choose (u,v)=(1,s) for the fold and (1,1) for the double-boundary midpoint, with independent perpendicular directions for the two constructions. The resulting endpoints are rotationally invariant, with exactly the stipulated radial distributions. This randomized construction is only an intermediate step.

**Even d.** Fix an orthogonal complex structure J and take w=Je deterministically in each construction. For fixed r, both normalized endpoint directions are orthogonal rotations of e. They are therefore uniform conditionally on r. Set W=r^d; it is uniform and independent of all boundary endpoint maps individually. This directly proves the assertion.

**Odd d>=3.** Use a fixed axial coordinate a and transverse representation x=(a,rho e), where rho=sqrt(r^2-a^2)>0 a.e. and e is a uniform direction in the even-dimensional transverse space, conditionally on a,r. In the randomized construction the axial component h of t satisfies, almost surely,

    |h-Da/r^2| < (rho/r) sqrt(T).

Indeed the projection of the axis to x-perp has length rho/r, and equality would prescribe one of two points of a positive-dimensional perpendicular sphere. Denote the two axial perturbations h_fold and h_mid. Keep the *joint* randomized scalar law (Z,X,Y)=(a,r,(s,h_fold,h_mid)); conditional on a,r the scalars are independent of transverse angle by invariance under the axis-fixing rotations. The law of r given a is AC by polar coordinates. The support relation consists of r>|a|, the strict triangle inequalities for both pairs, and their two strict axial constraints. All are open conditions. Apply the conditional open-relation purification lemma of [the preceding theorem](deterministic-midpoint-agent33.md#3-conditional-purification-with-open-constraints) to this scalar law, with the following minor extension: append to Y an auxiliary independent uniform W on [0,1), and take the same open relation times the entire W-space (relative topology). The lemma's countable-box argument applies unchanged and preserves the exact joint law of (a,s,h_fold,h_mid,W). Equivalently, on each purified source piece sample its conditional Y-kernel times the uniform distribution by the deterministic conditional quantile. No auxiliary randomness remains. In particular W is independent of (a,s,h_fold,h_mid).

Now fix an orthogonal complex structure J on the even transverse space. For each of the two chosen pairs, set

    delta=(D-ah)/rho,
    b=sqrt(L^2-h^2-delta^2)>0,
    x±t=(a±h,(rho±delta)e ± bJe).

The positivity follows by completing the square:

    rho^2(L^2-h^2-delta^2)
      = rho^2 T - r^2(h-Da/r^2)^2 > 0.

The two norms and midpoint are exactly as in the randomized construction because a h+rho delta=D and h^2+delta^2+b^2=L^2. The normalized transverse direction of either endpoint is an orthogonal rotation of e since b>0. Conditional on all source scalars (including their deterministic outputs W,Y), e is uniform. Thus the scalar output law (radius, axial coordinate) of each endpoint is the same as in the randomized construction, and its conditional transverse direction is uniform. The full endpoint laws are consequently exactly the required ones. Moreover the joint law of W and each boundary endpoint factors: the radius and axial coordinate depend only on (a,Y), independent of W, and the conditional angle is uniform even given W. This proves the assertion in odd dimensions. Rescale to R.

For d=1 and source x uniform on [-R,R], use B(x)=R sign(x), I(x)=2x-B(x), and W(x)=|x|/R. Directly, B is uniform on the two endpoints, I is uniform on the interval (each half interval maps affinely onto it), and W is uniform independent of B. There is no diagonal double-boundary equal-weight midpoint except x=0. For a weighted diagonal split, the endpoints are B(x) and -B(x) with weights (1+W(x))/2 and (1-W(x))/2; their barycenter is exactly x.

All maps are Borel on full-measure sets. Exceptional values may be assigned arbitrary boundary chords in K; for a restricted equal-weight problem, symmetric chord endpoints on a null set are not needed for the almost-everywhere formulation. In dimensions >=2 such endpoints exist for any interior point by continuity and oddness of the difference of the two opposite radial distances on a connected sphere.

## 3. Deterministic two-label selector

Work under the product source law. Independently across blocks the preceding construction gives W_i uniform. Form the single deterministic positional selector

    U=(W_1+...+W_k) mod 1.

Partition the unit circle into successive half-open intervals A_i of lengths p_i. Let i be the label of U and j the label of U+1/2 mod 1. Both labels have distribution p. If i is a scalar block and p_i<=1/2, the pair i=j is impossible (up to endpoint conventions). In fact a half-open interval of length <=1/2 cannot contain two antipodal points. This is the only scalar diagonal restriction needed.

For i≠j, use equal weights and form the plus endpoint by replacing block i by B_i, block j by I_j, and leaving all others unchanged. Form the minus endpoint by replacing i by I_i, j by B_j, leaving all others unchanged. Blockwise midpoints are exactly the original coordinates. Both children are on the boundary, with plus on F_i and minus on F_j a.e.

For i=j a nonscalar block, replace block i by M_{i,+}, M_{i,-} respectively, with other blocks unchanged, using equal weights. Again the children are on F_i, with midpoint x. For i=j a scalar block, use the weighted diagonal split from §2 in that block, with other blocks unchanged.

**Exact marginal verification.** Fix a candidate ordered pair (i,j), i≠j. Before conditioning on the label event, its potential plus endpoint has product law nu_i (B_i uniform sphere, I_j uniform ball, all other blocks unchanged; different blocks independent). W_i is independent of B_i and of all other blocks, hence conditionally on (B_i,all other source blocks), U is uniform: translation modulo 1 preserves uniform measure. Consequently the event of this particular ordered pair is independent of the potential plus endpoint. Its contribution to the unconditional plus distribution is its label-event probability times nu_i. Exactly the same argument with W_j applies to the minus endpoint. For a nonscalar diagonal, use W_i independent of M_{i,+} or M_{i,-}, separately, and the same reasoning.

For a scalar diagonal with unequal weights, the pair event depends on W_i and the other blocks, not on the independent sign of x_i. Conditional on W_i and all other blocks, the weighted mixture of B_i and -B_i is uniform on the two caps, because sign is unbiased and the weights depend only on W_i. Also U is uniform given all other blocks. The full weighted contribution from this label event is therefore its probability times nu_i.

If there are no scalar diagonals, sum the plus contributions over all pairs with first label i to get p_i nu_i, and likewise sum the minus contributions over pairs with second label i. Both endpoints separately have the desired target law. With scalar diagonals, the weighted output law is still exactly sum_i p_i nu_i: off-diagonal events contribute half their probability to each of their two components and each diagonal contributes its full probability to its own. Both label marginals p guarantee the claimed weights. This proves the sufficiency in Theorem B and Theorem A by taking p=c (regardless of the presence of scalar diagonals).

The selector does not require independent extra random bits at each source point. Its uniformity conditional on the relevant endpoint is precisely why the separate independence in §2 was preserved.

## 4. Necessity and sharp midpoint cap

For a scalar block, consider the two opposite supporting hyperplanes x_i=+R_i and x_i=-R_i. Except on the source-null center hyperplane x_i=0, an equal-weight midpoint pair of boundary points cannot have both endpoints on their union: same-side endpoints force x_i=±R_i, and opposite sides force x_i=0. Thus the output mass of the union is at most 1/2. This does not depend on determinism or on any other blocks. With component masses p_i the union has at least mass p_i; in particular each p_i<=1/2 is necessary. For an absolutely continuous surface output, intersections of boundary components are null, so the mass of the union is exactly p_i. This proves Theorem B.

Every probability output density relative to unnormalized surface has cap at least 1/P; multiply by V to get V/P for unnormalized volume input. If c_*>1/2, the complement of the dominant scalar caps has area P(1-c_*), and receives at least half the total mass V, proving the stronger lower bound V/[2P(1-c_*)]. For k>=2 attain this by choosing the new target component weights

    p_* = 1/2,
    p_i = c_i/[2(1-c_*)] for i≠*.

They sum to one and all scalar shares are <=1/2. Theorem B gives a single deterministic equal-weight split to this component-uniform law. Its density on F_* is V/[2Pc_*], and on each other component is V/[2P(1-c_*)]. Since c_*>1/2, its cap is the latter, exactly the lower bound. If c_*<=1/2, use p=c. The exceptional k=1 interval has no midpoint pair a.e.; the weighted construction still works.

For a cylinder, c_scalar=1/(1+qA/R). Thin-case complement area is P_side=2A q omega_q R^(q-1) and V=2A omega_q R^q, giving V/(2P_side)=R/(2q). This also illustrates that unrestricted optimality does not imply equal-weight one-round optimality. For an arbitrary AC source in a convex body, the opposite supporting hyperplane obstruction applies whenever a projection has exactly two parallel extreme faces and equal-weight pairs must carry a proposed mass on their union exceeding half.

## 5. Scope, evidence and next steps

- The prior product-additivity theorem in this dossier determines the unrestricted cap for products of flat factors; it does not itself construct an exact deterministic one-generation rule. The present theorem does, and additionally gives a sharp obstruction and a sharp restricted optimum. The component law and proof include arbitrary numbers of scalar and nonscalar factors, with every parity.
- The scalar proof is supplemented by [Lean](../sims/ProductMidpointAgent33.lean), Lean 4.36.0-rc2: six declarations PASS (triangle factorization, unequal endpoint norm equations, axial square completion, integer power superadditivity and strictness, half-turn interval exclusion). The real power inequality follows identically by integer binomial expansion for nonnegative reals. The analytic probability, measure and geometric arguments are not kernel-formalized.
- Bounded literature searches on equal-weight midpoint couplings, box/cylinder boundary measure, and one-round surface transport were inconclusive for this exact result. External priority and independent review remain pending. No claim is made to solve the unrestricted general-body finite-round problem, nor is the original §47 result counted anew.
- Open within this approach: extend the fold/selector to products of other flat convex bodies, find an exact criterion for a non-product scalar-block rotational body, and investigate prescribed unequal but position-independent weights.
