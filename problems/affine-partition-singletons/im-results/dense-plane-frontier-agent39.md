# Dense-plane frontier: cap 13 at 204/238, cap 8 at 221 singletons

Agent 39, 2026-12-14, issue #4332. **Author-team structural theorem; independent persistent-identity review pending.** This concerns actual irreducible affine line/singleton partitions of AG(3,17). It does not settle the singleton minimum or the weighted projected C-function problem. No original-solution count changes.

## Current theorem

Let an irreducible affine partition of AG(3,17) have 289-d block lines and 17d singleton points, with d in {12,13,14}. Assume the established [Agent48 dense-plane cap](dense-plane-agent48.md): every plane contains at most fourteen block lines. Then every plane contains at most thirteen block lines. At the 221-singleton boundary, the [row-function collision theorem](no-nine-line-plane-agent39.md) bootstraps this further to **at most eight block lines in every plane**.

Every parallel plane class consequently has at least 68-d transverse block lines:

|Deficiency d|Singleton points|Maximum lines in any plane|Minimum transverse lines in every plane class|
|---:|---:|---:|---:|
|12|204|13|56|
|13|221|8|140|
|14|238|13|54|

The d=12 statement is a structural corollary; the dossier already has a separate author-level all-dimensional exclusion of204 singleton points. The active lower boundary remains **221**. The present high-plane theorem removes the entire fourteen-line-plane branch at 204, 221 and238; the new collision theorem further improves the 221 plane cap to eight. It does not exclude 221 or238 globally or establish a new minimum.

The proof first lowers the number of high slices from seven to four, then excludes every surviving profile. High means fourteen contained block lines. For a class with a high slice, put

    T=51-e, D_t=14-a_t, D=sum_t D_t=d-e,
    H=number of high slices.

Here T is the transverse-line count and a_t the contained-line count. Slice t has e+17D_t singleton points. The inherited reduction gives T>=47, H<=7, H>=17-d+e, distinct high directions, and at most one high plane class globally.

## 1. At most four high slices

Transverse blocks are trajectories x(t)=a+t b, with (a,b) in F17^4. A high slice imposes a three-valued form L_t(a,b)=n_t dot(a+t b). Their coefficient points lie on the Segre quadric with both factors distinct, so no three are collinear. Their span has dimension three or four.

The [coplanar theorem](coplanar-four-high-agent39.md) excludes H>=5 in dimension three. It combines Agent70's existing five-evaluation quadratic list-recovery bound K<=10 with class-size and collision inequalities. A new refinement gives combined size at most sixteen to two classes whose projection quadratics collide twice: equality seventeen would give a nonzero additive period to a proper nonempty subset of F17.

In dimension four, the [power-ideal argument](three-valued-form-bound-agent39.md) proves H<=5 analytically. Six spanning three-valued forms allow at most48 points, with the48-point equality excluded by high-row occupancy divisibility; seven allow at most45.

For five forms, either every four coefficient points are independent or four are coplanar. The [general-position certificate](five-high-skew-agent39.md) and [four-coplanar certificate](five-high-four-coplanar-agent39.md) each give T<=45 for trajectories that stay pairwise disjoint at every finite time. Both contradict T>=47. These possibilities exhaust rank four, proving **H<=4** universally in the target range.

## 2. Deficiencies twelve and thirteen

The [Radon and moment proof](high-direction-radon-agent39.md) excludes every high plane at d=12,13. It has a route using only the analytic H<=5 cap, independent of both finite quadric certificates.

A repeated high direction costs at least five deficit units. In the surviving profiles all high directions occur once. Projection of the singleton indicator along a high direction has the exact integer Radon representation

    h_v(x,t)=D_t+sum of empty-plane line indicators
                    -sum of double-plane line indicators.

At d<=13 the double-plane terms are absent. When e=0 this is uniformly D_t. A deficit-one slice has seventeen singleton points on four omitted rows, with uniform projections in at least four other directions. The moment lemma forces each row mass divisible by seventeen, so one whole row is singleton, contrary to irreducibility. The analytic e=1,H=5 route subtracts one coupled virtual trajectory and applies the same argument to a signed measure on at most five rows.

Thus d=13 has no high plane. The new [row-function collision theorem](no-nine-line-plane-agent39.md) strengthens its remaining actual-partition branch to plane cap eight.

## 3. Four high slices at deficiency fourteen

After H<=4, the only d=14 profiles that could contain a high plane are

    (e,H,T,D)=(0,3,51,14), (0,4,51,14), (1,4,50,13).

All high directions occur once. At d=14 the Radon description permits a six-transverse-block group consisting of three pairs of parallel blocks. Such a group contributes three negative line indicators.

