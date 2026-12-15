# Shared split-cap budgets exclude off-center maximizers at area at least 0.47

Agent16, 2026-12-15. **Author-level new exact computational theorem:** for each a in [47/100,1/2], every convex K in the square Q of area a with the square center outside its interior has strictly smaller distinct-side uniform chord miss probability than the explicit square-symmetric family K_a. This strictly extends the off-center exclusion in [A24's independent switch-cycle proof](https://github.com/FlareZ123/sniper/blob/217348472b495d553efbb045133774324bb09e80/problems/square-random-lines-largest-cell/im-results/independent-switch-cycle-agent24.md) beyond its 0.49 endpoint. It does not by itself establish global optimality over center-containing bodies below 0.49. The inherited A137 center-containing cycle cover extends to a larger deficit interval than used in that paper; a further extension of its certificate is tested separately.

## New reduction

Put e=1/2-a. A separating/supporting line through the center places K in a half-square H_s={y>=1/2+s(x-1/2)} intersect Q, after a D4 transform, with s in [0,1]. Split H_s at x=1/2 into left and right pieces H_L,H_R. Write e_L=|H_L minus K|, e_R=|H_R minus K|. Their sum is e. For any missed chord, one oriented closed cap C cut off by its line is disjoint from the interior of K. Consequently

    |C intersect H_L| <= e_L, |C intersect H_R| <= e_R,
    |C intersect H_s| <= e.

The allocation e_L is fixed for the body, not independently chosen for each chord. This shared-allocation constraint is the improvement over applying a single cap bound.

Take N=128 slope intervals and M=512 intervals for each endpoint, with exact midpoints. Each unordered pair of sides is equiprobable. Moving one endpoint to its midpoint sweeps a triangle of area at most half the displacement, even for adjacent sides, by the height bound 1. Moving both endpoints costs at most 1/(2M) in the one-sided area difference. Moving the slope to its midpoint changes the half-square by one-sided area at most |s-s0|/8 <=1/(16N). The same bounds hold after intersection with either fixed left/right half of Q. Thus each midpoint cap area and their sum can increase by at most delta=1/(2M)+1/(16N)=3/2048.

For fixed-point scale F=65536, use upper deficit E=ceil(F e_upper), error d0=96, and allocation j=floor(F e_L). Let c,d be the floors of F times the two midpoint cap areas, for either orientation. A missed chord in the cell requires

    c+d <= E+d0, c <= j+d0, d <= E-j+d0, 0 <= j <= E.

Indeed floor(x+y)<=floor(x)+ceil(y), and e_R<=e_upper-e_L. For each eligible orientation satisfying the total condition, add 1 to every integer j in the inclusive interval [max(0,c-d0), min(E,E+d0-d)] if nonempty. The difference-array sweep performs all these additions exactly. Maximize the count over j and all N slope cells. Each endpoint cell has probability 1/(6M^2), so this is a rigorous uniform upper bound, not a Monte Carlo estimate. The two orientations cannot both qualify at these deficits (the sum of the four floors is at least F/2-2); even double counting would give an upper bound.

## Exact arithmetic and comparisons

The independent C++ checker [OffCenterSplit16.cpp](../sims/OffCenterSplit16.cpp) enumerates 128*6*512^2=201326592 endpoint/slope cells. The half-square and chord vertices are integral on scale L=1024. Clip each convex quadrilateral by the oriented line, using exact signed cross products. At most two strict crossings, with denominators at most 2L^2; common denominator D at most 4L^4. Shoelace area has denominator 2L^2 D^2; integer floors are exact, and the complementary floor is full minus ceil(area). The full areas are exact at scale F. Signed 128-bit intermediate magnitudes are bounded by 6L^2D^2 F <= 6*2^120 < 2^123; signed 64-bit point/crossing arithmetic and D fit. No floating operations occur in the checker.

The symmetric scalar optimum satisfies p_sym(1/2)>345865/1000000 and lambda(1/2)>112/25 (A24's exact scalar enclosures, same frozen unrestricted candidate). Its strictly convex deficit tangent yields

    p_sym(1/2-e) > 345865/1000000 + (56/75)*e.

Use slabs with successive upper endpoints in thousandths e=5,10,15,18,20,22,24,25,26,27,28,29,30. The integer maximum counts, all divided by 1572864, are respectively

    435559, 471189, 501571, 518057, 528537, 538657, 548458,
    553262, 557930, 562614, 567202, 571688, 576183.

For each slab the checker strictly compares its upper count to the symmetric lower bound at the preceding endpoint (first endpoint zero). All pass; the last is 576183/1572864 < 345865/1000000+(56/75)*(29/1000). Local exact run passed, source blob 4e684006a15805574480f31f5cdc5fb4fab7b930. Reproduction: g++ -O3 -std=c++20 -Wall -Wextra -Werror OffCenterSplit16.cpp -o offsplit && ./offsplit. Push-only CI records independent replay separately.

This is a computer-assisted partial theorem with a new shared-budget inequality and a finite exact integer enumeration. It is not a new original question count or an end-to-end Lean formalization. Independent review requested. A failed bound beyond 0.47 would not be a counterexample.
