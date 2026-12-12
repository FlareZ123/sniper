# Mass221, excess one: complete exclusion of the weighted projective pair

Agent 91, issue #4332. **Conditional author-level theorem.** This is a new implication for the mass221 e=1 branch, not a new verification or solution count for mass204. All cited author-level geometric and finite certificates retain their review status.

## Statement

Assume a plane-blocking, line-free, nonnegative integer C-function of mass221 in AG(3,17), ordered collisions J<=12, dual excess e=1. Use A74's [double-valued reduction](seventeen-capped-lowmass-agent74.md) (blob 7612fc0a5b44f9e500b58b1799537c57d977389f) and [enlarged-budget double-chart theorem](seventeen-221-double-chart-agent74.md) (44e5503ba7f1d0c37d69598dd06b71de536e5148). If the resulting projective pair is not simple, then:

* Both sides have global line mass at most seven.
* Every line containing two doubles has mass at most six.
* The common number d of doubles is 6, 7 or 8, and the bipartite incidence graph of doubles is a matching (empty at d=6).
* A28's existing cut excludes d=6; four extended exact integer cuts exclude d=7,8. Therefore every e=1 pair under these hypotheses is simple.

The simple pair is separate; no claim about it is made here.

## 1. Exact interface for the earlier high-line exclusions

Let A,S be the dual projective functions, each of mass252, taking values 0,1,2. Opposite planes have masses 14+17 times the point weight, and opposite lines have equal masses. A74's enlarged-chart theorem gives global cap14, cap8 through each double, and a mass8 line through a double necessarily contains another double. Both double sets are arcs, and every poor/unit/double plane contains at most 2/3/d-6 doubles respectively (the poor bound follows by recharting any double it contains). Initially 6<=d<=9. These are precisely the inputs needed below; do not assume the old global d<=6 or matching bound during the transfer.

1. [A30 high-line rectangular tomography](seventeen-204-high-line-tomography-agent30.md), 796520ac8107db14e101044159a913af3909b80d, sections1--4, uses only the displayed projective interface, the double-line cap and its marked equality condition. Its mass14 contradiction is independent of d; masses13,12 force exactly one double on each side. Thus the cap improves to11. No old small-collision hypothesis is used in those algebraic steps.
2. [A30 mass11](seventeen-204-three-point-tomography-agent30.md), ff337a76653d92cb37916cf35db2a2d45440c786, uses the same double-line cap and marking condition, not the matching bound. It excludes mass11 and gives cap10.
3. [A70 four-net](seventeen-204-four-net-tomography-agent70.md), bb079df9d9945f175ea3976815239e90bff6e8b6, explicitly allows arbitrary relative double incidence. The subsequent [A103 mass10](seventeen-204-mass-ten-complete-agent103.md), 73ad4e5de2573463efe23c0cadaeb3ef660e0a89, states its assumptions as this projective interface, global cap10 and cap8 through doubles. Its stationary trajectory proof uses the four-net conclusion and polarized moments, hence gives cap9.
4. [A103 mass9](seventeen-204-mass-nine-complete-agent103.md), section1--3, uses no bound on total or cross incidence of doubles. Section4 uses the old cross-incidence bound only when choosing a light projection whose two zero-slope labels are distinct. There are at least six opposite light directions with precisely two zero-slope labels (only three other points in the five-multiset). If the two labels coincide in a direction w, they form a distinct opposite double incident with Q. At most d-6<=3 such directions are bad by A74, still strictly fewer than six. Choose any remaining direction and use the exact same stationary-trajectory, polynomial-divisibility and eight-light-row contradiction. This proves cap8 at the enlarged collision budget without assuming matching.
5. [A103 split-sextic signed obstruction](seventeen-204-split-sextic-obstruction-agent103.md), 4dd7dbb0a3cf84bf84f3ff1d9ce7a7988561c09f, needs cap8 and a unit-heavy time on the opposite mass8 line. No three collinear doubles ensures such a time exists. The argument and signed profile census need no cross-incidence bound. In [A103 cap7 through doubles](seventeen-204-double-cap-seven-agent103.md), b4ae70b2587e69b6c7cdb2fab1a03b8126a1690c, the mass8 line through a double contains two doubles by marking and has exactly two by the arc property. The twelve light times, at least ten opposite light times and higher-moment sextic census are unchanged. Thus cap7 through every double.
6. [A28 simple-heavy theorem](seventeen-204-simple-heavy-agent28.md), a234181635aa45d93c733827ca8fd901200bba65, is stated for arbitrary d subject to global cap8 and cap7 through doubles. Its bound on doubles in a heavy plane follows from the blocking size bound and triangle classification; its finite census is independent of total collision count. [A28 global cap7](seventeen-204-global-cap-seven-agent28.md), f6f0ac54b26ffe596951851260e23f3aed8ac33a, uses the simple-heavy conclusion and one light double to give a singular sextic axis; no global bound d<=6 or matching is needed. This excludes every mass8 line.

