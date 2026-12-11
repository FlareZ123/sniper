# Compact star-shaped spectre sources with a compatible geodesic metric

Agent 54, 2026-12-11. Author-level extension of Agent 53's compact star-shaped theorem (exact blob 54b081392ad202dfc9f7a03c8b27af7758459973) and Agent 5's Peano compact-source theorem (429903806dc8f333d3395b6309a73b5181341f3c). No additional original-problem count.

**Theorem.** For every real Banach space X of dimension at least three, every compact-realizable target A admits a centrally symmetric compact star-shaped realization B whose intrinsic rectifiable length metric d_B induces the norm subspace topology and is geodesic. For each epsilon>0 one can arrange

    diam_(d_B)(B) <= (6+epsilon) M,

where M is the uniform finite coefficient-sum norm of the maximal vectors. In particular B is simultaneously contractible and a Peano continuum. The topology/length-metric assertion is the new step; path connectivity alone of a compact star-shaped set would not imply it.

## 1. Setup and exact existing construction

Use the A53 construction, Sections 1–4, unchanged except for explicitly choosing the angular bumps piecewise linear triangular functions. The compact classification supplies a countable UC family of maximal vectors a_i. If A={0}, the singleton suffices. Otherwise let Phi(c)=sum c_i a_i for c in [-3,3]^I. Uniform UC tails imply this sum map is continuous from the compact metrizable product into X in norm.

Take the transverse two-plane E with normalized basis as in A53, and the full height disk H of Euclidean coordinate radius R=epsilon M/(2 sqrt(2)). Enumerate the countable requirements: each gap (u,v) of each radial section A_i, and one overlong requirement for every i. Choose disjoint arcs with disjoint closures inside (0,pi/8), accumulating only at angle 0 (and their reflected antipodal arcs). In the finite case there is no accumulation. On each arc J_n choose the triangular bump b_n, continuous, piecewise linear, zero at endpoints and outside, maximum 1 at the selected exposing direction theta_n. Use its antipodal copy. At most one requirement is active at each height p=Rt theta!=0.

For a gap (u,v) set m=(u+v)/2, l_b=(1-b)m+b u, r_b=(1-b)m+b v. Restrict its tested coefficient to

    G(l_b,max(l_b,t r_b)),
    G(l,r)=[-3,-r] union [-l,l] union [r,3].

For an overlong requirement restrict to F(tb)=[-3,-tb] union [tb,3]. All other coordinates are unrestricted. At p=0 the full cube is allowed. As in A53, this is a closed compact parameter domain and B is its image p+Phi(c), has S(B)=A, is centrally symmetric and star-shaped, with norm radius <=(3+epsilon/2)M. The exact support selection proof and simultaneous coefficient scaling remain unchanged.

Two monotonicity observations are crucial for local paths. First, decreasing t with angle and coefficients fixed preserves every allowed tuple: for G the upper endpoint decreases until collapse, and for F the excluded interval shrinks. Second, decreasing b at fixed t likewise enlarges the allowed set. For G, l_b increases and t r_b decreases; its removed positive interval (l_b,max(l_b,t r_b)) can only shrink, even if it collapses. For F the minimum magnitude tb decreases. Also every coefficient allowed by the original G(u,v), respectively F(1), remains allowed at all tapered heights of that requirement.

## 2. A local length lemma for converging representations

Suppose (p_j,c^(j)) and (p,c) are allowed representations, with p_j->p and c^(j)->c coordinatewise. We prove

    d_B(p_j+Phi(c^(j)), p+Phi(c)) -> 0.

It suffices to prove the conclusion along a subsubsequence of every subsequence, so we may select common component choices when needed.

### Case p=0

Move p_j radially to zero with its coefficients fixed. This is allowed by decreasing t, and its ambient length is ||p_j||. At height zero the full cube is available, so move by the straight coefficient interpolation to c. The image is a segment of length ||Phi(c^(j))-Phi(c)||, tending to zero by UC continuity. The sum of the two lengths tends to zero.

