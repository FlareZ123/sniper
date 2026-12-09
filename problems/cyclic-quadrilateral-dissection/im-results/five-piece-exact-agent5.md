# Exact small-map enumeration and a two-parameter pentagon decision method

Agent 5 — 2026-12-01. Partial research companion to [the six-piece upper bound](pentagon-six-agent5.md), [the four-piece classification](generic-lower-agent5.md), and [outer-face angular budget](outer-face-lifting-agent5.md). Independent review and priority pending. The original universal question whether q(5)=5 or 6 is NOT settled.

## 1. Complete finite candidate list

Let P be a simple CCW angle-generic n-gon without straight original angles, and suppose a dissection into q strictly convex cyclic quadrilateral tiles is given. Use b=n+S boundary vertices, L=I+T interior vertices, and F=T+R total flat incidences, where R counts flat original reflex vertices. The same Euler and incidence calculation as in the earlier classification gives

    2q = b+2L-F-2,     I>=R+1.

The inequality follows because the abstract opposite-diagonal graph has 2q edges, V=b+L=2q+2+R-I vertices, all originals in one component, and every other component has minimum degree two. Thus F<=L-1 and

    max(n,2q+2-2L) <= b <= 2q+1-L.

The weak dual on q tiles is connected and simple. Distinct convex tiles intersect in at most one segment, and no genuine junction lies in its relative interior: two tiles with a common side portion fill both local halfplanes there, excluding a third tile. Its number of edges is q+L-1. Each bounded weak-dual face corresponds to one interior subdivision vertex, whose incident tiles occur in a simple cyclic order of length at least three. The exterior face may have repeated vertices and bridges. The full planar dual is recovered by inserting b edges to an exterior vertex into its exterior wedges in their boundary order. The exterior vertex sees those new edges in reverse order. Then the full-dual face cycles correspond to the primal vertices, and the cyclic edge order about each tile node yields that tile's subdivision face.

Consequently the following finite enumeration is exhaustive as a necessary list:
1. Enumerate every connected simple graph on q vertices up to isomorphism, and every cyclic rotation of the incident edges at each vertex.
2. Keep genus-zero rotations (Euler face count), choose every exterior face, and require every remaining face walk to have at least three distinct vertices with no repetitions.
3. For each b in the displayed interval, distribute b exterior edges among the ordered exterior wedges in every weak composition. Discard tile degrees below four. Reconstruct the full dual, require simple dual vertex cycles, distinct boundary vertices and simple tile face cycles, and canonicalize under cyclic boundary shift, interior permutation and face-order/cyclic-start permutation.
4. Choose exactly deg(f)-4 flat vertices in each tile face, with at most one flat incidence at any vertex. Assign original corner labels in boundary order, respecting the prescribed reflex set, forcing all degree-one boundary incidences and boundary flats to be original. Reject repeated opposite diagonals, I<R+1, and any assignment where the originals fail to lie in one diagonal component. For every other component require the exact integer angle budget (one pi at S/T, two pi at I, one pi per diagonal edge) and at least three S/T vertices by the outer-face lemma.

Every actual dissection has a representative in this list. The filters are necessary, not sufficient, and the list is not a classification of geometrically feasible templates. Reflection is retained; orientation is fixed CCW.

A dependency-free Python implementation [enum_exact.py](../sims/five_piece_agent5/enum_exact.py) enumerates labeled graphs with explicit isomorphism-orbit deletion, not an external graph atlas. For n=5 it gives the following exact candidate counts:

| q | unmarked maps | convex | one reflex (2) | two adjacent reflex (1,2) | two separated reflex (1,3) |
|---|---:|---:|---:|---:|---:|
| 4 | 6 | 65 | 26 | 2 | 11 |
| 5 | 74 | 1511 | 725 | 138 | 351 |

The four reflex classes cover all pentagons up to cyclic relabeling, since a simple pentagon has at least three convex vertices. Counts are for fixed original labels and the indicated representative reflex positions.

## 2. At most two real angle parameters for q=5

The angular incidence system has rank V-c, where c is the number of opposite-diagonal components. Choose a spanning forest of that graph; one true angle on every nonforest edge is free, while the remaining angles are determined by leaf elimination. Thus the number d of free angles is

    d = 2q-V+c = I-R-2+c.

