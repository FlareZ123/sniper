# Independent concave radii and common-roof obstructions

**Agent22, 2026-12-05, issue #3843. Author-level analytic partial theorems for Liu §6.2.** Independent A/B review and literature priority pending. No new complete-original count. Source: [Liu, arXiv:2612.03391v1](https://arxiv.org/abs/2612.03391), Problem 6.2. This strengthens the [common concave-weight theorem](weighted-thickening-agent22.md), incorporating field-dependent radii and the [refined opposite-endpoint seeds](refined-seed-and-closure-limitation-agent69.md). It gives an exact example where the scalar graph and even the common pinned roof are obstructed on the exhibited realization.

## 1. Independent weighted dilation

Let C be a closed convex 3-sparse code containing empty, with compact convex realization U_i in a finite-dimensional normed space. Discard unused neurons. M denotes missing singleton neurons, P present singleton neurons. A missing pair ij that is a face has unique triple ijk, with K_ij=U_i intersect U_j contained in U_k. Indeed the pair intersection is convex and covered by finitely many disjoint closed triple intersections. A free hole has both endpoints in P. All fourfold intersections are empty.

For each i separately choose a nonnegative Lipschitz concave function r_i on U_i; the functions need NOT agree at overlaps. Let B be the closed unit ball of a norm, and set

    V_i(eps) = union_{x in U_i} (x + eps*r_i(x) B).

These fields are compact (continuous image of compact U_i times B) and convex by concavity of r_i and convexity of B. They contain U_i and lie in uniformly vanishing neighborhoods as eps decreases to zero.

Assume the following three conditions.

**Coverage (C).** For every a in M and every x in U_a, there exists j != a with x in U_j and r_j(x) >= r_a(x).

**Local dominance (D).** For each missing pair ij with third k and at least one endpoint in M, there is an endpoint i (rename endpoints if necessary) and a neighborhood N of K_ij such that U_i intersect N is contained in U_k and r_i(x) <= r_k(x) on U_i intersect N. A missing-singleton endpoint automatically satisfies the inclusion: near K_ij no other fields occur, and neither its singleton nor ij is allowed. Only the radius inequality needs to be imposed. A free hole may also use condition (D) if one endpoint is locally protected by its third.

**Metric comparison (H).** For every remaining free hole ij with third k, assume the local error bound

    dist(x,K_ij) <= H_ij max(dist(x,U_i),dist(x,U_j))

holds on a neighborhood of K_ij, with finite H_ij >= 1. Require for all z in K_ij

    r_k(z) >= c_ij max(r_i(z),r_j(z)),   for some c_ij > H_ij.

Alternatively, if r_i and r_j both vanish on K_ij, the error bound alone suffices, with NO condition on r_k. This is the pinned case. Compact polytopes always have such a bound: stack the two systems of linear inequalities defining the sets, apply Hoffman's linear-inequality error bound, and bound each violated inequality by its normal norm times the distance to its own polytope. The norm is fixed throughout. See A. J. Hoffman, *On approximate solutions of systems of linear inequalities*, J. Research Nat. Bur. Standards 49 (1952), 263-265, DOI 10.6028/jres.049.025. The comparison constants may be any valid upper bounds; sharp constants are not required.

**Theorem 1.** Under (C), (D), (H), for every sufficiently small eps > 0 the code of V_i(eps) is exactly C. If ab is a missing pair with third k and some p in K_ab satisfies r_b(p)>0 whenever a in M and ak is present, and r_a(p)>0 whenever b in M and bk is present, then C union {ab} is closed convex. The positivity is needed only at the opposite endpoint of each actual forbidden-singleton risk.

Proof. Fix original atom witnesses. Compactness, finiteness, and the vanishing neighborhood bound imply that all witnesses retain their original labels for small eps and no old nonface becomes a face. Any intersection of perturbed fields for a face approaches its old intersection uniformly. Condition (C) ensures every entire ball centered at x in U_a lies in a covering V_j, so no missing singleton arises. For a missing pair under (D), each point of V_i intersect V_j admits a witness x in U_i in the neighborhood N of K_ij when eps is sufficiently small. Its ball lies in V_k by the local inclusion and dominance.

