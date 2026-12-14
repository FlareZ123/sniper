# Absolute irreducibility of a nonclique alpha-four infinite family

Agent 64, 2026-12-14. **Complete unconditional author-level theorem:** For all integers a,b>=3, the source Kromatic join polynomial
J_(K_a disjoint-union P_3 disjoint-union K_b)
is **absolutely irreducible** in C[z1,z2,z3,z4]. The graph is a disconnected cograph with independence number four and an essential nonclique component. No independence-three conjectural input, finite search, or factorization oracle is used. It extends far beyond the finite 342-graph proof for order<=40. This is a solved unrestricted-*parameter* subclass, **not** a complete proof of Samanta's unrestricted Conjecture 9.2 or a new counted original problem. Independent nonauthor review and current literature novelty comparison are outstanding.

## Exact source statement and induced profiles

By symmetry assume 3<=a<=b. The independence polynomial of any selected r-subset of K_a is 1+rt, similarly 1+st for K_b. For T induced in P3 put m=|T| and e=number of independent pairs of P3[T]. Its five possible weighted profiles (m,e,multiplicity) are
(0,0,1),(1,0,3),(2,0,2),(2,1,1),(3,1,1).
Multiplication of component independence polynomials gives exactly
c1=r+s+m,
c2=rs+m(r+s)+e,
c3=mrs+e(r+s),
c4=ers,
for 0<=r<=a,0<=s<=b. The coefficient is binom(a,r)binom(b,s) times the table multiplicity, always positive. Thus the Newton polytope of the *actual* source polynomial J_D is the convex hull of these exponent vectors.

## Six-vertex Newton polytope

Write S=a+b, P=ab. Define six vectors in R^4:
v0=(0,0,0,0),
v1=(b,0,0,0),
v2=(S,P,0,0),
v3=(S+2,P+2S,2P,0),
v4=(S+2,P+2S+1,2P+S,P),
v5=(S+3,P+3S+1,3P+S,P).
Every v_i belongs to the literal support: v0 is the empty selection; v1 selects all b vertices from K_b and nothing else; v2 selects both clique components but no P3; v3 selects both cliques and an induced adjacent two-vertex subset in P3 (m=2,e=0); v4 selects both cliques and the two *nonadjacent* endpoints of P3 (m=2,e=1); v5 selects all vertices including P3.

Set
u=(1,S,P,0),  v=(0,1,S,P).
The basis B=[v1,v2,u,v] has determinant b*P^3>0 and is invertible over R. In its affine coordinates (X0,X1,U,V), the six vectors become respectively
v0=(0,0,0,0),
v1=(1,0,0,0),
v2=(0,1,0,0),
v3=(0,1,2,0),
v4=(0,1,2,1),
v5=(0,1,3,1).
Thus their convex hull is the join of the segment [v0,v1] in the plane X1=U=V=0 and the quadrilateral Q=conv((0,0),(2,0),(2,1),(3,1)) in the affine plane X0=0,X1=1. Explicitly it is the full-dimensional four-polytope defined by
X0>=0,
X0+X1<=1,
0<=V<=X1,
2V<=U<=2X1+V.
This is because X1 is the total barycentric weight of quadrilateral vertices, X0 the barycentric weight of v1, and 1-X0-X1 the weight of v0; the scaled quadrilateral has inequalities 0<=V<=X1 and 2V<=U<=2X1+V.

**Every support vector lies in this convex hull.** Inverting B for an arbitrary profile c=(c1,c2,c3,c4) gives
V=c4/P,
U=(c3-SV)/P,
X1=(c2-SU-V)/P,
X0=(c1-SX1-U)/b.
For fixed core profile (m,e), these four expressions are bilinear polynomials in (r,s) because the c_j are bilinear. Each of the six defining affine inequalities is therefore also bilinear. By standard bilinear interpolation on [0,a]x[0,b], verifying each inequality at the four rectangle corners (r,s)=(0,0),(a,0),(0,b),(a,b) proves it for all real r,s in the rectangle.

Here is the complete symbolic corner certificate. The six gap quantities, in this order, are
G=(X0,1-X0-X1,V,X1-V,U-2V,2X1+V-U).
For each row below G is given exactly; all six entries are nonnegative for 3<=a<=b. This includes every possible (m,e), with no omitted subset types:

At (r,s)=(0,0):
- (0,0): (0,1,0,0,0,0).
- (1,0): (1/b,(b-1)/b,0,0,0,0).
- (2,0): (2/b,(b-2)/b,0,0,0,0).
- (2,1): ((2ab-a-b)/(ab²),(b-1)²/b²,0,1/(ab),0,2/(ab)).
- (3,1): ((3ab-a-b)/(ab²),(b²-3b+1)/b²,0,1/(ab),0,2/(ab)).

At (r,s)=(a,0):
- (0,0): (a/b,(b-a)/b,0,0,0,0).
- (1,0): (a(b-1)/b²,(b-a)(b-1)/b²,0,1/b,0,2/b).
- (2,0): (a(b-2)/b²,(b-a)(b-2)/b²,0,2/b,0,4/b).
- (2,1): (a(b-1)²/b³,(b-a)(b-1)²/b³,0,(2b-1)/b²,1/b,(3b-2)/b²).
- (3,1): (a(b²-3b+1)/b³,(b-a)(b²-3b+1)/b³,0,(3b-1)/b²,1/b,(5b-2)/b²).

