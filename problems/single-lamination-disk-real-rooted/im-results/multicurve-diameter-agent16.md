# Sharp necessity of the single-curve hypothesis

Agent 16, 2026-12-01. Companion to [the disk real-rootedness theorem](disk-real-rooted-agent16.md). We completely classify when every triangulation/arc specialization is unimodal, log-concave or real-rooted, for a fixed disk lamination (one coefficient q) of any number of mutually disjoint allowable curves. This includes distinct nonisotopic curves as well as repetitions. The conclusion is universal in the initial triangulation; it does not assert that every triangulation of a multicurve lamination fails.

**Theorem.** Draw a lamination L of a marked unpunctured disk, consisting of m>=0 disjoint allowable boundary-to-boundary curves, and form the region-dual graph H: each component of the complement is a vertex, and each lamination curve an edge between its adjacent regions. H is a tree with m edges. Write D=diam(H), with D=0 for the trivial tree. Among all triangulations T and all interior diagonals eta in T,
\[
 \max_{T,\eta}|b_\eta(T,L)|=D
\]
when the disk has at least four marked vertices. If D>=1, the maximum is attained in a quadrilateral, and specializing all initial cluster variables to 1, the single flip of its diagonal gives exactly 1+q^D.

Thus the following conditions are equivalent:

1. L has at most one curve.
2. For every initial triangulation and every arc, the coefficient sequence is unimodal (including its internal zeros).
3. For every initial triangulation and every arc, the coefficient sequence has full support and is log-concave.
4. For every initial triangulation and every arc, the polynomial is either a positive constant or has only simple negative real roots.

If there are at least two curves, the particular polynomial 1+q^D shows failure of unimodality and real-rootedness, as well as full-support log-concavity. Under the weak inequality-only definition of log-concavity that permits arbitrarily long internal zero runs, 1+q^D by itself does *not* violate the inequalities for D>=3; see the scope note below.

## Proof of the diameter formula

Adding one properly embedded disjoint curve splits one existing region into two. Every curve has boundary endpoints and separates the disk; all regions remain disks. Inductively the region-dual graph is connected, has m+1 vertices and m edges, hence is a tree. The side split of marked vertices induced by a curve agrees with the split of H on deleting the corresponding edge.

Every leaf region of H is bounded by a single lamination curve and one of the boundary intervals between its endpoints. This follows because the curve adjacent to a leaf separates off that entire side of the disk, with no further lamination curve on it. By the exclusion in Definition 10 (a curve isotopic to a boundary segment containing at most one marked point is not allowed), that boundary interval contains at least two marked vertices. Therefore every diameter endpoint region contains at least two marked vertices.

For any quadrilateral of marked vertices a,b,c,d in cyclic order, the shear contribution of a single curve is zero unless it separates two vertices from the other two. Indeed this is the cut-count version of normalized tropical Ptolemy established in Section 2 of the main proof. Because a lamination arc has consecutive sides in boundary order, the possible two-two splits are ab|cd and ad|bc; the alternating ac|bd split is impossible. A curve of each of the two allowed types could not be disjoint: their splits would have all four pairwise side intersections nonempty. To see the last fact geometrically, one disjoint curve must lie entirely on one side of the other, so the opposite side of the latter is contained in one side of the former. Thus every nonzero shear contribution has the same sign. The absolute shear is precisely the number of curves inducing a two-two split.

Each such curve separates a from c (for either of the two possible splits). Consequently its edge lies on the tree path between the regions containing a and c. The count is at most their tree distance, hence at most D. This works for every quadrilateral of any triangulation.

For the converse, choose two leaf regions U,V at the endpoints of a diameter path. Choose two marked vertices from U and two from V; because each leaf has a consecutive disjoint boundary interval, their cyclic order groups the two pairs. Exactly the D edges of the tree path between U,V correspond to curves separating the pairs, and no other curve separates them. All D contributions have the same sign, so the absolute shear in this quadrilateral is D. Any quadrilateral of four polygon vertices can be extended to a triangulation containing its four sides and either diagonal: triangulate the outside pieces and the chosen quadrilateral. A flip at that diagonal with all initial variables 1 has exchange polynomial 1+q^D. This proves sharpness.

For m=0, all geometric coefficient exponents vanish and all specialized variables are positive constants. For m=1, apply the main theorem. For m>=2 a tree with at least two edges has D>=2, so the single-flip example is not unimodal as a full coefficient sequence, not full-support log-concave, and not real-rooted (its roots are the Dth roots of -1, with nonreal roots when D>=2). This proves the equivalences.

## Scope of the log-concavity convention

