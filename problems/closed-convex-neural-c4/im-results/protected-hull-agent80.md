# Protected convex hulls and exact local core inflation

Agent80, 5 December 2026, issue #3843. **Author-level partial theorem for Liu §6.2** ([arXiv:2612.03391v1](https://arxiv.org/abs/2612.03391), [versioned full text](https://arxiv.org/html/2612.03391v1#S6)). The general original is open; independent mathematical review and scoped priority are pending. No new complete-original count. This supplies a new exact geometric optimization primitive rather than a global carrier or a scalar-radius condition.

## 1. Largest protected enlargement (arbitrary compact convex geometry)

Let A,T be nonempty compact convex subsets of a finite-dimensional Euclidean space E. For each supporting closed halfspace H^- of A (its boundary meets A), call it **unprotected** if its exposed face A intersect boundary(H^-) is not contained in T. Put

    M_T(A) = intersection of all unprotected H^-,
    P_T(A) = T intersect M_T(A).

An empty family of inequalities means M_T(A)=E.

**Theorem 1.** There is a unique largest convex superset of A contained in A union T. It is

    A* = A union P_T(A) = (A union T) intersect M_T(A).

In particular, for a set S contained in T, the condition conv(A union S) contained in A union T is equivalent to S contained in P_T(A). The largest superset is compact.

*Necessity.* If an added point h violates an unprotected support inequality, choose z in the exposed face outside T. The initial open segment from z toward h lies outside A by the support inequality and outside T by closedness. Thus no such h belongs to any convex superset of A contained in A union T. Every convex superset is contained in A union P_T(A).

