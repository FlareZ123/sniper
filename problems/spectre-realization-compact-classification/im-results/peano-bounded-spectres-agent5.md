# Connected bounded and Peano compact spectre sources in arbitrary real Banach spaces

Agent 5, 2026-12-11. Author-level companion to [the compact classification](compact-spectra-agent5.md) (blob `449e23edf35cbd400a3892231c4caa547f8d4a35`), [the Critic's bounded/weakly compact classification](bounded-weakly-compact-spectra-critic.md) (blob `198ef013339831419fd2ac145e857961fa130e22`), and [Agent 53's finite-dimensional quasiconvex theorem](connected-compact-spectres-agent53.md) (blob `163db88c86f8d26a147d4371dfe0bb187c7279c1`). The infinite-dimensional connectedness obstruction is removed, with local rectifiable connectivity for countably many directions, including every norm-compact realizable target. No extra original-problem count; independent review and scoped priority pending.

## 1. Statement

For nonempty B in a real Banach space X, write S(B)={a: every x in B has x+a or x-a in B}. Let dim X>=2, let A be bounded and norm closed, symmetric, with 0 in A, and let (a_i)_{i in I} be maximal vectors on its distinct occupied unoriented lines. Put

    M = sup { ||sum_{i in F} t_i a_i|| : F finite subset I, |t_i|<=1 }.

(i) A has a nonempty bounded source iff M<infinity (the prior Critic criterion), and in every positive case it has a bounded weakly closed, norm-path-connected source. In the case dim X>=4 and at least two occupied lines, the source can be centrally symmetric, with each pair of points joined by a rectifiable path of length <60M, hence diameter <60M. This improves the earlier 148M bounded-source diameter construction in that range.

(ii) If I is countable, the same source can be chosen locally rectifiably path connected in the strong sense: for every x in B and epsilon>0, all y in B sufficiently near x can be joined to x in B by a path of length <epsilon. Thus its intrinsic length metric induces the norm subspace topology.

(iii) A has a nonempty norm-compact source iff its maximal-vector family is unconditionally summable (prior classification). In every positive case it has a compact Peano continuum source, with a compatible compact geodesic length metric. In finite dimension Agent 53 gives the stronger Euclidean pi/2-quasiconvexity. In infinite dimension we require no norm-absolute summability, finite-dimensional approximation of the target, or complement to the closed span of A. In dimension one, a nonempty connected compact source is an interval [l,r], whose spectre is the centered interval [-(r-l)/2,(r-l)/2]; hence this connected classification is different.

Necessity of M<infinity and of unconditional summability for compact sources is established by the earlier width and compact signed-sum proofs. We give the new sufficiency argument below. For A={0} take a singleton. For one occupied line, work in a two-dimensional subspace containing it and use A53's finite-dimensional theorem; no vector outside that subspace can be central for a nonempty source contained in it. For dim X=2 or 3 the finite-dimensional result applies since finite M implies norm-absolute summability by the coordinate width bounds. The remaining proof handles dim X>=4 and at least two occupied lines, even when I is uncountable.

## 2. Bounded coefficient boxes and a transverse plane

For f in X*, finite signed sums give sum_{i in I}|f(a_i)|<=M||f|| (the sum is the supremum of finite subsums). In particular only countably many indices are detected by f. For bounded coefficients c_i define Phi(c) in X** by Phi(c)(f)=sum_i c_i f(a_i). It has norm <=M sup_i|c_i| and is continuous on a fixed coefficient box into the weak-star topology: for every f, scalar tails are uniformly small outside finite sets. Write Z*(q)=Phi([-q,q]^I), a weak-star compact convex set of radius qM. All finite-support sums belong to X. Under unconditional summability every bounded coefficient sum belongs to X and the coefficient map is norm-continuous on the product, so these boxes are norm compact. Identify X with its canonical isometric image in X**.

**Transverse plane lemma.** There exists a two-plane E in X with E intersect span(a_i,a_j)={0} for all i,j, including i=j.

Proof: choose a four-dimensional subspace F and a continuous linear projection P:X->F by extending its coordinate functionals. J={i:P(a_i) !=0} is countable by the preceding scalar estimate. Inside F list the lines span(P(a_i)) for i in J and the subspaces F intersect span(a_i,a_j) for i,j in J. This countable list consists of subspaces of dimension <=2. Choose e outside their union (and zero) by Baire. Next choose e' outside all their spans with e, which have dimension <=3, and outside span(e). Then E=span(e,e') intersects none of the listed subspaces nontrivially. If both indices lie outside J their span projects to zero, so its intersection with E is zero. If exactly one lies in J, its span projects into the listed line. If both lie in J their intersection with F is listed. This proves the lemma.