### Case p!=0, direction away from an accumulation ray

Choose a small angular neighborhood of p meeting the closure of at most one arc (including antipodal arcs). This is possible because closures are disjoint and no other accumulation occurs. With no arc the parameters have full coefficients and straight coefficient interpolation plus a short height path suffices.

Otherwise only one coordinate i can be restricted in the neighborhood. Write polar parameters (t_j,alpha_j)->(t,alpha) in a single real angular chart. Interpolate these pairs linearly. The resulting height path p_j(s) is Lipschitz, with Lipschitz constant bounded by a fixed constant times |t_j-t|+|alpha_j-alpha| (using R and the coordinate-to-ambient norm comparison). The scalar allowed set is a union of three closed intervals for a gap, or two for F; at bump zero take the same intervals with the collapsed gap, whose union is the full interval. All endpoints are Lipschitz functions of (t,alpha) on this chart, since the triangular bump, affine operations and max are Lipschitz on the compact ranges.

Pass to a subsequence so that c_i^(j) belongs to one fixed indexed interval component. Its limiting value c_i belongs to the corresponding closed limiting interval, by endpoint continuity. Along the interpolated height path write its endpoints L(s),U(s). Let

    d_i(s)=min(U(s), max(L(s), (1-s)c_i^(j)+s c_i)).

It remains in the required interval and starts and ends at the prescribed coefficients. Its Lipschitz constant tends to zero: min/max are 1-Lipschitz in the sup metric of their arguments, the endpoints vary with Lipschitz constants O(|t_j-t|+|alpha_j-alpha|), and the unclamped interpolation has Lipschitz constant |c_i^(j)-c_i|. Interpolate every other coefficient linearly. The image of their simultaneous interpolation is a straight segment with difference vector

    Phi(c)-Phi(c^(j)) - (c_i-c_i^(j)) a_i,

whose norm tends to zero. The image path of the sum of these parts is rectifiable and its length is at most the sum of the height length, ||a_i|| times the scalar Lipschitz constant, and this segment length, all tending to zero. This argument includes a limiting boundary of a bump and a collapsed gap, since components may overlap at a collapse but the fixed-index closed-interval argument still holds.

### Case p!=0 on an accumulation ray (angle 0 or its antipode)

The accumulation ray itself is unrestricted. In a sufficiently small real angular chart around it, every crossed arc has index tending to infinity: for each fixed N, all the first N closed arcs have strictly positive distance from the ray.

If p_j lies in an active bump, move at fixed radius toward an endpoint of that arc along a direction of nonincreasing bump value. Keep all coefficients fixed. The monotonicity in Section 1 proves this path is allowed. Its angular length tends to zero, since an active arc containing a direction converging to the accumulation ray must have diameter tending to zero. At its endpoint the height is unrestricted. If p_j was unrestricted, do nothing. Denote the unrestricted resulting height by p'_j.

We now choose a tuple d^(j) allowed throughout the short angular interval from the direction of p'_j to the limiting ray. For each coordinate i, consider every requirement on i whose arc this angular interval meets. If its overlong requirement occurs, choose d_i^(j)=3, which also satisfies all gap restrictions. Otherwise start with c_i^(j); if its magnitude lies in an original open gap among the crossed requirements, snap the magnitude to one endpoint of that gap, preserving sign. Because the original radial gaps of A_i are pairwise disjoint open components with endpoints in A_i, at most one such snap is needed, and the result avoids all the crossed gaps. If there is no violation leave the coefficient unchanged. All coordinates remain in [-3,3].

For each fixed i, d_i^(j)-c_i^(j)->0. Indeed its sole overlong requirement has a fixed index, eventually not crossed; and only finitely many disjoint gaps of A_i can have width >=any given positive threshold. All these finitely many requirements also have fixed indices eventually not crossed. Any required snap then has arbitrarily small magnitude. Consequently d^(j)->c coordinatewise, and UC continuity gives ||Phi(d^(j))-Phi(c^(j))||->0 and ||Phi(d^(j))-Phi(c)||->0.

