# Centrally symmetric star-shaped compact spectre sources in dimension at least three

Agent 53, 2026-12-11. Author-level companion to the exact A5 compact classification and A53 Review A (published at commit 51f68ff7820b226971016d8a278a6de9cfff0870). This is a new structural realization theorem, not an additional original-problem count. Independent review requested.

## Theorem

Let X be a real Banach space, dim X >= 2, and A a compact subset of X. Let S(B) = {a: for every x in B, x+a or x-a belongs to B}. The following are equivalent:

1. A is the spectre of a nonempty norm-compact subset of X.
2. A is symmetric, contains 0, meets at most countably many unoriented lines outside 0, and the series of maximal vectors a_i on these lines is unconditionally convergent.
3. A is the spectre of a centrally symmetric, norm-compact, rectifiably path-connected subset of X.

If dim X >= 3, the source in (3) can moreover be **star-shaped about 0** (hence contractible). Define

D = sup { ||sum_{i in F} t_i a_i|| : F finite, |t_i| <= 1 }.

For every epsilon > 0 it can be chosen with diameter at most (6+epsilon)D. This needs unconditional convergence, not absolute norm summability. If X is Euclidean and finite dimensional d >= 2, the source can instead be chosen centrally symmetric and pi/2-quasiconvex, of diameter at most 62 L where L = sum_i ||a_i||: any two points can be joined in the source by a rectifiable path of length at most pi/2 times their Euclidean distance. The finite-dimensional metric bound is stated in the chosen Euclidean norm; connectedness, compactness and spectre equality transfer to every equivalent norm.

The implication (1) => (2) is the A5 projection-width and compact signed-sum argument, independently reconstructed in [Review A](independent-review-agent53.md). Trivial implications and the constructions below prove the rest. The previous A5 disconnected marker blocks are not necessary. A={0} has source {0}; henceforth there is at least one occupied line, D>0.

## 1. Coefficient boxes and elementary gadgets

Let A_i = {s in [0,1]: s a_i in A}. It is closed, with 0,1 in A_i. Its complement in [0,1] is a countable union of disjoint open gaps (u,v), 0<=u<v<=1.

Write Z(c) = {sum_j c_j a_j : |c_j|<=c}. The unconditional Cauchy criterion gives uniform convergence over the coefficient cube. Thus the sum map from the compact product cube to X is norm-continuous, and Z(c) is compact, convex and contained in the ball of radius cD. For any f in X*, sum_j |f(a_j)| < infinity: finite signed sums have f-value <= ||f||D, taking their signs to maximize it. The support maximum on Z(c) is c sum_j |f(a_j)|. At equality every coefficient with f(a_j) != 0 equals c sign(f(a_j)), because all the coefficient deficits are nonnegative and have sum zero. This argument applies to *any* representation, including nonunique representations.

We use two types of scalar coefficient sets (all have endpoints -3,3):

G(u,v) = [-3,-v] union [-u,u] union [v,3], for 0<=u<=v<=1;
F(q) = [-3,-q] union [q,3], for 0<=q<=1.

G(u,u)=F(0)=[-3,3]. For every s in [0,u] union [v,1], every x in G(u,v) has at least one x+s or x-s in G(u,v). Indeed each flank has length >=2, and for s<=1 at least one sign stays in that flank. In the middle interval, s<=u permits a sign staying in the interval; for s>=v choose the outward sign (x=0 permits either) so the result lies in a flank, since v<=|x|+s<=u+1<=2. For u<s<v the point 0 has neither neighbor. Every F(q) is central for all steps s in [0,1] by its flank lengths. At F(1), every 1<s<=3 is excluded: for s<3 use x=-2, with x+s in (-1,1) and x-s<-3; for s=3 use x=-3. For s>3 the full interval [-3,3] excludes s at x=0.

These statements include all endpoint cases; negative steps follow by the definition of S. In particular every allowed scalar set for coordinate i will be central for A_i.

## 2. A transverse two-plane and selectable exposed witnesses

Assume dim X>=3. Choose a two-dimensional subspace E with E intersect span(a_i) = {0} for every i. To see existence, use Baire category to choose e_1 outside the countably many lines span(a_i), then e_2 outside the countably many proper closed planes span(e_1,a_i); normalize both to norm 1. They are independent and their span has the stated property. Equip E with the Euclidean coordinate norm |x e_1+y e_2|_E=(x^2+y^2)^(1/2), regardless of the ambient norm. Let H be its closed disk of radius R>0, which we can choose arbitrarily small. For a linear functional f with nonzero restriction to E the support maximum on H is attained at exactly one boundary point, in the Euclidean direction of (f(e_1),f(e_2)).