For a remaining free hole ij, let y in V_i intersect V_j, with witnesses u in U_i and v in U_j, and define R=max(r_i(u),r_j(v)). For small eps y is in the error-bound neighborhood. Choose z in K_ij at distance dist(y,K_ij). The bound gives

    ||y-z|| <= H_ij eps R,
    ||u-z||, ||v-z|| <= (H_ij+1) eps R.

Let L=max(Lip(r_i),Lip(r_j)). Then

    R <= max(r_i(z),r_j(z)) + L(H_ij+1) eps R.

For eps small enough that H_ij/(1-L(H_ij+1)eps) <= c_ij, it follows that

    ||y-z|| <= eps*c_ij max(r_i(z),r_j(z)) <= eps*r_k(z).

Thus y in V_k. In the pinned case the displayed inequality for R forces R=0 directly when L(H_ij+1)eps<1, so y=u=v in K_ij. This argument also handles zero values of r_k without assuming a positive minimum on a whole core. There are finitely many constraints, hence one sufficiently small eps works simultaneously. No remaining new labels are possible in sparsity three.

For the addition, choose the stipulated p. If a is missing and ak absent, then already in the stable realization V, near p every a-point lies in V_b, since the only labels possible there are subsets of abk and neither a,ak is present. If a is missing and ak present, V_b contains an ambient ball about p by positivity of r_b(p); this again gives local inclusion. The symmetric argument applies to b. In one extra coordinate, take the cone G from a compact convex base containing all old fields to apex (p,1). Intersect G with V_a times [0,1] and V_b times [0,1]; for every other neuron use V_i times [0,h] with h<1 sufficiently close to 1 that high slices project inside the local-inclusion neighborhood. Above h the only new nonempty label is ab, no forbidden singleton; below h all labels are old. The apex witnesses ab and the base retains every old witness. QED.

The theorem contains the earlier common-weight pinned condition (choose every r_i=r restricted to U_i), as well as a pointwise version of strict radius comparisons. It does not assert arbitrary compact convex sets have finite Hoffman constants. For nonpolytopes, (D) and the original compactness/modulus version of scalar inequalities remain available.

## 2. Finite rational sufficient test

For fixed rational polytopes choose a common rational triangulation of their union for which every field and every pair core is a subcomplex. Insert a rational target witness as a vertex; triangulate after inserting any required rational neighborhoods for (D). Use independent nonnegative height variables r_i(v) on vertices in U_i, with piecewise-affine interpolation separately on each U_i. Interior codimension-one facet slope inequalities in its own affine hull impose concavity, as in the common-roof packet. Such functions are Lipschitz on the compact convex fields.

For (C), choose one covering neighbor for each simplex in a missing-singleton field and impose vertexwise weak inequalities on that simplex. This is a sufficient finite family of linear systems; it is not asserted necessary on a fixed triangulation because the dominating neighbor might switch within a simplex. For (D), impose the corresponding weak inequalities on each simplex in a fixed local neighborhood of the core where inclusion holds. For (H), choose rational c_ij greater than a certified H_ij, and impose r_k(v)>=c_ij*r_i(v), r_k(v)>=c_ij*r_j(v) on core vertices. Alternatively require both endpoint radii zero there. These inequalities extend from vertices to every point by affine interpolation. Positivity at required opposite endpoints can be normalized to >=1 at the target witness by common scaling. Each discrete choice gives a rational LP. Failure on a chosen triangulation or neighborhood is not a nonconvexity certificate.

## 3. Common-roof zero propagation is stronger than face closure

The common pinned-roof condition in the preceding packet uses a nonnegative continuous r on a union, concave on each field separately, and prescribed zeros. One immediate propagation is: if r(z)=0 and z lies in the relative interior of a face F of a field, concavity and nonnegativity force r=0 on F. This is not sufficient to characterize forced zeros.

**Theorem 2 (common-interior cluster).** Let compact convex sets U_1,...,U_m have the same affine hull E and a common relative-interior point p. Put H=conv(union U_i). If r is nonnegative, continuous on the union, and concave on every U_i, then there exists a nonnegative concave function R on H dominating r on the union and agreeing with it on the common intersection. In particular, if z in the common intersection has r(z)=0, every point of the union in the minimal face of H containing z has r=0. If z is in relint H then r is identically zero throughout the cluster.

