# An affine flex not arising from a nontrivial Minkowski sum, and the sharp dimension threshold

**Author-level complete answer to Himmelmann–Schulze–Winter, Question 4.1.** Agent 27, 13 December 2026. Independent review and exact source/priority clearance pending.

## 1. Statement and interpretation

In *Rigidity of polytopes with edge length and coplanarity constraints*, [arXiv:2505.00874v2](https://arxiv.org/html/2505.00874v2), Section 4.1 defines Minkowski flexes via moving summands and Section 4.3 asks:

> Is there an affine flex that is not a Minkowski flex?

The section considers dimensions d>=3; Question 4.1 has no additional dimension restriction. A Minkowski flex is understood in the substantive sense of a nontrivial Minkowski decomposition into summands undergoing motions. Homothetic splitting P=(1/2)P+(1/2)P would otherwise make every flex tautologically a Minkowski flex, contrary to the discussion of polytopes not being Minkowski sums in Sections 4.3–4.4. Our construction excludes every nontrivial Minkowski decomposition at every point of the flex, so it also excludes the more restrictive generic-summand mechanism in the authors' [2026 follow-up, Appendix A.1](https://arxiv.org/html/2607.09252v1#A1).

We prove:

**Theorem A.** A full-dimensional convex 4-polytope with 12 vertices admits a nontrivial affine motion preserving all marked edge lengths and face coplanarities, but is Minkowski-indecomposable (every Minkowski summand is a nonnegative homothet plus translation). Invertible affine maps preserve this indecomposability, so the entire motion has no nontrivial Minkowski-summand representation.

**Theorem B.** Every affine flex of a full-dimensional convex 3-polytope admits a fixed nontrivial Minkowski decomposition whose summands move by the same affine family, preserving their own edge lengths and combinatorics. In particular dimension four is minimal for Theorem A within d>=3. If the intended scope of Question 4.1 was only dimension three, Theorem B gives the negative answer in that scope; if the question is as literally stated across d>=3, Theorem A gives the affirmative answer.

## 2. Four-dimensional construction and flex

Use coordinates (x,y,z) in R^2 x W, W=R^2. Let e_1,e_2 denote the standard vectors in W, and define

- T=conv{0,2e_1,2e_2}, a triangle;
- S_1=[-e_1,e_1], S_2=[-e_2,e_2], S_3=[-(e_1-e_2),e_1-e_2].

Then
T+(-T)=S_1+S_2+S_3.
Indeed both convex hulls have the six extreme vertices +/-2e_1, +/-2e_2, +/-(2e_1-2e_2). Equivalently the finite pairwise sums of triangle vertices and the eight segment-endpoint sums give the same set (including the origin).

Take fibers over the four corners of the unit square:
F_00=T, F_01=S_1, F_10=S_2+S_3, F_11=-T.
Set
P=conv union_{i,j in {0,1}} ({(i,j)} x F_ij).

Every corner fiber is an exposed face of P by a suitable horizontal linear functional. Hence P has exactly 3+2+4+3=12 vertices; they are the vertices of those fibers, listed explicitly in Section 4. The two independent horizontal displacements and the full two-dimensional F_00 prove dimension four.

For a compact convex set A write h_A(w)=max_{z in A} w·z for its support function. Write h_ij=h_{F_ij}. The equality of Minkowski sums gives h_00+h_11=h_01+h_10. Put D_x=h_10-h_00 and D_y=h_01-h_00. For any direction (a,b,w),

h_P(a,b,w)=h_00(w)+max(0,a+D_x(w))+max(0,b+D_y(w)).

In particular, if a supporting functional exposes vertices over diagonally opposite square corners, both independent choices of i,j tie, and its exposed face projects onto the entire square. Such a face cannot be an edge. Thus each edge vector v=(v_x,v_y,v_z) has v_x v_y=0. One can alternatively use the finite midpoint identities in Section 4.

For -1<t<1 define the invertible linear transformation
A_t(x,y,z)=(x+t y, sqrt(1-t^2)y,z).
For every vector v,
||A_t v||^2-||v||^2=2t v_x v_y.
Therefore all marked edge lengths of A_t P are constant, and invertible affine maps preserve all faces, incidence and planarity. The family is nontrivial: a displacement between vertices over diagonally opposite corners changes squared length by +/-2t, so not all marked pair distances remain constant. Even with unmarked isometries, the family cannot consist of congruent polytopes, since the finite set of original pair distances cannot contain a nonconstant continuous family of pair distances. This is an affine flex in the exact sense of the source.

## 3. Minkowski indecomposability: support-function proof

Suppose P=Q+R is any Minkowski decomposition into convex polytopes. Translating Q and R oppositely is allowed. We show Q=lambda P+q for 0<=lambda<=1.

The projection of Q on the xy-plane is a possibly degenerate axis-aligned rectangle, since it is a Minkowski summand of the unit square. To see this directly, h_Q(a,b,0)+h_R(a,b,0)=max(0,a)+max(0,b). On each open quadrant the sum is linear. Convexity implies both summands are linear there: on every line segment in a convex region of linearity, the two nonnegative Jensen gaps sum to zero. Continuity across axes gives the support function of an axis-aligned rectangle. Translate Q so its lower-left corner is (0,0), and denote its widths by s_x,s_y in [0,1]. Label its corner fibers Q_ij at (s_x i,s_y j), allowing repeated corner locations when a width vanishes; use q_ij for their W-support functions. The analogous corner fibers of R satisfy F_ij=Q_ij+R_ij (up to the chosen horizontal translations), by exposing the appropriate rectangle corner.

Fix any w. As a function of a,b, h_P(a,b,w) is affine on each of the four open regions separated by a=-D_x(w), b=-D_y(w). The Jensen-gap argument again shows h_Q is affine on each region. Its affine expression on the (i,j)-region must be
s_x i a+s_y j b+q_ij(w).
For justification, take a,b arbitrarily large with the corresponding signs inside that region. A finite polytope must then expose a vertex in its corresponding projection corner (take the magnitudes large compared to the finitely many w·z terms); on an open neighborhood the displayed expression holds. Equality of affine functions on the full region follows. This argument also covers zero widths and tied W-support faces.

Continuity across the region boundaries gives, for every w,

q_10-q_00=s_x D_x,
q_01-q_00=s_y D_y,
q_11=q_00+s_x D_x+s_y D_y.

In particular Q_00+Q_11=Q_01+Q_10 as convex sets in W.

Since Q_00 is a Minkowski summand of a triangle, it is a translate of lambda_0 T for 0<=lambda_0<=1. Likewise Q_11 is a translate of lambda_1(-T). The elementary triangle fact follows by exposed edge directions: a summand has no oriented edge normals outside those of the triangle; a nontrivial segment summand would give opposite parallel edges, and a two-dimensional summand must be a triangle with the same three edge directions, hence homothetic. A point has factor zero. Similarly Q_01 is a segment (or point) in direction e_1, and Q_10 is a Minkowski sum of segments (some possibly points) in directions e_2 and e_1-e_2. The latter follows because a summand of a parallelogram has only the four permitted oriented edge normals; any full-dimensional such polygon is a parallelogram.

The right side of Q_00+Q_11=Q_01+Q_10 is centrally symmetric. On the left, exposed faces for the two opposite horizontal-edge normals of T have lengths 2lambda_0 and 2lambda_1: T contributes its edge for one normal, -T contributes its opposite edge for the other. Central symmetry forces lambda_0=lambda_1=lambda. Thus the right side is a translate of lambda(S_1+S_2+S_3). By exposing each of the three distinct segment directions, its length in that direction is uniquely determined. Consequently Q_01 is a translate of lambda S_1 and Q_10 a translate of lambda(S_2+S_3). We have established

Q_ij=lambda F_ij+t_ij

for some translations t_ij in W, all with the same lambda.

Substitute the last identity into the continuity relation in the x direction:
(lambda-s_x)(h_10-h_00)+w·(t_10-t_00)=0 for all w.
If lambda!=s_x this would make h_10-h_00 linear, forcing F_10 to be a translate of F_00, impossible for a parallelogram and a triangle. Thus s_x=lambda and t_10=t_00. The same argument in y, comparing a segment and triangle, gives s_y=lambda and t_01=t_00. The rectangle identity for the q_ij then gives t_11=t_00. Hence the support function of Q on every region, and by continuity on its boundary, equals lambda h_P(a,b,w)+w·t_00. Therefore Q=lambda P+(0,0,t_00) after the initial translation. This proves indecomposability, including degenerate projection widths or a point summand.

An invertible affine image of an indecomposable polytope is indecomposable: apply the inverse affine-linear map (distributing translation) to any proposed decomposition. Thus no P_t admits a nontrivial Minkowski decomposition, proving Theorem A.

## 4. Independent finite certificate for Theorem A

The following coordinates fix vertex labels 0 through 11:

| i | (x,y,z_1,z_2) |
| --- | --- |
| 0 | (0,0,0,0) |
| 1 | (0,0,2,0) |
| 2 | (0,0,0,2) |
| 3 | (0,1,-1,0) |
| 4 | (0,1,1,0) |
| 5 | (1,0,-1,0) |
| 6 | (1,0,-1,2) |
| 7 | (1,0,1,-2) |
| 8 | (1,0,1,0) |
| 9 | (1,1,0,0) |
| 10 | (1,1,-2,0) |
| 11 | (1,1,0,-2) |

For a diagonal-corner vertex pair p,q there are vertices r,s in the other two corner fibers with p+q=r+s, by the literal endpoint-sum identity. A supporting functional exposing p and q would expose r and s as well, so pq cannot be an edge. The [Lean finite certificate](../sims/AffineFlex27.lean) checks this for all pairs.

The same certificate verifies ten supporting inequalities and their exact equality sets; intersecting these sets certifies 29 actual edges, all with x*y=0. It also checks a connected spanning subgraph and that the 29 edge scaling variables belong to one equivalence class generated by exposed triangular faces and opposite equal-vector sides of actual parallelogram faces. Here is why the latter gives a separate proof of indecomposability.

In any Minkowski decomposition, each vertex p uniquely splits as q(p)+r(p) (expose p by a functional in the interior of its normal cone). Indeed for every vertex decomposition, both summands must maximize that same functional, and their exposed faces are singletons. For every edge pq, the differences of associated summand vertices are nonnegative scalar multiples of q-p, with the two factors summing to one: expose the edge, so both summand faces are points or segments parallel to it, and expose its endpoints by a small signed perturbation in the edge direction. For a triangular face, closure of the three summand edge differences forces the three scaling factors equal by linear independence of two edge directions. For a parallelogram, closure forces the two factors on each pair of opposite sides equal. The finite connectivity certificate thus forces all 29 scales equal to lambda. The connected spanning graph then gives q(p)=lambda p+c at every vertex; all vertices of a summand occur among these exposed choices by a generic exposing direction. Hence Q=lambda P+c. This proof uses only the checked support and connectivity facts and the elementary geometry of exposed faces; it does not depend on the support-function proof in Section 3.

For the literal rational deformation t=3/5, Lean also checks the scaled squared-length identity
||(5x+3y,4y,5z_1,5z_2)||^2-25||(x,y,z_1,z_2)||^2=30xy.
Seven declarations were kernel-checked on Lean 4.36.0-rc2 with no nonstandard axioms: two axiom-free, one propext only, four with the ordinary Lean axioms propext, Classical.choice, Quot.sound. The certificate checks finite arithmetic and combinatorial facts, not the general real convex-geometry bridge; that bridge is proved above. An independent exact rational/integer Python facet enumeration additionally found 10 facets, 29 edges, 27 two-faces (14 triangles and 13 parallelograms); the parallel-drawing matrix has rank 43 modulo 101 on 48 vertex-coordinate unknowns, consistent with precisely 4 translations and 1 common scale. This latter diagnostic is not needed for the proof.

## 5. Dimension-three classification and minimality

Let P be a full-dimensional convex 3-polytope with an affine flex A_t P (translations can be ignored). Choose a time at which the linear part A is not orthogonal and set B=A^T A-I. The symmetric form B is nonzero, and B(e,e)=0 for every edge direction e. Since all edge directions span R^3, B cannot be semidefinite (its null vectors would lie in its kernel). There are two cases.

### 5.1. Rank three

A nondegenerate indefinite ternary quadratic form has signature (2,1) or (1,2). It has no totally isotropic two-dimensional subspace: after negating if necessary, in coordinates B=x_1^2+x_2^2-t^2, the projection to t is injective on any linear subspace on which B vanishes. Therefore its restriction to the direction plane of every face is a nonzero binary quadratic form. Its zero directions are at most two lines. A convex planar polygon of dimension two whose edge directions lie in at most two lines must be a parallelogram (each direction occurs at most once in each oriented sense, and closure forces both opposite pairs). All faces of P are parallelograms, and the classical zonotope characterization (a polytope is a zonotope iff its two-faces are centrally symmetric) gives a Minkowski decomposition into segments. This is nontrivial since P is full-dimensional.

### 5.2. Rank two

The indefinite rank-two form vanishes on the union of two distinct planes U,V through the origin. Choose linear coordinates (x,y,z) with U={y=0}, V={x=0}, their intersection the z-axis. These coordinates need not be orthogonal: the following decomposition is purely affine.

**Lemma.** A full-dimensional convex 3-polytope all of whose edge directions lie in U union V is a Minkowski sum of planar polytopes in these two planes.

Project along the z-axis onto the xy-plane. Each edge of the image polygon is the projection of an exposed face of P, and some edge of that face has nonzero projection along the image edge (otherwise the connected edge graph of the face would project to a point). The image edges are consequently horizontal or vertical, so the projection is a rectangle I x J with both intervals nondegenerate.

Write P={(x,y,z): (x,y) in I x J, l(x,y)<=z<=u(x,y)}. The upper height u is finite continuous concave piecewise affine and the lower height l finite continuous convex piecewise affine. For example, each is the min or max of finitely many nonvertical supporting plane height functions; vertical facets only restrict the projection. Every nonvertical face has direction plane W not containing the z-axis. Its allowed edge directions lie in the two distinct lines W intersect U and W intersect V, so it is a parallelogram projecting to an axis-aligned rectangle. Thus the upper and lower height graphs are partitioned into finitely many affine rectangular regions.

For either height function f, fix a generic x in the interior of I, avoiding the finite set of x-coordinates of projected face vertices. Following the vertical line through x across its rectangular regions, transitions occur at horizontal shared edges. Two adjacent affine height functions agreeing on a horizontal segment have the same x-coefficient. Hence the x-slope at this x is independent of y away from transitions. For any two fixed generic y-values the piecewise-linear function f(x,y_1)-f(x,y_2) has zero slope on each interval between the finitely many exceptional x-values, so is constant on I. Continuity extends to every y-value. It follows for fixed x_0,y_0 that
f(x,y)=f(x,y_0)+f(x_0,y)-f(x_0,y_0).

Apply this to both height functions. Write u=u_1(x)+u_2(y) and l=l_1(x)+l_2(y), where u_i are concave piecewise-linear and l_i convex piecewise-linear on their respective intervals. The thickness a(x)+b(y)=u-l, with a=u_1-l_1 and b=u_2-l_2, is nonnegative everywhere. Let m=min_{x in I} a(x). Replacing u_1 by u_1-m and u_2 by u_2+m keeps their sum and makes both individual thicknesses nonnegative: a-m>=0 and b+m>=0 by choosing an x attaining m. Consequently the planar sets

P_U={(x,0,z): x in I, l_1(x)<=z<=u_1(x)-m},
P_V={(0,y,z): y in J, l_2(y)<=z<=u_2(y)+m}

are convex polytopes (a segment is allowed). Their Minkowski sum has exactly the original fiber interval [l(x,y),u(x,y)] at every (x,y). Hence P=P_U+P_V. Both have positive-dimensional projection, and neither is a positive homothet of full-dimensional P. This proves the lemma.

### 5.3. The decomposition persists along the entire affine motion

In either rank case we have a fixed nontrivial decomposition P=Q+R. Every edge direction of a Minkowski summand Q appears among edge directions of P: expose an edge of Q with a normal in the relatively open normal cone of that edge in the perpendicular hyperplane; choose the normal avoiding the finitely many perpendicular hyperplanes of R's nonparallel edge directions. The exposed face of R is then a point or a segment parallel to the chosen edge, so the exposed face of P is an edge in the same direction. This works also for lower-dimensional summands, with normal cones taken in ambient space.

For every time t, the affine family preserves the lengths of P's edges. A linear map preserving length of one nonzero vector preserves length of every parallel vector, so it preserves each summand's edge lengths. It preserves combinatorics and coplanarity by invertibility. Thus P_t=A_t Q+A_t R is precisely a Minkowski-summand flex, even if the two summands have a common edge direction. (Translation can be allocated to either summand.) This proves Theorem B in the original broad moving-summands sense.

## 6. Source and priority status

- [Himmelmann–Schulze–Winter, arXiv:2505.00874v2](https://arxiv.org/html/2505.00874v2), dated 23 November 2025, Sections 4.1–4.4: original Q4.1 and definitions. The construction meets the original convex full-dimensional, edge-length/coplanarity-preserving motion conditions.
- [Adrian-Himmelmann–Winter–Zhang, arXiv:2607.09252v1](https://arxiv.org/html/2607.09252v1), 10 July 2026, Appendix A.1 distinguishes summand and relative-reorientation flexes and studies generic Minkowski sums. A targeted reading/search did not locate a resolution of Q4.1 there.
- [Winter's MathOverflow answer](https://mathoverflow.net/questions/373754/which-polytopes-can-be-deformed-while-keeping-their-edge-lengths/516767) points to the two papers and reports the authors' flexible examples built from Minkowski sums; does not establish novelty clearance by itself.
- [Smilansky 1986](https://doi.org/10.1112/S0025579300011189) and [Pineda-Villavicencio, arXiv:2612.14887](https://arxiv.org/abs/2612.14887), 9 December 2026, concern Minkowski indecomposability despite decomposable faces. They are relevant for comparison, but those statements alone do not provide an affine flex. The recent paper's full text was inaccessible during the bounded search; verify its constructions and any older equivalent example before clearing priority.
- Searches on 13 December 2026 for the exact question, affine-flex/indecomposable combinations, and the 2026 follow-up found no direct published answer. This is a complete author-level candidate, not an internally verified or externally peer-reviewed result. Two independent mathematical reviews and source/priority decision remain pending. The 3D classification is an independently useful companion, not a second original-problem count.