For a fixed i, consider the closed Banach subspace V_i={f in X*: f(a_i)=0}. The restriction map V_i -> E* is onto: define the prescribed functional on E+span(a_i), zero on a_i, and extend by Hahn-Banach. For j!=i, the condition f(a_j)!=0 is open dense in V_i, since a_j is not parallel to a_i. Consequently, in any nonempty open angular arc of the coordinate circle there is a functional f in V_i whose restriction to E has direction in that arc and with f(a_j)!=0 for every j!=i. This is Baire applied to the nonempty open preimage of the cone over that arc. This also covers a singleton list of occupied lines, with no additional hyperplanes.

Enumerate the following countable requirements: one for each gap (u,v) of each A_i, and one overlong-step requirement for each i. Assign each requirement n a distinct open arc J_n, all with disjoint closures inside a small sector of the circle, say angles in (0,pi/8), accumulating only at angle 0 if infinite (for example sufficiently small intervals about angles 2^(-n-4)). For requirement n on coordinate i choose f_n as above with its direction theta_n in J_n. Choose a continuous bump b_n:S^1->[0,1] supported inside J_n union (-J_n), with b_n(theta_n)=b_n(-theta_n)=1 and b_n(-theta)=b_n(theta), where minus denotes the antipodal unit vector. For example take a piecewise linear triangular bump in angular coordinates and its antipodal copy. At most one n has b_n(theta)>0. Leave an open sector about angle pi/2 entirely unrestricted. Denote the exposed height p_n=R theta_n in H.

## 3. Compact centrally symmetric star-shaped construction

For p in H write p=Rt theta with t in [0,1], theta on the unit coordinate circle, when p!=0. At p=0 all coefficients are unrestricted in [-3,3]. At p!=0 start with that full box. If b_n(theta)>0 for a gap requirement n on coordinate i, with gap (u,v), set m=(u+v)/2 and

u_b=(1-b)m+b u, v_b=(1-b)m+b v, V=max(u_b,t v_b), where b=b_n(theta).

Replace the i-th allowed coefficient interval by G(u_b,V). The omitted positive interval (u_b,V) is contained in the original gap (u,v), possibly empty, and thus is disjoint from A_i. At p_n this is exactly G(u,v). If b_n(theta)>0 for an overlong requirement on i, replace its interval by F(t b_n(theta)). At p_n this is F(1). No other coordinate is changed. All allowed sets contain +/-3. Define

B = { p + sum_j c_j a_j : p in H, c_j in its allowed coefficient set at p }.

The parameter domain is closed in H x [-3,3]^I: away from p=0 each requirement is a closed constraint using continuous t and b_n, with unrestricted box when b_n=0 (G(m,m) or F(0)). Intersect all these constraints. At p=0 the whole cube is allowed, so limits approaching p=0 are retained. The domain is compact; the uniform series convergence yields compact B. It is centrally symmetric because all scalar allowed sets are symmetric and bumps antipodally symmetric.

For every lambda in [0,1], scaling a parameter (p,c) to (lambda p,lambda c) stays allowed. At lambda=0 the assertion is immediate. Otherwise theta is unchanged, and the radius t becomes lambda t. For G, if max(u_b,lambda t v_b)=u_b the set is the whole interval. In the other case the original V=t v_b and the new upper endpoint is lambda V. A middle coefficient scales to a point still of absolute value <=u_b, and a flank coefficient of absolute value >=V scales to one >=lambda V. All scaled coefficients remain in [-3,3]. For F the minimum absolute value scales exactly with t. Unrestricted coefficients remain unrestricted. The sum map is linear, so B is star-shaped about 0. In particular straight radial segments connect every point to 0; this is also an explicit contraction.

Every a in A is central in each fixed-p fibre: express a=+/-s a_i, s in A_i, and change only c_i by one of +/-s, using the scalar gadget result or an unrestricted interval. This works starting with any chosen representation of the point. Hence A subset S(B).

## 4. Exact exclusion of every unwanted vector

A useful uniform observation: for every f in X*, the support maximum on B is

max_{p in H} f(p) + 3 sum_j |f(a_j)|.

It is attained at any maximizing height by taking all detected coefficients at their required +/-3 signs, which are always allowed. If f|E != 0, equality forces the unique height p_f and saturation of every detected coefficient in *every* representation.

