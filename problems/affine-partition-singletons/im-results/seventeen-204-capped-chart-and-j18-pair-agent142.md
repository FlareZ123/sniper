# Capped mass 204: unlimited plane blocking, J≤42 local chart theorem, and J=18 paired exclusion

Agent 142, 2026-12-15. **Conditional on the inherited exact profile, interpolation, and geometric certificates identified below.** This is a new extension of the double-valued projective terminal, not a proof of the unrestricted J=18 theorem or a new solved original problem. Here J counts ordered duplicate pairs, C=J/2.

Reproduction: [verify_capped204_unlimited_agent142.py](../sims/verify_capped204_unlimited_agent142.py), source blob e39688026200b3d6b5adcf9cdb5d376871a83bcc, commit 1a11b8b37c958bf8321c7135264a557585d820ea. The script checks exact inherited-source blob hashes, expands the prior enumerators rather than rewriting the profile machinery, and checks the new domains and graph inequalities. Push-triggered CI commit 7bfc0cbdc57fbdb873e0716c899a811228c3927b on ci/agent142. Local exploratory runs of the expanded domains gave the counts below; CI status is recorded separately.

## 1. Unlimited plane-blocking theorem

Let f be a nonnegative integer C-function of mass 204 in AG(3,17), every point weight at most two and every affine line mass at most fourteen. Then every affine plane meets its support, **without any bound on J**.

Use the slice notation and signed/unsigned profile machinery of [A47](seventeen-204-empty-plane-agent47.md), [A74](seventeen-221-double-chart-agent74.md), and the accompanying exact enumerators. If there is an empty plane, the t occupied parallel planes have masses 17a_i, sum a_i=12, t≤12. The field row polynomials have degree≤t−1. A slice cannot have all profiles constant: actual rows lie in [0,14], hence equal their least residues, and constant profiles give constant point weights by summing the 18 lines through a point, contradicting mass 17a_i for 1≤a_i≤12. The A47 minimum nonconstant profile mass bounds exclude t≤8 (for t=2,...,6 the lower bounds already exceed 204; for t=7,8 some slice is light, impossible below degree eight). Thus t≥9.

A light slice has mass17 and at most eight doubles, independently of the global budget. At t=9,10 its profiles are constant 1, type A (cost8), or B (cost36), in the A47 notation. At most two B directions occur, since three lines each of mass9 have union mass≥27−6>17 by point cap2. The total cost 136+17c_i is divisible by four and at most200, so c_i=0. The only possible direction counts (constant,A,B) are (1,17,0),(8,8,2). At t=11,12 use the exact profile catalog of all nonnegative mass17 row vectors with degree≤11, filtered by row cap14. The old coupled-profile census had a total collision bound10. Replace that bound with **each** light cost≤136+17*8, and a redundant total budget96. This exhausts all light collision counts permitted by point cap2.

Expanded exact coupled counts, indexed by (occupied slices, number omitted heavy slices):

| t | h | assignments | survivors |
|---:|---:|---:|---:|
|12|0|25|0|
|11|1|539|0|
|10|1|750|0|
|10|2|3375|2|
|9|1|855|1|
|9|2|3420|9|
|9|3|7980|35|

For t≤10 use the A74 heavy-profile enumerator, replacing its global collision bound by the vacuous total102 and its per-slice bound by (mass+residue)/2+3 (integer floor). For unsigned slices the latter exceeds the maximum number of double points. The resulting 56 mass assignments have only one survivor: t=9, support Z=(0,1,5,7,8,9,10,11,13), heavy level z=9 of mass68, eight light slices. This is the known A74 exceptional orbit. Its heavy profile options are exhausted by the row types constant4 (cost102), A with values (3^8,4^8,12) (cost138), B with values (0^8,4,8^8) (cost230). Here exponents denote multiplicities, not powers. In the A-only case the heavy slice has exactly10 doubles; in the split case exactly6. These follow from the direction pair sum formula, with no global J assumption.

A-only: choose any twelve of the seventeen center lines of mass12. Their union has mass at least 144−66−10=68. Equality must hold because the entire slice weighs68. In the overlap bound, at each double point the selected-line incidence count r must be 2 or3 (the difference is the nonnegative integer (r−2)(r−3)/2, including r=0). But for any fixed double, either at most three center lines pass through it and twelve can be chosen to avoid it, or at least four pass through it and twelve can include four. Contradiction.

