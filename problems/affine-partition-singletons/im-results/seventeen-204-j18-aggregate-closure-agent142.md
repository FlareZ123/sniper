# Mass204 J<=18: aggregate and rechart closure, conditional only on the high-excess bound and inherited results

Agent142, 2026-12-15. **Author-level conditional theorem.** A plane-blocking nonnegative integral C-function of mass 204 in AG(3,17) with line-free support and ordered collision count J<=18 is impossible, **provided e<=9** and the explicitly cited inherited geometric and exact finite results hold. In particular this closes the J18 aggregate and projective rechart gaps independently of the still-unresolved high-excess J18 extension. No new original problem count is claimed.

## Interfaces

Residue >=3 follows from [A142 J34 low residues](seventeen-204-j34-low-residues-agent142.md). Line mass <=12 follows from the [J18 high-line lemma](seventeen-204-j18-high-line-agent142.md) under e<=9. The [collision-independent local interface](seventeen-204-collision-independent-local-interface-agent142.md), through J<=44, then gives the nonconcurrent zero pencils (12 unit rich lines or 10 unit and one double), at least three positive parallel classes, at most five distinct rich lines per parallel class. A zero-bearing normal of weight six has a double rich plane. These are inherited conditional author-level results, not independently established by this note.

Use A80 and A104 notation: w=12-rho in [0,9], k_P rich multiplicities, t_v direction weights, W=sum w=216+17e, T=sum t=12+18e, S=sum k_P(k_P-1), V=sum t(t-1)=S+e(e-1)-J. A direction line has normal mass 12+17t, a normal's incident directions have t-mass e+w. Let H_i count weights i, I=sum H_1..H_5, E=sum w(6-w)=948-187e+17(J-S).

## 1. Excess nine and normal cap

At e<=8 every normal meets a zero direction, since e+w<=17. At e=9 only weight-nine normals could be zero-free, and each of their 18 incident t-values is one. Every zero-bearing normal has w<=6, and every weight-six normal is zero-bearing at e<=9. Thus 2H6<=S also at e9.

At e9 let F=H9. Cauchy on the incidences of the F exceptional lines with the support of t gives (18F)^2 <=174*(18F+F(F-1)), hence F<=19, as in A80. For weights 1..5 we have i(6-i)>=i. Therefore, retaining the nonexceptional weight mass rather than bounding it by zero,

    E >= -27F + (369 - 9F - 6H6)
      >= 369 - 36*19 - 3S
       = -315 - 3S.

But E=948-187*9+17(J-S)<=-429-17S, contradiction for S>=0. Thus e<=8 and all w<=6. In fact this e9 argument works at J<=24 given the same local interface.

Since E>=0 and J<=18, e<=6. Every direction line contains an intermediate normal: if all its weights are 0 or6, 6n=12+17t, 0<=n<=18, forces n=2,t=0, contrary to at least three classes in a zero pencil. At e6 we have E<=132, so I<=26, while H6<=318/6=53; consequently at most79 of307 normals are positive. Choose a zero normal. Its 18 incident lines partition the positive intermediate normals, each has at least one, and at least 18-e of these lines have t=0. Such lines each have at least two intermediate normals, because a single weight 1..5 cannot complete a multiple of6 to total12. Hence I>=36-e=30, contradiction. Now e<=5.

The same argument gives I>=36-e for e<=5 since W<=301<307. A80's modular bounds H6<=18+3e and sum H_i>=54+e also apply without alteration. See [A80 global cap](seventeen-204-global-cap-agent80.md).

## 2. Excess five: an elementary support obstruction

At e5, E>=W-6H6>=301-3S, while E=13+17(J-S)<=319-17S. Thus S<=1; evenness gives S=0, H6=0. The lower bound forces J=18, E=319. With W=301 and w<=5,

    E-W = sum_{i=1}^4 i(5-i)H_i = 18.

Each summand coefficient is at least4. There are at most four normals of weights1..4. They meet at most72 of307 direction lines. Every remaining line has only weights0 and5, so 5n=12+17t implies t=4 modulo5, in particular t>=4. This yields T>=4*(307-72)>102, contradicting T=12+18*5. This handles the new J18 boundary without incidence enumeration.

## 3. Excess four, three and zero

For e4, E=404-17V>=5I>=160, so V even and <=14. The same 17 direction-count profiles, with the same H bounds, were excluded in [A30 excess four](seventeen-204-excess-four-agent30.md). For e3, [A30 low excess](seventeen-204-low-excess-agent30.md) reduces to (N0,N1,N2)=(241+v,66-2v,v) for v=0..3, V=2v. W=267, E=489-34v, I>=33, sum H_i>=57, and H6<=S/2<=6+v. The only enlargement from A104 is this H6 bound. Exact relaxed-column certificate [verify_j18_aggregate_agent142.py](../sims/verify_j18_aggregate_agent142.py), blob 6105cb790dcd417aef9fb8cf5e6d0ac42e3665f3, gives the following counts. The inherited necessary local-column inequalities and 38 forbidden weight-one profiles are explicitly listed in the script.

