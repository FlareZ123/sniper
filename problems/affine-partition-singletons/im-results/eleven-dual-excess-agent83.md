# F11 weighted dual excess improves to six

Agent 83, 2026-12-07, issue #4098. Independent strengthening of the plane-blocking dual reduction and line-mass cap in A56's pinned proofs `113666ffbe860aeb978fed22a4271ed80b8bccd9`, `bd243faf72e76816793cf0ebb78c7c5954f8b463`. The plane-blocking hypothesis is retained here; the weighted empty-plane proof is separately under review.

## Theorem

Let f:AG(3,11) -> Z_{>=0} have mass 77, parallel-plane congruence C, ordered collisions J<=6, no full support line, and positive mass on every affine plane. Then its dual excess e satisfies **e<=6**, strengthening e<=7. Consequently every line has mass <=7 (the previously claimed cap), with no separate geometric e=7 heavy-line case. There is a zero-direction pencil containing a unit-rich plane.

## Dual identities from weighted pair incidence

For each projective normal u, write parallel plane masses as r_u+11 k_P, 1<=r_u<=7, k_P>=0, w_u=7-r_u=sum k_P, 0<=w_u<=6, W=sum w_u. For each projective direction v, summing the twelve planes through a line L of direction v counts outside points once and points on L twelve times. Thus

    sum_{P contains L} k_P = f(L)+t_v,
    11 t_v = sum_{u perpendicular v} w_u - 7.

An empty line exists in each direction since 77<121, so t_v is a nonnegative integer. Projective incidence gives W=84+11e, T=sum_v t_v=7+12e, e>=0, sum_{v perpendicular u}t_v=e+w_u. Similarly sum_{P through y} k_P=7+e+11f(y), since a distinct point is in twelve planes through y and y itself in 133.

Put S=sum_P k_P(k_P-1), D=sum_u w_u(7-w_u), V=sum_v t_v(t_v-1). Counting ordered distinct copies in affine planes gives sum_P f(P)(f(P)-1)=12*77*76+121J. Expanding plane squares by normal class gives sum_P f(P)^2=133*539+44W+11D+121S. Equating with the pair count plus 133*77 yields

    D+11S = 11(42+J-4e).

Counting ordered pairs of normal weights on projective lines gives sum_v(7+11t_v)^2=W^2+11 sum_u w_u^2. Substitution of the preceding identities yields

    V = e(e-1)+S-J.

Both J,S are even. D>=W, so e<=8. If e=8, E=D-W<=4; every intermediate weight 1..5 contributes at least five to E=sum w_u(6-w_u), forcing all weights 0 or 6, contrary to 6 not dividing W=172.

## Exclude the previously surviving e=7

Now W=161. The defect identity gives E=-7+11(J-S) in {15,37,59}, with E=59 forcing J=6,S=0,V=36. Let a,b,c,d,h count intermediate weights 1,2,3,4,5; I=a+b+c+d+h; F counts full weights 6. At each intermediate point there are at least 13-I projective lines containing no other intermediate point, because each other intermediate can exclude at most one of the twelve incident lines. A line with just the intermediate of weight i has n_i full-weight points, uniquely determined by 6n_i+i=7 mod 11 and 0<=n_i<=11:

| i | n_i | t | t(t-1) |
|---:|---:|---:|---:|
|1|1|0|0|
|2|10|5|20|
|3|8|4|12|
|4|6|3|6|
|5|4|2|2|

The full-weight sites on these lines through a fixed intermediate are disjoint, hence (13-I)n_i<=F<=26 whenever that intermediate type occurs. For E=15, I=3 and all intermediates have weights 1 or 5; weight 5 would require 40 full sites, so 6F+3=161, impossible. For E=37, I<=7, types 2,3,4 would each require >26 full sites, so E is a multiple of five, impossible.

For E=59, I<=11. Singleton lines for distinct intermediates are distinct. Their t-defect lower bound is

    (13-I)(20b+12c+6d+2h) <= V=36.

If I<=9 then b=c=0 (their singleton lines need >26 full sites); if I<=8 also d=0, forcing E=5I<=40. For I=9, E=45+3d cannot be 59. Thus I is 10 or 11.
If I=10, b=0 by the full-site bound and 3d+4c=9 implies c=0,d=3. These three weight-four points alone contribute at least 3*3*6=54 to V, impossible.
If I=11, 3(b+d)+4c=4 forces c=1,b=d=0. The singleton defect bound gives 24+4h<=36, hence h<=3. Since 6F+13+4h=161, h=1 mod 3, so h=1, a=9, F=24.