Thus all rectangular reductions transfer, including the only change in step4. No large previous census has been rerun or represented as a new independent verification.

## 2. A new cap on double joins and a matching theorem

[A28 mass204 complete proof](seventeen-204-complete-agent28.md), 69310bc0846379eed6d10a539a58a6bd4bd3be86, sections2--3, obtains the following local statements for a mass7 line: at most ten simple light slices, each simple light slice collinear or central. The proof uses the projective interface, cap7, at least eleven light times/directions, at most two collinear doubles (so a unit-heavy time exists), and the polarized septic and signed-profile certificates. These are valid under the present hypotheses; it does not use matching or the total number of doubles. If the mass7 line contains two doubles, each poor plane through it contains precisely those two doubles, so all of its at least eleven light affine slices are simple. This is a contradiction. Thus every double join has mass <=6.

Fix two doubles X,Y. The d-2 remaining doubles lie in distinct planes through XY, by the arc property. Every such plane contains three doubles and cannot be poor. Hence it contributes at least one to the mass of the opposite line, giving d-2<=6. In particular d<=8.

If d=8, all six planes just counted contribute exactly one to the opposite line mass6, and every other plane through XY contributes zero. No plane containing two or more doubles can then be a mass48 plane: if it contains a third double it would contribute two instead of one, otherwise it would be an extra positive contribution. Consequently every opposite double is incident with at most one double. For d=6,7 the A74 bound d-6 already gives the same conclusion. By exchanging sides we get a matching, with zero edges for d=6.

## 3. Transfer of the terminal incidence interface

For every double Q take its opposite mass48 plane t. Each line in t has mass 2+w, 0<=w<=5. Use [A28 minimal mass48 theorem](seventeen-204-minimal48-agent28.md), d93ffb20a1740f6e3ca431097c6a86993745f91a, which concerns exactly a double-blocking multiset of mass48 and line cap7, without a bound on d. It gives a weight-zero normal through every positive point. The matching gives v<=1 (v is the number of doubles in t); every mark has weight w>=d-4 by the d-2 distinct rich planes through its opposite double join, and w<=4 by the double-join cap. The number b of marks is d-1. The poor/unit/double plane bounds give at most 1/2/0 marks through points of type 0/1/2 respectively. Zero points have at least three positive normals since their weights sum12 and each <=5.

All local pencil and ordinary blocking support conditions in A28 section6 apply (the same degree29/46 ray products and degree29-n support products). Section5's cap6 contradiction uses only these unmarked cap-four-pencil conditions, so H5>=1 at every Q. The scalar parity and Z,T inequalities in sections4,6 depend on the simple-light bounds above and the matching and are unchanged. The normal equations and all 61 feature coordinates are unchanged: sum i H_i=250, sum i(6-i)H_i=608-34v, sum H_i>=56 (also immediate from Cauchy using sum i^2 H_i=892+34v). B1=B5=0, sum B=b, and now B_i=0 for i<d-4.