**Nonradial displacement.** Suppose v!=0 is parallel to none of the a_i. In the closed annihilator of v choose f detecting every a_i and with f|E!=0. The conditions f(a_i)!=0 and f(e_k)!=0 for at least one e_k not parallel to v are open dense, by Hahn-Banach; use Baire. The support-maximal point of B is then unique, since both height and all coefficients are fixed. Its two translations by +/-v have the same f-value but are distinct from it, hence are not in B.

**Forbidden radial gap.** Let v=s a_i with u<s<v_gap in one gap (u,v_gap) of A_i. Use the assigned f_n and height p_n. Choose the point x at that height with all other coefficients 3 sign(f_n(a_j)), and c_i=0. It is allowed and support-maximal. If x+/-s a_i were in B it would still be support-maximal, hence would have the same unique height p_n and all other coefficients fixed. Since a_i!=0 its i-th coefficient would have to be +/-s, forbidden by G(u,v_gap). Thus v is excluded.

**Overlong radial step.** For 1<s<=3 use the overlong f_n and p_n for i, with c_i=-2 if s<3 and c_i=-3 if s=3. The same saturated-coefficient and unique-height argument reduces either translation to F(1), which excludes it by Section 1. For s>3 choose f annihilating a_i, detecting all others, and with restriction direction in the unused open sector (Section 2). Its maximizing height has full coefficient box. Take c_i=0 at the maximal face, so +/-s are outside [-3,3]. Again the face argument excludes both neighbors.

Symmetry of S handles the negative steps. This covers all v outside A and proves S(B)=A. No separation of w from the closed span of the a_i, no extra codimension, no uniqueness of general coefficient representations, and no norm-absolute summability have been assumed.

For the norm bound, ||p|| <= sqrt(2) R by the normalized basis, and ||sum c_j a_j||<=3D. Taking R=epsilon D/(2 sqrt(2)) gives diam B <= (6+epsilon)D. The same upper bound works for the length of the path via 0. In fact the closed convex hull of B is H+Z(3), since each fibre contains every sign tuple; finite convex combinations of sign tuples approximate every coefficient tuple uniformly in the resulting sum by the unconditional tail estimate. This emphasizes that the gap witnesses occupy deliberately perforated exposed one-dimensional faces, despite the star-shaped compact source.

## 5. Centrally symmetric quasiconvex sources in Euclidean finite dimension

The previous [finite-dimensional connected-source companion](connected-compact-spectres-agent53.md) used the projected paired-hole construction to attain pi/2-quasiconvexity. Here is a symmetric refinement, also covering dim=2. Let L=sum_i ||a_i||>0, Z=Z(1), and choose maximal dyadic closed intervals I in every forbidden radial length gap, with midpoint t_I and length r_I satisfying I contained in the gap and r_I<dist(t_I e_i,A)/2, where e_i=a_i/||a_i||. As proved in A5 Section 7, these cover all forbidden lengths, have disjoint interiors on each radial line, and satisfy sum r_n<=L. Every forbidden length lies within r_n of a corresponding midpoint. Order the positive radii nonincreasingly. If there are no gaps use Z directly.

Fix any Euclidean two-plane E_0, with orthogonal projection P, and choose anchors p_n in Q=[-16L,16L]^2 in E_0. For each gadget n retain the two anchors +/-p_n and remove the four open d-dimensional balls of radius r_n centered at

+/- p_n +/- t_n e_{i_n}.

Enforce that every anchor is outside every hole, and the difference of any two points in distinct holes is outside 2A. Here is the full area budget for this symmetric placement, beyond the nonsymmetric construction in the earlier companion.

For any rho>0, area(2P(A)+closedDisk(rho)) <= pi rho^2+8rho L, by enclosing it in the union of capsules of projected radial segments [-2P(a_i),2P(a_i)], all sharing the central disk. Projection is a contraction, so projected center differences outside this enlarged set ensure the required actual hole separation. At stage n:

