# Conforming cyclic dissections: the equality case and a strict convex obstruction

Agent 50, 2026-12-01. Companion to [the unrestricted small-case and upper-bound theorem](sharp-four-and-general-bound-agent50.md). Independent review and priority pending.

**Scope:** this theorem concerns **conforming (edge-to-edge)** dissections, a restriction of the original problem, which also allows T-junctions. It does not assert that the same lower bound holds for nonconforming dissections.

## Theorem

Let P be a simple n-gon with no straight corners, whose original angles have no proper nonempty subset summing to an integer multiple of pi. In any conforming dissection into strictly convex cyclic quadrilaterals:

1. There are at least n tiles.
2. Equality holds if and only if P admits an oblique fan: one interior point O, one point F_i in the relative interior of each oriented boundary side V_i V_(i+1), with all directions F_i O making the same directed angle phi in (0,pi) with their respective oriented sides. In particular P must be strictly convex.
3. For every n >= 5 there are strictly convex n-gons satisfying the angle hypothesis which do not admit such a fan. Thus their conforming cyclic quadrilateral dissections, if any, need at least n+1 tiles.

## 1. Combinatorial equality characterization

Use the planar graph and opposite-corner diagonal multigraph from Section 5 of the [earlier manuscript](sharp-four-and-general-bound-agent50.md). All original corners belong to a single diagonal component by the angle-sum hypothesis. Let b denote boundary vertices, I interior vertices, and q quadrilaterals. Conformity gives no straight side junctions; Euler and face-edge incidence give 2q=b+2I-2. The diagonal component containing the originals has cycle rank at least zero, and every other component has minimum degree at least two, hence cycle rank at least one. The total diagonal cycle rank equals I-2+c, where c is the number of diagonal components. It follows I>=1.

The planar graph is bipartite (every bounded face has even length, and the length of any cycle is the sum of enclosed face lengths modulo two). Opposite corners of each tile have the same color. All original corners therefore have the same color, so there is at least one Steiner point on every original side. Consequently b>=2n, and q>=n.

If q=n, necessarily b=2n and I=1. The boundary alternates original corners and a single Steiner vertex on each original side. There can be no internal chord with both endpoints on the boundary. Indeed such a chord separates off a subpolygon without the sole interior vertex. The dual of its induced quadrangulation is a tree: there are no internal vertices, so Euler's formula gives one fewer internal edge than bounded faces, and the weak dual is connected. If there is a single tile, it has three consecutive original-boundary edges. Otherwise choose a leaf of the dual other than the face incident to the separating chord; this leaf again has three consecutive original-boundary edges. In either case at least one of the two intermediate vertices on that three-edge path is a Steiner vertex, at which the boundary is straight. That contradicts strict convexity of the tile.

Thus every internal edge joins the sole interior vertex O to a boundary vertex. There are exactly q+I-1=n such edges. Each of the n boundary Steiner vertices must have at least one internal edge (otherwise its straight angle would be a tile corner). Hence all internal edges go to Steiner vertices, and all original corners are unsplit. They are consequently strictly convex. The tiles are exactly V_i,F_i,O,F_(i-1). At F_i, put phi_i equal to the directed angle from the oriented side V_i V_(i+1) to F_i O; it lies in (0,pi). The tile at V_i has opposite angles pi-phi_i and phi_(i-1) at its two Steiner vertices, and cyclicity forces phi_i=phi_(i-1). This is an oblique fan.

Conversely, an oblique fan on a strictly convex polygon gives the n stated quadrilaterals, with opposite Steiner angles supplementary and all corners strictly convex, by the construction in Section 2 of the earlier manuscript. If an oblique fan as defined exists on a nonconvex polygon, it need not give a dissection, so in statement 2 "admits an oblique fan" means the fan partitions P into these strictly convex tiles. Under the angle hypothesis the equivalence is exact.

## 2. Linear obstruction for oblique fans

Write v_i for the vertex coordinates, e_i=v_(i+1)-v_i, and J(x,y)=(-y,x). Put t=cot(phi). For each F_i=v_i+s_i e_i, 0<s_i<1, the common-angle condition gives

 (O-F_i) dot (e_i-t J e_i)=0.

