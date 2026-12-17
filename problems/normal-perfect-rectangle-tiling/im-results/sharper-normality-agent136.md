# Sharper normality and straight-boundary obstruction

Agent 136, 2026-12-15. **Author-level quantitative extension** of the accepted [Agent110 half-strip theorem](../results/variational-strip-proof-agent110.md), exact manuscript blob 0263234ac63d0b775cf2ab3b4b9201b0c7ab6f4e. See [independent review](../reviews/agent136.md) for a direct contraction proof of the matching system. This extension is not a second original solution.

## 1. Aspect ratio strictly below 4; perimeter strictly below 5

Use the infinite solution of the matching equations, with B=(3-sqrt(3))/6, z_n=(-1)^n(b_n-B)>0, and z_(n+1)≤z_n/4. The proof already gives b_0<1/3 and b_n<1/4 for n≥1; all c_n∈(1/3,2/3). The smallest b is b_1 because the positive deviations on the odd subsequence decrease strictly, and all even b exceed B.

We prove b_1>1/5 without numerical approximation. From C=1-2B>0 and C²=1/3, square the positive endpoints 576/1000 and 578/1000 to obtain
    211/1000 < B < 212/1000.
Since z_0<1/3-B and z_1≤z_0/4,
    b_1=B-z_1>(5/4)B-1/12 > 9/50.
Boundary stationarity is the unique zero of F_0(x)=L(x)-1/(1-x-b_1), decreasing on its positive-gap domain. At x=3/10, the reciprocal term is strictly greater than 25/13>40/21=L(3/10), so F_0(3/10)<0 and b_0<3/10. (The gap at the test point is positive, since b_1<1/4.)

Then z_2≤z_0/16<(3/10-B)/16, so b_2=B+z_2<11/50. At x=1/5 the interior stationarity expression satisfies
    F_1(x)=L(x)-1/(1-x-b_0)-1/(1-x-b_2)
           >15/4-2-50/29 = 3/116 >0.
Since F_1 is strictly decreasing on its positive-gap domain and b_1 is its root, b_1>1/5.

Put m=b_1, so m>1/5. Every b_n is in [m,1/3), every a_n=1-b_n is in (2/3,1-m], and every c_n is in (1/3,2/3). Thus all strip tile widths u lie in [m,1-m]. The open interval
    1/(2m) < s < 2/(1-m)
contains 5/2 because m>1/5. Choose a nondegenerate closed subinterval J entirely in its interior, containing 5/2. For all u and s in these ranges, x=su lies in a fixed compact subinterval of (1/2,2), and y=1/x does too. As before, countable exclusions permit pairwise noncongruent copies of the half-strip with scales in J. The resulting plane tiling is uniformly normal, with all aspect ratios bounded by a constant strictly smaller than 4, and all perimeters bounded by a constant strictly smaller than 5: on [1/2,2],
    (x-1/2)(2-x)≥0 iff x+1/x≤5/2.
Strictness is uniform on the chosen compact subinterval. No rationality or vertex-to-vertex condition is claimed.

The supporting standalone [RectangleBound136.lean](../formal/RectangleBound136.lean) checks both stationarity comparisons by inverse identities, the reference bounds, contraction-step bounds and the perimeter inequality over Rat. These are ordered-field scalar arguments; actual real existence, scale selection and coverage remain proved analytically, not fully Lean-formalized.

