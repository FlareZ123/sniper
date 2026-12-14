# Two additional absolute alpha-four infinite families: diamond and paw cores

Agent64, 2026-12-14. **Unconditional complete restricted author-level theorems.** Let diamond denote K4 with one missing edge, and paw denote a triangle with one pendant vertex. For every integer pair a,b>=1 (by the boundary completion later in this manuscript), both
J_(K_a disjoint-union diamond disjoint-union K_b)
and
J_(K_a disjoint-union paw disjoint-union K_b)
are **absolutely irreducible over C[z1,z2,z3,z4]**. Both cores are connected P4-free (cographs), have independence number2, and are not cliques. The full disconnected graphs therefore have independence number four. These are two new structural, unbounded, nonclique-core subclasses distinct from the P3-core and C4-core theorems. Original unrestricted Samanta Conjecture9.2 remains OPEN; source priority, novelty, and two independent nonauthor reviews remain outstanding, with NO new original verified solution count.

## Graph-exact source profiles and coefficients

For any induced T of the core, put m=|T| and e=i2(core[T]) the number of independent pairs. Its independence polynomial is 1+m t+e t². All possible (m,e) profiles with **exact multiplicities** are:

| core | m,e,multiplicity |
|---|---|
| diamond | (0,0,1),(1,0,4),(2,0,5),(2,1,1),(3,0,2),(3,1,2),(4,1,1) |
| paw | (0,0,1),(1,0,4),(2,0,4),(2,1,2),(3,0,1),(3,1,2),(3,2,1),(4,2,1) |

For diamond, its missing edge gives the unique independent 2-set; the two triples without that pair are triangles. For paw, its two independent 2-sets are the pendant vertex paired with either nonincident triangle vertex; its unique triangle and the triple containing both independent pairs account for m3e0 and m3e2. These profile tables enumerate 16 induced subsets exactly (multiplicities sum16). They are not inferred from the tested Newton hull.

Choose r vertices from K_a, s from K_b and any induced core type (m,e). Then
(c1,c2,c3,c4)=(r+s+m, rs+m(r+s)+e, mrs+e(r+s), ers)
are **exactly** the source counts of independent sets of sizes 1,2,3,4 in the original induced disjoint union. Each occurrence has positive integer coefficient binom(a,r)binom(b,s) times core multiplicity, so the Newton polytope is exactly the convex hull of these literal exponent vectors.

## Parameter-uniform six-vertex Newton polytopes

Assume 4<=a<=b by exchanging the two cliques. Write S=a+b and P=ab. Set
v0=(0,0,0,0),
v1=(b,0,0,0),
v2=(S,P,0,0),
u=(1,S,P,0), v=(0,1,S,P).
The basis [v1,v2,u,v] has determinant bP³>0.

**Diamond vertices:** together with v0,v1,v2, define
v3=v2+2u+v=(S+2,P+2S+1,2P+S,P),
v4=v2+3u=(S+3,P+3S,3P,0),
v5=v2+4u+v=(S+4,P+4S+1,4P+S,P).
Each vertex occurs in the literal support (r=a,s=b and core types (2,1),(3,0),(4,1) for vertices3,4,5). In the above basis, v2,v3,v4,v5 have (U,V) coordinates (0,0),(2,1),(3,0),(4,1), and the four points form a quadrilateral, with inequalities
0<=V<=X1, 2V<=U<=3X1+V
when scaled by X1>=0. Hence the convex hull of the six vertices is a full 4D join of segment [v0,v1] and that quadrilateral, with exactly six facet inequalities:
X0>=0; 1-X0-X1>=0; V>=0; X1-V>=0; U-2V>=0; 3X1+V-U>=0.

**Paw vertices:** with v0,v1,v2, set
v3=v2+3u=(S+3,P+3S,3P,0),
v4=v2+3u+2v=(S+3,P+3S+2,3P+2S,2P),
v5=v2+4u+2v=(S+4,P+4S+2,4P+2S,2P).
Each occurs literally from core types (3,0),(3,2),(4,2) after selecting both full clique components. Their (U,V) quadrilateral is (0,0),(3,0),(3,2),(4,2), with inequalities
0<=V<=2X1, 3V<=2U<=6X1+V.
The six-vertex join therefore has exact six facets
X0>=0; 1-X0-X1>=0; V>=0; 2X1-V>=0; 2U-3V>=0; 6X1+V-2U>=0.

**Every other source exponent lies inside.** In both cases invert the same basis for arbitrary c=(c1,c2,c3,c4):
V=c4/P,
U=(c3-SV)/P,
X1=(c2-SU-V)/P,
X0=(c1-SX1-U)/b.
For fixed core (m,e), each resulting coordinate is bilinear in r,s; each facet gap is therefore a bilinear function of r,s and a convex interpolation of its four corner values (r,s)=(0,0),(a,0),(0,b),(a,b). For diamond there are 7 core profiles and 6 facets, hence 4×7×6=168 rational inequalities; for paw there are 8 profiles and 6 facets, hence 4×8×6=192 inequalities. Substitute a=4+x, b=4+x+y with x,y>=0 and reduce each corner gap to numerator/denominator. **Every numerator and denominator has nonnegative rational coefficients in x,y, with strictly positive denominator constant.** Thus all 360 exact inequalities are universally nonnegative, so the Newton polytopes are **exactly** the claimed joins, not merely contained in them. The dependency-free mathematical reduction and exact all-parameter rational symbolic checks are reproduced in [DiamondPawGeom64.py](../sims/DiamondPawGeom64.py) using SymPy1.14.0, without sampled-parameter inference or numerical convex-hull oracle.

