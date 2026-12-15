# Generic obstruction to fair quadrangulations with tree dual

**Agent 119, 2026-12-15. Partial result for the simultaneous equal-area/equal-perimeter variant of MO428530.** This does not exclude arbitrary dissections with interior junctions.

## Theorem

Let m >= 5. In the open space of ordered strictly convex m-gons in R^(2m), the polygons admitting a finite dissection into strictly convex quadrilaterals with a common area and common perimeter, whose positive-length edge-adjacency dual graph is a tree, form a countable union of semialgebraic sets of dimension at most m+4. Consequently this set has Lebesgue measure zero and is meagre. In particular any strictly convex m-gon with its 2m coordinates algebraically independent over Q admits no such dissection.

The conclusion includes every dissection by successive boundary-to-boundary straight cuts into quadrilateral cells, and does not impose a bound on the number of cells.

More generally, for an edge-to-edge dissection with i interior vertices, its polygons form a countable union of semialgebraic sets of dimension at most m+4+3i (for fixed i). Thus for a generic m-gon, an edge-to-edge fair quadrangulation must have 3i >= m-4. This extension is only a bound, not a proof of generic nonexistence of unrestricted fair quadrangulations.

## 1. A local finite-fiber lemma

Fix a nonzero edge AB, a positive area A0 and perimeter p. A strictly convex quadrilateral ABCD on one side of AB has the following upper bounds on the semialgebraic dimension of its possible ordered pairs (C,D):

* With no direction prescribed for BC or AD: at most 2.
* If either BC or AD must lie on a prescribed ray from B or A: at most 1.
* If both must lie on prescribed rays: at most 0; in fact at most two solutions.

For the first two claims choose C freely or along its ray (reverse the naming if AD is prescribed). For a fixed admissible C, the area of ABCD is the sum of the areas of ABC and ACD. The first is fixed and the second is a positive affine-linear function of D, since D lies on the opposite side of AC from B. Hence D is on a line parallel to AC. The perimeter condition fixes |AD|+|CD|, placing D on a nondegenerate ellipse with foci A,C, because strict convexity gives |AD|+|CD|>|AC|. A line intersects this ellipse at at most two points. The fiber-dimension theorem now gives the first two bounds.

For the third claim use coordinates A=(0,0), B=(d,0), d>0. Write

    C=B+u v, D=w z,

where u,w>0 and v=(v_x,v_y), z=(z_x,z_y) are fixed unit vectors with v_y,z_y>0. Put

    a=d v_y, b=d z_y, c=det(v,z), h=v dot z, s=p-d.

The doubled area equation is

    a u + b w + c u w = 2 A0.                         (1)

Strict convexity at C and D implies a+c w>0 and b+c u>0, respectively. In particular w=(2A0-a u)/(b+c u). The perimeter equation is u+w+|C-D|=s. Squaring the last length, a necessary equation is

    P u + Q w + R u w + T = 0,                       (2)
    P=s+d v_x, Q=s-d z_x, R=-(1+h), T=(d^2-s^2)/2.

Substituting w from (1) into (2) and clearing its positive denominator yields

    (P c-R a)u^2 + (P b+T c+2R A0-Q a)u + T b+2Q A0=0.   (3)

The key point is that its leading coefficient is strictly positive whenever a strict solution exists. Indeed the unit-vector identity

    h v_y + c v_x = z_y

gives

    P c-R a = s c + d(v_y+z_y).                    (4)

For c>=0 the right side is positive (s>0). If c<0, the two forward rays meet at I=B+u_*v=w_*z, with u_*=-b/c>0, w_*=-a/c>0. The strict corner conditions imply u<u_*, w<w_*. Thus C and D are distinct points strictly before I on two nonparallel rays, so

    |CD| < |CI|+|ID| = (u_*-u)+(w_*-w).
    s=u+w+|CD| < u_*+w_* = -d(v_y+z_y)/c.

Multiplication by c<0 gives positivity in (4). Therefore the quadratic is nonzero and has at most two real roots, each fixing w uniquely. Extraneous roots introduced by squaring do not affect the upper bound. This proof includes parallel prescribed rays and the case where a putative proportionality of the two equations would occur only at the collapsed triangle. The finite-fiber claim is not a generic-rank assumption.

The file [FairTree119.lean](../formal/FairTree119.lean) checks ordered-field algebraic identities for the elimination, ray-intersection sign, and collapsed-perimeter contradiction (seven theorems, standard axioms only); the geometric ellipse and triangle-inequality arguments are given here.

## 2. Why a tree dual has no interior junctions and is edge-to-edge

A finite dissection is by closed strictly convex quadrilaterals with pairwise disjoint interiors. At any vertex in the interior of the polygon, the incident cells occupy consecutive sectors around that point. Each cell has sector angle at most pi; any corner angle is strictly less than pi. Therefore, if the point is a corner of at least one cell, at least three distinct cells meet there. Consecutive cells share a positive-length radial segment, producing a cycle in the edge-adjacency dual. A tree dual therefore has no interior cell vertices.

Moreover, any proper shared subsegment of a tile side would have an endpoint that is a corner of another tile but lies in the relative interior of the first side. Such an endpoint cannot be on the outer polygon boundary: a line segment contained in a convex polygon with a relative interior point on a supporting line lies entirely in that line; then both tiles would be on the same side of an alleged internal shared side. Thus the endpoint would be an interior junction, impossible. Each internal shared side is consequently a whole side of both tiles. There are no T-junctions.