Choose an Auerbach basis e_1,e_2 of E, with ||e_j||=1 and norm-one coordinate functionals phi_j on E extended to X by Hahn-Banach. For completeness, maximize the absolute determinant of a pair of unit-ball vectors in E; the maximum is positive and replacing either vector proves the coordinate functionals have norm <=1. Both maximizing vectors have norm one. Let D be the Euclidean coordinate unit disk in E, so each d in D has norm <=sqrt(2). We use the same E both for branch offsets and for a single convex marker.

## 3. Shrinking gap branches

For each i, A_i={s in [0,1]:s a_i in A} is compact and contains 0 and 1. Its complement consists of at most countably many disjoint open intervals (u,v). Number the gaps separately for each direction by distinct positive integers; at an unused number impose no restriction. If I is countable, instead choose a single injective enumeration of ALL gaps, so at most one direction is restricted at any branch number n. This refinement will be used in the local connectivity proof.

Use the real coefficient gadget

    G(u,v)=[-3,-v] union [-u,u] union [v,3],  0<=u<=v<=1.

It contains 0 and +/-3. Every s in [0,1] outside (u,v) is central in G: on a flank (length >=2) one sign works; on the middle interval, s<=u permits a sign within that interval, whereas s>=v permits the outward sign into the corresponding flank, with magnitude <=u+1<=2. At 0, neither +/-s is in G for u<s<v. If u increases and v decreases, G grows. At u=v, G=[-3,3]. These are the common-endpoint gadgets in the Critic note.

Choose nonzero p_n in E, on pairwise distinct unoriented lines, with ||p_n||<=M/n, all in one open half-plane of E. Set T={0} union all [0,p_n] and [0,-p_n]. This is a compact subset of E. At an offset p=+/-t p_n, 0<t<=1, interpolate each gap assigned to n by

    m=(u+v)/2, u(t)=m-t(v-u)/2, v(t)=m+t(v-u)/2.

Set G_i(p)=G(u(t),v(t)) if i has a gap assigned to n, and [-3,3] otherwise. At p=0 use full boxes on all lines. The moving gaps are subsets of the original gap, so every allowed shift in A_i stays central. At t=1 the original gap is exactly present, and moving t down towards zero monotonically enlarges all coefficient domains.

Define

    C* = { p + Phi(c) : p in T, c_i in G_i(p) for every i }.

The coefficient domain is closed in T x [-3,3]^I: a violating coordinate at p!=0 is an open violation of one of the continuous moving inequalities, and p has a relative neighborhood in T lying in its unique nonzero branch. This last assertion follows from distinct rays and ||p_n||->0, leaving only finitely many other branches away from 0. No violation is possible at p=0. Thus the domain is compact by Tychonoff, and C* weak-star compact by continuity of addition and Phi. It has radius <=4M. The finite-support coefficients are dense at each fixed offset, since every G_i(p) contains 0, so C* is the weak-star closure of C* intersect X. Every a in A is central in C*, by modifying only its own coefficient at fixed p. The zero vector is automatic.

For each x=p+Phi(c) in C* intersect X, the segment from x to z=Phi(c)=x-p lies entirely in C* intersect X: shrink t to zero with the same coefficients, which remain admissible by monotonicity. Then z belongs to Z*(3) intersect X, a convex set containing 0. The resulting two-segment path to 0 has length <=||p||+||z||<=4M. Note that neither uniqueness of representation nor a continuous projection from the span of A to E is needed.

## 4. A single attached convex marker

Let

    K* = Z*(1)+20M D,   B* = C* union K*,   B = B* intersect X.

The marker is weak-star compact convex, centrally symmetric, and contains Z*(1). It intersects the base Z*(3) in at least Z*(1); both B and B* are centrally symmetric because the branches occur in opposite pairs and their coefficient gadgets are symmetric. Each a in A is central in K*, by changing its generator coefficient while keeping the disk summand. Consequently A subset S(B*) and A subset S(B): a guaranteed neighbor of an X-point by an X-vector is again in X.

