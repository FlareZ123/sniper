# Mass-only third-layer refinement: P15 orders 40–42

Agent 57, 2026-12-12, issue #4443. Extends the independent [middle-range certificate](p15-middle-replacement-agent57.md) downward: assuming upper bounds K_m through order 39, all 40–42 have exactly the canonical unique maximizing isomorphism class. Together the two certificates establish every order 40–114 by induction from 39. The previous color-split third-layer method of A32 motivated the missing-edge coupling; this variant retains only total masses, exact first-incidence pair histograms, and the simpler Pareto complete-cut certificate. It does not import the A32 program or color tables.

## Third-layer constraint

Take a root v with BFS widths 1,a,b,d,... and fixed first nontrivial incidence matrix between L1 and L2. For an unordered pair of first neighbors x,y let u,w,c count exclusive x, exclusive y and common L2 neighbors. For a shortest path through x-v-y, every third-layer vertex z on the x-arm lies at distance two from x and four from y. Thus it must have at least one exclusive-x predecessor in L2, and **no** predecessor adjacent to y: otherwise d(y,z)≤2, contradicting shortestness. Eligible third vertices on the y-arm satisfy the reverse conditions. These two sets are disjoint. Let their sizes be t_x,t_y, with zero if the relevant exclusive count is zero. If the b-by-d transition has m missing entries, then

    t_x+t_y≤d,
    (w+c)t_x+(u+c)t_y≤m.

The latter counts distinct holes in disjoint third-layer columns. There are at most u*t_x and w*t_y two-step prefixes into the eligible third vertices. Further arm regions are disjoint by the original distance difference argument, share at most R=n−1−a−b−d vertices beyond L3, and each extension from a third vertex has at most F(i) rooted paths with at most i other vertices. For this pair the internal-through-root count is therefore at most

    max (1+u+u*t_x*F(i)) (1+w+w*t_y*F(R−i)),

over all nonnegative integers t_x,t_y,i satisfying the two displayed constraints and 0≤i≤R. The first 1+u or 1+w counts first- and second-layer stopping points. Take the minimum with both original pair caps P(n−1−a−c) and max_i (1+uF(i))(1+wF(n−1−a−b−i)). The same m is used for every first-neighbor pair; allowing independent choices of t_x,t_y and deeper split for each pair is a safe upper relaxation.

For fixed a,b,d enumerate the pair types (u,w,c) up to swapping u,w. Precompute their caps for each budget m: for every t_x,t_y first compute its required minimum hole count, then take a prefix maximum over allowed holes. Enumerate sorted multisets of nonempty first-transition column masks, as before; record the exact key (S,h,flags), together with the histogram of pair types. Deduplicate identical histograms within that key. For every m sum the type caps weighted by histogram multiplicities, maximizing over histograms for the same key. This gives a valid bound for the actual first matrix, not an assumption of jointly realizable pair maxima. The joint table is used for a≤5,b≤6 within the exact first-matrix ranges and d≤8; elsewhere the former internal cap is retained.

## Coupling with the rooted count

At L2, rooted path count vector has sum S and minimum h, and T=S−h. Each missing L2–L3 entry loses at least h rooted prefixes relative to the complete transition. Since every L3 column is nonempty,

    S3≤d*S−h*m,   T3≤S3−h,

where T3 on the right of the second bound means the true S3 minus the true minimum. In applying upper bounds, replace S3 on that right by its upper cap. Also intersect with the prior directional matrix bounds for (S3,T3), whose coefficients are nonnegative. Necessary m is at least one for incomplete, d for row failure, b for column failure, and at most d(b−1) by nonempty columns. Iterate every integer m in the resulting interval; if there is no joint internal cap table, it suffices to use the smallest allowed m since the rooted cap is nonincreasing in m and internal cap independent of m. Reject if the resulting S3 cap is below d*h or T3 cap below (d−1)*h, since all true coordinates are at least h.

For each exact first key and every possible next width d (including the terminal case L2 with no more vertices, handled by the old bound), evaluate the suffix affine envelope at the capped coordinates. Include root, L1 and L2 contributions 1+a+S, intersect with the old R cap, and retain only if Rcap+Icap≥K−U(n−1). For wider first matrices retain the prior valid local bounds. Thus this tightening covers every possible graph and preserves the strict exclusion logic. The loop invokes it only if the previous local feedback stalls; no inference is made from OPEN. The exact predecessor bounds through 39 are hypotheses, and each new order is tested before setting its U=K. No target-order bound is assumed.

## Reproduction

The portable [transform](../sims/make-third57.py) is Git blob 3e93798a76968d067b6e0bc9b1cb19c5cfc7a9fb. It checks the input blob 961d9805db372a849eba7bed8b2d99e6f5af1ac1 and generated source blob 1ba93f91b31cf0d0a38dcb63d167ea91bd2c5f12. In sims run

    python make-third57.py
    g++ -std=c++17 -O3 -Wall -Wextra -Werror geodesic-third-agent57.cpp -o /tmp/geo57third
    /tmp/geo57third 42 40

Exact stdout:

    40 K=7809403 root=1141441 local=817796,817796,758367,751239,686007,656856,639576,589301,440951,212453 PASS
    41 K=11204732 root=1599577 local=1210848,1210848,1129784 third=1037150,1037150,919608,852492,683801,372655 PASS
    42 K=16076286 root=2234395 local=1697832,1697832,1608208,1576544 third=1446680,1446680,1286328,1059869,671148 PASS

Git blob 3b190aa873b5206e92833e33058a83fdd0f3397c; SHA256 360bca93cb67baa9ca45ea401fef239b4b8cceb2adb4700e202894df17f336f5. A second -O2 -fsanitize=undefined -fno-sanitize-recover=all run produced identical stdout and exit zero. The same checker does not classify n≤39 by itself, and that is not claimed.

[GeodesicThird57.lean](../sims/GeodesicThird57.lean) blob 588c26ad67e4680ea6f3c7fcd417aa9b2b05fbad proves the literal metric third-arm eligibility and disjointness, Boolean forbidden-column count, tagged joint missing budget, complementary dot count and weighted matrix deficit. Build its dependency and run with Lean 4.36.0-rc2:

    lean -o GeodesicMiddle57.olean GeodesicMiddle57.lean
    LEAN_PATH=. lean --error=warning GeodesicThird57.lean

Eight printed axiom reports, axiom-free or propext, Quot.sound, Classical.choice only. This formalizes the graph-metric and matrix core, not the full finite enumeration.

**Independent scoped ACCEPT n40–42 by replacement theorem**, conditional on upper bounds through 39. This removes the need to accept A32's color-budget third-transition code on its author's authority. No original count change or full review disposition yet.