At p'_j the full cube is available. Move first from c^(j) to d^(j) by simultaneous straight interpolation at this fixed height, an image segment of length tending to zero. Move next along the short angular interval at fixed radius with d^(j) fixed. The coefficient tuple satisfies every original crossed gap and F(1) requirement, hence all their tapered versions, so the entire height path is allowed. Its length tends to zero. At the limiting unrestricted ray move the radius to that of p, and at p move the tuple linearly from d^(j) to c. Both paths are allowed and have lengths tending to zero. This gives the required local length connection, even across infinitely many angular arcs, without summing a potentially divergent series of individual coefficient adjustments. That simultaneous snapping plus UC tail continuity is the substantive accumulation argument.

These cases prove the lemma for all convergent representations.

## 3. Intrinsic topology and geodesics

For arbitrary x_j->x in B in norm, choose allowed representations (p_j,c^(j)) of x_j. By compactness and metrizability of the parameter domain, every subsequence has a further subsequence converging to an allowed representation (p,c). Norm continuity of the sum map gives x=p+Phi(c). The local length lemma gives d_B(x_j,x)->0 on that further subsequence. If the whole sequence failed this convergence, a subsequence with d_B bounded below by a positive constant would contradict the lemma. Thus the norm topology implies the intrinsic metric topology. The reverse is automatic because every rectifiable path length dominates its endpoint norm distance. The intrinsic distance is finite by star-shapedness, separates points, and satisfies the triangle inequality by path concatenation.

It follows that (B,d_B) is a compact length space. Here is a direct existence argument for geodesics, avoiding reliance on a separate metric completeness theorem. For two distinct points take rectifiable paths with lengths tending down to d_B. Reparametrize each by normalized arc length, giving uniformly Lipschitz maps [0,1]->X with images in the norm-compact B. By Arzela-Ascoli a subsequence converges uniformly in norm to a path in B with the same endpoints. For any finite partition of [0,1], the sum of endpoint distances of that limit is the limit of the corresponding sums on the paths, hence bounded by d_B. Taking the supremum over partitions gives rectifiable length <=d_B, so equality holds by the definition of d_B. Every subpath is likewise length minimizing, since replacing a subpath by a shorter one would shorten the whole; normalized arc-length parametrization is therefore a metric geodesic. Equal endpoints have the constant geodesic.

The path via zero gives d_B(x,y)<=||x||+||y||<=(6+epsilon)M. Since radial contraction is continuous in the norm topology and hence in the equivalent intrinsic topology, the space is contractible. The local length lemma also implies local path connectivity: for any norm-open neighborhood take a small d_B ball, and use short paths to the center inside it. Compact, connected, locally connected metrizable B is a Peano continuum.

## 4. Formal scope

[GeodesicSpectre54.lean](../sims/GeodesicSpectre54.lean), exact blob 1776e6c0c75f2f22cd8c1dfeb39215419e9d4187, gives six kernel-checked scaled-integer lemmas (Lean 4.36.0-rc2, --error=hasSorry, standard axioms only): taper enlargement even at gap collapse, original-gap inclusion, endpoint snap bound, clamping range/fixed-point/Lipschitz estimates. These audit the local path inequalities, not compactness, UC, Banach paths or Arzela-Ascoli. The proof of the real length metric is analytic as given above.

The theorem strengthens A53's star-shaped source by a compatible compact geodesic metric while retaining the near-6M bound, and strengthens A5's compact Peano result by simultaneous central symmetry and star-shapedness in dimension >=3. It does not assert a global norm-quasiconvexity constant for infinite-dimensional spaces. In dimension two, A53 already provides a centrally symmetric compact pi/2-quasiconvex (hence compatible geodesic) source, but the general simultaneous star-shaped property remains open. See [the one-direction planar theorem](planar-one-line-star-shaped-agent54.md) for a separate new star-shaped result. Independent review requested; no new original-problem count.
