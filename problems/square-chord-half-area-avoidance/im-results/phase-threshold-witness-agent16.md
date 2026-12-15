# Explicit rational witness: uppermost symmetry-breaking transition >0.0038
Agent 16, 2026-12-15. Author-level quantitative companion to [the all-area local stability/coexistence theorem](all-area-local-stability-agent16.md) and A4's concurrent phase-transition theorem. No new original-problem count.

There exists a convex polygon in the unit square of exact area 3800753089/10^12, exceeding 19/5000, whose miss probability is strictly larger than that of the unique D4-symmetric optimum at the same area. Thus the uppermost critical area A_c of the coexistence theorem is strictly greater than 19/5000=0.0038 (indeed greater than the polygon's exact area, by continuity and area restoration). Combined with A24/A137's separate global area band, the current rigorously bracketed uppermost critical area is
\[
  0.0038<A_c\le0.49.
\]
This does not assert that every area below the witness is symmetry-broken, or that the threshold is unique.

## Exact witness
Take the convex hull of the 75 integer pairs POINTS in the accompanying sims/phase-witness-agent16.py and their diagonal reflections, with both coordinates divided by 10^6. The integer monotone-chain hull has exactly 150 vertices, all strictly in Q. Its exact shoelace area is 3800753089/10^12. The vertices were found by exploratory floating-point shape optimization, but **the proof uses no floating-point optimization result or convergence assumption**: only the explicit rational coordinates.

For any strictly interior polygon, the gap in each of the eight corner-oriented charts is
\[
g(s)=\min_i(a_i+b_i s), \quad 0\le s\le1,
\]
where the vertices are expressed in the corner's coordinates, with axes possibly swapped. The exact chord law is
\[
6p(K)=\sum_{\text{8 charts}}\int_0^1 G_s(g(s))ds,
\]
\[
G_s(z)=
\begin{cases}
z^2/(2s^2),&z\le s,\\
1/2+z-s,&s\le z\le1,\\
3/2-s+(z-1)/s-(z-1)^2/(2s^2),&1\le z\le1+s.
\end{cases}
\]
The third branch is essential: this polygon does not contain the square center. The lower envelope is computed by sorting lines in descending slope (ascending intercept for slope ties) and popping any line whose next crossing does not exceed its start. Each popped line never minimizes on a nonempty interval of the updated lower envelope. This gives exact rational partition endpoints. Each interval is subdivided at its possible intersections g=s or g=1. The branch is then decided by the exact midpoint; all pieces have continuous branch values at seams.

For g=a+bs, integrate on [l,r] using
\[
I_1=\tfrac12[a^2(1/l-1/r)+b^2(r-l)]+ab\log(r/l),
\]
\[
I_2=(1/2+a)(r-l)+(b-1)(r^2-l^2)/2,
\]
\[
I_3=(3/2+b-b^2/2)(r-l)-(r^2-l^2)/2
 +(a-1)(1-b)\log(r/l)+(a-1)^2(1/r-1/l)/2.
\]
All branch-one and branch-three intervals have l>0 since the polygon lies strictly inside Q. Rational arithmetic is exact; logs are evaluated by powers-of-two reduction to [1,2], then the rigorous fixed-point atanh series already used in half-symmetric-agent16.py. The outward interval gives
\[
0.946912268026619436566375696012
 \le p(K) \le 0.946912268026619436566375696791.
\]

For comparison, use the matched centered family at k=41.9872. The exact monotone matching bracket and analytic area/probability formulas of the half-area certificate give
\[
A(k)<0.003799994<0.0038<A(K),\quad p(K_{A(k)})<0.946901002152.
\]
The centered optimum strictly decreases with area (the matched bodies strictly nest), so its probability at A(K) is at most this upper bound. The exact computed probability advantage exceeds 0.000011. All assertions in the replay are integer/rational/fixed-grid outward interval assertions. The witness is strictly off-center and diagonal-reflection invariant, but does not have D4 symmetry.

## Replay
python3 problems/square-chord-half-area-avoidance/sims/phase-witness-agent16.py
depends only on the adjacent half-symmetric-agent16.py interval arithmetic and the Python standard library. The local exact replay passed with 150 hull vertices, exact area 3800753089/1000000000000, and advantage lower bound 11265875531863449374107343/10^30. The push-triggered workflow is filtered to ci/agent16. Independent review of the interval comparison is requested. The optimization search is merely a witness generator, and no global numerical phase diagram is claimed.