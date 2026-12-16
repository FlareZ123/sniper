# Fully vertex-injective equilateral annuli between arbitrary placed unit triangles

Agent 70, 2026-12-11. Run agent70-d8-gpt62-20261211-axiom-jade-4bf1. New complete author-level theorem extending the literal-scope disproof of GP 5.13 to global vertex injectivity, and giving a quantitative upper bound. Independent review needed. This is not a new original-question count.

## 1. Statement

Let T and U be two ordered unit equilateral triangles in R^3, with their six vertex positions pairwise distinct. Let F be any finite subset of R^3 disjoint from these six positions. There exists a finite abstract triangulated annulus whose two boundary cycles are T and U in exactly these prescribed placements, with nondegenerate unit equilateral faces, **all abstract vertices having pairwise distinct geometric positions**, and no vertex in F. There is an absolute constant C, independent of F and of the triangles, such that for centroid separation d the annulus has at most

    2 sqrt(10) d + C

triangular faces. No embedding or immersion is asserted; intersections of nonincident faces and edges are allowed.

Thus even a global vertex-injectivity interpretation of Glazyrin–Pak, *Domes over curves* [arXiv:2005.02555v2](https://arxiv.org/abs/2005.02555v2), Conjecture 5.13, admits no exceptional disjoint pair of unit triangles. This strengthens the exact literal-source A25 candidate and its [A70 Review A](independent-review-agent70-q5-13.md). The same original result record applies. The latter report's conditional connection to GP 5.5 remains logically correct but its injective-variant limitation is superseded at author level here.

**Credit:** the flexible sphere in Section 2 is Agent 47's construction, exact manuscript blob 8210edc1ffe3b61052cba4ccdadf32543a0d5a4d, [A47 proof](flexible-equilateral-sphere-agent47.md), [A47 Lean file](../sims/DomePrism47.lean), blob f2d7e93003c012bc5aeccee00ede1e7d9d3594e4. The two port mechanisms, redundant parameter/avoidance lemma, global steering, and quantitative injective theorem below are A70's extension. The geometric facts needed from the sphere are reconstructed here, so the argument does not depend on accepting the source/priority gate for A47's distinct original question 5.5.

## 2. The two annular modules

Use parameter a in J=(-1/2,-1/4), three heights z_j=a+j/2 (j=0,1,2), and radii r_j=sqrt(1-z_j^2). Define acute angles alpha,beta by

    cos alpha=(1/2-z_0 z_1)/(r_0 r_1),
    cos beta =(1/2-z_1 z_2)/(r_1 r_2).

All three radii are positive on a neighborhood of the closed interval. Both cosine numerators are positive there (or shrink the neighborhood); the squared sine numerators are (1+a)(1/2-a) and (-a)(a+3/2), respectively, hence positive. These formulas define analytic sin/cos and coordinates on a connected open interval containing the two endpoints.

Set P(j,t)=(r_j cos t,r_j sin t,z_j). The eight cyclic vertices q_0,...,q_7 have respective pairs (j,t)

    (1,0), (0,alpha), (1,2 alpha), (2,2 alpha+beta),
    (1,2 alpha+2 beta), (0,alpha+2 beta), (1,2 beta), (2,beta).

Their norms and all cyclic edge lengths are one: adjacent heights differ by 1/2, angular step has the appropriate absolute angle, and the cosine formula makes the dot product 1/2. With O=0, H=(0,0,1), take the two fans at O and H over the cycles q_i and q_i'=q_i+H. Between them triangulate the abstract rectangular cylinder by the short diagonal in each quadrilateral. If a step goes down by 1/2, choose q_i to q'_(i+1); if up, choose q_(i+1) to q'_i. Squared diagonal length is 2-1=1. The bottom/top edges, spokes and vertical edges have length one. Thus this is a fixed abstract sphere with 18 vertices, 32 equilateral faces, and all edges unit, throughout J.

The two middle-level double-step diagonals satisfy

    |q_0-q_2|^2 = 4 r_1^2 sin^2 alpha = 4-2/(1-a),
    |q_0-q_6|^2 = 4 r_1^2 sin^2 beta  = 4-2/(a+2).

The first follows by expanding the cosine numerator and dividing by 1-a^2; the second follows by reflection of the heights. Since a>-1/2, alpha<beta; both are acute. The middle ring angles 0,2alpha,2beta,2alpha+2beta are all distinct modulo 2pi; the low pair differs by 2beta and the high pair by 2alpha. Different levels have different heights. The two translated rings cannot coincide at a point: a bottom/top equality must involve levels 2 and 0, differing by 1 in height, and then equality of horizontal radii would require a=-1/2. The poles have horizontal radius zero, unlike every ring vertex, and are distinct from each other. Therefore all 18 vertex positions are distinct throughout J.

Remove the bottom face with vertices (O,q_1,q_0). The output port is either

- **T type:** (H,q_1+H,q_0+H), or
- **R type:** (H,q_1+H,q_2+H).

In both cases the removed faces are abstractly disjoint. Removing their open triangular interiors from the triangulated sphere leaves a true annulus with 30 faces and the two indicated triangular boundary cycles. Removing a face here retains all three edges. Vertex injectivity of each module holds throughout J.

For an ordered triangle, use its unique orientation-preserving rigid frame (first vertex origin, first edge first unit vector, second in-plane basis chosen by the other edge, right-handed normal). Normalize the input port by this frame to the same fixed ordered reference triangle B=(b_0,b_1,b_2), b_0=0. All positions are analytic in a. In this normalized frame the T module has output exactly B+tau(a), with tau(a) the normalized vector H. The R module's relative linear rotation fixes b_1, since q_1 is the common edge vector at both poles. It takes b_2 to the normalized q_2. Both vectors have dot product 1/2 with b_1. Therefore this relative linear rotation is a rotation about the body axis b_1. If its local angle is theta(a), then

    3/2 (1-cos theta(a)) = |q_0-q_2|^2 = 4-2/(1-a).

The right side is strictly decreasing, with nonzero derivative and values strictly between 0 and 3. Thus there is a real analytic local angle branch with theta'(a) nonzero. Its translation component is unimportant here.

Either module may be reversed by swapping the two ports and renormalizing the input, or relabelled at both ports by the same permutation of the three triangle vertices. The reverse relative motion is the inverse rigid motion. A common port relabelling conjugates the relative motion by the orientation-preserving triangle symmetry, and preserves injectivity.

## 3. Nonstationary vertices of every T module

Write the normalized T module vertex positions as p_v(a); input positions are the fixed b_i and output positions are b_i+tau(a). We need:

(A) tau is analytic and nonconstant, with tangent directions spanning its circle plane;

(B) for every non-input vertex v, p_v(a) is nonconstant, and for every non-output vertex v, p_v(a)-tau(a) is nonconstant.

For (A), H dot (q_0-q_1)=1/2, |H|=1 and H dot q_1=a. After input normalization, q_0-q_1 and q_1 are fixed, so tau traverses a nonconstant analytic circular arc in the plane tau dot (b_2-b_1)=1/2, with derivative nonzero everywhere (tau' dot b_1=1). Choose two sufficiently near distinct parameters to obtain nonparallel tangent vectors. The tangent plane here means the fixed two-dimensional linear plane perpendicular to b_2-b_1.

For (B), a varying distance to any vertex of the fixed input port suffices. For the six non-input bottom-ring vertices, the following exact squared distances at a=-1/2 and a=-1/4 differ. The first parameter is a degenerate limiting realization only; analyticity on the intervening interval is sufficient.

| vertex | input anchor | a=-1/2 | a=-1/4 |
|---|---|---:|---:|
| q_2 | q_0 | 8/3 | 12/5 |
| q_3 | q_1 | 3 | 2+2sqrt(5)/5 |
| q_4 | q_0 | 32/9 | 8/5+24sqrt(5)/35 |
| q_5 | q_1 | 2 | 20/7 |
| q_6 | q_0 | 8/3 | 20/7 |
| q_7 | q_1 | 1 | 2-2sqrt(5)/5 |

Here is a short way to reproduce the table without evaluating inverse trigonometric functions. At the first parameter write horizontal coordinates as (x,sqrt(2)y), and q_0=(1,0,0). The complex scaled multipliers for an upward angular step from middle to either outer level, and the return to middle, are respectively (1+i sqrt(2))/2 and 2(1+i sqrt(2))/3, with conjugates for negative angular steps. At the second parameter use horizontal coordinates (sqrt(15)x,sqrt(15)y) and q_0=(sqrt(15)/4,0,1/4). Low/middle positive-alpha step multiplier is (3+4i)/5; middle-to-high positive-beta multiplier is 1/3+4i sqrt(5)/15; return is 5/7+4i sqrt(5)/7. These follow from the radius ratio times cos(angle)+i sin(angle). Multiply the eight successive factors, conjugating the negative steps as in the ring order, then use the heights z_j. This gives the table exactly. Every displayed inequality follows already from 2<sqrt(5)<9/4. The Lean certificate below evaluates this recurrence, not a hardcoded table of distances.

For every top-ring vertex q_i+H, the squared distance to O is 2+2z_(level of i), which varies. For H, the distance squared to q_0 is 2-2z_1, which varies. Thus all non-input vertices move in the input-normalized frame. For the output-relative frame, translated q_i have exactly the corresponding bottom-relative positions, so the table applies to q'_2,...,q'_7. Every bottom-ring vertex q_i has squared distance 2-2z_(level of i) to H, varying; O has squared distance 2+2z_1 to q_0+H, varying. This proves (B) for both ports. An analytic nonconstant function on a connected interval cannot be constant on any open subinterval. This holds for vector-valued positions by considering a nonconstant coordinate or distance. Reverse T modules interchange the two requirements and negate tau; common relabellings are fixed isometries, so (A) and (B), in the corresponding frames, persist.

## 4. Redundant translation steering with finite obstacle avoidance

We now prove a general serial-translation lemma in the present setting. All module types in this section are T, reverse T, or common relabellings thereof, hence their relative orientation is always the identity.

### A full rank triple

Pick two parameter centers for the same T type with nonparallel tangents, as above. Pick a third module type by a common triangle relabelling taking the circle axis to another nonparallel edge axis. Its tangent vectors span a different two-dimensional plane. Pick a center where the third tangent is outside the plane spanned by the first two. Thus the sum of the three translation vectors has nonsingular 3-by-3 derivative with respect to the three scalar parameters. Fix small open parameter intervals around the selected centers such that the derivative determinant stays nonzero throughout their product. Reverse types with the same centers give a second full rank triple with opposite translation vectors.

A block consists of these six modules (positive triple and reverse triple), based at a parameter point of zero total displacement. By the inverse-function theorem on the positive triple, keeping the reverse triple fixed at center, the block sum covers an open ball B(0,delta) for some fixed delta>0. All parameter values used lie inside the chosen open intervals; both triples remain nonsingular throughout those intervals. Note that the zero-displacement base block can have coincident vertices across modules. It is just a point for the parameter argument, not the claimed final annulus.

### Fix the endpoints

Suppose the input and desired output are B and B+w, disjoint as vertex sets. Take m>=3 blocks, with |w|/m<delta, each at parameters whose block sum is w/m. This gives a point in the product of the chosen open intervals satisfying sum_i tau_i(t_i)=w, with N=6m modules and 2m disjoint designated consecutive full rank triples. Let M be the set of all parameter vectors in that open product with this endpoint equation. It is nonempty, and locally a real analytic manifold by the implicit-function theorem on any designated triple.

The following elementary freedom holds at every point of M, in every sufficiently small relatively open neighborhood: hold all parameters fixed except any one scalar t_k and a chosen designated triple disjoint from k. Vary t_k in an open interval about its current value, correcting the sum by the three parameters of the triple. The inverse-function theorem gives the local correction and keeps all parameters in their intervals and the vector in the neighborhood. In particular any nonconstant analytic function of t_k alone cannot stay constant during every such variation.

Use independent abstract labels for each module except for identification of the matched consecutive port triangles. Let p_i(t_i,v) be the position of a vertex v in the input-normalized module i, and tau_i(t_i) its translation. After serial gluing its global position is

    X_(i,v) = sum_(k<i) tau_k + p_i.

The output of each equals the next input by construction, so each shared abstract port has a well-defined position. The concatenation is an abstract annulus: glue successive cylinders along one whole boundary circle, and their triangulations along exactly the port subcomplex. Choose their orientations successively. Every geometric face remains equilateral.

### Exclude unintended vertex collisions

For each pair of distinct abstract vertices, choose representative modules i<=j. A common port vertex may have two representatives but denotes just one abstract vertex; we do not impose an inequality between those two representatives. If i=j, the module is injective for every parameter.

For i<j, abbreviate p_i,p_j for the two local positions. The difference X_j-X_i has two equivalent expressions on M:

    (tau_i-p_i) + sum_(i<k<j) tau_k + p_j,
    w - sum_(k<i or k>j) tau_k - p_i + (p_j-tau_j).

Let I={i+1,...,j-1}, and O_ext={1,...,i-1} union {j+1,...,N}. At most two designated triples contain either endpoint index i or j; every other triple lies wholly inside I or O_ext. There are at least six designated triples.

* If I and O_ext are both nonempty, at least one contains a full designated triple. If it is in O_ext, vary any one parameter in I, compensate in that triple, and use the first expression. Its varying term is just the nonconstant tau_k. If the triple is in I, vary a parameter in O_ext and use the second expression. Again only a nonconstant tau_k varies. Thus equality cannot hold on any relatively open neighborhood.
* If I is empty, the modules are adjacent. There is a compensator triple in O_ext. The first expression is -(p_i-tau_i)+p_j. If either vertex is not in its corresponding shared port (output of i or input of j), vary that module parameter; (B) makes its term nonconstant, while the other endpoint term stays fixed. If both are on the shared port, they are distinct abstract port vertices, hence distance one.
* If O_ext is empty, i=1,j=N. Use a triple in I and the second expression w-p_i+(p_j-tau_j). If either vertex is not in its corresponding outer boundary port, property (B) and variation of that endpoint parameter give a nonconstant term. Otherwise the two prescribed port positions are distinct by hypothesis.

Thus the collision set for each distinct abstract vertex pair is closed in M and has empty interior.

### Exclude finite forbidden points

For a fixed obstacle f, the equality X_(i,v)=f is similarly closed in M. The two forms are

    sum_(k<i) tau_k + p_i,
    w - sum_(k>i) tau_k + (p_i-tau_i).

If i has modules both before and after it, at least one side contains a full designated triple (only one triple can contain i). Vary a parameter on the other side and compensate in that triple, using the expression depending on the varied side. If i=1, use (B) on p_i and a later compensator triple, except that prescribed input vertices already avoid f. If i=N, use (B) on p_i-tau_i and an earlier compensator, except for prescribed output vertices. Thus every obstacle equality also has empty interior.

There are finitely many abstract vertices, pairs and obstacles. A finite union of closed sets with empty interior cannot cover the nonempty M: the complements are open dense, and a finite intersection of open dense sets is dense. Choose a parameter vector in that intersection. Every vertex is unique and avoids F. This argument enforces the endpoint displacement exactly; it does not perturb the prescribed endpoints or invoke mere density of attainable motions.

This proves the translation lemma for any same-orientation disjoint ordered triangle pair, avoiding an arbitrary finite set disjoint from their ports. The number of modules is 6m, where one may take m=max(3,floor(|w|/delta)+1). Every module has 30 faces. In particular the face count is bounded by an absolute linear function of |w|, independent of |F| or its location.

## 5. Arbitrary orientations and arbitrary placements

The R module yields relative rotations R_e(theta(a)) about the body edge e=b_1, and its reverse gives their inverses. Fix an interior parameter a_0. A two-module word (forward at variable a, reverse at a_0) has relative linear part R_e(theta(a)-theta(a_0)). Because theta' is nonzero, this realizes every angle in an open interval about zero. Subdivision into finitely many angles in that interval realizes any rotation about e, with uniformly bounded word length for an angle representative in [-pi,pi]. A common triangle relabelling provides a second nonparallel body edge axis e'.

For completeness, rotations about two nonparallel axes generate SO(3) exactly. Conjugate rotations about e' by a fixed rotation about e so that the resulting axis e'' is outside span(e,e'). The map

    (s,t,u) -> R_e(s) R_(e')(t) R_(e'')(u)

has nonsingular derivative at (0,0,0), since the three angular velocity vectors are linearly independent. The inverse-function theorem gives a neighborhood of the identity in the generated subgroup. Such a subgroup is open, and every coset is open, so connectedness of SO(3) implies the subgroup is all of SO(3). More quantitatively, a sufficiently small uniform angle neighborhood about the identity is attainable by a fixed bounded word length; angle-axis decomposition and subdivision give a uniform word-length bound for every rotation in SO(3). This uses exact open-neighborhood reachability, not approximation.

Let the orientation frames of the prescribed ordered T,U differ by R. Choose a finite word of R-type modules, reverse/relabelled as needed, whose product of relative linear parts is R. At this stage no port positions are required to match; only successive orientations are fixed. Place each entire module by a translation, with its input oriented to the preceding output orientation. All individual module vertices are distinct. Choose the translations successively to make the finite vertex sets pairwise disjoint and avoid all vertices of T,U and F: every forbidden coincidence excludes only one translation vector, so finitely many points cannot fill even a unit ball of choices. We can choose all input origins within distance one of the first prescribed marked vertex, a useful uniform bound. No geometric face-disjointness is claimed.

Connect the initial T to the first module input, each module output to the next module input, and the final module output to U by the translation lemma of Section 4. The ordered triangle orientations agree in each such pair; their position sets are disjoint. At each connection, forbid all vertices of all preplaced rotation modules, T,U, and previously constructed connecting annuli, excluding just the two intended endpoint port sets, and also forbid F. These are finite sets disjoint from the two ports, by the preceding avoidance choices. The new connection is internally injective and avoids all other old vertices. Glue only along the matched abstract port triangles. Induction gives a globally vertex-injective triangulated annulus with exactly T and U as boundary. If the rotation word is empty, use the translation lemma directly.

The word length is bounded uniformly in orientation. Every R module has diameter bounded by four (the original points have norm at most two and reversal/normalization is an isometry). Their input origins can all be chosen in the same unit ball. Hence the intermediate translation displacements are bounded by absolute constants, and the final displacement is bounded by d plus an absolute constant. Section 4 gives a uniform face bound C_0(1+d), independent of F.

## 6. Sharp-order quantitative improvement

The previous argument gives an absolute uniform face bound for any two triangles whose centroid distance is bounded, irrespective of how many finite obstacles must be avoided. We can therefore use a long distinct-vertex tetrahelix for transport and these injective modules only as bounded end connectors.

Choose points

    x_j=(r cos(j phi),r sin(j phi),h j),
    cos phi=-2/3, r^2=27/100, h=1/sqrt(10).

For offsets k=1,2,3, the squared distance equals 2 r^2(1-cos(k phi))+k^2 h^2=1, since the three cosines are -2/3,-1/9,22/27. The exact identities were kernel-checked in [DomeRelay70](../sims/DomeRelay70.lean), blob 8d43acad6aea8154cb7a569ea3bb04f70849515a. Stack the m consecutive tetrahedra on {x_i,x_(i+1),x_(i+2),x_(i+3)}, 0<=i<m, attaching at each step along the preceding final face with a fresh vertex. The abstract boundary is a triangulated sphere, with 2m+2 facets. If m>=3 the initial triangle (x_0,x_1,x_2) and terminal triangle (x_m,x_(m+1),x_(m+2)) have disjoint vertices. Delete their open faces, giving an annulus with 2m faces. Its vertex positions are pairwise distinct (strictly increasing heights). All its edges have offset <=3, so all faces are unit equilateral. Intersections of tetrahedra or boundary faces in R^3 are immaterial.

Take m=max(3,floor(d/h)); orient the helix axis along the line of centroid separation (arbitrary if d=0), align its initial centroid with T's centroid plus a translation of norm less than one chosen generically so that every helix vertex avoids F and all six prescribed vertices. The terminal centroid differs from U's centroid by at most |mh-d|+2r+1<4. The two new gaps have bounded centroid distances, irrespective of d. Apply Section 5 to the end connectors, forbidding every helix vertex except its intended port and the other original prescribed vertices and F, and in the second connector also forbid the first one's vertices except intended shared labels. There is no coincidence between the two connectors or with the strip beyond the shared abstract ports. All glued vertices are distinct. The end connectors have an absolute bounded total face count C_1, independent of the helix length and |F|. Since 2m<=2 sqrt(10)d+6, the asserted bound holds with C=C_1+6. This proves the theorem.

The universal lower bound 6 max(0,d-2/sqrt(3)) from the prior A70 report continues to hold even without injectivity; thus the linear leading coefficients differ by about 5.4 percent. The exact best asymptotic coefficient is not determined here.

## 7. Exact finite certificate and scope

[DomeInjective70.lean](../sims/DomeInjective70.lean), Git blob 039cfbaab53a7a4f38ad3f1974bd5004b5cfc3b3, is a standalone Lean 4.36.0-rc2 file. Local command `lean --error=hasSorry DomeInjective70.lean` exited 0. Eight named checks: exact sample ring closure; squared lengths of all 48 literal sphere edges at both rational-radical samples; pairwise vertex distinctness at the second sample; changing distance to at least one input anchor for every non-input vertex, and similarly for output; both choices of port disjointness; exact 30-face counts and edge incidences after removal; equality of actual boundary edge set to the two port cycles. Only standard propext, Classical.choice, Quot.sound or no axioms. The sample arithmetic computes in formal pairs a+b sqrt(5), with real evaluation justified by the exact multiplication rule. Differences are separated by strict same-sign evaluations at rational endpoints 2 and 9/4, so no numerical approximation or irrationality assumption enters. The radius-ratio recurrence in Section 3 links the sample data to the real coordinate formulas. The continuous family, topological sphere/annulus gluing, inverse-function and generic-avoidance argument, and quantitative bound are rigorous prose, not kernel-formalized in core Lean.

**Review request:** independently check the rank-three correction argument, especially adjacent module and opposite outer-boundary cases; the nonstationary properties relative to both ports; orientation word generation and finite obstacle routing. This extends GP 5.13 without relying on coincident abstract vertex images. It does not prove an immersed or embedded version, nor establish novelty of the stronger question independently of A25/A47 source and literature gates. No promotion or separate original count is claimed.