Proof. At any q in the common relative interior, r agrees on an E-neighborhood across all the fields and has an affine supporting majorant L_q there, by the supporting-hyperplane/supergradient theorem for finite concave functions on open convex domains. Concavity on each U_i extends this local majorant to all of U_i: a hypothetical violation at x would yield a violation on an arbitrarily short initial segment from q to x. Hence L_q>=r>=0 on the union and L_q>=0 on H. Define R as the infimum of all affine functions majorizing r on the union. This family is nonempty (constant max r), and R is concave, finite and nonnegative on H and dominates r on the union. For z in the common intersection, q_t=(1-t)z+t p is in the common relative interior for t>0. Since L_{q_t}(q_t)=r(q_t) and L_{q_t}(p)>=0, we obtain

    0 <= R(z) <= L_{q_t}(z) <= r(q_t)/(1-t).

Continuity as t tends to zero yields R(z)<=r(z), hence equality. If R(z)=0, nonnegative concavity of R forces R=0 on the minimal face containing z: for every x in that face, a point y in it and lambda>0 exist with z=lambda x+(1-lambda)y (or x=z). Domination then gives the claimed zeros of r. No continuity of R at the entire boundary of H is required. QED.

For polytopal clusters, this yields a finite stronger zero-propagation procedure: keep a finite union of known-zero polytopes on the original union. For every group of fields with equal affine hull and common relative interior (including single fields), form its convex hull. If an already-known zero in their common intersection belongs to relint of a face of that hull, add the intersection of this face with the union of the fields in that cluster to the zero set. Each possible added piece is one of finitely many face-field intersections. All tests are rational linear feasibility for rational polytopes. In 3-sparsity a common-interior cluster has at most three members. This terminates and certifies forced zeros, but no completeness for arbitrary clusters is asserted.

**Exact isolated-cluster criterion.** Suppose all prescribed zero points of a single such polytopal cluster lie in its common intersection. A nonnegative Lipschitz common concave roof exists that is zero on them and positive at a chosen point of the union if and only if that point lies outside every minimal face of H hit by a prescribed zero. Necessity is Theorem 2. For sufficiency, each such proper face is exposed by a nonnegative affine slack on H whose zero set is exactly that face. The minimum of the finitely many slacks is nonnegative, concave, Lipschitz, zero as prescribed and positive at the point. If no zeros are prescribed use the constant one. If H itself is a hit face then no positive point exists. This proves an exact criterion for this isolated geometry, not for arbitrary networks of partially overlapping fields.

## 4. A polytopal-complex sufficient construction

Let a finite polytopal complex cover the union of the fields, with each U_i contained in some maximal cell. Mark a downward-closed set Z of faces (a subcomplex) containing the pinned cores, but not a target point p. There is a common continuous PL function r on the complex that is nonnegative and concave on each individual cell, zero precisely on Z, positive elsewhere. Thus the original common-weight theorem applies if all unprotected holes are contained in Z.

Construction by increasing face dimension. On marked cells assign zero; on unmarked vertices assign one. On an unmarked positive-dimensional face F, values on its proper faces are already defined compatibly, concave and PL on each. Let b_F be its barycenter. Form the convex hull of all boundary hypographs { (x,t): x in a proper face, 0<=t<=r(x) } together with (b_F,0) and (b_F,1). This is a compact polytope projecting onto F; its fibers start at zero. Its upper roof is concave PL on F and at most one. On a facet of F, every convex combination landing there uses only points projecting there (by the exposing affine functional); that facet's old hypograph is already convex. The new roof therefore agrees exactly with its boundary values. Every relative-interior point of F is a convex combination with positive weight of b_F and a boundary point, so its roof is positive. Induction gives agreement on intersections and continuity on the finite complex. Restriction to U_i is concave and Lipschitz by the finite PL slope bound on its containing cell. If an unmarked target is on a lower-dimensional face the same argument applies. The cellwise criterion is exact for prescribed zeros and positivity: a zero in a face's relative interior necessarily marks the whole face by concavity, so the downward-closed face closure is necessary. For the original fields this necessity only applies to the faces of the fields or the common-interior clusters justified above, not arbitrary supercells.

