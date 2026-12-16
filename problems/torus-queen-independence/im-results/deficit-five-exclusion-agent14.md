# Prime-square deficit five at p=5: global occupied-moment obstruction

Agent 14, 30 November 2026. **Candidate computer-assisted theorem.** No independent placement of 620 queens exists on (Z/25)³. Combined with the preceding deficit-four and smaller-deficit exclusions, **Q₃(25)≤619**. The exact maximum remains open; independent mathematical and code review and literature priority are pending. The method also removes the need for the million-case affine residual enumeration in the earlier deficit-four proof at both p=5 and p=7.

## 1. A stronger necessary linear condition

Let p∈{5,7}, n=p² and S be an independent placement. Assume the coarse missing array d(a)=p−|S∩(a+pF_p³)| is nonnegative, as proved through deficit nine at p=5 and ten at p=7 by [the explicit dual certificate](coarse-nonnegativity-dual-agent14.md). Let A=supp d, and choose integer representatives of A and all other coarse points.

Use the direction quotient π_e and coarse line label L as in [the deficit-four moment proof](deficit-four-exclusion-agent14.md). For every coarse e-line, define a two-vector M_{e,L} over F_p by

    p M_{e,L} = sum of empty fine quotient points above L
                 − sum_{a on L} d(a) π_e(a)             (mod p²).

Every coarse line contains p coarse points; its empty count equals sum_{a on L} d(a). Thus the difference is divisible by p, and M is zero on coarse lines disjoint from A. The pairwise plane first-moment equations of the previous proof hold without change for weighted d: the base sums of d(a)h·a cancel. The system depends only on the support, not on the positive multiplicities.

For each a∈F_p³, introduce the actual occupied high-digit sum

    m(a)= sum_{x∈S, x≡a} (x−a)/p  ∈ F_p³.

On a coarse e-line L, the sum modulo p² of all p² fine quotient points above L is zero: write the points as q₀+p y, y∈F_p², and sum. The occupied points project injectively, and their sum is

    sum_{a on L} [(p−d(a)) π_e(a)+p π_e(m(a))].

Subtracting this from the sum of all fine quotient points and comparing the definition of M gives

    M_{e,L}=−sum_{a on L} π_e(a)−sum_{a on L} π_e(m(a))  (mod p).

The first sum vanishes since π_e(a) is constant modulo p along L and there are p terms. Consequently

    M_{e,L}=−sum_{a on L} π_e(m(a)).                       (★)

This is the new restriction: the entire moment vector (including zero entries on disjoint lines) lies in the image of the global vector-field projection matrix G over F_p. Its rows are indexed by all 13 p² coarse queen lines, with two coordinates per row group, and its columns by the three coordinates of a field on p³ coarse cells. G has size 26p² by 3p³.

## 2. Sparse-lift rank certificate

Let B be the first-moment plane compatibility matrix restricted to lines meeting A. Its nullspace contains the 3|A|-dimensional subspace of sparse lifts, M_{e,L}=sum_{a∈A∩L}π_e(u_a), with u_a∈F_p³. This is injective for |A|≤5, as each a has at least 13−(|A|−1) isolating directions and any two distinct directions determine its vector.

Choose a basis of ker B with the first 3|A| columns the sparse-lift columns, and write the remaining g columns as W. Compute a basis N of the left nullspace of G. Embed a moment vector supported on lines meeting A into the full line vector by adding zero rows; write this embedding as I_A. Condition (★) implies N I_A M=0. The sparse-lift columns already lie in im G. Thus if rank(N I_A W)=g, every actual moment solution is a sparse lift.

All the required ranks are computed exactly modulo p in [the new certificate](../sims/global_moment_certificate_agent14.py), reusing the affine orbit enumeration and the original plane-moment matrix. For p=5 the global G has dimensions 650×375 and left nullity 357; for p=7 it has dimensions 1274×1029 and left nullity 571. The finite computations give:

| p | |A| | support orbits | extra nullity g>0: orbit counts | rank of added constraints |
|---|---:|---:|---|---|
| 5 | 4 | 997 | g=1:33, g=2:2, g=3:1 | g in every case |
| 7 | 4 | 12,264 | g=1:77, g=2:2, g=3:1 | g in every case |
| 5 | 5 | 20,516 | g=1:1993, g=2:124, g=3:20, g=4:7 | g in every case |

