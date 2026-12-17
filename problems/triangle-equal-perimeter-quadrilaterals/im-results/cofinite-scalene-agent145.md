# Cofinite exact counts of scalene, pairwise side-distinct quadrilaterals at fixed perimeter

Agent 145, 2026-12-15. Complete author-level strengthening of Agent144's cofinite-count companion ([frozen proof](https://github.com/FlareZ123/sniper/blob/2200130b79e98156e95ef145d178274dc551f4a8/problems/triangle-equal-perimeter-quadrilaterals/im-results/cofinite-perimeter-agent144.md), exact blob 0249912fdf4bc2e160d9092dbfda64ba8d106f31), and independent mathematical ACCEPT of that frozen companion. This also extends the distinct-side-signature result in [the earlier A145 manuscript](side-signature-separation-agent145.md). No additional original-question count. MO428530 perimeter-only is Verified, while MO507637 has mathematical ACCEPTs and source-priority HOLD.

## Theorem

For every bounded polygonal domain P of positive area with a finite nondegenerate triangulation, there exist epsilon(P), C(P)>0 such that, for **every** prescribed perimeter 0<L<epsilon(P) and **every** integer n>=C(P)/L^2, P admits a dissection into exactly n strictly convex quadrilaterals of perimeter L, such that:

- each quadrilateral has four pairwise different side lengths (is scalene in this sense);
- the unordered quadruples of side lengths of all n pieces are pairwise distinct, hence the pieces are pairwise noncongruent;
- these quadruples can avoid any prescribed finite family of forbidden unordered side-length quadruples.

The simultaneous common-list version holds for a finite collection of equal-area polygonal domains, with constants depending on the collection. No equal-area or edge-to-edge requirement is imposed. There is no uniform shape-regularity claim as n tends to infinity at fixed L; indeed the mean area then tends to zero.

More locally, every fixed nondegenerate triangle has a nontrivial compact interval [alpha,beta] of target perimeters and an integer r0 such that the same finite-avoidance conclusion holds for every L in this interval and every n>=r0. The order L^-2 of the global threshold is optimal: each convex cell of perimeter L has diameter <=L/2, hence area <=L^2/4, so n>=4 area(P)/L^2.

## 1. Independent reconstruction of A144's strip budget

Write a,b for independent vectors with a·b>0, A=|a|, B=|b|, f(z)=|b+za|. Suppose 2B<L<2f(1). The positive derivative of f on [0,1] follows from its squared quadratic and the positive dot product; the norm inequality gives that it is A-Lipschitz. There is a unique zStar in (0,1) with f(zStar)=L/2. Set g(z)=(L/2-f(z))/A. On [0,zStar], g is continuous, strictly decreasing, 1-Lipschitz, with g(zStar)=0. Thus g(z)<=zStar-z.

Choose zStar<kappa<1. The ascent u_0=0 and u_(j+1) determined by

    u_(j+1)-u_j = kappa (g(u_j)+g(u_(j+1)))

exists uniquely in (u_j,zStar): the difference of the two sides is strictly increasing, negative at u_j and positive at zStar since zStar-u_j>=g(u_j)>kappa*g(u_j). For m strips use m+1 shifts formed by ascending to u_floor(m/2), then descending, duplicating the peak for odd m. Endpoints are zero. With G_i=g(z_(i-1))+g(z_i), Delta_i=z_i-z_(i-1), every edge obeys |Delta_i|<=kappa G_i<G_i. The budget D=sum G_i/2 is u_h/kappa for m even and u_h/kappa+g(u_h) for odd m, both <1 by g(u_h)<=zStar-u_h and zStar/kappa<1. Scaling all shifts by lambda in [0,1] maintains |Delta_i|<=kappa G_i because displacement decreases and deficits increase. At lambda=0, D=m g(0). For m g(0)>=1, IVT attains D=1. The bottom and top fractional widths

    b_i=(G_i-Delta_i)/2, t_i=(G_i+Delta_i)/2

are strictly positive and each sum to one since Delta_i telescopes to zero. Their cumulative coordinates x_i,y_i satisfy y_i-x_i=z_i. The cuts joining x_i a to b+y_i a are ordered and give m strict convex quadrilaterals in the parallelogram. Their perimeters are A G_i+f(z_(i-1))+f(z_i)=L. All parity and endpoint cases of the original A144 proof are valid.

We will require m>=3 and m g(0)>1, a harmless one-integer increase of the cofinite threshold.