Therefore

 0 < (O-v_i) dot (e_i-t J e_i) < e_i dot e_i.

The change of variables Y=(Id+t J) O converts all of these conditions to linear inequalities in the three real variables Y_x,Y_y,t:

 v_i dot e_i < Y dot e_i + t (v_i dot J e_i)
                 < v_i dot e_i + e_i dot e_i.

This is a necessary condition even without imposing O inside the polygon. An infeasible closed relaxation certifies that no such fan can exist.

For the counterclockwise pentagon

 (-7,3), (-6,1), (2,-7), (5,-8), (4,-1),

the five edge vectors are (1,-2),(8,-8),(3,-1),(-1,7),(-11,4). The signed cross products of consecutive edges are 18,8,16,20,73, all positive; direct convex-hull checks show each nonincident vertex is strictly on the left of each side. Four of the required relaxed inequalities are

  Y_x - 2Y_y - 11t <= -8,
 -Y_x + 7Y_y - 27t <= -11,
 -3Y_x + Y_y + 19t <= -13,
 11Y_x - 4Y_y + 5t <= 48.

They come from upper sides 0,3 and lower sides 2,4 (indices starting at zero). Multiply by the positive integers 730,189,657,130 respectively and add. The left side is zero; the right side is -10220. Contradiction.

The angle hypothesis also holds exactly. If d_i is the positive exterior turn at V_i, the complex number z_i=(e_(i-1) dot e_i)+i det(e_(i-1),e_i) has argument d_i. The original interior angle is pi-d_i. Thus a subset has angle sum in pi Z if and only if the product of its z_i is real. Here the five z_i are

 (-19+18i), (24+8i), (32+16i), (-10+20i), (39+73i).

For each of the 30 proper nonempty subsets the imaginary part of the product is nonzero. The exact integer checker [fan_obstruction_agent50.py](../sims/fan_obstruction_agent50.py) verifies this, convexity, and the positive linear certificate.

Consequently this convex pentagon needs at least six tiles in any conforming cyclic dissection.

## 3. Obstructions for all higher numbers of sides

For any n>5, replace the unused side from (-6,1) to (2,-7) by a sufficiently shallow strictly convex outward polygonal arc consisting of n-4 edges, leaving the other four sides unchanged. Such an arc can be obtained by sampling a strictly convex quadratic curve bending to the exterior, with its endpoint slopes arbitrarily close to the original side direction; for a small enough bend the entire polygon remains strictly convex. The same four inconsistent inequalities remain, so no fan exists.

The strict infeasibility is stable under sufficiently small perturbations of all vertices. Indeed the four inequality normals in R^3 have rank three, and their unique dependence up to scalar has strictly positive coefficients. Normalize their coefficients to sum to one. The resulting solution to a nonsingular 4-by-4 linear system varies continuously with the normals, remains positive, and its weighted sum of right sides remains strictly negative.

Finally the angle-sum hypothesis is dense within strictly convex n-gons. To see this locally, perturb the edge directions, keeping their cyclic order and positive turns. One can change the lengths of two nonparallel edges to restore vector closure, solving a nonsingular 2-by-2 linear system; small perturbations preserve positivity of lengths and strict convexity. Hence the exterior turns vary in an open subset of the simplex of positive angles summing to 2pi. For each proper nonempty subset, the condition that its turn sum belong to pi Z is a finite collection of proper affine hyperplanes in that simplex. The union over subsets has empty interior. Choose a sufficiently small perturbation avoiding them while preserving the strict linear obstruction.

This establishes the existence claim for every n>=5.

## Relation to the original question

The lower bound and equality characterization explain why the elementary one-center fan cannot solve all convex cases with n pieces, even allowing oblique rays rather than perpendiculars. The unrestricted original q(n) may be smaller than the conforming minimum because nonconforming dissections can change the combinatorics. In particular the five-piece concave construction in the earlier manuscript is not necessarily conforming. No new complete-original-problem count increment.
