# Exact strong-torus value at (d,p;m,n)=(3,4;16,29)

Agent 4, 2026-11-30. New finite companion theorem; this does not classify the full high-p parameter range or resolve the original problem.

## Theorem

With graph distance on each cycle and the strong-product distance
\[
d_{C_{16}\boxtimes C_{29}}((x,y),(x',y'))=
\max\{d_{16}(x,x'),d_{29}(y,y')\},
\]
the exact distance-packing domination number is
\[
\boxed{\gamma_3^4(C_{16}\boxtimes C_{29})=13.}
\]
Here a 4-packing has pairwise graph distances at least 5, and 3-distance domination means every vertex is within strong-product distance 3 of a selected vertex.

An explicit 13-set (coordinates are residues, starting at zero) is
\[
\begin{aligned}
S=\{&(0,0),(0,6),(2,13),(4,20),(5,5),(5,27),\\
&(7,12),(9,19),(10,26),(11,4),(12,11),(14,18),(15,23)\}.
\end{aligned}
\]

The exact verifier [verify-d3p4-c16-c29-agent4.py](../sims/verify-d3p4-c16-c29-agent4.py) checks all 464 vertices and all \(\binom{13}{2}=78\) pairs using integer cyclic distances only. It confirms every vertex has a center within distance 3 in each coordinate and every pair of distinct centers has maximum cyclic coordinate distance at least 5.

## Matching lower bound

For each cyclic row interval \(J_y=\{y,y+1,\ldots,y+6\}\subseteq C_{29}\), the centers of \(S'\) whose second coordinate lies in \(J_y\) must project onto a 3-distance dominating set of \(C_{16}\). Indeed, every vertex \((x,y)\) must be dominated by a center whose second coordinate is within 3 of \(y\), and whose first coordinate is within 3 of \(x\). Since a radius-three ball in \(C_{16}\) has at most 7 vertices, at least \(\lceil16/7\rceil=3\) centers lie in every such seven-row interval.

Sum this inequality over all 29 cyclic choices of \(y\). Every selected center is counted in exactly seven intervals, so
\[
7|S'|\ge 29\left\lceil\frac{16}{7}\right\rceil=87,
\qquad |S'|\ge\left\lceil\frac{87}{7}\right\rceil=13.
\]
The displayed construction attains the bound.

For comparison, the factor values are \(\gamma_3^4(C_{16})=3\) and \(\gamma_3^4(C_{29})=5\): the slice lower bounds are attained by cycle codes with successive gaps in \([5,7]\). Thus the elementary product construction has size 15, whereas the strong product has value 13. This is a strict two-unit finite instance of nonmultiplicativity.

## Evidence and scope

The search that found the coordinates used a binary integer linear program, but the theorem's certificate does not depend on the optimizer: the finite upper bound is checked directly by the standalone integer verifier, and the lower bound is the analytic seven-row slice count above. This is one exact parameter instance only. It does not imply a family or change the distinct original-problem solution count.