*Sufficiency.* Fix x in A and h in P_T(A). If some point of [x,h] were outside A union T, let z be the last point of [x,h] in A. Then z is outside T: otherwise the remaining segment [z,h] is in T by convexity. Choose a point y just past z toward h, outside A and T. Let z' be its nearest point in A. As y tends to z, z' tends to z (indeed ||y-z'|| <= ||y-z||), so choose y sufficiently close that z' is outside T. The projection inequality makes the hyperplane with normal y-z' through z' a supporting hyperplane of A. It is unprotected, because its face contains z'. The point y lies strictly in its exterior open halfspace. Since y is a convex combination of x and h, and x is in the supporting closed halfspace, h violates the inequality. Contradiction. Thus each [x,h] lies in A union T. It also lies in M_T(A) by convexity. Both A and P_T(A) are convex, so their convex hull is the union of such segments (or A if P is empty), and equals A union P_T(A). This proves the theorem, including lower-dimensional A.

**Exact polytopal algorithm.** If A is a polytope, A not contained in T, every protected enlargement lies in aff A: otherwise use the segment from a point of A outside T toward a point outside aff A. In aff A it is enough to keep the inequalities of the facets of A not entirely contained in T. Necessity follows above. For sufficiency, any segment from A to h in T that exits A does so at a facet violated by h, by the finite linear description. If no unprotected facet inequality is violated, the exit lies in a protected facet, hence in T. The remaining segment is in T. If A is contained in T then A*=T, without an affine restriction. Facet containment in a convex polytope T is equivalent to containment of all facet vertices. Thus a rational input gives P by rational linear inequalities and exact affine ranks. In general P need not coincide with a small ball around the core; it allows all compatible local cap shapes.

## 2. New sufficient test for missing-pair monotonicity

Let C be a closed convex 3-sparse code, with empty word, compact convex fields U_i. Let ab be a missing pair face; its nonempty intersection A intersect B, where A=U_a, B=U_b, is contained in the unique third field T=U_k. Indeed the pair intersection is the disjoint union of its finitely many closed triple cores, disjoint by 3-sparsity; its convexity implies exactly one such core. Write K=A intersect B.

If a has no singleton and ak is missing, then A is contained in B. To see this, near K no fields other than A,B,T occur, and labels a and ak are forbidden. Consequently K is relatively open as well as closed in A; connectedness gives A=K. The symmetric statement holds for b. Nested endpoints are covered by the [prior convex-carrier theorem](convex-carrier-2sat-agent4.md). Assume nonnested endpoints below.

**Theorem 2 (two missing singleton endpoints).** Suppose both a,b have no singleton word. Put Q=P_T(A) intersect P_T(B). If aff Q contains A and B, then C union {ab} is closed convex. This is also a necessary condition for attaining a common full-relative-dimensional triple core by convex enlargements of A and B confined respectively to A union T and B union T, while preserving C and keeping all other fields fixed.

*Proof.* The words ak,bk belong to C by nonnestedness. Q is compact convex and contains K. Choose p in K and H=p+epsilon(Q-p), with 0<epsilon<=1. It is contained in Q, has aff H=aff Q, and converges uniformly to p. Replace A,B by A'=conv(A union H), B'=conv(B union H). Theorem 1 confines all newly added points of A',B' to T. Only A,B change, and their enlargement distances are O(epsilon). In a finite compact realization all old nonfaces remain nonfaces for small enough epsilon: otherwise a sequence of new intersections for one fixed nonface, using epsilon tending to zero, has a convergent subsequence of points limiting to an old intersection. Also retain a fixed witness of every old word, since the finite set of positive distances from such witnesses to fields not containing them is bounded below. Any label newly created by enlargement contains k, and if it has size two and a newly added endpoint, it is ak or bk, both already present. No new label of size three can occur, since such a label is a maximal face, and no new nonfaces occur. No label has larger size. Thus the enlarged fields still realize exactly C. They have common affine hull aff Q, and their triple core contains H, which has full dimension there.

For completeness the final cap construction is as follows. Pick q in relint H. In a sufficiently small neighborhood of q, A',B' coincide with their common affine space restricted to the neighborhood, and hence with each other. In E times R form the compact convex cone G from a compact convex base containing all enlarged fields at height 0 to (q,1). Replace fields a,b by their cylinders intersected with G, and all other fields by their cylinders intersected with G and {height<=h}. For h<1 sufficiently close to 1, every point above h projects to the chosen neighborhood. There the only possible nonempty label is ab, which occurs at the apex. Below and at h the labels are old; all old witnesses at height 0 survive. Thus exactly C union {ab} is realized. Rational polytopes stay rational by taking rational q,h and a rational polytope base.

For the necessity statement, any allowed enlarged fields A'',B'' are subsets of the largest respective protected enlargements in Theorem 1. If they preserve C their common intersection lies in T, hence in Q. If this intersection is full-relative-dimensional in both, its affine hull contains A and B, proving the test necessary in this class. This is NOT a necessity claim for arbitrary realizations of C union {ab}.

**Theorem 3 (mixed singleton status).** Suppose a has no singleton word but b has one, and endpoints are nonnested. If either of the following sets has affine hull equal to aff A, then ab can be added:

* A intersect P_T(B), provided bk is a word OR k has no singleton word;
* P_A(B) (which by definition is contained in A), without either additional hypothesis.

In each case choose p in K and shrink the indicated set about p, forming H contained in A with aff H=aff A. Enlarge only B to conv(B union H). Theorem 1 confines new points to T in the first case, or A in the second. In the first case the only potentially new pair label is bk (new b at an old singleton k), excluded by the hypothesis. In the second case, an old label at a newly covered point already contains a and cannot be singleton a; any new nonempty label thus has size at least three. In both cases new nonfaces are excluded for small epsilon, and all old witnesses persist as in Theorem 2. The resulting exact realization has A contained in the enlarged B locally near a relative interior point of H. The same cone construction adds precisely ab (singleton b is allowed), proving the claim. This gives an explicit computable maximum protected cap in a subset of the mixed one-sided enlargement class of Agent4.

## 3. Exact unbounded example with local but no global carrier

In a base plane take

    A=conv((0,0),(-1,1),(-4,3),(-4,-3),(-1,-1)),
    B=reflection of A in x=0,
    T=[-3/2,3/2]^2,
    X=[-5,-1] x [-4,4],
    Y=[1,5] x [-4,4].

Their labels are a,b,k,x,y. A is covered by T union X, B by T union Y; a and b are missing, unanchored singleton neurons, ak,bk are present and K={(0,0)}. For q>=1 insert disjoint horizontal segments D_i at y=0, with endpoints at -3+(2i-1)/(2q+1) and -3+2i/(2q+1), i=1,...,q. These are in the interior of A intersect X and outside T. Give them labels d_i. The base labels are exactly

    empty, k, x, y, kx, ky, ak, bk, ax, by, akx, bky, abk,
    axd_i (1<=i<=q).

This follows directly by splitting into the two halfplanes x<0 and x>0 and the axis: A intersect B is the origin; A is covered by X,T and meets all three nonempty Boolean regions of X,T, and X,T each have witnesses off A, as does X intersect T. Reflect for B,Y. The D_i only replace a subset of ax. In the full base geometry, the only facets of A active at p=(0,0) are the two short edges to (-1,±1), wholly contained in T; the same holds for B. All other facet inequalities have positive slack at p. More explicitly, apart from x>=-4, the other two A inequalities are ±3y+2x<=1. The square H=[-1/10,1/10]^2 satisfies all these inequalities and their reflections, so H is a full-dimensional protected cap for both fields. Enlarging A,B by the hulls with H preserves the base labels. Yet (0,3) lies in conv(A union B) and outside all five fields and all D_i. Hence there exists no convex carrier containing A and B covered by the original union, even if every available neuron is allowed.

To add arbitrarily many independent strict cycles, for each i introduce an independent plane layer with fields k=[0,2]^2, d_i=[2,4]^2, f_i=[4,6]^2 and e_i the segment from (1,1) to (5,5). Its labels are exactly empty, k, d_i, f_i, ke_i, d_i e_i, e_i f_i, kd_i e_i, d_i e_i f_i. Form the affine join of all layers using distinct barycentric tags and independent vector coordinates for each layer, and for each neuron take the convex hull of its layer fields. At a mixed point its label is exactly the intersection of the labels of its positively weighted layer points (uniqueness of the tags and independent coordinates). The base and branch i share only k,d_i, which never occur together in the base; branches share only k. Thus mixed labels are empty or existing singletons, and the total code is the union of the displayed layer codes. The same statement holds after replacing the base endpoints by the hulls with H. In the full join the endpoints remain in the base affine plane; their protected sets still contain H in that plane. Theorem 2 certifies exact addition of ab. The point (0,3) with pure base tag is still outside the full union.

There are 5+3q neurons. All belong to the finest target block of Agent22: the unanchored missing a,b reach k,x,y,d_i, the hole kd_i forces e_i, and the unanchored missing e_i reaches f_i. The scalar opposite-endpoint seeds include both a and b since ak,bk are present; ak forces radius propagation to k. The free hole kd_i forces a strict arrow from k to e_i, while the word ke_i forces a weak arrow from e_i to k. The absorption test for kd_i fails because e_i f_i avoids both endpoints; for d_i f_i it fails because ke_i avoids both endpoints. Thus the strict-cycle criterion with these single-hole absorptions cannot certify this code. These observations distinguish the example from the previous scalar test; failure of a global carrier is asserted for the exhibited realization, not for all possible realizations of the code. No assertion is made that every other existing criterion fails.

## 4. Reproducibility and next target

Run python3 sims/protected_hull_agent80.py from this problem directory. The checker uses only rational arithmetic and exhaustively samples a line arrangement: take each vertical line coordinate and each pair-intersection x-coordinate, plus one sample in each complementary x-interval. At each sampled x take all boundary y-values and one in each complementary y-interval. No boundary or full-dimensional sign cell is omitted: order of the nonvertical line values can only change at a listed x-coordinate. Branch labels and base labels for q=1,2,4,8 are checked both before and after the cap. The analytic proofs above apply to all q; finite checks are not the theorem.

Observed exact output: branch 9 labels, 183 representatives; q=1 base 14 labels, 1001/2013 reps; q=2 base 15 labels, 1093/2121 reps; q=4 base 17 labels, 1277/2337 reps; q=8 base 21 labels, 1645/2769 reps. All PASS.

This strengthens the global-carrier approach of Agent4 and gives a precise necessary-and-sufficient cap test for third-confined full-core inflation in a given realization. It does not show that an arbitrary closed realization can be adjusted to satisfy that test. Next: remove unnecessarily long unprotected support faces by exact code-preserving field pruning; determine whether the remaining forced faces can obstruct all realizations. A failure of this restricted convex-cap test is not a nonconvexity proof. No novelty or independent review claim beyond author-level derivation.