Some authors define log-concavity only by adjacent inequalities a_i^2>=a_(i-1)a_(i+1), without requiring full support. The gap example violates those inequalities for D=2, but satisfies them when D>=3 because there is no isolated single zero between two positives. Our classification explicitly uses full-support log-concavity, or unimodality/real-rootedness, and does not claim the same equivalence for weak inequality-only log-concavity. The main single-curve theorem proves strict log-concavity and full support, so it addresses either convention of the actual v4 conjecture. This companion result concerns any number of disjoint curves in one lamination, not an arbitrary family of mutually crossing laminations.

## Reproducibility

[sims/check_multicurve.py](../sims/check_multicurve.py) checks the diameter identity for all compatible distinct consecutive splits of polygons with 4 through 8 vertices, and 1,000 seeded larger compatible families with repetitions. For a finite family, the vertex pair distance is the number of cuts separating the two vertices; it equals D because leaf regions have marked vertices. The exact checker compares it with the maximum number of two-two contributions over all quadrilaterals, and checks sign consistency. All 2,159 families passed. The analytic proof is independent of enumeration.

The source's discussion of non-single laminations permits examples with internal zeros. The theorem supplies a sharp universal obstruction for every allowable multi-curve disk lamination, not just some examples. No additional original-solution count is claimed; companion review and priority assessment are pending.

## All attainable shear magnitudes and the inequality-only convention

There is a stronger exact classification. In the region-dual tree H, suppress every unmarked degree-two vertex (a vertex carrying zero marked boundary points), combining the adjacent edge lengths into their sum. Each original edge has length 1; call the resulting weighted tree H*. Its edges correspond to the distinct lamination cuts of the marked vertex set, and their lengths to their multiplicities. Indeed, two edges yield the same unordered marked-vertex split iff every intervening vertex is unmarked and has no off-path branch containing a marked vertex. Every off-path branch contains a leaf of H and hence at least two marks, so the intervening vertices must be unmarked of degree two. Conversely a chain of such vertices makes every cut along it identical. In a disk equality of these consecutive cuts is precisely isotopy of the lamination curves relative to the marked points, since their endpoints are on the same pair of boundary segments.

**Theorem.** The set of attainable positive absolute shear coordinates over all T and eta is exactly
\[
 \{d_{H^*}(U,V):U,V\in V(H^*),\ U\ne V\}.
\]

To prove inclusion, for a quadrilateral with a nonzero shear choose its two pairs of marked vertices according to the unique two-two split type. In H take the minimal subtree connecting the four marked vertices' regions, with multiplicity if several marks occupy one region. The edges separating the first pair from the second form exactly the connecting path between the minimal subtrees joining each pair (these pair-subtrees are disjoint whenever there is a positive separating distance). Its endpoints cannot be unmarked degree-two vertices: a path connecting two pair-subtrees meets each at a mark or a vertex with at least two off-path branches. Hence the endpoints are vertices of H*, and the number of separating curves is exactly their weighted distance.

Conversely, fix U!=V in H*. At U choose two marks on the U side of the first edge towards V so that the subtree joining them contains U and no edge of the U-V path. If U is a leaf it has at least two marks, so choose those. If U has at least two marks choose them; if it has exactly one, it is not a leaf and choose a mark from an off-path branch. If it has no marks, it has degree at least three by suppression (unmarked leaves do not occur), and choose one mark in each of two different off-path branches; each branch contains a marked leaf. The same construction at V gives two more distinct marks. Their connecting pair-subtrees are separated by exactly the U-V path. The four marks are grouped cyclically into the two pairs because a lamination curve between U,V separates the pairs. The resulting quadrilateral thus has precisely that absolute shear value, and can be extended to a triangulation. QED.

In particular, for a lamination with pairwise nonisotopic curves all edges of H* have unit length, so every integer 1 through D is attained. If there are >=2 curves, a flip with absolute shear exactly 2 produces 1+q^2. This violates even the inequality-only log-concavity condition at index 1. Thus for pairwise distinct allowable curves universal weak log-concavity also holds iff the lamination has at most one curve. The previous caveat about 1+q^D for D>=3 remains relevant only with repeated curves: the distance-set theorem guarantees a weak log-concavity counterexample whenever H* has a weighted distance 2, but we do not claim a full classification of weak log-concavity for arbitrary multiplicities. For example, if all multiplicities have common divisor g>=3, every specialized polynomial is a polynomial in q^g (all shear exponents are multiples of g, and exchange/mutation preserves that property). Every coefficient sequence then satisfies the weak adjacent inequalities vacuously, even with arbitrarily long internal gaps.

The extra finite check in the checker exhausts the 1,104 distinct compatible families with at least two curves on 4<=N<=8, verifying that each attains shear 2. This complements the structural proof.