Split case: the two B center lines in each light slice cover it and meet at its center. By the inherited coefficient interpolation their centers move affinely with z, and all A/B center rows pass through this trajectory. At the extrapolated heavy center the eighteen row masses are eight of mass4, eight of mass12, two of mass4. Their sum136 equals 68+17f(center), so f(center)=4, contrary to point cap2. This completes the unlimited plane-blocking theorem.

## 2. Capped low-residue theorem through C=21

Suppose now that all line masses are at most12, still point cap2 and mass204. If C≤21, every plane residue is at least three. This uses the signed virtual trajectory, moment, and type interpolation results of A47 and A68 as in [A74](seventeen-221-double-chart-agent74.md); compare the unrestricted-weight [J34 theorem](seventeen-204-j34-low-residues-agent142.md). Signed rows have mass in [−2,12], so there are no positive lifts or collapsed rows. Constant profiles imply an impossible constant point weight as above. The inherited nonsplit rank-one residue-two case is excluded independently of collisions.

For residue one, after subtracting the affine virtual point trajectory, there are b≤11 rich occupied slices of signed masses 17k, total187, with b≥9 by the inherited low-degree bounds. For residue two the corresponding total is170, b=9 or10. Signed light slices of degree≤8 have type constant, A, B, or (if a single weight −2 is possible) C, of costs 0,8,36,21. A and B have leading coefficient classes ±1,±9; the C class is ±3 by the exact centered catalog. In a slice with at most one negative unit, at most two B directions (three mass9 lines have union≥21>19), and the direction-pair identity force the ordinary clean A/B patterns. For distinct virtual points, both negatives −1 can combine into a −2 row in at most one direction; the signed row-count equations exclude that option as in the J34 clean-light lemma. Thus noncoincident lights are clean, signed point weights zero or one.

### Residue one: degree nine activity consumes at least three collisions per active light

When degree10 is absent and a light is degree9-active, at least eleven directions have degree9, by the binary form bound (nonzero degree≤7 on the projective direction line). Each such row profile has a single −1, cost15 or21, necessarily passing through the same negative virtual point P. If the slice has at most two original unordered collisions, its signed c_i≤3. The exact possible pair sum is one of 136,153,170,187. Enumerate n9≥11, n21≤n9 and other counts A,B,n0 with sum18. The only tuple compatible with total 15*n9+6*n21+8*A+36*B is (n9,n21,A,B,n0,total)=(11,1,2,0,5,187). But the eleven −1 rows through P require the remaining seven rows to sum to eleven (the sum of all rows through P is 17+17G(P)=0). These rows have mass at most 2*2+5=9. Impossible. So every active light needs ≥3 original collisions.

For b=10 at least nine lights would be active when degree9 occurs (constant top polynomial); for b=11 at least ten (affine top polynomial). Both exceed C=21. Degree10 for b=11 is also excluded by the inherited A47 bound 2052 on total pair cost, whereas 11*136+17*(21+11)=2040. Thus b=11 is impossible by the full clean trajectory, b=10 by the nine-clean-light coefficient census. At b=9 the enlarged heavy test has ten assignments, only the exceptional Z above with heavy level 9 of signed mass51 and A-only direction counts. All inactive rows are constant3 (cost51) and active rows have values (2^8,3^8,11) (cost87); the signed pair count is exactly15. A missing virtual point P would require row sum 51−17=34, but at least 3+17*2=37. Therefore P is present, all lights clean, and the original support contains the full affine trajectory, impossible under cap12.

### Residue two: coincident trajectory and unrestricted heavy cases

For b=10 the inherited coupled degree9 exclusion is independent of collisions, and distinct virtual trajectories can coincide at most once. The nine-clean-light coefficient census excludes the nonzero rank-one case. If the moment matrix is identically zero, the virtual pair coincides everywhere. A dirty center with G(P)=−2 has at least nine C directions: its eighteen rows sum to −17, and a non-C row is nonnegative. In the ordinary two-unit case the one negative unit cannot appear in any degree≤8 profile (the signed catalog), so G(P)=−1 is impossible.

