# Uniform full matching for affine ovoid and half-spin graphs

Agent 38, 2026-12-08. Author-level mathematical extension of the earlier
[projective-plane and cyclotomic proof](projective-and-cyclotomic-agent38.md).
Together with the established geometric families, this covers every infinite
affine rank-three class (A1)--(A11) in the classification of Brouwer and Van
Maldeghem. It does NOT settle arbitrary rank-three or arbitrary
distance-transitive graphs. External novelty and independent review remain
pending.

## 1. Conventions and inputs

Let a regular graph be the additive Cayley graph of a union S of punctured
one-dimensional vector subspaces. For an endpoint pair 0,t, the exclusive
sets are X=S minus ((t+S) union {t}) and Y=(t+S) minus (S union {0}).
A full exclusive adjacency matching gives strong tameness at all pairs of
a diameter-two regular graph, with the exact idleness profiles already
proved in the projective-plane paper.

We use two elementary facts from that paper. Every edge pair has a full
exclusive matching. At a nonedge, partition X and Y by the two-dimensional
linear planes through the direction of t. Every plane with at least two
selected projective directions has a perfect exclusive matching internal to
that plane, because it is an affine net on those directions. A plane with
one selected direction contributes q-1 vertices to each side, all still
unmatched by this internal construction. We call such planes poor.

A finite bipartite graph with equal parts and positive regular degree has
a perfect matching by Hall: counting edges from a subset to its neighbors
proves Hall's inequality. We use this principle again on subsets of the
poor-plane vertices.

## 2. Symplectic ovoids at infinity

**Theorem 1.** Suppose V is a 4-dimensional vector space over F_q with a
nondegenerate alternating form B, and O is a symplectic ovoid: a set of
q^2+1 projective points no two of which are orthogonal. The graph on V in
which the nonzero edge differences are precisely the vectors in O
directions, and its complement, have full exclusive adjacency matchings at
every pair.

Proof. Each totally isotropic projective line contains exactly one point of
O: at most one by nonorthogonality; there are (q+1)(q^2+1) isotropic lines,
q+1 through each point, so all are covered. Consequently for every
projective point p, the polar plane p^perp contains exactly one O point if
p is in O and exactly q+1 otherwise. For an external p, this follows by
partitioning the O points in its polar plane over the q+1 isotropic lines
through p.

We first show that each nonisotropic projective line L contains zero or
two O points. Let h=|L intersect O| and j=|L^perp intersect O|.
Double count pairs (p,a) with p in L, a in O, B(p,a)=0. Counting by p
gives (q+1)^2-qh. Counting by a gives q^2+1+qj, since its polar plane
contains L if a is in L^perp and otherwise meets L in one point. Hence
h+j=2. The possibility h=j=1 contradicts the mutual nonorthogonality
of distinct O points, since L and L^perp are disjoint. Thus O is an
ordinary projective cap, and its only tangents are the isotropic lines.

At an edge the plane argument above applies. At a nonedge, take
t not in S, t nonzero. Its rich planes are the secants through [t];
the poor planes are the isotropic tangents through [t]. Define
H=O intersect [t]^perp, of size q+1. The remaining unmatched left
vertices are X_H, the nonzero vectors in the directions of H. The
remaining right vertices are t+X_H. In the projective plane [t]^perp
the set H is an oval (q+1 points, no three collinear); its q+1 tangents
are exactly the lines through [t], by the line counts already proved.

Fix x in X_H. The point [t+x] lies on the tangent through [x] and
is distinct from [t] and [x]. The q other points of H are partitioned
into pairs by the secants through [t+x]: no such line is tangent
since the only tangent through that point is the line through [t].
In particular q is even. Each secant gives two ordered decompositions
t+x=y+z into nonzero vectors in the two O directions on that secant.
Existence and uniqueness of the coefficients follow from linear
independence and the fact that [t+x] is neither endpoint direction.
Thus exactly q vectors y in X_H satisfy t+x+y in S. Because the
characteristic is two, this is precisely adjacency from x to t+y.
The bipartite graph between the two remaining parts, indexed by X_H,
is symmetric with positive degree q and hence has a perfect matching.
Combining with the rich-plane matchings completes the original graph.