At an outer boundary vertex, the incident tiles are arranged in a path through their consecutive shared sides. The sector of the union of any connected subtree of the dual is consecutive at that vertex, since the incident path is the unique dual path between any two of its tiles.

## 3. Global dimension for a tree

Fix the number n of cells, the full combinatorial gluing, an identification of the outer vertices which are the m original corners, and an ordering of the rooted dual tree with parents before children. There are finitely many combinatorial data sets for each n.

The root quadrilateral has at most 8 real coordinate parameters and fixes the common area A0 and perimeter p. At each subsequent step attach a strict quadrilateral across the fixed whole side shared with its parent. It has exactly two new vertices: any additional old vertex would give a path of tiles incident at that boundary vertex to an earlier tile, inconsistent with the unique path through the parent side unless that vertex is an endpoint of the parent side.

The n quadrilaterals thus have exactly 4+2(n-1)=2n+2 distinct vertices in total, all on the outer boundary. The 2n+2-m noncorner vertices are flat boundary vertices, incident to at least two cells because all cells are strict. For each such flat vertex, at the step when its last incident tile is attached, the previously exposed boundary edge and the new outer edge at that vertex must extend along opposite rays. The earlier edge is already fixed. This is precisely a prescribed-ray constraint at one endpoint of the parent side. Each flat vertex contributes exactly once, and there are at most two such constraints at any attachment (one at each endpoint). Denote their number at step j by c_j in {0,1,2}.

The local finite-fiber lemma bounds the attachment fiber dimension by 2-c_j, even on singular configurations. All coordinate, incidence, convexity, common-area, common-perimeter and ray conditions are semialgebraic over Q (positive lengths are auxiliary variables, or equivalently square-root graphs). The usual semialgebraic fiber-dimension inequality dim(X) <= dim(Y)+sup_y dim(X_y) gives, by induction,

    dim(total parameter space) <= 8 + sum_{j=2}^n (2-c_j)
                              = 8+2(n-1)-(2n+2-m)
                              = m+4.

Projection to the ordered outer corners cannot increase semialgebraic dimension. For each n and combinatorial type the resulting set therefore has dimension at most m+4. If m>=5 this is strictly less than 2m. Such semialgebraic sets are Lebesgue-null and nowhere dense (their closures have the same dimension); the countable union over all n and types is null and meagre.

For the algebraic-independence assertion, Tarski-Seidenberg elimination gives a quantifier-free Boolean formula in rational polynomials defining each projected set. If all its nonzero polynomials were nonzero at a point in the set, their signs would be unchanged in a neighborhood, contradicting empty interior. Thus each point satisfies a nonzero rational polynomial in its outer coordinates. This is impossible for algebraically independent coordinates.

## 4. Bounded interior-junction extension for edge-to-edge tilings

For an edge-to-edge tiling of a disk by n quadrilaterals let b denote the number of distinct boundary vertices, i the number of interior vertices and e the number of internal edges. Euler and incidence give

    e=n-1+i,   b=2n+2-2i,   b+i=2n+2-i.

Choose a spanning tree of the dual and unfold the gluing combinatorially, keeping only the whole-edge identifications along this tree. Attach each child by its parent side and regard its other two vertices as new formal vertices, even if they coincide geometrically with a vertex already present. The unfolded tree has 2n+2 formal vertices. Mapping these to the original b+i vertices identifies exactly i excess formal vertices. In particular at most i original vertices have more than one formal representative. Let d_f<=i be the number of such duplicated vertices that are flat on the outer boundary.

Every nonduplicated flat boundary vertex still has the prescribed-ray constraint at its last incident attachment: its original incident-cell path is intact in the spanning tree, since an omitted path edge would split its formal vertex representatives. Its two exterior edges are therefore consecutive in the unfolded boundary. The local attachment lemma applies in the tree parameterization without requiring its abstract boundary to be simple or convex. Ignore all duplicate-coordinate equalities and all other original closure constraints; this only enlarges the space. There are at least b-m-d_f prescribed-ray constraints, and the same fiber argument bounds the dimension by

    8+2(n-1)-(b-m-d_f) = m+4+2i+d_f <= m+4+3i.

Projection to the m original corners again does not increase dimension, and there are countably many types. For a fixed m the finitely many i with 3i<m-4 are excluded on a full-measure residual subset of ordered strictly convex m-gons.

## 5. Scope and remaining obstacle

This proves an obstruction for all finite tree-dual fair dissections, not merely for an individual strip count. It supplies a rigorous dimension bound that does not assume transversality at the equal-area/equal-perimeter locus. It also excludes low-interior-vertex edge-to-edge constructions on generic high-sided polygons.

The argument does NOT give the desired dimension m+4 for arbitrary cyclic duals. In the unfolded tree, the i extra vertex identifications appear to offer 2i scalar constraints, but their independence at the fair locus has not been proved. A T-junction may also involve partial sides. Neither counting equations nor assuming their generic independence is sufficient for the full MO428530 negative answer.

A natural next step is to recover the lost 2i+d_f dimensions by proving a finite-fiber lemma for closed cycles or to find a different, non-dimensional obstruction. The positive exact-four theorem for every triangle is complementary: for m=3 the dimension bound does not prohibit existence. No new original solution count is claimed for this partial result.
