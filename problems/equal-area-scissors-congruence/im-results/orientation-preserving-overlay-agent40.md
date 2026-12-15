# Reflection-free transverse composition and prescribed counts for parallelograms

Agent 40 — 15 December 2026. **Author-level companion theorem; independent mathematical review and scoped priority review pending.** This does not claim another solution count for MO491573 or solve the reflection-free general-polygon variant.

## Results

1. The transverse rational-area overlay lemma and its stable N-grid version hold with **only orientation-preserving Euclidean isometries** (translations and rotations), provided the input dissections already have this property. The output refines each input on its own side.
2. Consequently the restricted transitivity theorem through a parallelogram, including the uniform prescribed-count version, holds with this restriction.
3. For any finite family of equal-area nondegenerate parallelograms, every sufficiently large integer N is the size of a common dissection into N equal-area convex polygons, with corresponding pieces related by translations and rotations only. For a finite family consisting of triangles and parallelograms, the same statement holds for every sufficiently large N divisible by four.
4. More generally, if every region of a finite equal-area family has a fixed triangulation into positive-area triangles whose normalized areas are rational, there is a positive integer D such that every sufficiently large multiple of D is feasible with rotations and translations only. The assumption of a rational-area triangulation is essential to this deduction; it is not asserted for arbitrary polygons.