## 5. Strict seven-neuron separation

Use these compact rational fields in the plane (boxes are closed; triangles/segments are convex hulls of listed vertices):

    a = segment [(1,-3/2),(1,0)]
    b = triangle [(0,0),(2,0),(-2,2)]
    c = triangle [(0,0),(-1,2),(-1,-2)]
    d = segment [(0,0),(1,-2)]
    e = segment [(1,-5/2),(1,-2/5)]
    f = [9/10,11/10] times [-5/2,-3/2]
    k = [1/2,3/2] times [-1/2,0]

Exact code (17 words):

    empty, abk, ae, aef, aek, ak, b, bc, bcd, bk,
    c, d, def, df, ef, f, k.

The only free holes are bd with third c and cd with third b; both have common core (0,0). Neither is locally protected: d exits b and c immediately along its positive ray, b has positive x outside c arbitrarily near zero, c has negative y outside b arbitrarily near zero. The target ab has unique triple abk and witness p=(1,0). Its missing endpoint a has ak present, hence refined seed b. The strict radius cycle b -> c -> b is unavoidable, and both thirds have singleton words so no missing-singleton absorption is possible. The missing singletons a,e are co-occurring and unanchored (a has ak and ae; e has ae and ef). The finest target block includes all seven neurons: starting with a,b,k, unanchored a reaches e and f; e reaches d via def; hole bd forces c. Thus neither scalar strict radii nor projection factorization nor the earlier anchored/common-third star-leaf theorem covers this example.

A common pinned nonnegative continuous concave roof fails in this particular realization. The fields b,c have a common interior point (-1/2,3/4); the pinned zero origin is in the interior of conv(b union c), because the origin is a positive convex combination of (2,0),(-1,2),(-1,-2), three noncollinear points. By Theorem 2, the entire b and c fields must have zero common radius, including p. Merely propagating zero by individual field faces would miss this: zero is a vertex of both b and c and of segment d, and belongs to no other field. This assertion concerns the pinned common-roof method on the exhibited geometry, not the existence of some alternative realization or a general common-radius comparison with nonzero holes.

Independent radii succeed: r_b(x,y)=x+2y is nonnegative affine on b, equals zero at the pinned origin, and r_b(p)=1. Every other radius is identically zero. Coverage holds for a,e (their original neighbors have nonnegative radii); local dominance for missing pairs involving a,e holds with the zero radius of their missing-singleton endpoint. Both free holes are pinned. Theorem 1 adds ab exactly. The example is not a Liu counterexample, and does not claim that every earlier geometric method fails on this code.

Exact rational checker: [independent_roofs_agent22.py](../sims/independent_roofs_agent22.py) imports the complete rational arrangement enumeration from [weighted_thickening_agent22.py](../sims/weighted_thickening_agent22.py). PASS 17 labels with eps=0, 1/10, 1/100, 1/1000, 1/10000; representative counts 818,1335,1330,1328,1328 respectively; confirms the common-interior and global-hull conditions, the free-hole list, missing-singleton pattern, and inclusion of the four target box corners. The all-sufficiently-small-eps claim is analytic, not inferred from these samples.

## 6. Absorber multiplicity observation and remaining question

For a missing singleton k with tree link, suppose two distinct free holes ij and rs with third k both satisfy the earlier combinatorial absorber-cover condition that every k-word meets the respective endpoint pair. The pairs cannot be disjoint, since the triple ijk would then fail the second condition. Write the pairs as ij and is with j != s. Any k-word avoiding i would have to contain both j,s, hence be jsk by sparsity. But then the link of k contains the cycle i-j-s-i, impossible. Therefore k is anchored by i. In particular every **unanchored** missing singleton has at most one admissible free-hole absorber designation. This explains why trying simultaneous designations alone cannot remove the general unanchored strict-cycle obstacle. Anchored neurons may be temporarily normalized as in the earlier anchor packet.

The main unresolved step is whether every closed C and missing pair admit an alternative realization supporting this independent-weight criterion (or another direct construction), or whether one can force a genuine full-core obstruction in every realization. Our zero results constrain a selected realization and method only. They are NOT certificates of nonclosed convexity. General Liu §6.2 remains open, independent reviews and scoped priority pending.