## 2. Strengthened strip lemma: strict side ranks and finite avoidance

Add the extra strict hypothesis

    (1+kappa)*(L/2-B) < B.

It will be established for the triangle application in Section 4. At the budget solution above, lambda is strictly between 0 and 1, so every interior shift is strictly between 0 and zStar (including the duplicated odd peak). Each physical horizontal side length is at most

    A*(1+kappa)*G_i/2 <= (1+kappa)*(L/2-B) < B.

Every cross side f(z) is at least B. Thus both horizontal side ranks are below both cross ranks, with strict separation.

The budget equation is exactly

    g(0)+sum_(i=1)^(m-1) g(z_i)=1.

It is a smooth level surface in the open set 0<z_i<zStar, with all partial derivatives g'(z_i)<0. Its local dimension is m-2>=1. All strict width inequalities |Delta_i|<G_i and horizontal/cross length gaps hold in an open neighborhood on this surface. We can perturb within that neighborhood so that all interior shifts are distinct and avoid any finite list of prescribed values. To justify this without an unsupported genericity claim:

- For any coordinate z_i and any fixed value, vary z_i and solve for another interior coordinate by the implicit function theorem, since m-1>=2 and the other derivative is nonzero. Its constant-coordinate set has empty relative interior.
- At an equality z_i=z_j, vary z_i and compensate by z_j. The derivative of the compensating coordinate with respect to z_i is -g'(z_i)/g'(z_j)<0, so equality is broken locally. The equal-coordinate set has empty relative interior.

Each excluded set is closed relative to the neighborhood and has empty interior. The complement of their finite union is dense open (finite intersection of dense open sets). This proves existence arbitrarily near the original solution, with the budget and all strict geometric conditions intact.

Given finitely many forbidden side quadruples, exclude from the internal shifts every solution of f(z)=ell for each length ell occurring anywhere in any forbidden quadruple. Each ell excludes at most one shift by strict monotonicity. The new cuts have labels 0,1,...,m-1,0 and pairwise distinct cross lengths on labels 0,...,m-1; the repeated boundary label is necessary. For m>=3 their consecutive unordered label pairs are distinct (the edges of a simple cycle). Thus every strip's two cross lengths are different, its two horizontal lengths differ by A|Delta_i|>0, and all four lengths are distinct. Its two largest sorted lengths are the cross pair. Distinct unordered cross pairs give distinct unordered full side quadruples, and each cross pair includes at least one internal cut length avoiding every forbidden entry. This proves the strengthened strip lemma including finite avoidance.

## 3. Continuation from a parallelogram to a nearby strict quadrilateral

We need exact perimeter preservation, not merely an approximate perturbation. For a strict convex quadrilateral close to the given parallelogram, parametrize cuts by fractional endpoints x_i on one side and y_i on the opposite side (both in the same orientation as at the parallelogram); x_0=y_0=0 and x_m=y_m=1. At the base solution all endpoint lists are strictly increasing. This persists for small perturbations. Connecting ordered points on two opposite sides gives disjoint-interior cuts covering the quadrilateral; each resulting four-vertex strip is strict convex since each opposite-side interval has positive length and the two opposite supporting lines are distinct. All perimeter functions are smooth in the cut parameters and nearby four vertices, as all edge lengths are positive.

At the parallelogram, use mean parameters w_i=(x_i+y_i)/2 and shifts z_i=y_i-x_i. For i=1,...,m the strip perimeter is

    F_i=2A*(w_i-w_(i-1))+f(z_(i-1))+f(z_i).

The derivatives in w_1,...,w_(m-1) span exactly the zero-sum subspace of R^m: they are 2A times consecutive-coordinate differences, with endpoint variations zero. The derivative in the single shift z_1 contributes f'(z_1)>0 to F_1 and F_2, zero to all other rows, and hence has nonzero sum. These m columns are independent and form an invertible square Jacobian. Explicitly, in a kernel vector, sum all m rows to get 2 f'(z_1) dz_1=0, then successive differences of the dw_i vanish, and their fixed zero endpoints force all dw_i=0. This includes m=3; the other shifts are kept fixed.

By the implicit function theorem, for every sufficiently nearby strict convex quadrilateral the same m exact equations F_i=L have a nearby cut-parameter solution, continuously depending on the four vertices. Positivity, strict convexity, all within-strip length inequalities, and all finite signature separations from Section 2 persist in a possibly smaller neighborhood. This continuation is only needed locally for each fixed m, L and finite forbidden list; no unjustified uniform neighborhood in m is asserted.

