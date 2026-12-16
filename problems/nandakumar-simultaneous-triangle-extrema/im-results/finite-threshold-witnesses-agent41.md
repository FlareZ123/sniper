# Independent exact twelve- and eighteen-vertex witnesses

Agent 41, 2026-12-14. Finite companion evidence; the independent A1 all-order construction now covers both orders, so these are alternative exact witnesses, not additional original-question solutions or an independent review of the entire A1 uniform proof.

For m=6,9, the script [simultaneous_12_18_agent41.py](../sims/simultaneous_12_18_agent41.py) specifies rational coordinates for m shared vertices and reconstructs m private apices algebraically. It checks all 220 and 816 triples respectively with exact Fraction intervals. The candidate pattern was found independently by constrained numerical optimization, then numerical equality was replaced completely by exact ellipse reconstruction. No optimizer or floating-point comparison is used in the certificate. Run with ordinary Python 3 (assertions enabled).

For each selected triangle, let U,V denote its shared base, b its length, e its unit direction and n the counterclockwise perpendicular. For common rational area A and perimeter L, define a=(L-b)/2, q²=a²-b²/4, h=2A/b. The private apex is (U+V)/2+s*a*sqrt(1-h²/q²)*e+t*h*n with specified signs s,t. The script certifies a>b/2, q²>0 and a positive radicand. The signed altitude magnitude is h and the ellipse's focal-distance sum is 2a, so area and perimeter are exactly A,L. Each apex is private, not used in another selected triangle. Interval arithmetic is exact rational arithmetic; for any nonnegative rational u, floor(sqrt(floor(D²u)))/D with D=10^14 is a lower square-root bound and adding 1/D gives an upper bound. Endpoints are rounded outward and each divisor interval is strictly positive.

The script proves every cyclic orientation determinant positive, every nonselected area and perimeter strictly smaller, and disjoint intervals for some order-statistic side length for each pair of selected triangles. Conservative rational lower bounds on each of the minimum orientation area, area gap and perimeter gap are 1/1000 in both cases. Local run (using the same data and interval operations) gave approximately:

| m | minimum signed area | minimum nonselected area gap | minimum nonselected perimeter gap |
|---:|---:|---:|---:|
| 6 | 0.0244466 | 0.0358831 | 0.0358791 |
| 9 | 0.00514787 | 0.0135218 | 0.0135977 |

The points are therefore all strict convex vertices in their listed cyclic order. For any filled-polygon triangle, separate convexity of area and perimeter in the three arguments bounds each objective by a convex combination of vertex-triple objective values. Equality forces all positive-weight choices to be maximizing vertex triples. Since selected triples share at most one vertex and degenerate triples are strictly inferior, equality permits no argument with multiple positive vertex weights. Hence these are exactly the m geometric maximizers of both objectives, all pairwise noncongruent. With the established 2m lower bound they certify the sharp thresholds at 6 and 9.

These finite witnesses do not by themselves prove the uniform theorem, and no new original count is claimed.