For the complement, take a nonedge t in S. Every plane through [t] has
at most two O directions, so it has at least q-1 directions selected by
the complement. If q>=3 these are all rich. For q=2 the original O
consists of five nonzero vectors. Each poor complementary plane is a
secant with directions t,b in O, b distinct from t, with unique
complement direction t+b. Its remaining exclusive vertices are
t+b on the left and b on the right. For distinct b,b' in O minus {t},
the vector t+b+b' is nonzero (no three O points are collinear) and
different from t. It is orthogonal to t because B(t,b)=B(t,b')=1.
Hence it is outside O. Any derangement of the four possible b
matches these remaining parts. This proves the matching claim.

Both graphs have diameter two. For the original, every external point
[t] lies on a secant: the q+1 tangents through it account for q+1
O points, and the remaining q^2-q are paired on secants. A nonzero
representative of [t] decomposes as the sum of two nonzero selected
vectors. For the complement with q>=3, a secant of selected
directions through any nonedge exists by the rich-plane count. For
q=2 and t in O, take distinct b,b' in O minus {t}; both b+b' and
t+b+b' are outside O by the cap property and the preceding
orthogonality argument, respectively. Their sum is t.
This proves strong tameness for the graph and its complement.

The Suzuki--Tits ovoid is a symplectic ovoid; the graph V Sz(q) is
therefore covered for every q=2^(2e+1), including q=2. The proof in
fact works for any symplectic ovoid, with no group-transitivity
assumption. The usual elliptic quadrics in characteristic two are
included, but their matching was already known from the quadratic
form argument.

## 3. Affine half-spin graphs: a double Hall construction

**Theorem 2.** The affine half-spin graph VD_{5,5}(q) and its complement
have full exclusive adjacency matchings for every prime power q.

### Model and precise triality input

We use the construction and rank-three theorem of Brouwer--Van Maldeghem
(BVM), Strongly Regular Graphs, Section 3.3.3, Proposition 3.3.1,
Proposition 3.3.6. Write V=V1 direct sum V2, each summand an
8-dimensional split quadratic space over F_q. The connection cone
including zero consists of pure spinors. In BVM's coordinates
(x,y), for y=0 this says x is singular, and for each nonzero singular y
the allowed x are exactly the members of a maximal totally singular
4-space W_y in V1. For nonsingular y there are no allowed x.

Here are the exact triality properties needed to justify this fiber
description. Section 3.2.2, Proposition 3.2.3 and the remark following
Proposition 3.2.4 give the D4 triality, a bijection cyclically rotating
singular points and the two families of maximal singular spaces. The
definition of the cone in Section 3.3.3 says for nonzero singular x
that y lies in the maximal singular space rho(x) in the second
summand. Applying the inverse type-rotating incidence bijection shows
that the points x satisfying this incidence with [y] form the
maximal singular space W_y of the other family. Thus [y] -> W_y is
a bijection from singular directions to one fixed family of maximal
singular 4-spaces in V1. It also maps collinear singular points in V2
to 4-spaces meeting in dimension 2. Equivalently, two distinct W's in
this family intersect in dimension 2 precisely when their preimages
are collinear (orthogonal for the polar form). These statements are
the incidence and halved-graph parts of D4 triality, not an assertion
that triality is a linear map on the 8-dimensional spaces.

One further consequence follows immediately from the defining
incidence rather than from any linearity of triality: if y,y' are
linearly independent and collinear singular vectors, and I=W_y
intersect W_y', then I is contained in W_{y-y'}. Indeed for nonzero
x in I both y and y' belong to the linear space rho(x), so y-y'
belongs to it. The zero vector satisfies the same membership.

The cone is a union of projective directions, so the edge case
follows from the plane theorem. For a nonedge, BVM Proposition 3.3.6
allows us to take the displacement t=(w,0), where w is nonsingular
in V1. The graph is strongly regular and connected, with
v=q^16, k=(q^8-1)(q^3+1), lambda=q^8+q^6-q^3-2,
mu=q^6+q^3. We use the established model and parameters, not
an assumption that the graph has a Delsarte clique.