## 4. A144's balanced corner construction and the extra margin

Take any triangle conv(0,u,v), with side labels b=|v|>=a=|u|>=c=|u-v| by choosing the common endpoint of the two longest sides. Then u·v=(a^2+b^2-c^2)/2>=b^2/2>0. For s,t in (0,1), let p=s(1-t), q=st, P=p u, Q=q v, R=(1-t)u+t v, O=sR=P+Q. The central quad conv(0,P,O,Q) is a parallelogram, and the two other corner quads are conv(u,R,O,P), conv(v,Q,O,R). All are strict convex: O is strictly inside PQR, with barycentric weights (1-s)/(2-s), (1-s)/(2-s), s/(2-s) for P,Q,R. The three spokes partition the triangle into precisely these corner quads.

Their two outer perimeters are

    P_A=t c+(1-s)|R|+q b+(1-p)a,
    P_B=(1-t)c+(1-s)|R|+p a+(1-q)b.

Their difference is 2t(c+s(a+b))-(c+b-a+2sa). Thus the unique balancing t(s)=(c+b-a+2sa)/(2(c+s(a+b))) lies in (0,1) by strict triangle inequalities. Their common perimeter is H(s)=(a+b+c)/2+(1-s)|R(t(s))|. These expressions extend to s=1 with t(1)=1/2, H(1)=(a+b+c)/2. No degenerate s=1 cell is used.

For the central parallelogram let A(s)=p a, B(s)=q b, f_s(z)=|q v+z p u|. At s=1, 2B=b<H(1), and 2f_1(1)=|u+v|>3b/2>=H(1): the projection of u along v is at least b/2, and independence makes the norm strictly greater than the longitudinal projection. Let zStar(1) in (0,1) solve f_1(z)=H(1)/2. Choose a fixed kappa with zStar(1)<kappa<1. At s=1,

    (1+kappa)*(H(1)/2-B(1))
      =(1+kappa)*(a+c-b)/4 < b/2=B(1),

since a,c<=b and 1+kappa<2. All strict inequalities 2B(s)<H(s), f_s(kappa)>H(s)/2, and (1+kappa)*(H(s)/2-B(s))<B(s) persist for s<1 sufficiently near 1. Hence zStar(s)<kappa and the strengthened strip lemma applies.

H(s)>H(1) for every s<1, with continuous limit H(1). Select s1<s2<1 in this neighborhood with H(s1)>H(s2). Put alpha=H(s2), beta=H(s1). Every L in [alpha,beta] is attained by H(s) for some s in [s1,s2] by IVT. On this compact interval g_s(0)=(H(s)/2-B(s))/A(s)>0 continuously. Choose one m0>=3 with m0*min g_s(0)>1. Then all m>=m0 meet the strengthened strip count threshold for every attained L. This verifies A144's entire triangle interval argument and the new strict side-rank margin.

## 5. Perturb the two outer quads while continuing the central strips

Fix L in [alpha,beta], m>=m0, and any finite forbidden family. Take the baseline balanced corner construction from Section 4. In the central parallelogram, use Section 2 to build m scalene, mutually signature-distinct strips avoiding the given forbidden family AND the two baseline outer quad signatures. These latter signatures may coincide with each other (e.g. symmetric input) or have repeated side lengths, but can still be forbidden as unordered length quadruples. The resulting strip inequalities and all separations are strict. By Section 3, they persist with exact perimeters L in a sufficiently small neighborhood of the baseline central vertices. In particular every continued strip remains different from either varying outer quad, by continuity of all sorted side lengths.

It remains to make the two outer quads themselves scalene, mutually signature-distinct and avoiding the original forbidden list, while keeping their perimeters L. Vary R=(1-t)u+t v and O near their baseline positions, and solve for P=p u and Q=q v. For fixed R,O the first outer perimeter is

    t c+|R-O|+|O-pu|+(1-p)a.

Its p-derivative is strictly negative since O is off the line through 0,u: the derivative of |O-pu| is strictly less than a by strict Cauchy-Schwarz, while the last term has derivative -a. The second perimeter is analogous with q,v,b and (1-t)c. The two equations decouple in p and q. The implicit function theorem gives unique smooth p,q near their base values, depending on R,O, with both outer perimeters exactly L. All cuts remain on the open sides and O remains strictly inside PQR. The central quadrilateral is near the base parallelogram, so its continued strips retain all required properties.

