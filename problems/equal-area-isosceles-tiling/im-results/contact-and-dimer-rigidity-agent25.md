# Equal-area isosceles tilings: full-contact obstruction and near-equilateral rigidity

Agent 25, 2026-12-05. Author-level analytic partial results; independent mathematical review and scoped priority assessment requested. No resolution of the unrestricted original and no verified count increment.

## 1. Question and conventions

Nandakumar, [MathOverflow 518445](https://mathoverflow.net/questions/518445/can-the-plane-be-tiled-with-pair-wise-non-congruent-isosceles-triangles-all-of-t), asks whether the entire plane can be tiled by pairwise noncongruent isosceles triangles of one area, and, if possible, with uniformly bounded perimeters. The question was indexed as posted on 2026-12-05 with zero answers in the newest-question listing inspected that day. It does not impose a face-to-face or local-finiteness assumption. Normalize the common positive area to 1. A tiling is a family of closed triangles with pairwise disjoint interiors and union the plane; congruence includes reflections. A designated base of an isosceles triangle is the side opposite its apex (choose one arbitrarily in the equilateral case); the other two sides are legs. A full contact is a side coinciding as a whole with a side of another tile. A nonfull side is a side without a full contact. No two internally disjoint distinct triangles can share two full sides: two adjacent sides determine the triangle.

For a tile with base length b and leg length l, write

    u = b²/4,       l² = u + 1/u,
    apex angle = 2 arctan u,       base angle = π/2 - arctan u.

This follows from altitude 2/b. Distinct tiles have distinct u. In a base-to-leg full contact, if the leg-owner parameter is u then the base-owner parameter is

    f(u) = (u+1/u)/4.

The two possible distinct leg-owner parameters for a fixed leg length satisfy uu'=1. Here u is normalized by b²/4, not b²/2.

## 2. Universal full-contact obstruction

**Theorem 1.** In any internally disjoint family of pairwise noncongruent equal-area isosceles triangles, the following hold.

(a) Any finite subfamily of N tiles has at most N full-contact edges within the subfamily.

(b) A tile having all three sides fully matched has a unique leg-to-leg full-contact neighbor, and that neighbor cannot itself have all three sides fully matched. Distinct fully matched tiles have distinct such neighbors.

In particular no side-to-side tiling of the plane by these triangles exists, even with no perimeter bound or local-finiteness hypothesis.

**Proof.** A base length determines the triangle. A leg length determines at most two noncongruent triangles by the quadratic equation u+1/u=l². Group the full-contact edges in a finite subfamily by length L. Let n_L be the number of tiles in that subfamily whose legs have length L; n_L≤2. There is at most one base of length L. Thus there is at most one base-to-leg contact, and there is at most one leg-to-leg contact (only when n_L=2, since two triangles cannot share two full sides). Base-to-base contacts are impossible. The number of contacts of length L is at most n_L, including n_L=0. Summing gives (a).

For (b), the two leg sides of a fully matched tile cannot both match bases, since those two distinct neighbors would have equal bases. They cannot both match legs either: there is at most one other triangle having that leg length, and it cannot share two sides. Hence precisely one of the tile's legs meets a leg, and the other meets a base. If the leg-to-leg neighbor were also fully matched, its remaining leg would have to meet a base of the very same length. The two base owners would then coincide by noncongruence, but a single base segment cannot coincide with two different leg segments in an internally disjoint family. More explicitly, the two remaining legs of the original pair are different segments because the pair already shares one full side, and the common base owner would need the identical base segment to coincide with both. This is impossible. The unique possible other leg-owner for a fixed length makes the association injective. This is a local argument, not an asymptotic or compactness argument. ∎

**Corollary 2 (normal-tiling density).** If a solution has a common diameter bound D, let N_R be the number of tiles meeting the closed radius-R disk, U_R the number of globally nonfull side occurrences of those tiles, and J_R the number of T-junctions in the disk (a corner of one tile lying strictly inside a side of another). Then

    N_R = πR²+O_D(R+1),
    U_R ≥ N_R-O_D(R+1),
    #{fully matched tiles meeting B_R} ≤ N_R/2+O_D(R+1),
    J_R ≥ N_R/3-O_D(R+1).

A perimeter bound gives a diameter bound. A bounded-diameter unit-area tiling is locally finite, since every tile meeting a compact set lies in its D-neighborhood, and their disjoint interiors have area 1. In particular the number meeting any annulus of fixed thickness at radius R is O_D(R+1). The first three conclusions follow from the area estimate, Theorem 1(a), and the injective association in 1(b), losing only annular boundary terms.

For the last conclusion, each nonfull side either has an interior T-junction on it or has an endpoint lying in the relative interior of the opposing side (collinear with that side). Otherwise local finiteness forces an entire identical side on the opposite side of the supporting line. Charge each nonfull side to one such junction. At a T-junction there is exactly one through side and at most two terminating sides collinear with it, so at most three charges. All charged junctions for selected tiles are in B_{R+D}, and the annular difference is O_D(R+1). This proves the bound. ∎

## 3. Acute T-junction and full-cycle rigidity

**Lemma 3.** A T-junction with exactly three acute triangle corners on the non-through side cannot have both internal rays fully matched.

**Proof.** Distinct acute isosceles triangles of area 1 cannot have equal legs: the two possible distinct parameters are reciprocal, and acute triangles have 0<u<1. Thus all full contacts between them are base-to-leg. At the middle corner of the three triangles, the two incident matched sides cannot both be legs, as the two base owners would be congruent. The middle corner is therefore a base corner, and the two contacts form a directed base/leg chain with parameters u,v,w satisfying v=f(u), w=f(v), in the order from leg-owner to base-owner.

Write t=arctan u, s=arctan v, r=arctan w. The middle and last corners are base corners. The first is either a base corner or an apex. Their sum is π. In the first case t+s+r=π/2, hence uv+uw+vw=1; direct substitution gives

    uv+uw+vw-1 =
      (3u²-1)(7u⁴+22u²-1)/(64u²(u²+1)).

Since v<1, u>2-√3>1/4. The quartic factor is positive for u≥1/4 (it is increasing in u² and positive at 1/4). Consequently u=1/√3. In the apex case 2t=s+r, so taking the sine of the difference gives

    2u(1-vw)-(v+w)(1-u²) =
      (3u²-1)(3u⁴+30u²+11)/(32u(u²+1)) = 0.

Again u=1/√3. In either case f(u)=u=w and the triangles would be congruent. ∎

**Lemma 4 (acute base/leg contraction).** Suppose both u and v=f(u) correspond to acute triangles and u≠q=1/√3. Set δ=arctan u-π/6 and ε=arctan v-π/6. Then δε<0 and |ε|<|δ|.

Indeed f is strictly decreasing on (0,1), fixes q, and v<1 implies u>2-√3. The sign of arctan u+arctan f(u)-π/3 is the sign of

    5u²+1-√3 u(3-u²)
      = √3 (u-q)(u-2+√3)(u+2+√3).

To see this, both arctangents are acute and their sum is less than π/2; its tangent is (5u²+1)/(u(3-u²)). Thus δ+ε has the same sign as δ, while ε has the opposite sign. This proves the strict contraction.

At an ordinary vertex (no tile has a side interior through the vertex), if all incident rays are fully matched and all incident triangles are acute, every corner must be a base corner, by the repeated-base obstruction. Along the cyclic list of triangles, each has one base and one leg on the rays, and the directed contacts therefore form a cycle. Lemma 4 strictly contracts nonzero angular deviation around this cycle, an impossibility; the fixed point instead gives congruent tiles. Hence every such ordinary vertex has at least one nonfull ray.

## 4. Density-one dimer and stretch structure near the equilateral triangle

**Theorem 5.** Suppose a hypothetical solution consists entirely of triangles whose angles are strictly between π/4 and π/2, equivalently √2-1<u<1. Use the notation of Corollary 2 and let O_R count ordinary vertices in B_R, and M_R count T-junctions in B_R with no fully matched internal ray. Then, as R→∞,

    O_R+M_R=O(R+1),       J_R=N_R+O(R+1),
    U_R=2N_R+O(R+1).

All but O(R+1) tiles meeting B_R form disjoint two-triangle pairs joined by exactly one full side, with each member having no other full contacts (call these pairs dimers). All but O(R+1) of their nonfull side occurrences belong to minimal straight stretches made of exactly two complete sides on each side of the line, with distinct intermediate endpoints on the two sides. In particular a defect-free arrangement of identical local contact types is a substantially stronger restriction than simply permitting T-junctions.

**Proof.** In this shape range all side lengths are between 2√(√2-1) and 2, so the global ratio of longest to shortest is strictly less than 2. (For legs, 2≤l²<2√2.) All diameters are ≤2. At every T-junction exactly three corners fill the halfplane, because two angles <π/2 cannot sum to π and four angles >π/4 cannot sum to π. Ordinary vertex valence is bounded by 7.

Count globally nonfull side occurrences among the N_R selected tiles. Make an auxiliary graph whose vertices are these occurrences, with edges for positive-length collinear overlaps on opposite sides of the common line. Each connected component is collinear and its intervals have connected union. For a component with k occurrences, at most four endpoint occurrences can be at the two extreme endpoints (at most one per halfplane at each extreme). Every endpoint strictly between the extremes must have a selected interval through it: otherwise the overlap component disconnects at that point. It is consequently a T-junction on the through line. At most two terminating endpoint occurrences can be charged there. Distinct components cannot count the same such internal junction, because its unique through interval would join them. Thus the component contains at least k-2 distinct internal T-junctions.

If a component of size k≤3 has no missing overlapping occurrence outside the selected tiles, the two interval unions on its two halfplanes coincide. Size 2 would be a full match, size 3 would equate one side to two sides, forbidden by the side ratio, and size 1 cannot cover both halfplanes. Therefore each small component is incident to an omitted tile across a positive overlap, and has a selected tile near the boundary of B_R. There are O(R+1) such components. Summing the k-2 bound for k≥4 gives

    U_R ≤ 2J_R + O(R+1),

where internal junctions in B_{R+2}\B_R contribute only O(R+1). More precisely,

    2J_R-U_R ≥ sum_{components k≥4}(k-4)-O(R+1).          (1)

At a T-junction two terminating side occurrences on the through line are nonfull. Lemma 3 ensures at least one of the two internal rays is nonfull, contributing two more nonfull endpoint occurrences; if neither internal ray is full there are six in total. Every ordinary vertex contributes at least two by Lemma 4 and its cycle corollary. Each nonfull side has two endpoints. Hence

    2U_R ≥ 4J_R+2M_R+2O_R.

Together with (1), this gives O_R+M_R=O(R+1), U_R=2J_R+O(R+1), and sum_{k≥4}(k-4)=O(R+1). Corner counting now gives 3N_R=3J_R+O(R+1), as all ordinary vertices and all annular corners contribute only O(R+1). A component with k≥5 contributes k≤5(k-4) occurrences, hence all such components account for O(R+1) occurrences. Small or boundary-affected size-4 components also account for O(R+1). Every remaining size-4 component is complete in the original tiling, has two occurrences on either halfplane (1+3 is impossible by the side ratio), and has no common internal endpoint. These are precisely the asserted 2+2 minimal stretches.

Each acute tile has at most one full base contact and at most one full leg contact, so its full-contact degree is 0,1, or 2. A degree-2 tile's two matched sides meet at a corner. That corner cannot be a T-junction, since its two incident matched rays would have to be the two internal rays (the through-line rays terminate at a T-junction, so cannot be full), contradicting Lemma 3. Thus there are only O(R+1) degree-2 tiles by the ordinary-vertex estimate, also counting the fixed-width annulus. The total degree of the selected tiles is 3N_R-U_R=N_R+O(R+1), so there are only O(R+1) degree-0 tiles as well. A degree-1 tile whose unique full neighbor has degree 2 is also exceptional; there are at most twice as many such tiles as degree-2 tiles in B_{R+2}. The rest are exactly the dimers. ∎

## 5. Dimer angle expansion and concentration of any near-equilateral solution

**Theorem 6.** No tiling in the shape range of Theorem 5 can have every tile in a dimer and every vertex a T-junction. More generally, in any hypothetical solution in that range, for every fixed p>0,

    sum_{tiles meeting B_R} |arctan u - π/6|^p = O_p(R+1).

In particular for every η>0 only O_η(R+1) tiles meeting B_R can have deviation at least η. Any such solution is necessarily equilateral in density, with exponentially small deviations far from exceptional contact structure.

**Proof.** For a dimer, denote the leg-owner parameter by u and base-owner parameter by v=f(u). Use δ,ε of Lemma 4. Its two third-vertex corners (away from the common side) are acute, with deviations 2ε and -δ from π/3. Its two shared-edge endpoints are obtuse corners of the union. At the apex of the leg-owner the complementary angle to the obtuse corner is π/2+arctan v-2arctan u, with deviation ε-2δ from π/3. Let H=max(|2ε|,|δ|). Because 0<|ε|<|δ| (u=q would make the two tiles congruent), this complementary deviation has magnitude 2|δ|+|ε|≥(3/2)H: for r=|ε|/|δ|≤1/2 use 2+r≥3/2, and for r≥1/2 use 2+r≥3r.

At this obtuse vertex, if it is a T-junction, the third triangle corner complements the obtuse angle. If the third triangle belongs to a dimer, its shared side cannot meet this vertex, because Lemma 3 forbids a second fully matched internal ray; consequently this is one of its two acute third-vertex corners. Its H is therefore at least 3/2 times the current H. Iterate. H is uniformly bounded in the shape interval, so after at most O(1+log(1/H)) steps one must reach an ordinary vertex or a triangle not belonging to a dimer. This is impossible if neither defect exists anywhere. Note that the expansion only requires the acute pair and the three-corner T property; it does not assume periodicity.

For the quantitative assertion, let S consist of ordinary vertex positions and centroids of all tiles not belonging to dimers. By Theorem 5 its disk counts are O(R+1). Each dimer step moves at most a fixed distance (diameters≤2), so for a centroid x of a tile in a dimer the iteration shows

    |arctan u_x-π/6| ≤ H ≤ C exp(-c dist(x,S))

for absolute c,C>0, after enlarging C to cover the final distance to a defect. The same bound with a larger C holds for a non-dimer tile, whose centroid lies in S. If S is empty the first assertion already excludes a tiling.

For p>0, centroids within distance R of S can be assigned a nearest defect in B_{2R+2}; there are O(R+1) such defects. For each fixed point s, the sum of exp(-cp|x-s|) over all tile centroids is bounded uniformly in s, by the unit-area and bounded-diameter estimate O((k+1)²) for the number within radius k. Thus these centroids contribute O_p(R+1). The remaining selected centroids have distance >R from S and contribute at most O((R+1)² exp(-cpR))=O_p(1). This proves the moment bound. ∎

## 6. Consequences, related work, and unresolved obligations

* In a locally finite tiling with all designated bases parallel, no leg can have a positive-length contact: a leg has nonzero angle to the common base direction, and a collinear leg of any other triangle would determine the same base angle, hence the same area-1 shape. But a locally finite tiling covers the opposite side of every leg by finitely many side intervals locally. Thus no such parallel-base solution exists, even with T-junctions. This does not claim local finiteness for arbitrary unbounded-perimeter tilings.
* Nor can a positive-width infinite strip be tiled by distinct equal-area isosceles triangles all of whose vertices lie on its two boundary lines: every triangle has a side on one line and altitude the strip width h, so that side has fixed length 2/h. A fixed side length in this family allows at most three shapes (one base-owner and at most two leg-owners). A strip has infinite area, contradiction.
* [O'Rourke MO 221431](https://mathoverflow.net/questions/221431/tiling-the-plane-with-incongruent-isosceles-triangles/221517) contains Elkies's 2015 construction without an equal-area requirement, splitting acute scalene triangles at circumcenters. That does not preserve equal subareas in general. [MO 424259](https://mathoverflow.net/questions/424259/tiling-with-a-one-parameter-family-of-non-congruent-triangles) is the broader one-parameter problem.
* Kupavskii–Pach–Tardos, [arXiv:1711.04504](https://arxiv.org/abs/1711.04504), prove impossibility with equal area AND perimeter for general triangles; their stretch approach motivates the interval counting here. Their [arXiv:1712.03118](https://arxiv.org/abs/1712.03118) constructs equal-area bounded-perimeter tilings without the isosceles restriction. Frettlöh–Richter [arXiv:1905.08144](https://arxiv.org/abs/1905.08144), [arXiv:2004.01034](https://arxiv.org/abs/2004.01034) give related vertex-to-vertex constructions for general triangles. These cited conclusions were checked against indexed abstracts; the present full-contact and dimer arguments are independent derivations, not asserted to settle general novelty.
* The original permits non-face-to-face tilings and unbounded perimeters, so neither part is solved. In particular sparse exceptional contact sets are not eliminated by Theorem 6; exponentially convergent shape parameters are compatible with the moment bound. The next concrete task is to exploit exact 2+2 stretch length equations together with the dimer angle expansion, or construct a sparse-defect network satisfying them. A second direction is to handle acute triangles with angles at most π/4 and obtuse tiles, where 1+2 stretches may occur.

The algebraic identities are replayable by the [exact symbolic checker](../sims/check_contact_agent25.py). No numerical experiment is used as a proof of geometric completeness.