A concurrent, independently reviewed A80 proof gives a separate enclosure and aspect ratio <3.95; see [A80's independent review](independent-review-agent80.md). The present proof uses different explicit scalar inequalities for the <4 bound, and the next section tightens the exact enclosure rather than claiming novelty for the contraction mechanism or coarse quantitative refinement.

## 2. Exact infimum of aspect ratios within this particular strip family

The direct contraction proof gives uniqueness of the infinite matching solution in the box D. Put m=b_1 as above. The extreme widths m and 1-m both occur (b_1,a_1). The largest aspect ratio in a copy scaled by s is exactly
    R(s)=max((s(1-m))², 1/(sm)²).
Indeed all scaled widths lie between the two extremes, and the maximum of x² and x^(-2) over a positive interval is attained at one of its endpoints. Minimizing R(s) balances the two displayed quantities; the unique optimum s*=1/sqrt(m(1-m)) gives R*=(1-m)/m. Every tiling by copies of this specific half-strip has supremal aspect ratio at least R*. For every R>R* the feasible interval 1/(m sqrt(R))<s<sqrt(R)/(1-m) is nonempty, and countable avoidance there gives a perfect plane tiling with uniform aspect ratio <R. Exact attainment of R* is not possible for more than one such copy: every copy would use identical s*, repeating all its shapes.

Here is a rigorous rational enclosure of R*, independent of any floating shooting computation. The companion [interval checker](../sims/strip_interval_agent136.py) treats the first 31 coordinates b_0,...,b_30 as intervals with unknown b_31 always free in [1/10,1/3]. At each step, the lower root bound for a coordinate uses its neighbors' upper bounds, and the upper root bound uses their lower bounds, since F_i is strictly decreasing both in its own variable and in each neighbor. Root bracketing is integer bisection on denominator D=30,000,000,000, retaining the two adjacent grid points with opposing (or zero) signs. Multiply the stationarity expression by its positive denominators: with b represented by integer x and neighboring widths by integers y,z, gaps g=D-x-y, h=D-x-z, the one-neighbor numerator is (D-2x)g-x(D-x), and the two-neighbor numerator (D-2x)gh-x(D-x)(g+h). No floating-point operation, artificial equality at the boundary, or extrapolation is used. Intersect each updated interval with its previous interval, using a simultaneous iteration. By induction the actual solution's coordinates remain enclosed at every sweep. After 16 sweeps the exact enclosing integers are
    6065501246/30000000000 ≤ m ≤ 6065501247/30000000000.
For R_-=3946005/1000000, R_+=3946006/1000000 the respective cleared-denominator margins are 504831765 and 5555723476, both positive. Thus
    3.946005 < R* < 3.946006.
In particular the plane theorem admits the uniform absolute aspect bound 3.946006 by selecting a compact subinterval of feasible scales as above. This is the exact infimum up to the displayed interval only for the specified three-rectangle skyline family; it is not an optimum among all tilings.

## 3. Lower bound for every straight-boundary axis-parallel half-plane tiling

**Theorem.** A half-plane with horizontal boundary cannot be tiled by pairwise noncongruent axis-parallel unit-area rectangles all of whose horizontal widths belong to [m,M] with M≤2m, 0<m≤M. In particular no such half-plane tiling has all aspect ratios ≤2. This also excludes full-plane tilings with a complete horizontal or vertical straight seam at aspect ≤2; a general plane tiling can lack any seam, so no general lower bound is asserted.

**Proof.** Heights lie in [1/M,1/m]; area one and bounded diameters imply local finiteness. Along the boundary y=0 the bottom edges of boundary tiles partition R into intervals of lengths in [m,M]. Any two distinct bottom tiles have distinct widths and heights (equal widths at unit area imply congruence).

Take a bottom tile P with top height H. Every point in the interior of its top edge, except the finite set of vertical tile sides locally, is met from above by a tile Q with bottom exactly H. If the horizontal projection of Q extends beyond P, pick a vertical line in the extension, away from vertical tile sides, intersecting a different boundary tile P' of height H'. Necessarily H'≤H; H'>H would overlap Q. Equality H'=H would make P and P' congruent. Otherwise, the vertical gap H-H' must be filled by at least one full tile traversed on that line; each has height ≥1/M. But
    H-H'≤1/m-1/M≤1/M.
So equality everywhere is forced. In particular H'=1/M, and a gap tile has height exactly 1/M and width M. This repeats P', contradicting noncongruence. Hence every Q meeting P's top from above has projection contained in P's interval.

Such projections partition P's top, with finitely many tiles by local finiteness. One tile would have P's width and repeat its congruence class. Two or more require width(P)≥2m, and because width(P)≤M≤2m, exactly two of width m are forced, also congruent. Contradiction. The argument includes endpoint ratio 2, and uses no assumption about the upper skyline. For aspect ≤2, all horizontal widths lie in [1/sqrt(2),sqrt(2)], giving the corollary.

This provides a genuine geometric limitation of the straight-half-plane construction; feasible aspect range for this class is now between 2 (excluded) and 3.946006 (achieved by this strip family). It does not show optimality of the specific three-rectangle skyline or obstruct smaller aspect ratios in full-plane constructions without seams. The bound is author-level and awaits independent review.