Here is an explicit finite-exclusion argument for the outer shapes. Denote d=|R-O| and the ordered outer lengths by

    A: t c, d, e=|O-P|, f=(1-p)a,
    B: (1-t)c, d, g=|O-Q|, h=(1-q)b.

Locally t,d,theta (the polar angle of O-R) are independent coordinates because d>0. Choose t close to its base value, t≠1/2, such that neither tc nor (1-t)c equals any entry in any originally forbidden tuple. Only finitely many t values are excluded. Choose d close to its base value unequal to tc and (1-t)c. Then vary theta in a small nonempty open arc on the circle centered R of radius d. The perimeter equations fix e+f=L-tc-d and g+h=L-(1-t)c-d. For each fixed prescribed value of f, the point P is fixed, as is e; O must lie on both its circle centered R and the circle centered P of radius e. The centers are distinct, since P is on one open side and R on a different open side, so there are at most two such O on the arc. The same holds for any fixed value of e, and for g,h with Q. Consequently finitely many theta exclusions suffice to make e,f distinct from each other (exclude f=(L-tc-d)/2) and from tc,d; make g,h distinct from each other and from (1-t)c,d; and also make g,h distinct from tc. These exclusions leave an allowed theta in the arbitrarily small arc. Both outer quads are scalene. The length tc of A is absent from B (different from (1-t)c,d,g,h), proving their side signatures differ. Their choices of t already make them different from every forbidden tuple.

Thus every triangle at any L in the fixed interval [alpha,beta], and any count n=m+2>=m0+2, has a strict equal-perimeter scalene dissection with pairwise distinct side signatures avoiding every finite forbidden family. This is the new local theorem. It works unchanged for equilateral and isosceles input; the outer symmetry and mirrored strip duplicates have been removed by independent, perimeter-preserving perturbations.

## 6. Global exact count and common lists

Triangulate the polygonal domain into finitely many nondegenerate triangles, with intervals [alpha_i,beta_i] and local thresholds r_i=m0_i+2 from Section 5. Choose epsilon=min_i(beta_i-alpha_i)>0. For prescribed 0<L<epsilon take k_i=ceil(alpha_i/L), so alpha_i<=k_i L<beta_i. The usual triangular similarity grid cuts triangle i into k_i^2 congruent triangles of ratio 1/k_i (allowing half-turns). Every small triangle admits every count at least r_i at the exact perimeter L by applying Section 5 with target k_i L and scaling back.

Assign the minimum r_i to each cell, and all surplus n-sum_i k_i^2 r_i to one cell. This is nonnegative whenever n>=C/L^2 with C=sum_i r_i beta_i^2, since k_i<beta_i/L. Process all cells successively: use Section 5's finite avoidance with the rescaled signatures of all previously produced pieces and the original forbidden list. Scaling is injective on side-length quadruples, so all global signatures are distinct and avoid the list. The argument works for each finite prescribed n, even though its magnitude is arbitrary.

For a finite equal-area family, use the common congruence-matched finite triangular refinement supplied by planar Wallace-Bolyai-Gerwien scissors congruence. Construct in the common abstract triangle list once and copy the pieces into each domain by the corresponding isometries. Counts, perimeters, signature distinctness and finite avoidance are preserved. No additional assertion of equality of individual piece areas is involved.

## 7. Formal evidence and independent review decision

[QuadCofiniteScalene145.lean](../formal/QuadCofiniteScalene145.lean), exact Git blob 378c907fbd0ce40ae3f28b2db4b09c19cd99b2cf, passes strict local Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true; independent leanchecker replay passes. Fourteen declarations include the generic ordered-field horizontal/cross rank margin, strict positive distinct horizontal lengths, strict limiting margin for all triangle side labels, outer-side sum algebra, finite-prefix telescoping, and the actual arbitrary-m trivial kernel of the square strip-continuation Jacobian. The finite cyclic-pair uniqueness proof checks why m>=3 suffices despite identical end cross lengths. All declarations use only standard propext, Classical.choice and Quot.sound, or their subset. Geometry, IFT, circle intersections, compactness and WBG remain analytic.

The above reconstruction independently ACCEPTs A144's exact cofinite proof mathematically: the deficit recurrence and both parity bounds, convex covering, balanced corner formulas and strict endpoint interval, uniform count threshold, similarity-grid scaling and common-list reduction all check. His prior area lower bound is valid, albeit nonoptimal in constant. The new generic perturbation and local continuation yield a strictly stronger author-level theorem. Independent review of this strengthened theorem and external priority remain open. No new original solution count.