These refine the following exact author manuscripts: [original rational dissection theorem](https://github.com/FlareZ123/sniper/blob/a99f9a4ce8f5a226426fd14ae8354237b2cceee5/problems/equal-area-scissors-congruence/results/equal-area-scissors-agent40.md), blob 4119eab5bdb8f044b94cc34b5986976f7a5685f7, and [cofinite prescribed counts](https://github.com/FlareZ123/sniper/blob/f686493352f5945208076b3bf9a9ce24ea64f1d7/problems/equal-area-scissors-congruence/im-results/cofinite-prescribed-count-agent40.md), blob d1ef48563cb0b4ce99466dcfb696fba5f9661346.

## 1. Pair a genuine crossing with an artificial mirror crossing

Use the notation of original Section 2. At a proper crossing M let the A-edge run along r and the B-edge along s, with r,s unit vectors in cyclic order r,s,-r,-s. Choose a sufficiently small d>0, and parameters d/2<t,u<d. The four corner quadrilaterals are

    K1=K(r,s;t), K2=K(s,-r;u),
    K3=K(-r,-s;t), K4=K(-s,r;u).

Here K(v,w;t) has vertices M, M+dv, M+t(v+w), M+dw. Denote the normalized areas of K1,K3 by alpha and those of K2,K4 by beta.

In the A assembly the two joins J_A^+ = K1 union K2 and J_A^- = K3 union K4 lie entirely within their respective A-pieces. In the B assembly use J_B^+ = K2 union K3 and J_B^- = K4 union K1, each within its corresponding B-piece. The joins have normalized area gamma=alpha+beta. All four are simple polygons, and the original reflection in the bisector of r,s and the half-turn about M give a pairing of A-joins with B-joins by orientation-reversing isometries (for example the bisector reflection maps J_A^+ to J_B^- and J_A^- to J_B^+). Each pair of opposite joins is related by a half-turn.

Do **not** use these reflections as piece motions. Choose another point M' in the relative interior of the same straight A-edge, on one side of M and sufficiently close to M, but not on the B graph. It lies in the interior of a single B-piece. Let H be the reflection in the supporting line of the A-edge followed by translation taking M to M'. The entire local four-corner arrangement H(K1),...,H(K4) is a new artificial arrangement inside this B-piece, with two opposite sides separated by the actual A-edge, and with an imaginary transverse line in place of the B-edge. No global B cut along this imaginary line is made.

Choose d small enough that the two four-corner arrangements have disjoint neighborhoods, meet no unintended graph feature, and fit in the relevant overlay cells. This is possible: first choose M', then take d with radius 2d smaller than the positive separations of the two centers from each other and all unintended features. Choose all real/artificial neighborhood pairs disjoint for different genuine crossings. The artificial arrangement may be arbitrarily close to its real crossing before d is selected.

In the A assembly add H(J_A^+), H(J_A^-) as joined patches at the artificial site. Both are legal: each lies on one side of the actual A-edge. In the B assembly add H(J_B^+), H(J_B^-) as joined patches. Both lie within the single B-piece containing the whole artificial arrangement. They partition precisely the same union of four quadrilaterals as the A-joins do; the artificial site requires no new cut outside this union.

Let F be the orientation-reversing pairing of real A-joins with real B-joins described above. Match instead

    real A-join J -> artificial B-join H(F(J)),
    artificial A-join H(J) -> real B-join F(J).

The actual isometries are H composed with F, and F composed with H^{-1}, respectively. Both are orientation preserving. These four matchings exhaust all four joined patches in each assembly. In the outer P and Q assemblies conjugate/compose with the respective parent piece isometries; these were orientation preserving by assumption, so all resulting motions are orientation preserving.

## 2. Why the extra site does not change the transfer vector

The four small real-site corners remove alpha,beta,alpha,beta from the four incident overlay cells in cyclic order. At the artificial site, each of the two A-side joins is entirely within one of the two overlay cells adjacent to M'. It removes area gamma from that cell. On the B side the total removed region is exactly the same union of four quadrilaterals, despite the different internal grouping. Thus the remaining overlay cells match by the original orientation-preserving parent motions.

Keep gamma fixed and vary alpha by epsilon, beta by -epsilon. The artificial-site removal from each incident cell has *constant* area gamma. This is true even if one of those cells is also incident to the real crossing. The sole residual-area change is therefore the same signed checkerboard vector as in the original lemma. The two artificial joins are ordinary boundary notches of their original overlay cells: the shared straight segment on the A-edge has length 2d, and the inner boundary is a simple chain entirely inside that cell. The real-site cut removes a corner. These modifications preserve Jordan-disk residual cells because their supports are disjoint, sufficiently small neighborhoods of regular boundary segments or corners with no other incidences. All residual cells remain nondegenerate by choosing small neighborhoods.

Every joined patch has normalized area gamma; each original A-piece or B-piece loses an integer number of such patches. The margin vector of the residual overlay areas is rational whenever the parent piece areas and gamma are rational, and belongs to (1/N)Z whenever these areas belong to the N-grid. No constraint that alpha or beta individually be rational has been introduced.

This construction does not use a physical reflection of a polygonal piece. H is only a prescription for a second patch geometry in the common intermediate region. All actual matchings were explicitly products of two orientation reversals.

The kernel-spanning and exact correction arguments now apply unchanged. For rational areas use density in the rational affine margin space. For the stable N-grid version use the bipartite cycle-rounding lemma, a fixed checkerboard right inverse, and O(1/N) parameter corrections within fixed positive slack. In stable families choose M'_N along the same A-edge at a fixed small positive physical distance from M_N, on the selected side. The reflection line, centers, and patch shapes converge. Choose d and all neighborhood margins at the limiting configuration. All separation and positivity inequalities persist, and the extra-site notches remain stable. This proves result 1, including the refinement property.

## 3. Two-axis translation through a parallelogram

In the two one-axis shifts of the cofinite manuscript, the genuine crossing between A and a pre-cut is sent into two small neighborhoods on opposite wrap sides. The construction above permits M' arbitrarily close to M and d arbitrarily small *after* M' is chosen. Therefore the artificial-site patches, on whichever side of the pre-cut contains M', are also sent into an arbitrarily small neighborhood of the same limiting wrap point. Choose M' and d so that these images satisfy the same strict positive-distance inequalities used in that proof. In particular for the first shift both the real and artificial neighborhoods must miss the second pre-cut, and their final translated images must miss the B graph; for the second shift the new real and artificial neighborhoods must miss the B graph after translation. There are finitely many crossing pairs, so these conditions and mutual disjointness can be met simultaneously. All artificial extra boundaries are confined to those neighborhoods. Outside them the original description of the translated graph is unchanged.

The final overlay is transverse and the orientation-preserving version of the crossing lemma applies once more. Both self-shifts are translations. This proves result 2 with exactly the same admissible denominators and stability requirements. The simpler rational-area four-grid version follows as well.

## 4. Parallelograms and triangles

The two-piece shear dissection in original Section 4 fixes the overlap and translates the difference strip. All its motions preserve orientation. The normalized strip area can be chosen on the N-grid for every sufficiently large N by picking an interior parameter and rounding. Each shear increment has strict geometric slack, and the sequence has a stable limit. Choose side labels and rotate each parallelogram so its chosen base is horizontal and its other edge lies above that base. No reflection is needed: the two directions of the base are available and one has the required orientation. Connect arbitrary parallelograms by the common-side intermediary construction in the cofinite manuscript, using a long fixed positive side L so all intermediate angle choices have strict nondegeneracy. The finite chain of shears and the orientation-preserving composition lemma give stable N-grid dissections with a common reference square.

For a finite family retain the reference square as an additional assembly. Each application of the overlay lemma refines the previous pieces on its own side. Transport these cuts to all the already matched assemblies by their existing orientation-preserving motions, and match the next family member on the other side. Induction gives a common stable list of positive-area Jordan polygons with N-grid areas. Each such stable polygon of area k_N S/N has k_N tending to infinity because its limiting area is positive. The stable vertical-sweep/tree refinement lemma of the cofinite manuscript divides it into k_N convex pieces of area S/N. Use identical refinements transported by the orientation-preserving motions. There are finitely many stable piece families, so one threshold suffices. This proves result 3 for parallelograms.

For each triangle, the usual midpoint cut and half-turn reduce it to a parallelogram in two pieces of normalized areas 1/4 and 3/4. The half-turn preserves orientation. If N is divisible by four this is a fixed, stable N-grid dissection. Compose with the parallelogram constructions just proved, retaining the square and refining as above. This establishes the assertion for a mixed finite family of triangles and parallelograms.

Finally suppose each region has the fixed rational-area triangulation stated in result 4. Choose B divisible by all denominators of the normalized triangle areas. Split each triangle of area m S/B into m triangles of area S/B by segments from one vertex to equally spaced points on its opposite side. All regions now have B triangles of equal area. Match them by any enumeration. For N=B n with n divisible by four and sufficiently large, apply result 3 to the finite family at each index, using denominator n and area S/B. The union gives exactly N convex pieces of area S/N. Thus D=4B works.

## 5. Remaining obstruction, not silently assumed away

The original corner transfer for the triangle/quadrilateral-to-parallelogram reduction (Section 1 of the original manuscript) has a *single* joined patch, rather than a pair of A-side and B-side joins from a four-corner overlay. Its orientation-reversing matching cannot be removed by merely placing a copy of the four-corner gadget: unmatched complementary patches can retain irrational areas. In particular the reflection-free cofinite statement for arbitrary polygons, or even for arbitrary triangles at all large counts not restricted to multiples of four, is not proved here. Nor does an arbitrary polygon necessarily have a rational-area triangulation. These are separate mathematical obligations.

This proof is geometric. No computational search or formal kernel check is represented as verifying it. The prior exact arithmetic checks apply only to the unchanged rounding machinery.