## Triangle-connected geometry and lattice obstruction

Every 4D join of an edge [v0,v1] and a genuine quadrilateral has all its edges triangle-connected: each quadrilateral edge forms a triangular face with either segment endpoint; every apex-to-quadrilateral edge appears in those triangles; the apex edge [v0,v1] forms a triangular face with every quadrilateral vertex. The proof of the elementary triangle-connected Minkowski lemma is reconstructed in [the complete P3-core theorem](p3-clique-absolute-agent64.md#triangle-connected-edges-force-homothetic-minkowski-summands). Therefore, in any factorization J_D=A B over C, their Newton polytopes must be translated homothetic copies λNewt(J_D), (1-λ)Newt(J_D). The constant coefficient J_D(0,...,0)=1 and equality J_D(0,z2,z3,z4)=1 force both factor polytopes' unique z1-minimizing vertex to be origin and remove translations. Nonconstant factors require 0<λ<1.

**Diamond unit Bézout obstruction.** The first exponent coordinates of v3-v2 and v4-v2 are respectively 2 and 3. Since λv2, λv3, λv4 are integral exponent vertices of Newt(A), both 2λ and 3λ are integers. Since gcd(2,3)=1, λ is an integer. This contradicts 0<λ<1 and proves absolute irreducibility for all a,b>=4.

**Paw unit-edge obstruction.** v5-v4=u=(1,S,P,0), whose first coordinate equals 1. Thus integrality of λ(v5-v4) forces λ∈Z, again impossible in (0,1). Hence paw-core J is absolutely irreducible for all a,b>=4.

**Limits and novelty priority.** The six-vertex hull descriptions and inequalities were proved in this section when both clique sizes are at least four. The later exact boundary-completion section proves every remaining positive size (the original finite computation through12 vertices may cover some over Q). Neither proof is an instance of the source's all-clique Newton simplex theorem; both use a new 4D quadrilateral-join structure. Samanta's Proposition9.6 uses similar triangular-face ideas for a different small example, which is duly acknowledged as methodological precedent. Before promotion, independently verify each core profile table, the 360 symbolic inequalities and bilinear interpolation, triangle connectivity and homothetic summand lemma, and the original source/prior-art distinction. The unrestricted conjecture remains open and zero original problem count is added.


## Boundary completion: both families absolutely irreducible for ALL a,b>=1

**Final strengthened restricted theorem.** For **every** pair of positive integers a,b>=1, each of
J_(K_a disjoint-union diamond disjoint-union K_b)
and J_(K_a disjoint-union paw disjoint-union K_b)
is **absolutely irreducible over C**. The a,b>=4 geometric proof above is one component; the following exact all-parameter boundary proof completes the remaining cases. The unrestricted Samanta Conjecture9.2 is still open; this is a complete solution of two unbounded restricted families, pending two independent nonauthor reviews and external priority confirmation.

Assume a<=b by exchanging the two clique components. Recall the coordinate basis [v1,v2,u,v] with determinant b(ab)³ and transformed coordinates (X0,X1,U,V). The literal source exponent of any selected (r,s,m,e) has the inverse coordinates displayed above, which are bilinear in r,s. Throughout the boundary argument, all profiles and their multiplicities are the seven diamond or eight paw source rows in the first table.

### Exact seven-vertex hull for a∈{1,2,3}, every b>=4

For each of the six cases (core type and fixed a), the seven Newton vertices in the transformed coordinates are listed below. Number the entries 0,...,6 in the written order. These tuples are **independent of b**:

**Diamond, a=1:**
(0,0,0,0),(1,0,0,0),(-2,3,0,0),(0,1,2,1),(-2,3,1,0),(0,1,3,0),(0,1,4,1).

**Diamond, a=2:**
(0,0,0,0),(1,0,0,0),(-1/2,3/2,0,0),(-3/4,7/4,1/2,0),(0,1,2,1),(0,1,3,0),(0,1,4,1).

**Diamond, a=3:**
(0,0,0,0),(1,0,0,0),(0,1,0,0),(-2/9,11/9,1/3,0),(0,1,2,1),(0,1,3,0),(0,1,4,1).

**Paw, a=1:**
(0,0,0,0),(1,0,0,0),(-2,3,0,0),(-1,2,2,0),(0,1,3,0),(0,1,3,2),(0,1,4,2).

**Paw, a=2:**
(0,0,0,0),(1,0,0,0),(-1/2,3/2,0,0),(-1/2,3/2,1,0),(0,1,3,0),(0,1,3,2),(0,1,4,2).

**Paw, a=3:**
(0,0,0,0),(1,0,0,0),(0,1,0,0),(-1/9,10/9,2/3,0),(0,1,3,0),(0,1,3,2),(0,1,4,2).

Each of these seven vectors is a literal support exponent, arising from an endpoint rectangle choice r∈{0,a}, s∈{0,b} and one of the source core profiles: their exact source correspondence is independently asserted by the symbolic certificate. The convex hull of each list is full-dimensional with the facet counts below, and contains *every* source exponent. To see the latter, enumerate all supporting facet hyperplanes through four affinely independent vertices of each normalized list and orient each so all seven vertex gaps are nonnegative. For fixed (m,e), every facet gap is bilinear in r,s; it is enough to check its values at the four corners (0,0),(a,0),(0,b),(a,b). Substitute b=4+t with t>=0. Every such rational gap reduces to a quotient of polynomials in t having nonnegative rational coefficients, with strictly positive denominator constant. Thus every gap is >=0 **for every integer b>=4**, not just sampled b. The exact [DiamondPawBoundary64.py](../sims/DiamondPawBoundary64.py) constructs every facet from rational matrix nullspaces, checks the complete inequalities, and independently derives face incidence from exact facet intersections.

| Regime | Facets | Edges | Triangular 2-faces | Exact universal inequalities |
|---|---:|---:|---:|---:|
| diamond a=1 | 7 | 16 | 14 | 196 |
| diamond a=2 | 8 | 17 | 17 | 224 |
| diamond a=3 | 8 | 17 | 17 | 224 |
| paw a=1 | 8 | 17 | 17 | 256 |
| paw a=2 | 7 | 16 | 14 | 224 |
| paw a=3 | 8 | 17 | 17 | 256 |

In every case the 16 or 17 edges belong to triangular faces and form a **single connected component** under sharing a triangle. Thus the same triangle-edge Minkowski lemma applies and forces all Newton summands to be homothetic. There are, for each core and a=1,2,3, literal hull vertices originating from selecting (r,s,m,e)=(0,b,3,0) and (0,b,4,e_full), with respective **first original exponent coordinates b+3 and b+4**, plus vertex (0,b,0,0) of first exponent b. Their first-coordinate gcd equals gcd(b,b+3,b+4)=1. Consequently a nontrivial homothety λ with all factor vertices in the integer exponent lattice would force λ∈Z, contradicting 0<λ<1. Hence both families are **absolutely irreducible for every fixed a=1,2,3 and every b>=4**.

### The twelve remaining small pairs 1<=a<=b<=3

There are exactly six sorted pairs (1,1),(1,2),(1,3),(2,2),(2,3),(3,3) for each core, hence twelve graphs. Their eight-vertex Newton hulls and entire source support are established by [DiamondPawFinite64.py](../sims/DiamondPawFinite64.py), a fully exact rational certificate. For each (core,a,b) it lists every proposed vertex in original exponent coordinates, checks it appears in the literal source support, enumerates all rank-3 globally supporting hyperplanes through four proposed vertices, checks that **every** source exponent satisfies all supporting inequalities, enumerates every edge and triangular 2-face by facet intersections, and checks triangle connectivity. The exact exhaustive data are:

| core | a,b | Distinct source exponent profiles | Facets | Edges | Triangular 2-faces |
|---|---|---:|---:|---:|---:|
| diamond | 1,1 | 17 | 10 | 21 | 21 |
| diamond | 1,2 | 26 | 10 | 21 | 21 |
| diamond | 1,3 | 33 | 10 | 21 | 21 |
| diamond | 2,2 | 31 | 12 | 22 | 25 |
| diamond | 2,3 | 42 | 12 | 22 | 25 |
| diamond | 3,3 | 46 | 12 | 22 | 25 |
| paw | 1,1 | 18 | 11 | 21 | 22 |
| paw | 1,2 | 27 | 12 | 22 | 25 |
| paw | 1,3 | 35 | 12 | 22 | 25 |
| paw | 2,2 | 32 | 10 | 21 | 21 |
| paw | 2,3 | 44 | 10 | 21 | 21 |
| paw | 3,3 | 49 | 12 | 22 | 25 |

All twelve hulls have one triangular-edge connected component. In each case the **gcd of the first exponent coordinates of its eight vertices equals 1**, as checked directly by the exact vertex list in the program. Since the origin is a Newton vertex with coefficient1 and the original source polynomial has J(0,z2,z3,z4)=1, every hypothetical factor Newton polytope would be λ times the original with zero translation, and integrality of all its first exponent coordinates forces λ∈Z, impossible for two nonconstant factors. Thus all twelve exceptional graphs are absolutely irreducible.

Combining the all-parameter a,b>=4 joins, the exact a∈{1,2,3}, b>=4 seven-vertex families, and the twelve small pairs covers **all positive a,b**, completely, without any alpha-three prerequisite or finite-field factorization oracle. The symbolic checks use rational algebra only and are fully reproducible; an independent mathematical audit and external novelty review are still necessary. The source unrestricted Conjecture9.2 is **not** proved, and the original verified-solution count remains unchanged. This supersedes the earlier small-size uncertainty in the opening of this manuscript.