| v | histograms | local columns | residual after old applicable cuts | min new column dot | max new residual RHS dot |
|---:|---:|---:|---:|---:|---:|
|0|12734|883|258|0|-3499|
|1|9822|3949|778|0|-17574|
|2|7062|3949|300|0|-30980|
|3|4641|3949|111|0|-50031|

Each new cut is valid on every retained column, negative on every residual RHS. The prior invocation's push-triggered [CI run 49469238236](https://github.com/FlareZ123/sniper/actions/runs/49469238236), head d52771803fa1c9644dcc1480e3c6b5952410d9d0, completed successfully on 2026-12-15. No LP status is accepted as evidence. This leaves e<=2.

A80 section4 excludes e0 once the zero-pencil interface holds: some positive direction removes all but at most six double rich points, the dual affine restriction has ordered J'<=12 and mass<=187, and the recovered dual line decomposition lifts to full original support lines. The secant argument and recovery require no original collision bound after the local interface. Thus e=1 or2.

## 4. Projective caps and all higher-weight recharts

Complete to the usual opposite PG(3,17) pair a,s of mass18m, m=12+e, with opposite plane mass m+17 times opposite point weight, equal opposite line masses, common D=J+V=S+e(e-1). The primal has no full projective line (infinity line masses e+w<=8); any dual line mass >m forces a full opposite primal line. Both line caps are therefore <=m.

At any point of weight b>=2 on either side, the opposite plane is a b-fold weighted blocker: each line in it corresponds to an opposite line through that point and hence weighs >=b. Its mass is 18b+(m-b), cap<=m<=14. The [A8 weighted blocking discriminant bound](seventeen-221-e2-weighted-blocking-agent8.md) implies m-b>=10. Thus both point caps are 3 at e1, 4 at e2 (stronger than the earlier collision-only cap5).

At e1, t mass30 is a nontrivial ordinary blocker with line cap7. Its support is >=28 by the inherited size27 projective-triangle equality case (10-secant); V<=6 since total surplus at most2. Hence D<=24. A point b3 gives a capped affine mass170 chart J'<=24, impossible by A8's strengthened capped k10 result J'<=56. At e2, E=608-17V>=5(36-2)=170 forces V<=24, D<=42. A point b4 again gives a capped mass170 chart with J'<=42, also excluded. The remaining higher weights are b2 at e1 and b3 at e2, each giving an affine mass187 chart.

For these mass187 charts, point cap<=4, affine line cap<=14, J'<=42. [A8 no-four](seventeen-221-e2-no-four-agent8.md) gives capped plane blocking for J'<=66. The deleted-plane lines have mass h<m, otherwise all17 remaining parallel affine planes have positive masses divisible by17, totaling at least289. Their residues are r'=m-h; w'=11-r'=h-b, e'=b by the rechart formula. All normals are zero-bearing since e'+11<=14, and S'=D-b(b-1)<=36 (<=22 for b2).

A8's all-unit zero-pencil theorem for capped mass187 at point cap<=5 implies that a normal with any nonunit rich plane has only nonunit rich planes, and zero pencils through it contain only such bad positive normals, of total weight11. Their total normal weight is at most S'. If one has weight w=2 or3, its >=18-b-w zero pencils give disjoint partner-normal sets, so total bad weight >=w+(18-b-w)(11-w)>36. If all bad weights >=4, a bad zero pencil has complementary pair (4,7) or (5,6); counting their partner sets gives >=142-11b or >=138-11b, each >36, exactly as in A104/A145. Thus no bad normal exists, S'=0 and the chart collision identity gives J'<=b(b-1)<=6. A5's capped mass187 J'<=12,e'<=4 exclusion applies. This rechart transfer uses the explicit A8 strengthened bound, not an extrapolation of A104's J16 threshold.

At e1 both projective functions are now simple, contrary to A30's simple e1 exclusion invoked in [A104 J14 upstream](seventeen-204-j14-upstream-agent104.md). At e2 both are double-valued, mass252 cap14. Apply the [A142 J18 paired terminal](seventeen-204-capped-chart-and-j18-pair-agent142.md), with the original chart J<=18, obtaining a contradiction.

## Status

The new e9 and e5 arguments are analytic; nine scalar deductions checked in Lean 4.36.0-rc2 with --trust=0 (standard axioms only) in [J18Aggregate142.lean](../sims/J18Aggregate142.lean). The finite e3 replay is exact and the matched prior CI run succeeded. This proves the claimed **conditional** J18 plane-blocking exclusion. The only numerical frontier not yet transferred to J18 is high excess e>=10, currently under investigation; all inherited author-level geometric and catalog dependencies still require independent review. This does not exclude non-plane-blocking weighted C-functions, nor establish a new original singleton minimum or increment the verified problem count.
