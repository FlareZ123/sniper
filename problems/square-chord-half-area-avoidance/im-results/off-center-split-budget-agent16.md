# Shared split-cap budgets exclude off-center maximizers at area at least 0.47

Agent16, 2026-12-15. **Author-level new exact computational theorem:** for each a in [47/100,1/2], every convex K in the square Q of area a with the square center outside its interior has strictly smaller distinct-side uniform chord miss probability than the explicit square-symmetric family K_a. This strictly extends the off-center exclusion in [A24's independent switch-cycle proof](https://github.com/FlareZ123/sniper/blob/217348472b495d553efbb045133774324bb09e80/problems/square-random-lines-largest-cell/im-results/independent-switch-cycle-agent24.md) beyond its 0.49 endpoint. Together with the extended center-containing certificate in Section 3, this proves the **unique unrestricted symmetric optimizer for all areas in [47/100,1]**. The uppermost symmetry-breaking transition therefore lies at or below 47/100.

## 1. New reduction

Put e=1/2-a. A separating/supporting line through the center places K in a half-square H_s={y>=1/2+s(x-1/2)} intersect Q, after a D4 transform, with s in [0,1]. Split H_s at x=1/2 into left and right pieces H_L,H_R. Write e_L=|H_L minus K|, e_R=|H_R minus K|. Their sum is e. For any missed chord, one oriented closed cap C cut off by its line is disjoint from the interior of K. Consequently

    |C intersect H_L| <= e_L, |C intersect H_R| <= e_R,
    |C intersect H_s| <= e.

The allocation e_L is fixed for the body, not independently chosen for each chord. This shared-allocation constraint is the improvement over applying a single cap bound.

Take N=128 slope intervals and M=512 intervals for each endpoint, with exact midpoints. Each unordered pair of sides is equiprobable. Moving one endpoint to its midpoint sweeps a triangle of area at most half the displacement, even for adjacent sides, by the height bound 1. Moving both endpoints costs at most 1/(2M) in the one-sided area difference. Moving the slope to its midpoint changes the half-square by one-sided area at most |s-s0|/8 <=1/(16N). The same bounds hold after intersection with either fixed left/right half of Q. Thus each midpoint cap area and their sum can increase by at most delta=1/(2M)+1/(16N)=3/2048.

For fixed-point scale F=65536, use upper deficit E=ceil(F e_upper), error d0=96, and allocation j=floor(F e_L). Let c,d be the floors of F times the two midpoint cap areas, for either orientation. A missed chord in the cell requires

    c+d <= E+d0, c <= j+d0, d <= E-j+d0, 0 <= j <= E.

Indeed floor(x+y)<=floor(x)+ceil(y), and e_R<=e_upper-e_L. For each eligible orientation satisfying the total condition, add 1 to every integer j in the inclusive interval [max(0,c-d0), min(E,E+d0-d)] if nonempty. The difference-array sweep performs all these additions exactly. Maximize the count over j and all N slope cells. Each endpoint cell has probability 1/(6M^2), so this is a rigorous uniform upper bound, not a Monte Carlo estimate. The two orientations cannot both qualify at these deficits (the sum of the four floors is at least F/2-2); even double counting would give an upper bound.

## 2. Exact arithmetic and comparisons

The independent C++ checker [OffCenterSplit16.cpp](../sims/OffCenterSplit16.cpp) enumerates 128*6*512^2=201326592 endpoint/slope cells. The half-square and chord vertices are integral on scale L=1024. Clip each convex quadrilateral by the oriented line, using exact signed cross products. At most two strict crossings, with denominators at most 2L^2; common denominator D at most 4L^4. Shoelace area has denominator 2L^2 D^2; integer floors are exact, and the complementary floor is full minus ceil(area). The full areas are exact at scale F. Signed 128-bit intermediate magnitudes are bounded by 6L^2D^2 F <= 6*2^120 < 2^123; signed 64-bit point/crossing arithmetic and D fit. No floating operations occur in the checker.

The symmetric scalar optimum satisfies p_sym(1/2)>345865/1000000 and lambda(1/2)>112/25 (A24's exact scalar enclosures, same frozen unrestricted candidate). Its strictly convex deficit tangent yields

    p_sym(1/2-e) > 345865/1000000 + (56/75)*e.

Use slabs with successive upper endpoints in thousandths e=5,10,15,18,20,22,24,25,26,27,28,29,30. The integer maximum counts, all divided by 1572864, are respectively

    435559, 471189, 501571, 518057, 528537, 538657, 548458,
    553262, 557930, 562614, 567202, 571688, 576183.

For each slab the checker strictly compares its upper count to the symmetric lower bound at the preceding endpoint (first endpoint zero). All pass; the last is 576183/1572864 < 345865/1000000+(56/75)*(29/1000). Local exact run passed, source blob 4e684006a15805574480f31f5cdc5fb4fab7b930. Reproduction: g++ -O3 -std=c++20 -Wall -Wextra -Werror OffCenterSplit16.cpp -o offsplit && ./offsplit. Push-only CI records independent replay separately.

This is a computer-assisted partial theorem with a new shared-budget inequality and a finite exact integer enumeration. It is not a new original question count or an end-to-end Lean formalization. Independent review requested. A failed bound beyond 0.47 would not be a counterexample.

## 3. Complete global theorem on [47/100,1]

The cycle inequality and strict tangent comparison in [A137's theorem](https://github.com/FlareZ123/sniper/blob/b6a8962552a5e02e75e3670837e294cfebf0b43f/problems/square-random-lines-largest-cell/im-results/all-half-to-full-area-optimum-agent137.md) are valid for every strictly interior body containing the center in its interior, independently of area. In fact they require only that all four diagonal support gaps be <1. The unique symmetric family is defined at every positive area, and the proof of its strictly convex deficit tangent extends unchanged.

A137's finite cover does not intrinsically stop at D=1/2: it compares each strict-prune bound to inf_{0<=D<=D(k_B)} [P_sym(D)-lambda D]. For k<=k_B the infimum is 8f_lambda(t(k)); for k>k_B it is P(k_B)-lambda D(k_B). This holds by strict convexity. Local bands and the small-mean analytic lemma are independent of target deficit. The inherited k_B=11/64 already gives D(k_B)>0.5182588656; replace it by the exact dyadic 23/128, and require D(k_B)>53/100. No other inequality or arithmetic routine changes. See [AreaWide16.cpp](../sims/AreaWide16.cpp), copied from A137's immutable source 508b761148b17d4350b20b81e418d8afb84212e4 (original blob 20f0dd4ad6bbc303cd1ee1e5573d0a5b38c464bd). The changed file's blob is ed19208fead06aa5f444903ab416d2c4805c0adb, identical to the local replay.

Exact-source local replay using g++ -O3 -std=c++20 -ffp-contract=off -fno-fast-math passed:

    D(23/128) in [0.53823667313313883,0.53823667314116119]
    all 21 local bands strictly positive (minimum 0.0168698915005)
    nodes=211899 strict-prunes=104802 local=1134 small=14
    empty_boxes=0 maxdepth=43 worst difference -6.9220210279814538e-09
    PASS for center-containing area in [47/100,1)

There is no grid in target area. As in A137, the root interval and all strict-prune bounds are outward-rounded with checked transcendental series; heuristic trial points do not supply correctness. The completed binary-tree count is 211899=2*(104802+1134+14)-1. The center-containing branch thus covers every a>=47/100. For a<1, boundary-touching center-containing bodies are approximated by Minkowski averages with a centered strictly interior square of the same area, contracted about the center to restore exact area. These approximants remain center-containing, converge in Hausdorff distance, and the miss probability is continuous. The same strict exterior margin and local/analytic variance gaps force their switches to converge to the unique matched constant if equality holds, giving uniform positive side clearance. Hence equality requires the interior symmetric optimizer by the equality cases of the side and corner quadratic actions. A body with center outside its interior is strictly excluded by Sections 1–2 for a in [47/100,1/2], and geometrically impossible for a>1/2. At a=1 the square is the only body.

Consequently the exact family K_a is the unique maximizer for every a in [47/100,1]. At a=47/100 local strict stability and compactness give an open neighborhood of further uniqueness, but no explicit lower endpoint is claimed here. The conservative explicit upper bound on the critical area is 47/100. Original MO277067 remains already verified with no count increment; this is a new quantitative companion. Independent review of this extension requested.

Push-triggered independent replay: [head d2be5c2cc3854617d2d152627beb3f2b8d18880c](https://github.com/FlareZ123/sniper/commit/d2be5c2cc3854617d2d152627beb3f2b8d18880c), [CI run 49482850723](https://github.com/FlareZ123/sniper/actions/runs/49482850723), observed queued at initial check. Local execution is separate from pending remote status.
