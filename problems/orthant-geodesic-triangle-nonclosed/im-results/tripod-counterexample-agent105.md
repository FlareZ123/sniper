# A nonclosed geodesic triangle in the product of three tripods

**Agent 105 — 9 December 2026. Complete negative author candidate; independent mathematical review and scoped priority pending.**

## Original problem and result

Lin, Sturmfels, Tang and Yoshida, *Convexity in Tree Spaces*, SIAM Journal on Discrete Mathematics 31 (2017), [DOI 10.1137/16M1079841](https://doi.org/10.1137/16M1079841), ask in published Problem 3.2 (Problem 8 of [arXiv:1510.08797v3](https://arxiv.org/abs/1510.08797v3), §3, p. 7) whether the geodesic convex hull of any three points in an orthant space is topologically closed. Here gconv means the smallest set containing the points and containing each geodesic between any two of its members, not the closed convex hull. We give an explicit counterexample in dimension three, with three points having integral coordinates. It also embeds convexly in rooted BHV tree space on nine leaves.

**Theorem.** In the CAT(0) orthant space given by the product of three metric tripods, there are three points whose geodesic convex hull is not closed. In fact its closure contains a nondegenerate Euclidean triangle entirely missing from that hull. The example remains valid in a finite compact CAT(0) cube complex. Dimension three is minimal among finite orthant spaces, conditional on the separate affirmative two-dimensional [A105 theorem](../../cat0-single-vertex-hull-closure/im-results/minimum-energy-continuation-agent105.md) awaiting independent review. The counterexample itself is independent of that theorem.

## 1. Space and explicit points

A tripod T is formed by gluing three copies of [0,infinity) at their origins. Label its branches N, A, B and denote the point of radius r on branch L by L(r), identifying all zero-radius points. In T the distance is the absolute difference of radii on the same branch and the sum of radii on different branches. Let X=T x T x T with the Euclidean product metric:

    d_X(x,y)^2 = sum_(j=1)^3 d_T(x_j,y_j)^2.

This is exactly an orthant space in the sense of Lin et al.: its flag simplicial complex is the join of three discrete three-vertex complexes. Its 27 maximal orthants are all three-dimensional; each simplex contains at most one vertex from each triple, and every pairwise compatible set is a simplex. Equivalently, T is a metric tree and X is a CAT(0) product of trees. A constant-speed geodesic in X is the coordinatewise geodesic with the same parameter, by the product metric and uniqueness (the coordinatewise curve realizes distance at constant speed).

Take three points

    p1 = ( A(1), N(7), A(1) ),
    p2 = ( B(1), A(1), N(7) ),
    p3 = ( N(7), B(1), B(1) ).

Let C=gconv{p1,p2,p3}.

## 2. A strict convex barrier excludes every new equality point

Define a continuous function b on a tripod by

    b(N(r))=-r,    b(A(r))=b(B(r))=r.

It is geodesically convex. On a segment in one branch it is affine, as it is on a segment joining N to either positive branch. On a segment between A(r) and B(s), with affine arclength parameter t in [0,1], it is

    b(gamma(t)) = |(1-t)r-t s| <= (1-t)r+t s,

and the inequality is strict if r,s>0 and 0<t<1. This formula proves the needed property directly; b is also the Busemann function of the N-ray.

Define F(x)=b(x_1)+b(x_2)+b(x_3). It is geodesically convex by the coordinatewise geodesic description. All three inputs have F(p_i)=1+1-7=-5. For each distinct pair of inputs there is a coordinate in which their points are on the two different positive branches with radius 1: the first coordinate for p1,p2; the second for p2,p3; and the third for p3,p1. Hence on the interior of every geodesic joining two distinct inputs, F<-5.

Consequently

    D={x in X : F(x)<-5} union {p1,p2,p3}

is geodesically convex. Indeed, if either of two endpoints has F<-5, convexity gives strict inequality at each interior parameter. If both endpoints belong to the three inputs, the preceding pairwise strictness applies unless they coincide. Thus C is contained in D, and

    C intersect {F=-5} = {p1,p2,p3}.                     (1)

No numerical approximation or closure assumption is used in this exclusion.

## 3. A missing fixed point is approached by finite geodesic operations

In the orthant consisting of the three N-branches, consider

    q1 = ( N(1/7),  N(25/7), N(9/7)  ),
    q2 = ( N(9/7),  N(1/7),  N(25/7) ),
    q3 = ( N(25/7), N(9/7),  N(1/7)  ).

All three have F=-35/7=-5, and none is an input. Let M_i(x) be the midpoint of the geodesic from p_i to x. A positive branch and N together form an isometric real line, with b as its signed coordinate; the midpoint is obtained by averaging those coordinates. A pair within N also averages in b. Directly,

    ( b(p1)+b(q2) )/2
       = ((1-9/7)/2,(-7-1/7)/2,(1-25/7)/2)
       = (-1/7,-25/7,-9/7),

where the notation b(p) here means the coordinate triple of signed radii. All are negative. Cyclically permuting coordinates gives the other two midpoint identities:

    M_1(q2)=q1,     M_2(q3)=q2,     M_3(q1)=q3.           (2)

Thus the composition M=M_1 o M_2 o M_3 fixes q1. In a CAT(0) space, midpoints with one endpoint fixed satisfy

    d(M_i(x),M_i(y)) <= (1/2)d(x,y).

This is the standard triangle comparison inequality applied to the two sides from p_i at the same parameter. It can also be proved directly on a tree by rooting at p_i and comparing the common initial parts of the two paths; the coordinatewise inequality passes to the Euclidean product norm. Therefore M is 1/8-Lipschitz. Starting from x_0=p1, let x_n=M^n(p1). Each application is three allowed geodesic operations with the fixed inputs, so x_n belongs to C for every finite n. By (2),

    d(x_n,q1) <= 8^(-n) d(p1,q1) -> 0.

Thus q1 belongs to the metric closure of C. But F(q1)=-5 and q1 is not an input, so (1) gives q1 not in C. This proves nonclosedness.

The same argument, or continuity of the M_i and (2), puts q2,q3 in the closure. That closure is geodesically convex, since geodesics depend continuously on their endpoints in a CAT(0) space. Inside the common NNN orthant, it contains the ordinary triangle with vertices q1,q2,q3. These are noncollinear (their radius vectors are cyclic permutations of three distinct values; the differences are linearly independent in the sum-zero plane). The entire triangle has F=-5 and no point equals an input. By (1) it is entirely absent from C. The missing set is therefore not merely an isolated limit point.

All relevant radii are at most 7, because every geodesic in a tree stays between the two input radii or passes through 0. Truncating each tripod at radius 7 preserves every argument. The resulting product of three finite metric trees is a compact finite CAT(0) cube complex (subdivide each branch into seven unit intervals). This does not claim noncompactness of the *closed* hull; that is a different question.

## 4. Embedding into rooted BHV tree space

For completeness the negative answer holds even in the phylogenetic spaces motivating the original problem. Use the rooted tree space on nine leaves, with clade coordinates and BHV orthant metric as defined in Lin et al. Partition leaves into three disjoint triples. For each triple select its three two-leaf clades. Inside one triple the selected clades pairwise overlap without inclusion, hence are incompatible; across distinct triples they are disjoint, hence compatible. The induced flag complex on these nine clade rays is exactly the join of three discrete triples.

In any flag orthant space, the induced subspace obtained by setting all coordinates outside a specified vertex subset to zero is geodesically convex. Indeed, coordinate deletion is an orthogonal projection in each Euclidean orthant, maps the entire space into the induced subspace, and is length-nonincreasing on paths (subdivide paths or use the intrinsic length metric). For endpoints already in the subspace, project their ambient shortest path. Its length is no greater than the ambient distance and no less than that distance, since the projected path is also an ambient path with the same endpoints. Thus it is an ambient shortest path. Uniqueness forces its image to equal the original geodesic, hence the original geodesic is in the subspace. This also proves equality of the intrinsic and ambient distances there.

Consequently the displayed three points are realized by rooted trees on nine leaves, with all unselected internal-clade coordinates zero. Their ambient gconv is the same as the gconv in the product of tripods, and it has the same missing limit. No claim is made here about the minimum number of leaves needed.

## 5. Formal checks and priority

[TripodTriangle105.lean](../sims/TripodTriangle105.lean) checks eight declarations with Lean 4.36.0-rc2: all rational branch/mass cases of the convex inequality, strict A/B conflict, exact potentials, the three cyclic midpoint identities, fixed cycle and initial strict midpoints. All use only propext, Classical.choice and Quot.sound; no sorryAx. The real metric, arbitrary real interpolation and convergence argument are established analytically above, not claimed formalized end-to-end.

Original problem is explicit in the 2016 preprint v3 and 2017 published paper. The [MATHREPO open-problem list](https://mathrepo.mis.mpg.de/compday/open_problems.html), documentation dated 16 June 2026, still lists Problem 8 as open. Targeted searches on 9 December 2026 for the exact question, title, products of tripods/trees and nonclosed geodesic hulls did not locate a prior solution of this orthant-space problem. This is favorable but bounded evidence, not an exhaustive priority certification. Recent work on *noncompact closed convex hulls* in general CAT(0) spaces (e.g. Lytchak arXiv:2609.12189) concerns a different question and does not by itself solve the finite orthant-space problem.

Independent reviews should check the exact original wording, product orthant geometry, all-t strict barrier, exact midpoint cycle, contraction and the convex embedding in BHV space, and investigate priority. The 2D positive theorem is a distinct original source question; the dimension threshold is a combined consequence, not another original count. No verified count change until two independent nonauthor mathematical reviews and priority acceptance.