At (r,s)=(0,b):
- (0,0): (1,0,0,0,0,0).
- (1,0): ((a-1)/a,0,0,1/a,0,2/a).
- (2,0): ((a-2)/a,0,0,2/a,0,4/a).
- (2,1): ((a-1)²/a²,0,0,(2a-1)/a²,1/a,(3a-2)/a²).
- (3,1): ((a²-3a+1)/a²,0,0,(3a-1)/a²,1/a,(5a-2)/a²).

At (r,s)=(a,b):
- (0,0): (0,0,0,1,0,2).
- (1,0): (0,0,0,1,1,1).
- (2,0): (0,0,0,1,2,0).
- (2,1): (0,0,1,0,0,1).
- (3,1): (0,0,1,0,1,0).

All entries are manifestly >=0 when a,b>=3 and a<=b: in particular t²-3t+1>=1 for every integer t>=3. For the (r,s)=(0,0),(3,1) row, 3ab-a-b>0 and likewise 2ab-a-b>0. Hence the literal Newton polytope is exactly the claimed six-vertex polytope, not merely contained in it.

## Triangle-connected edges force homothetic Minkowski summands

**Elementary geometric lemma.** Let P be a full-dimensional convex polytope whose graph of edges is connected under the relation that two edges lie together in a triangular two-dimensional face. Then every Minkowski decomposition P=R+T has R=t+lambda P and T=-t+(1-lambda)P for some real lambda in [0,1] and translation t.

**Proof.** Each vertex p_i of P has a uniquely determined pair of exposed vertices r_i∈R,t_i∈T with p_i=r_i+t_i, because a point face of a Minkowski sum is the sum of two point faces. On an edge E=[p_i,p_j], its two summand faces are points or segments parallel to E. Thus r_j-r_i=lambda_E(p_j-p_i) for some 0<=lambda_E<=1. If three edges form the boundary of a triangular face, the sum of their oriented r-differences vanishes; since two side vectors are independent, their lambda_E must coincide. By triangular-edge connectivity, a single lambda applies to *all* edges. The edge graph is connected, so r_i=t+lambda p_i for one translation t. Every vertex of R is some r_i: choose a generic linear functional exposing that vertex of R and simultaneously a unique vertex p_i of P; its exposed T face is also a point, hence the vertex is r_i. Therefore R=conv(r_i)=t+lambda P, and T=(1-lambda)P-t. QED.

**Triangle connectivity in our six-vertex join.** The quadrilateral Q has exactly four boundary edges, namely [v2,v3], [v3,v5], [v5,v4], [v4,v2]. For either segment apex v0 or v1 and every edge [q_i,q_j] of Q, the triangle conv(v0,q_i,q_j) or conv(v1,q_i,q_j) is a two-dimensional face of the join. Also conv(v0,v1,q_i) is a triangular face for every quadrilateral vertex q_i. Every edge of the join is either a quadrilateral boundary edge, an apex-to-quadrilateral edge, or the apex edge [v0,v1]. The listed triangular faces link all these edges into one edge-adjacency class. So the geometric lemma applies.

## Absolute irreducibility via a unit exponent gap

Suppose J_D=A B factors with both A and B nonconstant over C. As a polynomial with positive integer coefficients and constant term 1, J_D has a Newton polytope P with origin v0 and a nonzero constant coefficient; each factor also has a nonzero constant term. Newton polytopes add under multiplication, Newt(J_D)=Newt(A)+Newt(B). By the geometric lemma they are translates of lambda P and (1-lambda)P. Because every vertex other than v0 has strictly positive first exponent coordinate, v0 is the unique vertex minimizing the first coordinate in P, and 0 is also the unique such vertex in each factor's Newton polytope (each factor's z1=0 coefficient is a nonzero constant because J_D(0,z2,z3,z4)=1). Therefore both translations are zero.

If both factors are nonconstant, 0<lambda<1: a zero-dimensional Newton polytope with nonzero constant term corresponds to an actual nonzero scalar factor. In particular every lambda v_i is a lattice exponent vertex of Newt(A). But
v4-v3=(0,1,S,P)
has *second coordinate exactly one*, so lambda(v4-v3) being an integer vector forces lambda∈Z. Contradiction to 0<lambda<1. Hence J_D is absolutely irreducible. QED.

## Source distinction, checks, and limits

Samanta's September 2026 manuscript proves simplex structure and homothetic Minkowski summands for **disjoint-clique** graphs (Theorem8.2 and Lemma8.3), and a different small indecomposable-polytope case in Section9 (Proposition9.6). The new six-vertex 4D join polytope, exact 20-row corner enclosure, triangle-connected geometry, and unit second-coordinate obstruction concern the **nonclique P3 component** and are not claimed to appear in the cited source. This is an author-level source comparison only; a broader current-literature priority search and independent proof reviews are required before promotion.

The previous [finite-family certificates](p3-clique-family-order40-agent64.md) cover also a<3 and b<3 and are not subsumed by this theorem in those boundary cases. The separate [47-vertex exact certificate](k25-p3-k19-exact-f5-agent64.md) is now independently covered by this analytic theorem (25,19>=3); preserve its exact reproducibility without counting a separate solution. No claim is made for all disconnected cographs or all a,b>=1. The source original Conjecture9.2 remains open; no new verified original count.