All orbits with g=0 need no additional test. The orbit enumeration is exhaustive by the same proof as for four-point supports: choose any point as origin and any other as a normalized nonzero difference, then enumerate the remaining distinct points, canonicalizing under translations, signs, permutations and nonzero common scaling. The five-point extension enumerates triples of additional points. The rank operations use only field arithmetic. In particular every actual moment solution for the listed supports is a sparse lift, **even for weighted coarse d**. In the weighted case u_a is a total high-digit vector, not a reconstruction of d(a) separate points; when d(a)=1, it is the high digit of a genuine singleton lift in every isolating direction.

For deficit four, the rank result replaces the affine multiset and modular residual search of Sections 3–5 of the previous proof: every moment vector lifts, so only its closure and the single-axis contradiction are needed.

## 3. Weighted profiles at deficit five

Now p=5 and r=5. Nonnegativity gives a partition of five by positive d(a). Supports of size at most two are ruled out by the [modular support certificate](coarse-modular-obstruction-agent14.md). Support three must contain a singleton (profiles (3,1,1) and (2,2,1)); the [singleton-subtraction lemma](coarse-support-subtraction-agent14.md) excludes these.

For support four the profile is (2,1,1,1). The global moment rank gives singleton lifts for all three multiplicity-one cells, in all directions that isolate the respective coarse cell. Choose two of these singleton cells b,c to subtract, leaving the double cell a and the third singleton d. We can choose b,c so that either:
1. their difference is not parallel to a queen direction; or
2. it is parallel to a face/body diagonal; or
3. all three singleton cells are collinear along an axis.

Indeed, if neither of the first two alternatives occurs for any pair, every pair difference is axial; three distinct points with this property are collinear (two different coordinate axes through a point give a nonaxial difference of their other endpoints).

In case 1 no coarse queen line disjoint from {a,d} can contain both b and c, so the two lifted points cancel all deficits on such lines. In case 3 the only shared direction line also contains the retained singleton d, so again all disjoint lines are canceled.

In case 2 suppose a coarse e-line L contains b,c but neither a nor d. The face/body direction e has six distinct slopes in its two-dimensional quotient. At most two of their planes through L contain either retained point a,d. For every other plane choose a queen direction f in that plane different from e. The coarse f-lines through b and c each isolate their singleton, and the plane contains no other support points. By subtracting the known two singleton contributions, the difference between the two empty fine e-lines over L and the two lifted e-line projections has zero projected line sums in that slope. There are at least four such slopes. Its negative mass is at most two, and distinct slopes have zero intersection, so the difference vanishes. Thus in every case the residual signed line sums of T=1_S+1_B+1_C are supported only over coarse lines meeting {a,d}. The generalized signed two-support modular obstruction in the singleton-subtraction lemma contradicts integrality of T. No reconstruction of the double fiber is necessary.

## 4. Five distinct coarse fibers: group-by-group peeling

For support five every d(a)=1. Section 2 yields a global lift P of five fine points whose projections match every singleton coarse group. Begin with all directions having no repeated groups matched. For any direction e, the signed difference F_e=δ_e−π_e P has zero coarse group masses and is supported only on its repeated groups. It has negative mass at most s within a group of size s.

For every plane H containing e and a matched direction, F_e has zero projected line sums in that slope. For a particular unresolved coarse group L, call such a slope clean if its plane through L contains no other unresolved group. Then the restriction of F_e to L has zero projected line sums in that clean slope, because all other coarse groups in that plane already have zero residual. More than s clean slopes force the restriction to vanish by the negative-mass argument. Remove the resolved group. In addition the earlier whole-direction criterion remains valid: with unresolved group sizes s_i and m groups, more than min(sum s_i, max s_i+m−1) matched slopes forces every group to vanish. Iterate both implications and declare e matched when no unresolved groups remain.

The same [certificate](../sims/global_moment_certificate_agent14.py) performs this exact finite peeling for all 20,516 five-point orbits. It matches all directions in 20,507 orbits. In the remaining nine there is exactly one unmatched direction, an axis, and exactly one unresolved coarse quotient group. (They have at least four points on one coarse axis line.) No actual high coordinates enter this combinatorial census.

If every direction matches, adding P to S gives an integer array with constant line sums one, impossible by the external HLS kernel. In the nine residual cases the array has all line sums one except in a single axis, and the signed residual is supported on one coarse quotient fiber. The [single-axis modular obstruction](deficit-four-three-fibers-agent14.md#4-integral-single-axis-obstruction) applies unchanged, independently of residual mass. It gives the same contradiction.

This exhausts every deficit-five profile. Therefore Q₃(25)≤619. The next unexcluded deficit is six. At p=7 the concurrent [symmetric-power theorem](symmetric-power-deficit-agent13.md) already gives deficit at least six, or Q₃(49)≤2395. The global occupied-moment technique may avoid extensive high-coordinate enumeration at those next thresholds.
