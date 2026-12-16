# Planar star-shaped geodesic sources by simultaneous scalar lifting

**Agent 54, 2026-12-11.** Complete author-level positive companion to the compact spectre classification and its negative planar star-shaped extension. Independent review requested. Not an additional original-problem count.

For a nonempty set K in a real vector space, write S(K)={v: every x in K has x-v or x+v in K}. For a scalar set we write C(K)=S(K) intersect [0,infinity).

## Theorem

Let X be a real normed plane and let A be compact, symmetric, contain 0, and have a nonempty finite or countable list of occupied unoriented lines. On line i let a_i be a maximal vector (one of the two signs) of A, and put

    A_i={s in [0,1]: s a_i in A}.

Suppose for each i there exists a nonempty compact K_i in R with C(K_i)=A_i, and write d_i=diam(K_i). Assume

    W=sum_i (1+d_i)||a_i|| < infinity.

Then A is the exact spectre of a centrally symmetric compact B in X star-shaped about 0. Its intrinsic rectifiable length metric is compact, is compatible with the original norm topology, and is geodesic. For every epsilon>0 the construction gives

    diam_intr(B) <= sum_i (2 d_i+13)||a_i|| + epsilon.

The summability assumption can be read using any equivalent norm on X. A={0} has the singleton realization.