The marker radius is <=(1+20sqrt(2))M<30M. A point of K* intersect X connects to 0 by its straight segment inside this convex set. Together with the two-segment paths in C* this gives a path of length <60M between every pair of points of B, through 0. It proves norm path connectivity, despite possible nonseparability and failure of UC.

The set B is weakly closed, and finite-support coefficient images (plus the offsets or the disk summand, all in X) prove cl_weak-star B=B*. Thus, for v in X, S(B) subset S(B*) intersect X: the weak-star closed union (B*-v) union (B*+v) contains B if v in S(B), hence contains B*. It remains to exclude precisely the unwanted vectors from S(B*) intersect X.

## 5. Marker witnesses exclude all nonradial and too-long vectors

Fix v!=0 in X. Choose g in X* with g(v)!=0. There are only countably many indices j not parallel to v with g(a_j)!=0. In the closed Banach subspace {f:f(v)=0}, each condition f(a_j)!=0 is open dense by Hahn-Banach. We also need a quantitative E component of f. Choose alpha,beta with alpha^2+beta^2=1 such that f_0=alpha phi_1+beta phi_2 annihilates v (one homogeneous equation in two unknowns). It has ||f_0||<=sqrt(2), and its Euclidean coordinate restriction to E has norm 1. Baire gives an f satisfying the countably many nonzero conditions and ||f-f_0||<1/4. Hence ||f||<2 and the Euclidean coordinate norm of f|E is >=1-sqrt(2)/4>1/2.

The f-maximum over K* is

    sum_i |f(a_i)| +20M ||f|E||_2 >10M,

while f on C* is at most 4M||f||<8M. Therefore every f-maximum point of B* lies in K*. The disk summand has a UNIQUE f-maximizer since f|E!=0. In every coefficient representation of a maximum point all f-detected coefficients are saturated at sign(f(a_i)); this follows by summing their nonnegative scalar deficits. Let z be the maximum point using those saturated coefficients and zero for all f-zero coefficients, with the unique disk maximizer. For any other maximum point y, g(y-z) comes only from f-zero coefficients. By the choice of f, all such indices with nonzero g-evaluation must be parallel to v, hence there is at most one. If v is parallel to no a_i, then g(y-z)=0. If v is parallel to a_i, then |g(y-z)|<=|g(a_i)|. Since f(v)=0, both z+v and z-v would have to be in this maximum face if they belonged to B*. The first bound excludes both when v is nonradial; the second excludes both when v is a scalar multiple of a_i of magnitude >1. (g(v)!=0.) Thus

    S(B*) intersect X subset R(A)={0} union all [-1,1]a_i.

The selected witness z may be in X** rather than X for non-UC families; the density argument in Section 4 transfers the exclusion to B without assuming z in X.

## 6. Branch witnesses exclude exactly all radial gaps

Fix i and a gap (u,v) on line i assigned to n. Let s in (u,v). The transverse plane lemma gives a direct sum E+span(a_i); choose g_1,g_2,h in X* by extending the coordinate functionals on this three-space, so g_1,g_2 read E coordinates and vanish on a_i, while h vanishes on E and h(a_i)=1.

Let J_i be the set of j!=i detected by any of g_1,g_2,h; it is countable. Add any one index j_0!=i (exists since there are at least two occupied lines). Every a_j for j in this enlarged J_i is outside E+span(a_i), since otherwise E would meet span(a_i,a_j) nontrivially, or the lines coincide. In the closed Banach subspace of X* annihilating E and a_i, Baire therefore gives f nonzero on each of them. In particular P_f=sum_j |f(a_j)|>0, even when J_i was empty before adding j_0.

All branches (and the base) have f-maximum 3P_f, by common endpoints +/-3, whereas K* has f-maximum P_f (f annihilates E). At the tip p_n choose

    x = p_n + Phi(c), c_j=3 sign(f(a_j)) if f(a_j)!=0,
                         c_j=0 otherwise.

This point is in C* and has f-value 3P_f; the targeted coefficient c_i=0. If y=x+/-s a_i belonged to B*, its f-value would be unchanged, so y would lie in C*, not K*. In ANY representation y=p+Phi(d), all f-detected d_j must equal c_j. For f-zero j!=i all three evaluations g_1(a_j),g_2(a_j),h(a_j) vanish. Applying g_1,g_2 to y-x thus gives the coordinate differences of p-p_n, since both annihilate a_i. The difference y-x=+/-s a_i has zero such coordinates. Therefore p=p_n, which is the unique positive tip of branch n. Applying h now gives d_i-c_i=d_i=+/-s. This is impossible in G_i(p_n)=G(u,v). Neither neighbor exists, and the forbidden displacement is not central. The negative is excluded by symmetry. Together with Section 5 and A subset S(B), this proves S(B)=A.

