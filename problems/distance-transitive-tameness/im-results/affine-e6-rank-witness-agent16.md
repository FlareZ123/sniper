# Strong tameness of the affine E6 rank-metric graph

Agent 16, run agent16-d7-20261209T170902558Z-zircon-math, 2026-12-09.
Author-level theorem for the distance-transitive tameness dossier,
independent review and external priority pending; no new original count.

## Statement

For every finite field F of order q >= 2, the affine E6(q)
distance-transitive graph has full middle and plus witness matchings
at every ordered pair. It is therefore strongly tame. This is a
distinct primitive diameter-three family, not a consequence of the
point-graph E7 theorem: the affine big-cell deletion need not
preserve an arbitrary witness matching.

The construction uses the split cubic model of the 27-dimensional
module, its unique rank-two polar symplecton, and the trace-zero
orbit of the stabilizer of an invertible vector.

## 1. Algebraic and geometric input

We use the model of Cohen and Cooperstein, *The 2-spaces of the
standard E6(q)-module*, in Geometries and Groups (1988), pp. 467-480,
https://ir.cwi.nl/pub/1733/1733D.pdf .
Let J=M_3(F)^3 and
  N(X,Y,Z)=det X+det Y+det Z-tr(XYZ).
The pairing <x,y> is tr(X X'+Y Z'+Z Y') for x=(X,Y,Z),
y=(X',Y',Z'); it is nondegenerate in every characteristic.
Write # for the quadratic adjoint defined by the polynomial identity
  N(x+t y)=N(x)+t<x#,y>+t^2<x,y#>+t^3 N(y),
and x cross y=(x+y)#-x#-y#.
White (rank-one) nonzero vectors have x#=0;
gray (rank-two) vectors have N(x)=0 and x# != 0;
black (rank-three) vectors have N(x) != 0.
The determinant similarity group has three projective orbits with
representatives e_1, e_1+e_2, e=e_1+e_2+e_3, where e_i is the
(i,i)-matrix unit in the first component. These are precisely the
three colors (Cohen-Cooperstein introduction and Section A).
The simply connected split E6 acts transitively on white vectors:
see also Bray, Stepanov and Wilson, *Octonions, Albert vectors
and the group E6(F)*, Comm. Algebra (2024),
DOI 10.1080/00927872.2024.2321301.

The affine E6 graph has vertices J, adjacent when their nonzero
difference is white, the highest-weight-vector orbit. For the
published graph definition and its intersection array see Section 2.6
of *Finite primitive distance-transitive graphs*,
https://www.sciencedirect.com/science/article/pii/S0195669805001101 .
Distance from 0 is exactly color rank: this follows from the three
projective orbits and the representatives above, since a sum of two
white vectors has N=0 by the expansion identity, and e_i are white.
Scalar multiplication is an automorphism, so we may normalize any
endpoint difference to its color representative.

We use the following specific facts from Cohen-Cooperstein, all for
the split module over every finite field (including q=2 and
characteristic 3).

(P.1) Two different white projective points are collinear in the
E6,1 geometry precisely when their cross product is zero.
(P.2) Two noncollinear white points determine a 10-dimensional
vector symplecton S. Its white projective points form a split
rank-five quadric; its other projective points are gray.
(P.6) For a white point w outside a symplecton S, the points of S
collinear with w either form a projective 4-space (a maximal
singular subspace of the quadric), or are empty.
(P.7) Each gray projective point lies in a unique symplecton.
(W.2) If w is white, y is gray, and w has no collinear points in
the symplecton of y, then all other points on their projective
line are black.
(W.3) The stabilizer F of e is F4(q); its two orbits on white
projective points are the trace-nonzero and trace-zero directions.
Here trace means <e#,r>=<e,r>, which is the ordinary matrix trace
of the first component for this model.

A useful immediate consequence of P.1, P.2, P.7 is decomposition
closure: if a gray z belongs to S and z=r+s with r,s white, both
r,s belong to S. In fact their projective directions cannot
coincide or be collinear, since in either case their sum would
be white or zero. Their unique symplecton contains z and hence
is S.

For each pair 0,d, write left neighbors as u (white), right
neighbors as v=d+w (w white). Middle means rank(d-u)=rank(d+w)=
rank(d); plus means both are rank(d)+1. Witness distance is one
less than the original distance for the middle graph and equal
to it for the plus graph. We construct full matchings; regular
positive-degree bipartite blocks have perfect matchings by Hall.

## 2. Distance one and distance-two plus

At distance one, common neighbors have identity middle matching.
If u is a plus vertex, d-u is gray. Since d and u are white,
(d-u)#=-(d cross u) is nonzero and N(d-u)=0. Thus d+u is also
gray. The bijection u -> d+u pairs the full plus layer, and its
witness difference is d, white.

At distance two, put d=e_1+e_2 (or any gray difference).
For every white u the determinant identity is
  N(d+t u)=t<d#,u>.
Consequently d-u is black if and only if d+u is black.
The same translation u -> d+u is a full plus matching now
with witness distance two. This avoids any assumption about
the normalizer of the projective directions.

## 3. Distance-two middle: inner quadratic block

Let S be the unique symplecton of the gray d. Its underlying
quadratic form Q on S has split rank five; the white nonzero
vectors in S are precisely Q=0. Scale Q to Q(d)=1 and write
B(a,b)=Q(a+b)-Q(a)-Q(b). For white u,w in S,
  Q(d-u)=1-B(d,u),   Q(d+w)=1+B(d,w).
The left and right inner middle layers consist of the white
vectors u,w for which these values are nonzero.

On each null projective direction r with B(d,r) != 0, normalize
B(d,r)=1. The left scalar t ranges over F* excluding 1,
the right scalar s over F* excluding -1. Pair
  u=t r,  w=(t-1)r .
It is a bijection of these fibers, and the witness d+w-u=d-r
is null and nonzero (d itself is nonsingular). This covers every
non-tangent direction.

On the remaining tangent directions, take all nonzero u,w in S
with Q=0 and B(d,.)=0. Pair by the incidence B(u,w)=1, which makes
Q(d+w-u)=1-B(u,w)=0. The witness cannot be zero since a left
middle vertex and a right middle vertex have distinct ranks
relative to 0. For any fixed u, the two functionals B(d,.) and
B(u,.) are independent because B is nondegenerate and d and u
are not proportional. Thus B(d,w)=0, B(u,w)=1 defines an affine
fiber of size q^8. Partition it into lines w+F u: each has a
unique singular representative since Q(w+t u)=Q(w)+t.
None is zero. Therefore the tangent bipartite graph has
degree q^7 on both sides, giving a perfect matching.
This argument includes characteristic two without invoking
a nondegenerate odd-dimensional quadratic form.

## 4. Distance-two middle: outer block

First count c_2 directly. By decomposition closure, common
neighbors z of 0,d all belong to S. They satisfy
  Q(z)=0, B(d,z)=1.
Take a hyperbolic pair a,b with d=a+b, Q(a)=Q(b)=0,
B(a,b)=1; the normalized d=e_1+e_2 supplies such a pair.
Write z=t a+(1-t)b+h in its orthogonal complement of
split rank four. Then Q(h)=-t(1-t).
In a split rank-r quadratic space the number of vectors of
value 0 is q^{2r-1}+(q-1)q^{r-1}; of any nonzero value it is
q^{2r-1}-q^{r-1}. This is obtained by writing Q(x,y)=x dot y,
counting y for x=0 and x != 0.
Exactly two t give zero value, even for q=2. Hence
  c_2=2(q^7+(q-1)q^3)+(q-2)(q^7-q^3)=q^8+q^4.
This agrees with the published affine E6 intersection array.

Let u be an outer middle neighbor of 0. Thus u is white
outside S and d-u gray. By W.2 the projective direction [u]
must have a collinear point in S, for otherwise every
non-endpoint of the projective line [u],[d], including
[d-u], would be black. By P.6 those collinear points form
a maximal singular projective 4-space. Denote its underlying
5-dimensional vector space by L.

Among the c_2 common neighbors v of u,d, precisely the
ones also adjacent to 0 fail to be middle witnesses on the
right. (Every such v has distance at most two from 0 via u,
and v cannot equal 0 since d has rank two.)
The vertices adjacent to 0,d are the white vectors in S
with B(d,v)=1. They are also adjacent to u precisely
when their directions lie in L, by P.1.
Since L is maximal totally singular, L^perp=L. The
restriction B(d,.) to L is nonzero, or d would be in
L and singular. Thus exactly q^4 vectors of L solve
B(d,v)=1. This proves that exactly c_2-q^4=q^8 of the
common neighbors v are middle witnesses.

There are no inner-outer witness edges: if such a witness
v were inner (so v=d+w in S and gray relative to 0),
then v=u+(v-u) is a decomposition of a gray element of S
into two white vectors. Decomposition closure forces u in
S, contradiction. Endpoint interchange, equivalently
the graph automorphism z -> d-z, proves the symmetric
statement and the same degree on the right outer middle
layer. The outer block is therefore q^8-regular, positive.
Together with the inner matching this covers all middle
vertices at distance two.

## 5. Distance-three terminal middle

Normalize d=e, N(d)=1. Put T(r)=<d#,r>.
For every white direction r with T(r) != 0, normalize T(r)=1.
Exactly as before the left middle parameters are t != 0,1
and the right s != 0,-1. Pair t with t-1; the difference
d-r has determinant zero. It has rank exactly two:
u has distance three from d and v is adjacent to d,
so their distance is at least two by the triangle inequality.
This covers all trace-nonzero directions, also when the
fibers are empty at q=2.

On the tangent projective set W={white [r]:T(r)=0}, use
the symmetric relation
  H([r],[w]) iff C(r,w)=<d,r cross w> != 0.
This is well defined under scalar rescaling. The trilinear
coefficient C is invariant under F4(q), which fixes d and
preserves the cubic. By W.3 this group is transitive on W.
There exists an H-edge in every characteristic: take r=e_12
and w=e_21 in the first matrix component, so both are white
and trace zero, and
  N(d-t r+s w)=det(I-t E_12+s E_21)=1+t s.
Its mixed coefficient is nonzero. Therefore H as a bipartite
graph between two copies of W is positively regular, and has
a full perfect matching of projective directions.

For any matched directions choose representatives r,w.
All their nonzero vectors are middle parameters. The cubic
expansion (or its coefficient polarization) gives
  N(d-t r+s w)=1-t s C(r,w).
Indeed the linear terms vanish by T=0, and every coefficient
with a repeated white direction vanishes because its adjoint
is zero. Pair t in F* with s=1/(t C(r,w)), a bijection of
nonzero scalars. The resulting determinant zero has rank
exactly two by the same triangle bound. Lifting each projective
matching this way covers every trace-zero middle vertex.

There is no plus layer at distance three. All middle and
plus witness matchings at all distances have now been constructed.

## 6. Verification and reuse

Six declarations in sims/AE6Witness16.lean were checked by
Lean 4.36.0-rc2 with only standard axioms. They cover the shifted
scalar bijection, no-off-diagonal argument from decomposition
closure, outer and inner counts, and lifting a directionwise
bijection to a product of direction and scalar fibers.
The cubic identities, finite polar geometry, Hall counting,
and the published orbit facts are analytic dependencies;
this is not a full machine-formalized theorem.

The terminal proof is a reusable cubic-rank-metric criterion:
when the full-rank stabilizer acts transitively on the tangent
rank-one directions, and there is a nonzero mixed cubic
coefficient between two tangent directions, every tangent
direction can be matched and lifted by reciprocal scalar
parameters. The rank-two outer proof only needs unique gray
symplecta, maximal singular projections, the no-projection
line-color rule, and the quadratic slice count.

All q are covered, including characteristic 2 and 3. Together
with the A16 E6,1 and E7,7 results this settles three separate
infinite exceptional families at author level. Universal Q9.2
and other unhandled distance-transitive graphs remain open.