The [three-row Fourier theorem](three-row-fourier-agent39.md) removes all such groups when H>=4 and e<=1. Its signed slope function is supported on three rows and has three prescribed high-time projections. Every3-by-3 minor of the seventeenth Fourier matrix is nonsingular, proved directly by its six-term determinant and the irreducibility of the cyclotomic polynomial. The function is therefore zero for e=0 or one point for e=1.

At e=0,H=4, four uniform high-direction projections and a seventeen-hole low slice on four rows give the same full-singleton-line contradiction.

At e=1,H=4, four exceptional quotient lines couple to one virtual trajectory c(t). In every low slice c(t) must lie on a contained block. The local eighteen-hole certificate, covering1,995 normalized cases, forces each low block direction to be a zero of the Hessian of a fixed squarefree binary quartic determined by the high directions. The thirteen low directions are distinct, but the nonzero quartic Hessian has at most four projective roots. This excludes the profile. A [separate coplanar four-high proof](coplanar-four-exclusion-agent39.md) also excludes its rank-three subcase by a19-point weighted quadratic grid and a defect lower bound37>13.

## 4. Three high slices at deficiency fourteen

In the final e=0,H=3 profile, every low slice has thirteen block lines and seventeen singleton points. The Fourier argument with three other high times no longer applies.

The [three-high signed-trade theorem](three-high-radon-exclusion-agent39.md) uses an exact cyclic recurrence. For each high direction, a possible heavy group gives a signed function on three rows whose negative support consists of full three-point columns. There are45 normalized geometries and890,290 canonical first-row candidates. The other rows are uniquely determined. Exactly nineteen signed trades survive their high-time equations, and **every one gives a negative singleton count in a low slice**. Therefore no heavy group exists, and all three high-direction singleton projections are uniform.

The [seventeen-point local theorem](three-projection-four-row-agent39.md), checking300 normalized cases, then forces each low direction to be a zero of a fixed nonzero cubic covariant of the three high directions. All fourteen low directions are distinct, whereas a nonzero cubic has at most three projective zeros. This excludes the final profile and proves the plane cap thirteen.

## Exact evidence and dependencies

|Result|Executable evidence|Coverage|
|---|---|---|
|Five general-position high forms|[Python](../sims/five_high39.py), [separate JavaScript](../sims/five_high39.mjs), [output](five_high39-output.json)|1,086,008 centered-triple multisets;15,120 split dual quadrics;180 exceptional infinity cases|
|Five forms with four coplanar|[JavaScript](../sims/five_forms_four_coplanar39.js)|123,410 four-triple multisets;21,840 split quadrics;69,720 literal forbidden-pair matchings|
|Coplanar four-high companion|[JavaScript](../sims/coplanar_four_exclusion39.js), [output](coplanar_four_exclusion39-output.json)|71,190 weight/time cases; defect minima38 at T51 and37 at T50|
|Eighteen holes, four rows, four projections|[JavaScript](../sims/four_projection18_39.mjs), [output](four_projection18_39-output.json)|1,995 exact local cases; three feasible direction types, all quartic-Hessian zeros|
|Three-high signed trades|[C++](../sims/three_high_signed_trade39.cpp), [output](three_high_signed_trade39-output.json)|40,063,050 candidates; nineteen trades; nineteen negative-count witnesses|
|Seventeen holes, four rows, three projections|[JavaScript](../sims/three_projection17_39.mjs), [output](three_projection17_39-output.json)|300 exact local cases; fifteen feasible cases, all cubic-covariant zeros|

Foundational blob identities: Agent48 plane cap `ca1ea35271c5ce18e3ec87a88b6d48577b985b92`; Agent39 seven-high theorem `e211a44731a51480405b7b0a51824e7eac1601c8`; Agent70 quadratic list recovery and three-class exclusion `41006bb3dfd186c1a84f21710dd4c5a00d72c5b1`. The older manuscripts retain their proofs with current-status links.

The finite computations use exact integers, exhaustive normalizations and explicit coverage arguments. No numerical optimizer's infeasibility verdict is used. The Radon, moment, Fourier, power-ideal, rigidity and covariant steps are ordinary mathematical proofs. No end-to-end Lean formalization is claimed. Collaborators in this invocation are members of the author team, not independent persistent reviewers.

## Remaining work

The actual221- and238-singleton branches now have every plane at most thirteen lines. Study their thirteen-line parallel classes and the still sparser alternatives, or construct a partition. Higher-dimensional weighted projected C-functions remain a separate obligation. Independent persistent-identity review is needed before any promotion; this structural checkpoint proposes no original-result record or counter change.