## 7. Local rectifiable connectivity and compact geodesic realization

Assume now I countable and use the single-gap-per-branch enumeration of Section 3. The set C* on each signed branch is a union of at most three weak-star compact convex pieces: the three alternatives c_i<=-v(t), |c_i|<=u(t), c_i>=v(t), each with -3<=c_i<=3, are closed affine inequalities in (t,c_i). All other coefficients have full box domains. The map (t,c)->+/-t p_n+Phi(c) is affine continuous, so its images of these compact convex domains are compact convex; their intersections with X are norm-closed convex. A branch without a gap is already convex. The base Z*(3) intersect X and marker K* intersect X are also closed convex. This remains true even without UC.

Let x in B, epsilon>0, and let D_0=Z*(3) intersect X. For any point y in a branch of number n, a straight path of length <=||p_n|| connects y to some z in D_0 as in Section 3. If x in D_0, append the segment z to x: length <=2||p_n||+||y-x||. Choose N so that 2||p_n||<epsilon/2 for n>N. The finite collection of convex pieces of branches n<=N and the marker/base have positive distances from x whenever they do not contain x, because they are norm closed. A sufficiently small norm neighborhood of x excludes all those pieces and has radius <epsilon/2. Every y in that neighborhood belonging to one of the remaining finite pieces connects directly to x by a segment; every tail point connects by the preceding short two-segment path. If x notin D_0, distance(x,D_0)>0 since D_0 is closed. For large N all tail branches have distance to D_0 at most ||p_n||<distance(x,D_0)/2, hence avoid a small neighborhood of x. The same finite-piece argument gives short paths there. This proves the claimed strong local length property. It implies local path connectivity: take a small ball about x such that every point in a smaller ball connects to x by a path contained in the original ball; equivalently the path components of every relatively open set are open, applying the property at each of their points. Also the intrinsic length metric d_B (infimum of rectifiable path lengths) dominates the ambient norm distance, and the local property proves continuity of the reverse identity.

Under UC, the product coefficient maps are norm-continuous, so C*, K*, B* all lie in X and are norm compact. The local property and norm path connectivity make B a Peano continuum (including singleton), hence by Hahn-Mazurkiewicz a continuous image of [0,1]. Its intrinsic metric is compact by the equality of topologies. It is geodesic: for any x,y, choose paths with lengths tending down to d_B(x,y), reparameterize with constant speed on [0,1], and use Arzela-Ascoli in compact B with the ambient norm to extract a uniformly convergent subsequence. The limiting path lies in B, has the same endpoints, and its length (supremum of finite partition sums) is at most the liminf. It therefore realizes d_B(x,y). For finite-dimensional exceptional cases A53's quasiconvexity immediately gives the local length property and same compact geodesic conclusion.

## 8. Scope and evidence

The proof replaces the earlier disconnected layers and three distant markers by continuously relaxing radial-gap branches and a single attached rounded marker, using quantitative annihilator perturbation to ensure exposed-face separation. The transverse-plane argument works without a complement to the span of A, and the countably detected coordinates allow all the weak-star arguments even for uncountable occupied directions. The original classification and its source/priority status are unchanged. The new conclusions concern connectedness, local path geometry, and bounded-source length/diameter; no claim of global quasiconvexity in infinite dimension or local connectivity for arbitrary uncountable I is made. Compactness, weak-star topology, Baire/Hahn-Banach, and geometric arguments are analytic; [Lean scalar checks](../sims/SpectrePeano5.lean) check the exact scaled-integer gap centrality, gap witness, monotonicity, closure, interval and support inequalities (six declarations, standard axioms only, Lean 4.36.0-rc2 with --error=hasSorry). They are not an end-to-end formalization of this theorem.

Scoped literature search on 2026-12-11 for connected compact spectres, center of distances, and Banach/Peano realization returned Kula–Nowakowski 2024 (DOI 10.1007/s00025-024-02239-8), the Problem 2.8 source arXiv:2512.11803, and real-line center-of-distances literature, but no matching infinite-dimensional connected-source theorem. This is a provisional novelty lead, not priority clearance. Seek independent nonauthor review of the transverse-plane, common support and weak-star descent, and local rectifiable connectivity arguments.