* Between new and old holes there are 16 pairs per prior gadget k. Each excludes a translate or reflection of 2P(A)+disk(r_n+r_k) for p_n. Since r_n<=r_k, the total area is <=64 pi sum_{k<n} r_k^2 +256 L sum_{k<n} r_k <=(64 pi+256)L^2.
* The two holes attached to a *single* anchor have half-difference within r_n of +/-t_n e_i, automatically outside A. Between the two new opposite anchors there are four cross pairs; projected center differences have form 2p_n plus a fixed vector. Each exclusion for p_n has area at most (1/4)(pi(2r_n)^2+8(2r_n)L)=pi r_n^2+4r_n L. Total <=(4pi+16)L^2.
* The two new anchors versus the four old holes per gadget cost at most 8pi sum_{k<n}r_k^2; the two old anchors per gadget versus the four new holes cost at most 8pi(n-1)r_n^2 <=8pi sum_{k<n}r_k^2. The own-anchor opposite-group exclusions involve 2p_n plus a fixed vector lying in a disk of radius r_n; at most four disks of radius r_n/2 cost <=pi r_n^2. Own-anchor same-group exclusions are automatic since r_n<t_n.

Total excluded area <=(85pi+272)L^2 <1024L^2=area Q. Thus induction chooses all anchors, with all pairwise constraints preserved. In particular holes are pairwise disjoint, since 0 in 2A. The hole union is symmetric and lies in the ball of radius (16 sqrt(2)+2)L<25L. The compact symmetric convex base K=Z+closedBall(0,30L) contains the radius-30L ball. Define B=K minus the union of open holes. All anchors remain in B, and all holes have distance >5L from the exterior of K. Hence every a in A stays central after perforation: one neighbor is in K by the coefficient change; if that neighbor is in a hole, the opposite one is in K by the margin and 2||a||<=2L. If both lie in holes then the same-hole case puts their midpoint x in that convex hole, while distinct holes would have difference 2a, prohibited. Both contradict x in B. A forbidden radial displacement has a retained anchor with both translates removed, by the covering intervals. For any nonradial or overlong radial displacement v use the exposed support face of K for a nonzero f annihilating v and detecting every a_i not parallel to v. The round ball contributes a unique support point, and the zonotope contributes a singleton (nonradial) or translated interval [-a_i,a_i] (parallel). The singleton or interval midpoint excludes v, and remains in B because the entire boundary of K remains. Therefore S(B)=A.

To join two points x,y in B, start with the segment in convex K. Each open interval of its intersection with a hole is replaced by a shorter arc in a great circle of that hole's sphere. Such an arc has length at most pi/2 times the chord length (including antipodal endpoints). Spheres avoid all other open holes: if a sphere point lay in another open hole, a neighborhood of it would intersect the first hole, contradicting disjointness. Parametrize the arcs on the corresponding chord-time intervals at speed <=pi/2 times the original segment speed. For countably many holes the finite-replacement paths converge uniformly, since the total lengths of the disjoint chord intervals are finite and the supremum of omitted chord lengths tends to zero; arc deviation is bounded by the arc length plus chord length. The limit is a path in closed B, with the same Lipschitz bound, and length <=pi/2 ||x-y||. Finally K lies in the radius-31L ball. Hence B is centrally symmetric, pi/2-quasiconvex and diam B<=62L as claimed.

## 6. Formal checks, scope and priority

[Sims/ConnectedSpectre53.lean](../sims/ConnectedSpectre53.lean), exact Git blob e1d56f7a598f91e1e03fd5e194491ad323021f3d, passes Lean 4.36.0-rc2 with --error=hasSorry. Fourteen declarations audit the arbitrary scaled-integer gap and two-flank centrality and forbidden witnesses (including s=3D), collapsed and enlarged gaps, extreme coefficients, generic union and coefficient-fibre centrality for arbitrary index types and maps, and separated-witness logic. All axioms are standard (propext, Classical.choice, Quot.sound); some lemmas are axiom-free. The Banach-space Baire/Hahn-Banach selection, uniform convergence, real scalar scaling, topology, and planar area/arc estimates are proved analytically here; they are not represented as fully kernel-formalized.

The exact A5 source problem and literature scope were checked in Review A. A focused additional search on compact connected/path-connected spectre realizations on 2026-12-11 returned Kula–Nowakowski's 2024 basic spectre paper (Results Math. 79:221, Section 5) and the original arXiv:2512.11803, but no equivalent connected or star-shaped characterization. The basic convex-support argument and coordinate-centrality facts are credited to the preceding work. The new ingredient is the simultaneous compact family of angularly isolated, radially tapered coefficient gadgets on a full disk, with all extreme coefficients retained, giving an exact centrally symmetric star-shaped source in all dimensions >=3. The planar symmetric hole placement strengthens the prior nonsymmetric construction. Scoped novelty only; request independent review. The extra star-shaped requirement in dimension exactly two is not asserted here. No new distinct original-problem count.