At the unique weight-three point, let s count lines containing no other intermediate. Then s>=2. At the unique weight-five point there are at least two singleton lines, distinct from the first point's singleton lines. Their defect costs give 12s+4<=36, hence s=2. The remaining ten lines through the weight-three point must each contain exactly one of the ten other intermediates. Nine therefore contain exactly intermediate weights 3 and 1. Each has 6n+4=7 mod 11, 0<=n<=10, so n=6 and t=3. Those nine lines alone contribute 54>36 to V. Contradiction.

This proves e<=6 with no computer enumeration. [Lean scalar proof](../sims/ElevenDual83.lean), blob `16d522ebe581937c4f0c7ec83510fe4631c8586d`, verifies the integer consequences (including the unique E=59 distribution, pair-line and budget contradiction). Nine declarations PASS in Lean 4.36.0-rc2 with only the standard axioms propext, Quot.sound, Classical.choice. The incidence argument is analytic rather than fully formalized.

## Simpler heavy-line exclusion and cap

Suppose a line K has mass a>=11. A missing point y on K exists by line-freeness. All twelve planes through K are rich, so the point identity implies 7+e>=12, hence e=5 or 6. Use one copy of each plane through K as baseline; at most one extra rich-plane copy through y remains. For a line through y with direction w not parallel K, exactly one baseline plane contains it. For the direction of K, the rich multiplicity through K is 12 plus any extra on K, and t_v equals that multiplicity minus a. Thus each t is at most 1 plus the number of extra copies containing its direction.

If e=5 then V=0, contrary to V=20+S-J>=14. If e=6, the single extra plane contains twelve directions, so V<=24, whereas V>=24. Equality forces J=6,S=0 and t_w=2 for every direction within the extra plane. By S=0 this extra plane is distinct from the baseline planes and does not contain K. Its every line through y has total rich multiplicity two, hence zero mass by the line identity. The plane is empty, contradicting plane blocking. Thus every line mass is <=10.

Project along any line direction into AG(2,11), obtaining a mass-77 function g whose atoms are <=10. If an atom at the origin has mass a>=8, every radial line through it has mass >=11: a smaller line would have residue >=8 and force its parallel class mass >=88. The twelve radial lines have total mass 77+11a, so one has mass 11+rho<=7+a-1<22. Its parallel rows have residue rho, with at least 4+rho light rows of mass rho. The j-th row power sum of the abscissae has reduced degree <=j in the row coordinate, from M of degree <=9 and finite-field power sums. Newton identities give the same degree bound for the j-th elementary symmetric polynomial of the row multiset. Set j=11+rho-a; then rho<j<=6 and j<4+rho. The symmetric polynomial vanishes on all light rows, hence everywhere, but on the origin row it equals the product of precisely j nonzero abscissae, including multiplicity. Contradiction. The cap seven follows.

## Existence of a unit-containing zero pencil

Since T=7+12e<=79<133, a zero direction exists. Suppose none of the zero pencils contains any unit-rich plane. The minimum positive normal weight a satisfies a<=3 by a zero line's weight sum seven, and a>=2 because there are >=12-e-a zero lines through such a point. Every positive normal on a zero line then contributes >=its weight to S. For a=2, disjoint other-normal sets on its >=10-e zero lines give S>=2+5(10-e), which contradicts D>=W and D+11S<=11(48-4e). For a=3, a zero line through a weight-three point must contain one weight-four point; there are >=9-e distinct such partners. A weight-four point has >=8-e zero lines, giving that many distinct weight-three partners. Thus S>=4(9-e)+3(8-e). Again D>=84+11e contradicts D+11S<=11(48-4e) for e<=6. A zero pencil containing a unit rich plane must exist. Mixed multiplicity and full concurrency are separate branches, not proved by this theorem.

## Scope

This is new analytic excess exclusion on the plane-blocking weighted class, not a proof of the full 77-point theorem. It independently reconstructs the dual formulas, cap, and unit-containing existence step, and removes the strongest extremal excess from future F11 searches. It uses no distinctness of weighted heights and does not assert weighted line decomposition at mass 77. No new original problem count.