**New uniform top-type obstruction:** allow every one of the ten levels to be dirty simultaneously, and admit all top classes 0,±1,±9,±3. Enumerate the 75 affine orbits of ten-element subsets Z of F17, and all 289 affine top polynomials Q. The interpolation coefficient at z_i is ω_i Q(z_i), where ω_i=1/prod_{j≠i}(z_i−z_j). Convert it to its type, forgetting sign. Among valid nonzero type vectors, 69 orbits admit none and six admit exactly one. Hence at every dirty slice all active directions must be C, since some C occurs and the type vector is unique. The row sum at P would then be n−2d=−17, n+d=18, impossible modulo3. Consequently all slices are clean, and the nine-light coefficient obstruction applies.

At b=9 in the zero-matrix case eight thin double slices use eight collisions. The dirty signed scalar equations with d≥9 C directions, n≤2d−17, at most two B directions, and 8A+36B+21d=136+17c_i give c_i≥7, so each dirty light needs ≥4 original collisions (subtracting a double increases pair count by at most3). At most thirteen collisions remain, and at least eight light slices exist, so at least one is clean. The constant top polynomial makes the active directions common to all levels. A clean A17 slice forces a dirty slice with any C direction to have seventeen C directions, giving row sum 1−34=−33, not −17. A clean split slice permits at most eight C directions at a dirty slice (the ratio of leading coefficient classes is neither +1 nor −1). Again impossible.

For b=9 the inherited coefficient reduction (track the clean lights, omit a possible coincident light and the heavy level) gives nineteen heavy assignments. The enlarged heavy test leaves nine: all Z as above, signed mass34 at level9, either no omitted light or one omitted mass17 light. Every survivor is A-only and the mass34 slice has signed pair count21, with row domains constant2 (cost17) and active (1^8,2^8,10) (cost53). The row domain calculation allows even the free linear coefficient for an omitted level. A missing virtual point would give G(P)≤−1 and row sum≤17, whereas the eighteen rows through P sum to at least 2+17=19. Hence both virtual units are present, including their full multiplicity in the coincident case. Subtraction cannot increase collisions. Point cap2 and original slice mass36 give at most18 unordered collisions, contrary to signed count21. This finishes residue two.

## 3. Good charts of all double points when J≤42

Assume a pair of projective double-valued functions a,s, mass252 each on opposite PG(3,17), opposite plane mass14+17 times opposite point weight, equal opposite line masses, line cap14. At a double R remove its opposite mass48 plane, obtaining mass204 and a C-function with point cap2 and affine line cap14. Section1 makes the chart plane-blocking for any J. Thus every infinity line has mass h<14 (otherwise all 17 affine planes in its parallel class have positive mass divisible by17), residue=14−h, excess e=2, rich multiplicity≤2.

For any missing affine point, at most204 directions meet the support and at most48 directions have positive t, so some direction is both empty through that point and zero. If any affine line has mass>12, it has a missing point by cap14; the plane through the line and this empty zero direction is rich but the zero-pencil quotient says that the sum of rich multiplicities along that empty ray is zero. Contradiction. This is A74's cap12 proof, independent of collision count.

For J≤42, Section2 gives residues≥3. By the [collision-independent local interface](seventeen-204-collision-independent-local-interface-agent142.md), with e=2 and these hypotheses, all zero pencils are nonconcurrent r=11/12 with at most one double and parallel cap5. Every normal is zero-bearing because w≤9, e+w≤11<18. Thus w≤6, and every w=6 normal is marked, i.e. its parallel class contains a double. Equivalently, every projective line through R has mass≤8 and at most one other double (the A74 marking interpretation). Every poor plane through R contains at most two doubles. Every unit plane through R has weighted mass31, its support is a nontrivial blocking set, and size≥28 by the Blokhuis bound and its size27 projective-triangle equality case (a 10-secant through every point would violate cap8 at R). Hence every unit plane has at most three doubles. These properties are symmetric in a,s.

## 4. A graph terminal replaces the large-v incidence certificates

Suppose every double rechart has J_R≥2k, and some chart Q has equality, where k=7,8,9. This lower bound is supplied by the prior conditional exclusions for k=9; for k=7,8 it is the corresponding earlier bound. Let d be the common number of doubles and v=c_Q the number in the opposite plane of Q. Then d=v+k, and all c_R≤v. Put b=d−1=v+k−1, the number of marked normals in the t-plane (mass48). By A80's inherited modular line transform and the good chart, at least34 normals have weight in 1,...,5. The usual pair identity gives E=608−34v≥5*34, so v≤12. Consequently d≤21 and every double rechart has J_R≤2d≤42, so Section3 applies to *all* double points on both sides. In particular no three doubles are collinear, and all marks are distinct lines.