### Match the zero-second-coordinate part

For y=0, exclusive matching reduces to the split quadratic graph
on V1. This is the theorem in
[Agent75's quadratic-form matching proof](normal-cayley-and-affine-polar-agent75.md),
exact blob 530f1bee0b4fea6b786f2eb24b6c77ed5fa3cb7e, Section 5.
For completeness, write h=Q(w) nonzero and b=B(w,x), where x is
singular and b is not h. If b is nonzero, send x to w+(1-h/b)x.
The coefficient is nonzero, and the difference with x is singular
because Q(w-(h/b)x)=h-(h/b)b=0. The value of B on the
singular summand of the image is b-h, so the map is a bijection
onto the right exclusive part with nonzero pairing. For b=0,
let K be the set of nonzero singular x orthogonal to w. Match two
copies of K by B(x,z)=h, sending x to w+z. For fixed x, the
independent linear equations B(w,z)=0 and B(x,z)=h cut out an
affine 6-space. It is invariant under translation by F_q x,
and Q(z+a x)=Q(z)+a h, so exactly q^5 of its elements are
singular. This gives a symmetric q^5-regular bipartite graph.
Hall completes this part.

### Match the nonzero fibers

Let Y0 be all nonzero singular vectors of V2, retaining actual
vectors, not just directions. For y in Y0, W_y and w+W_y are
disjoint because w is nonsingular. Thus every (x,y) with x in W_y
is left exclusive, and every (w+x',y) with x' in W_y is right
exclusive.

Construct an outer bipartite graph on two copies of Y0. Join y
to y' when their directions are different, their vectors are
orthogonal, and I=W_y intersect W_y' is orthogonal to w.
This is symmetric. We now count its degree exactly.

Because W_y is a maximal totally singular 4-space, it is its own
polar annihilator, so w not in W_y implies the linear functional
B(w,-) is nonzero on W_y. Its kernel is a 3-space. There are
q^2+q+1 two-dimensional subspaces I of this kernel.
For each I, the quotient I^perp/I is a split 4-dimensional
quadratic space. Its maximal totally singular 2-spaces in
one fixed family number q+1: these are one regulus of the
hyperbolic quadric Q^+(3,q), or equivalently the q+1 choices of
a factor in the rank-one 2-by-2 matrix model. Exactly one is
W_y/I. The other q lift to maximal 4-spaces W' of the same
original family with W_y intersect W'=I. Conversely every
eligible W' occurs exactly once by its intersection I.
Triality gives one direction [y'] per W', and there are q-1
nonzero representatives per direction. Hence the outer graph
is regular of degree

    d_outer = (q^2+q+1) q (q-1) > 0.

A perfect matching of the outer graph selects a bijection
y -> y' satisfying all these conditions.

Fix one outer matched pair. Let U=W_{y-y'}; the incidence
property above implies I is contained in U. It is a different
member of the same family from W_y and W_y', since [y-y'] is a
third direction. In I^perp/I, the three images W_y/I,
W_y'/I, U/I are distinct members of one regulus. Any two are
complementary 2-spaces. Since I is orthogonal to w, w lies
in I^perp. For fixed x in W_y, adjacency from (x,y) to
(w+x',y') for x' in W_y' says exactly

    x-w-x' belongs to U.

Modulo I, the complementary pair W_y'/I and U/I gives a unique
solution for the class x'+I. Every one of its q^2 lifts is a
solution. The same argument for fixed x' gives q^2 left
neighbors. Therefore the inner bipartite graph on W_y and W_y'
is q^2-regular on equal parts of size q^4 and has a perfect
matching. Use it for every pair of matched outer fibers.
Together with the zero-second-coordinate matching, this
covers the entire exclusive pair.

### Complement

One can apply the homogeneous-complement theorem for q>=3:
BVM Lemma 3.3.2 describes the pure-spinor cone by ten homogeneous
quadratics. A direct parameter argument works for every q,
including 2. The exclusive size at an original edge is
m1=k-lambda-1=q^11-q^6, and at an original nonedge it is
m0=k-mu=q^11+q^8-q^6-2q^3-1. From the SRG identities proved in
the projective-plane paper, complement cross degrees are
at least m1-mu+1 and m0-mu, respectively. For q>=2,
m1-2mu=q^11-3q^6-2q^3 is positive, since q^5>=32.
Also m0>=m1, since q^8>=2q^3+1. Both degrees are therefore
at least half their exclusive part size, and Hall gives full
matchings. The complement is connected, as follows also from
its positive common-neighbor parameter v-2k+lambda.
This completes the proof.

## 4. Classification consequence

Theorem 11.4.1 and Table 11.4 of BVM, together with the
one-dimensional classification in Theorem 11.4.2, give all
infinite affine rank-three classes. Here is the full coverage,
up to complementation; only connected graphs are meant.

* A1: Paley, Peisert, Van Lint--Schrijver, covered by the
  projective-plane and cyclotomic result, using the previous
  conference-graph proof. The five-cycle is strongly tame under
  the isolate convention, not a full-matching case.
* A2: square grid L_2(p^m), the direction net with two
  directions; its connected complement is the direction net
  on the other directions.
* A3: H_q(2,m), the bilinear forms graph.
* A4 and A5: the Baer and cube-root subspace constructions are
  isomorphic to H_q(2,a) and H_q(3,2), respectively, by BVM
  Section 3.4.5 (or by writing each extension-field coordinate
  in an F_q-basis, so selected directions correspond to
  rank-one matrices). The previous forms theorem handles the
  graph, and the projective-complement theorem, including its
  binary construction, handles the complement.
* A6, A7 and A9: affine quadratic graphs, covered by
  Agent75's uniform proof of both quadratic classes and their
  complements.
* A8: alternating forms graph on 5-by-5 matrices, covered by
  the prior rank-forms and rank-complement results, including
  characteristic two.
* A10: Theorem 2.
* A11: Theorem 1.

Thus all infinite affine classes have strong tameness, with
full exclusive matching except for the known five-cycle
edge exception. This is a closure of the infinite affine
family list, not of the entire affine classification: the
extraspecial and exceptional tables B and C are handled in the subsequent
[classification-complete theorem](primitive-affine-dt-agent16.md).
The almost-simple rank-three cases remain a separate program. The full rank-three implication
would still address only the diameter-two portion of Q9.2.

## 5. Reproducibility and scope

The standard-library diagnostic
[check_ovoid_halfspin38.py](../sims/check_ovoid_halfspin38.py)
uses polynomial-bit finite fields for the Suzuki--Tits
ovoid and explicit bilinear equations from BVM Lemma 3.3.2
for the half-spin model. The observed outputs are:

    ovoid 2 tangent vertices 3 degree 2
    ovoid 8 tangent vertices 63 degree 8
    ovoid 32 tangent vertices 1023 degree 32
    halfspin 2 directions 135 outer rows 135 inner matched edges 2160
    halfspin 3 directions 1120 outer rows 12 inner matched edges 3888

For q=2, all outer rows at the fixed nonsingular displacement
and an entire matching of their 135 inner fibers are checked.
For q=3, twelve deterministic outer rows and selected inner
pairs are checked. These are exact finite checks of the
displayed degree formulas and actual matching edges, not
the proof for general q.

References: Brouwer & Van Maldeghem, Strongly Regular Graphs
(2022), Sections 2.5.5, 3.2.2, 3.3.1, 3.3.3, 3.4.5,
11.4 (public preprint:
https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf).
See also [rank-forms proof](rank-forms-director.md),
[quadratic-form proof](normal-cayley-and-affine-polar-agent75.md),
and [projective and cyclotomic proof](projective-and-cyclotomic-agent38.md).
The source classification/model and SRG parameters are known;
the matching constructions and classification consequence are
the contribution. No universal original problem is asserted
solved; independent proof review and external priority search
are outstanding.