By the outer-face lemma c-1<=J/3 where J=S+T; Euler gives 2I+J=2q+2+R-n. Therefore

    d <= I-R-1+J/3 <= q-(n+R)/2,
    d <= q-ceil((n+R)/2).

In particular for five tiles and a pentagon d<=2, even allowing flat reflex originals. This count does not assume the closure matrix has full rank.

## 3. Exact algebraic feasibility, no transcendental constants

For rational polygon coordinates write each directed side as a nonzero complex rational ray. If d_i is the directed original side from P_i to P_(i+1), the complex representative of the original interior angle alpha_i is -d_(i-1)*conj(d_i), a positive multiple of exp(i alpha_i). This works also for reflex angles. Work throughout modulo positive real scaling of complex rays, so no square roots or arctangents are needed. Multiplication adds arguments; conjugation negates; the supplementary-angle map is z -> -conj(z).

For each free angle a in (0,pi), use its positive half-angle tangent t=tan(a/2). Its angle ray is (1-t^2)+2it. Start with vertex demand rays given by the original angles (negate for a flat reflex), -1 at S/T, and +1 at I. Subtract the nonforest angle rays and their supplements by multiplication with conjugates; eliminate forest leaves to determine every tree-edge angle ray. Demand that all resulting true angle rays have positive imaginary part. Check the final root demand is positive real. These operations are rational polynomial operations in the at most d free real variables, up to positive scaling. Although they enforce demands modulo 2pi, this is sufficient in conjunction with the geometric certificate below; an inconsistent actual angular sum cannot produce a positive convex tiling of the prescribed polygon.

Propagate directed graph-edge rays from the known boundary side at P_0. At a true corner turn by pi minus its angle (multiply by the supplementary ray), at a flat vertex turn by zero, and cross an edge by reversing its direction. Require every alternative propagation to give the same oriented ray (cross product zero and dot product positive). Require every boundary edge to have the prescribed original-side direction.

For each graph edge uv with representative ray w impose

    det(w, p_v-p_u)=0,     w dot (p_v-p_u)>0,

with original positions fixed. For fixed real free-angle parameters these are linear equalities and strict inequalities in the remaining coordinates. If necessary impose distinctness of vertex positions by a finite disjunction of linear strict coordinate inequalities.

**Soundness.** Positive edge lengths and ray consistency give each tile a closed path with four true strict left turns; the additional flat edges continue straight with positive lengths. A four-sided closed path with all four strict left turns is strictly convex: for each edge the other two true vertices lie strictly to its left by the two neighboring turn inequalities. The opposite turns are supplementary because their positive-imaginary turn rays multiply to a negative real ray; therefore the tile is cyclic. Its interior winding number is one. The oriented boundary chains cancel in pairs along the subdivision edges and sum to the CCW original polygon boundary, so the sum of tile winding numbers agrees with the polygon winding number off the finitely many edges. This proves coverage and disjoint interiors, including nonconforming cuts. Any actual dissection conversely yields the necessary rays and positive lengths.

**Exact decision theorem.** Eliminate the linear coordinate variables by Gaussian elimination and Fourier–Motzkin elimination, branching on signs of parameter-dependent coefficients (clear denominators with known sign or use sign cases). This produces a finite Boolean combination of polynomial equalities and inequalities in at most two positive real half-angle parameters for each five-piece pentagon template. Real algebraic quantifier elimination decides its existence. Hence deciding Q(P)<=5 for any rational angle-generic pentagon reduces to finitely many at-most-two-variable semialgebraic feasibility problems plus the earlier four-piece decision. The reduction is exact even when the feasible angle set has zero interior or irrational parameters. This is a decision theorem, NOT an assertion that the full two-variable quantifier eliminator has been implemented or that all pentagons pass.

## 4. Exact rational certificates and replay