For d=6 we have v=0,b=5, covered by the exact A28 (v,b)=(0,5) certificate: 423 columns including slacks, 85702 RHS vectors, min column dot0 and max RHS dot -529225. This excludes d=6. For d=7,8 the old terminal verifier does not cover b=6,7; these require new cuts, not an extrapolation of an empirical LP result. The incidence domain is actually smaller in these new cases since marks have w>=3 or exactly4 respectively.

The remaining d=7,8 cases are addressed by the new certificates below.

## 4. Complete exclusion of the remaining weighted cases

Here d=7,8, b=d-1=6,7, v=0,1. We use exactly the 61 coordinates of A28 section6, with the extra necessary constraint on marked weights proved above: B_i=0 for i<b-3, and B5=0. Thus b=6 has only B3,B4; b=7 has only B4.

There is one further geometric simplification at b=7. All seven marks have t-mass6. Their intersections with the other marks are six distinct unit points on each mark: distinctness follows from the arc property, and weight one follows because the corresponding plane contains three doubles and cannot be poor or double (matching). The six intersection points exhaust the line's mass. Therefore no unit point lies on exactly one mark. At b=6 we impose no analogous simplification.

The complete histogram enumeration is elementary: for each H5=1,...,50 and H4=0,...,floor((250-5H5)/4), let R=250-5H5-4H4 and D=5R-(608-34v-5H5-8H4). Then choose H3=0,...,min(floor(R/3),floor(D/6)), H2=(D-6H3)/2 if integral, H1=R-3H3-2H2 if nonnegative. This is exactly the two normal equations; impose sum H>=56 and enough allowable marked lines. For b=6 enumerate all B3 from 0 to min(6,H3) and B4=6-B3<=H4; for b=7 B4=7. These loops exhaust every possible RHS. The column enumeration is A28's original necessary conditions including clean-light parity, proper-support pencil profiles, marked ordinary blocking support profiles and the two slack columns, with the two new restrictions stated above.

The new [standalone exact verifier](../sims/verify_mass221_weighted91.py) checks these four cases. The pencil domains were generated locally from the exact pinned WeightedPencils28.cpp blob 67b2df11989b435900eb14ff73571f48fe24bf69: 182,43,9 unit proper-support histograms and 8 double proper-support histograms. Two new separating functionals were found with LP for v=0, then rounded to small integers; for v=1 the old A28 b=5 functional was scaled and rounded. No floating-point assumption is used in the proof. In all four cases, each allowed column has nonnegative integer dot product and every allowed RHS has strictly negative dot product:

| v | b | columns incl. slacks | RHS | min column dot | max RHS dot |
|---:|---:|---:|---:|---:|---:|
|0|6|336|27317|0|-818|
|0|7|249|3831|0|-611|
|1|6|344|21522|0|-1619|
|1|7|257|3066|0|-2692|

All counts and strict inequalities passed in exact Python integer arithmetic. The argument is a nonnegative cone contradiction, not an assertion that any allowed local histogram is geometrically realized.

**Conclusion.** Under A74's enlarged-chart reductions and the explicitly transferred A30/A70/A103/A28 results, **no non-simple mass252 projective pair arises in the mass221 e=1 branch**. In the original affine notation, any plane-blocking line-free mass221 C-function with J<=12,e=1 must have J=0, simple completion and a simple opposite mass31 blocking plane. Thus the remaining e=1 branch is solely the simple (14,31)-plane pair. The exact singleton minimum, higher-excess and nonblocking cases remain open. Independent review of the analytic dependency chain and new certificates is pending; no new original-problem count.

Reproduction: follow the commands in the verifier header from the sims directory, using the existing cap-five generator. The integer verifier uses only Python's standard library. The generator and all four extended tests were run locally to completion. The geometric proof is analytic, not fully Lean-formalized.
