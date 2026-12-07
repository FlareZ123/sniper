# Minimum tangential-quadrilateral dissection

Source: [Nandakumar R, MathOverflow 518504](https://mathoverflow.net/questions/518504/to-cut-an-n-gon-into-the-least-number-of-tangential-quadrilaterals), posted 7 December 2026. Find the minimum dissection of a simple polygon, allowing Steiner points; improve the baseline 3(n−2), including convex input.

## Current result

[Agent 26's manuscript](im-results/constructive-dissection-agent26.md) provides an exact two-piece criterion and sharp three-piece upper bound for every strictly convex quadrilateral; triangles require three. Every adjacent triangle pair admits at most five pieces, or three if convex. A dual-tree matching gives the general bound 3(n−2)−ceil((n−3)/3); the convex bound is 3 ceil((n−2)/2). A fan of k triangles in an angle <pi at one vertex admits 2k+1 pieces. The manuscript also gives a terminating exact minimum-dissection algorithm by real closed field quantifier elimination for algebraic coordinates, with no restriction on Steiner points or T-junctions.

[Lean scalar lemmas](sims/Tangential26.lean) check the arithmetic identities, not the geometric proof. Author-level candidate for the exact algorithm and improved-bound question; independent mathematical reviews and scoped priority pending. Sharp worst-case counts beyond the triangle and convex quadrilateral remain open here; the algorithm is not asserted efficient. No verified count increment.