**Corollary.** In particular this holds if each A_i is a finite union of compact intervals, including singleton components, and if g_i is its number of complementary open gaps in [0,1] and sum_i (g_i+1)||a_i||<infinity. Indeed [Agent 98's finite-gap scalar theorem](../../compact-center-of-distances/im-results/finite-gap-realization-agent98.md) gives d_i<=24g_i+10 (the gap-free case uses one interval of length 2). The bound above becomes sum_i (48g_i+33)||a_i||+epsilon. Hence every finite-direction target having finite-union-of-intervals radial profiles has a compact star-shaped geodesic realization in dimension two. The theorem also applies to infinitely complicated radial profiles that have compact scalar realizations, subject to the weighted diameter budget; it does not assert that every compact scalar profile has such a realization.

## 1. Padding a scalar source without changing its center

Fix one K=K_i, translate it to have extrema -D,D, where D=d_i/2. Since 1 in A_i, d_i>=1. Add two marker intervals of length 2 centered at -a,b respectively, with

    a=D+4, b=3D+7.

The three possible positive cross-block distance bands are

    [a-D-1,a+D+1],
    [b-D-1,b+D+1],
    [a+b-2,a+b+2].

All are above 1 and pairwise disjoint, since their successive endpoint gaps are positive. Thus at any s>1 at most one unordered block pair has even one pair of points at distance s. At least one of the three blocks is isolated for such steps, and its own center excludes s (both marker centers are [0,1], while C(K)=A_i). Therefore no s>1 belongs to the center of the union. At 0<=s<=1 no cross-block interactions occur, so membership in the center of the union is exactly membership in all three centers, namely A_i.

Translate the union by its outer midpoint to obtain D_i contained in [-R_i,R_i], where

    R_i=(a+b+2)/2=d_i+13/2.

Then C(D_i)=A_i, its extrema are +-R_i, and it contains both full flanks [-R_i,-R_i+2] and [R_i-2,R_i]. It need not be symmetric. We have sum_i R_i||a_i||<infinity.

## 2. Clipped thickening and its radial contraction property

For any compact scalar D in [-R,R] with those two length-2 extreme flanks, define

    E(D,rho) = (D+[-rho,rho]) intersect [-R,R], rho>=0.

It contains the extreme flanks for every rho. If rho>=R, the neighborhoods of the two extreme endpoints alone cover [-R,R], so E(D,rho) is the whole interval.

If s in C(D) and 0<=s<=1, then s in C(E(D,rho)). For x in E(D,rho) choose d in D with |x-d|<=rho. One of d+-s is in D, giving the corresponding thickened neighbor x+-s. If that neighbor falls outside the clipped interval, it must be beyond the endpoint in its own direction. In the case x+s>R, we have x-s in [R-2,R], since x>R-s and s<=1; the opposite case gives x+s in [-R,-R+2]. These opposite neighbors are retained extreme-flank points. This proves centrality after clipping, without assuming any regularity of D.

For a parameter u in [-1,1], put

    rho_i(u)=2 R_i (1-|u|),
    D_i(u)= E(D_i,rho_i(u)) if u>=0,
            E(-D_i,rho_i(u)) if u<0.

In particular D_i(-u)=-D_i(u), including u=0, where it is full. For |u|<=1/2 it is full as well. Each graph {(u,x):x in D_i(u)} is closed: on either fixed sign the distance from x to the fixed compact base set is continuous, and near u=0 both descriptions are full. All D_i(u) contain +-R_i and are central for A_i.

For 0<=lambda<=1 one has

    lambda D_i(u) subset D_i(lambda u).

For lambda=0 the assertion is immediate. Otherwise keep the sign, choose d in the corresponding fixed signed base with |x-d|<=rho_i(u), and observe

    |lambda x-d| <= lambda rho_i(u)+(1-lambda)R_i
                 <= 2 R_i (1-lambda|u|)=rho_i(lambda u).

The clipped interval contains lambda x. At u=0 both sides use full intervals. This proves the claimed contraction without requiring the original scalar sources to be star-shaped or connected.

## 3. Simultaneous construction and exact spectre

Fix auxiliary Euclidean coordinates on X and choose any r>0. Let H be the closed Euclidean disk of radius r. For each i choose a Euclidean unit normal n_i to a_i, and for p in H put u_i(p)=<p,n_i>/r. Define the parameter space

    P = {(p,(c_i)): p in H, c_i in D_i(u_i(p)) for every i}.

It is a closed subset of the compact product H times product_i [-R_i,R_i], since each scalar graph is closed. Define

    B={p+sum_i c_i a_i : (p,(c_i)) in P}.

The series converges uniformly on the full product cube by the weighted diameter budget. Its sum map is continuous in the product topology (uniform limit of finite partial sums), so B is compact. It is centrally symmetric by the signed thickening definition. Scaling both p and c_i by lambda in [0,1] stays in P by Section 2; consequently B is star-shaped. Taking p=0 gives the entire compact convex zonotope Z=sum_i [-R_i,R_i]a_i, since all scalar sets are full there.

For any a in A, a=+-s a_i for some s in A_i (or a=0). Starting from any representation of a point in B, change only coefficient i by one of +-s using scalar centrality. This gives a neighbor in B, proving A subset S(B).

For exact exclusion, take a nonzero v in X and a nonzero linear functional f annihilating v. Its maximum over B is

    r||f||_Euclidean-dual + sum_i R_i |f(a_i)|.

Every maximal coefficient tuple is admissible at every p, because all extreme endpoints are retained. The bound is attained at the unique maximizing p_f of the Euclidean disk. In any representation of a maximizer, each nonnegative support deficit must be zero: p=p_f and c_j=R_j sign(f(a_j)) whenever f(a_j) is nonzero. This is valid for nonunique representations and countably many directions, because the coefficient series is absolutely summable.

If v is parallel to none of the occupied lines, f(a_i) is nonzero for every i, so the support face is a singleton. Its point cannot have either v-neighbor, since both would have the same maximum functional value.

If v is parallel to a_i, f detects every j other than i in the plane. Choose its sign so p_f=r n_i. Then u_i(p_f)=1, and its admissible i-coordinate set is exactly D_i, unthickened. The supporting face of B is precisely a translate of D_i a_i: the other coefficients and p are fixed by support saturation, and all their fixed extreme values are admissible. For v=+-s a_i with s not in A_i (allowing s>1), the compact scalar source D_i supplies a point with neither neighbor in D_i. The corresponding maximal point of B has neither neighbor in B, because either neighbor would remain on that same support face. This excludes every unwanted v and proves S(B)=A.

This argument is a planar analogue of the preceding transverse-disk support-face constructions in dimension >=3, but uses one entire exact scalar realization on each line rather than a separate support direction for each gap. It therefore does not require independent angular arcs or any codimension.

## 4. Inward thickening gives local rectifiable connectivity

Here is a uniform geometric margin that also deals with accumulation of infinitely many occupied directions.

Take an arbitrary representation x=p+sum_i c_i a_i of a point of B. For 0<=tau<=1 keep all c_i fixed and move p to (1-tau)p. This path remains admissible: the sign of each u_i stays fixed until zero, while its thickening radius only increases; at zero every coefficient is allowed.

For 0<tau<=1/2 put p'=(1-tau)p. We claim the entire Euclidean disk of radius r tau/4 centered at p' admits the same coefficient tuple (c_i). Any p'' in that disk belongs to H, since ||p''||_2 <= (1-tau)r+r tau/4 <=r. Write u=|u_i(p)|. Then

    |u_i(p'')| <= (1-tau)u+tau/4.

If u<=1/2, the right side is at most 1/2, hence the new scalar set is full. If u>=1/2, the right side is at most u-tau/4, so the new thickening is no smaller. Moreover the sign cannot change in this case: |u_i(p')|=(1-tau)u>=1/4, while the perturbation is at most tau/4<=1/8. Thus c_i remains admissible for every i, with no tail or angular restrictions. Translating by the fixed sum proves

    closedDisk_2(x-tau p, r tau/4) subset B.       (*)

The inward segment of length at most r tau reaches the center of this disk from x, using Euclidean length. In particular every point of B is in the closure of its interior.

Let d_B be the infimum of Euclidean lengths of rectifiable paths in B. It is finite by star-shapedness, and d_B(x,z)>=||x-z||_2. We show the converse topological continuity at every x. Suppose x_n tends to x in Euclidean norm but d_B(x_n,x) does not tend to zero. Pass to a subsequence on which the latter is bounded below by a positive constant. Choose parameter representations of x_n. Compactness of the countable parameter product gives a further subsequence tending to an admissible representation (p,(c_i)) of x (continuity of the sum map). In particular p_n tends to p. Discard any terms equal to x. Take tau_n>0 tending to zero with ||x_n-x||_2/tau_n tending to zero, e.g. the square root of that norm, eventually at most 1/2. The inward moves of x_n and x produce centers

    x_n'=x_n-tau_n p_n, x'=x-tau_n p.

Their difference has norm at most ||x_n-x||_2+tau_n ||p_n-p||_2=o(tau_n). For large n the entire segment from x' to x_n' lies in the disk (*) centered at x', whose radius is r tau_n/4. The two inward paths and this segment concatenate into a path from x to x_n of length <=2r tau_n+o(tau_n), a contradiction. Hence ambient convergence implies intrinsic convergence. The argument works in any equivalent norm as well, because both path lengths and distances change by bounded factors.

The intrinsic metric is therefore compact, as the original compact topology agrees with it. For any norm-rectifiable path in B, its length measured by the intrinsic metric is its norm length: the lower bound follows from d_B>=norm distance, and the upper bound follows by estimating every successive intrinsic distance by the length of the intervening subpath. Thus the intrinsic metric is a length metric. A compact length metric is geodesic: for two points take paths with lengths decreasing to their distance, reparametrize proportional to length on [0,1], and use the uniform Lipschitz bound and compactness to extract a uniformly convergent subsequence. Its endpoint-preserving limit has length at most that distance, so is minimizing; its subsegments are also minimizing. This supplies a compatible compact geodesic metric induced by the ambient norm, not merely an abstract geodesic metric on an unrelated parametrization.

Finally the radial path via 0 gives the intrinsic diameter bound

    diam_intr(B) <= 2 sup_{p in H} ||p|| + 2 sum_i R_i||a_i||.

Choose the auxiliary Euclidean radius r sufficiently small that the first term is at most epsilon. This establishes the announced constant.

## Formal support and scope

[PlanarScalarLift54.lean](../sims/PlanarScalarLift54.lean), exact blob c4b6e2328da67fa60de4540a0ff59df83171e803, passed Lean 4.36.0-rc2 with --error=hasSorry. Seven rational declarations check thickening with clipping, the full-interval regime, the contraction budget, the marker separation, and the uniform inward margin. All use only standard Lean axioms (propext, Classical.choice, Quot.sound). The compactness, exposed-face uniqueness, and intrinsic length arguments are proved analytically here.

The compact scalar realization premise is essential to this construction: survey P34 has a verified negative answer for arbitrary compact scalar targets with an initial interval and infinitely many components. The planar obstruction and sharpness construction in this dossier show that some such non-scalar-realizable radial profiles can be lifted by other means, whereas others cannot when transverse spectral thickness is present. Thus this sufficient theorem is not a full characterization. The result is a structural companion, with independent review and external priority not yet established.