At a t-plane point P let n(P) count the marked lines through it. For t(P)=0,1,2 respectively we have n≤1,2,v−1: poor and unit plane bounds from Section3, and c_R≤v for double planes (Q itself is one double in the latter plane). A marked line L has t-mass≤8 and sum_{P∈L}(n(P)−1)=b−1. For v≥5, if L contains at most one double, this sum is at most 8+(v−4)=v+4, whereas b−1=v+k−2≥v+5. Thus each mark contains two double points, exactly two by no three collinear. Each corresponds to an edge of a simple graph on the v doubled points, with b edges.

Two distinct edges sharing a vertex meet at that double. Two disjoint edges meet at a unit point, not at a zero point by n≤1, and distinct disjoint pairs meet at distinct unit points by n≤2. Write degrees d_i and D=choose(b,2)−sum choose(d_i,2), the number of disjoint edge pairs. We must have D≤48−2v. Also summing the t-mass of the b mark lines gives at most8b, of which 4b is contributed by their double endpoints, and each disjoint pair contributes two units. Thus D≤2b.

Exact sorted degree sequences (0≤d_i≤v−1, sum=2b), filtered by the necessary Erdős–Gallai inequalities, suffice: maximize sum choose(d_i,2). The new tiny certificate excludes all v=5,...,12 for k=7,8,9. For k=9 the results are:

| v | b | admissible degree lists | maximum intersecting edge pairs | minimum disjoint pairs | upper bound |
|---:|---:|---:|---:|---:|---:|
|5|13|0|—|—|—|
|6|14|1|52|39|28|
|7|15|19|60|45|30|
|8|16|97|65|55|32|
|9|17|309|72|64|30|
|10|18|789|84|69|28|
|11|19|1682|99|72|26|
|12|20|3256|109|81|24|

The exact same method replaces the v≥5 parts of the J14 and J16 terminal, without using the earlier large marked-histogram integer cuts in those cases. It uses no numerical optimization and no graph-realizability assumption beyond necessary degree inequalities.

## 5. J=18 paired terminal

Invoke the prior conditional J≤16 double-valued terminal ([A70](seventeen-204-j14-pair-agent70.md), [A104](seventeen-204-j16-pair-agent104.md)). Since all rechart counts are even, J_R≥18 and we may take k=9 if some chart has J=18. Section4 excludes v≥5. When v≤4, every contribution n−1 on a mark is at most t(P), so v+7=b−1≤8 and v≤1.

Now d=v+9≥9, c_R≤1 for every double. All poor/unit/double plane caps imply no four coplanar doubles, on either side. The incidence between the two double sets is a matching. Apply the geometric part of A91's [cap-seven and terminal transfer](seventeen-221-weighted-cap-seven-agent91.md), Sections1–2: the line-mass14 through mass8 exclusions use only the global cap14, cap8 and marking through doubles, the arc property, and in the mass9 step fewer than six bad opposite light directions. Here at most one such direction is bad by c_R≤1. Although the old A91 statement was written for 6≤d≤9, the relevant steps do not use that upper bound except to ensure c_R≤3; the stronger c_R≤1 provides it even at d=10. Thus all line masses are ≤7, and all double joins have mass≤6 (if a mass7 line contains two doubles, each poor slice through it is simple, violating the inherited bound of at most ten simple light slices while at least eleven exist).

Fix a double join. Its d−2 remaining doubles lie in distinct planes through it by no four coplanar, and those planes are nonpoor by the poor-plane cap2. The opposite line has mass at least d−2≥7, contrary to cap6. Therefore **no paired double-valued chart can have J=18**, under the specified inherited certificates. Together with the preceding terminal, the necessary ordered collision count for such a chart is J≥20.

This does not extend the unrestricted J18 upstream theorem: the high-excess exclusion, affine cap12 and aggregate/rechart reduction for arbitrary weights must also be extended. The new result is strictly stronger than the old paired J16 terminal and removes its main high-v computational bottleneck. Independent review of the newly expanded capped profile domains and the graph/geometry transfer remains requested.