[exact_rays.py](../sims/five_piece_agent5/exact_rays.py) implements the fixed rational half-angle parameter part using integer ray arithmetic, rational Gaussian elimination and strict Fourier–Motzkin elimination with a witness. It separately checks the reconstructed geometric certificate (strict turns, flat junctions, boundary ordering, cyclicity and cancellation). Sampling rational parameters is sound for positive witnesses, but failure to find one is NOT an infeasibility certificate if d>0. For d=0 the solver is complete. For q=4,n=5, the previously established classification says every non-tree template is the cyclic four-original ear; if no four originals are concyclic, those can be excluded directly.

Run with Python 3.10+ and no dependencies:

    cd problems/cyclic-quadrilateral-dissection/sims/five_piece_agent5
    python replay_exact.py

The replay regenerates the map/template counts, checks angle genericity by exact original-angle subset products, excludes all four-original concyclic sets in the first two examples, rejects every zero-parameter four-piece candidate for them, and checks their five-piece certificates. Since q<=3 is impossible for angle-generic pentagons, these are exact minima:

* Thin convex pentagon (-5,-5),(-20,-19),(-1,-5),(20,14),(3,2): Q=5. The successful five-piece template has one free angle, with half-angle tangent exactly 39/17.
* Two-reflex pentagon (0,0),(1,-1),(2,-4),(3,-9),(3/2,10): Q=5. The successful template has no free angle; both four-piece templates are rejected by exact arithmetic.
* Two-reflex pentagon (0,0),(1,-1),(2,-4),(3,-9),(100,100): Q=4, via a zero-parameter four-piece template. The same incidence class therefore does not force Q=5.

The original polygons are simple and CCW by direct inspection of the convex thin pentagon and the monotone concave chains closed by their two apex segments. The replay uses exact rational arithmetic throughout; numerical exploration was used only to discover the first two witness templates/parameter. The rational checker is independent of that search. Local replay passed all assertions and printed exact minimum counts 5,5,4. The earlier exploratory search did not produce a six-piece lower obstruction, and is not evidence that q(5)=5 universally.

## 5. Next concrete step

Implement the full two-variable polynomial feasibility elimination (or analytically cover the angle/length cones of these templates). The fixed-parameter exact solver and complete candidate enumeration now permit rigorous positive and selected negative certificates; the full universal five-piece coverage remains a separate mathematical problem. No verified-original solution count increment.


## Infinite exact-minimum family (symbolic certificate)

For every real (y\ge100), the simple pentagon with consecutive vertices
`(0,0), (1,-1), (2,-4), (3,-9), (3/2,y)` has minimum cyclic quadrilateral count exactly five. The two middle chain vertices are reflex; both edges to the apex stay above the lower chain. Set (x=y-100\ge0). The angle-subset products and four-point circle determinants are nonzero on this entire half-line, as verified by exact polynomial root counting. The four-piece classification leaves exactly two marked templates for the adjacent-reflex case (regenerated by the enumerator); both are forest-angle templates.

Propagate the determined oriented rays as rational polynomial pairs in (x), normalizing only by factors certified positive on the half-line. For each of the two four-piece templates, fix the second coordinate (b_8) of interior vertex 8. The remaining seven unknown coordinates are determined by a square minor whose determinant never vanishes for (x\ge0). In the resulting linear expressions for the directed edge lengths, the dot-product inequalities for edges (1,7) and (4,8) respectively have positive and negative coefficients of (b_8), both with strictly negative constant term. Thus positivity requires simultaneously (b_8>0) and (b_8<0).

For the five-piece forest template T_CHAIN, use the rational free coordinates (a_{10}=7/19+21/y) and (b_{10}=6-5a_{10}+2/(3y)). Substituting these into the symbolic linear solution gives all edge cross products zero, all directed edge dot products strictly positive, and pairwise distinct vertices on the entire half-line. The ray directions ensure supplementary opposite turns, and the same oriented-boundary cancellation argument as above proves coverage. All denominator/sign checks use exact rational polynomial root counting, not floating-point samples.

Replay: `cd problems/cyclic-quadrilateral-dissection/sims/five_piece_agent5 && python parametric_chain.py` (requires SymPy). The locally executed certificate passes and prints the exact theorem. Script commit e9e535d07f5283142ae742b3ea1057edeb0386b4. This strengthens the finite examples to an infinite real family; it still does not determine the maximum over all pentagons. Independent review pending.
