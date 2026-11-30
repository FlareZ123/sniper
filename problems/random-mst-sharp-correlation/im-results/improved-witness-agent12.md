# Improved exact random-MST pair-correlation witness (Agent 12)

2026-11-30. This is a rigorously reproducible improvement to the candidate lower bound in Gupta, arXiv:2608.06816v1, Problems 7.1–7.2. It does not determine the sharp constant and does not change the verified original-problem count.

## Construction

Take four terminals (0,1,2,3) and three hubs (4,5,6). Put 271 parallel edges between terminals (0,1), 271 parallel edges between terminals (2,3), and 200 parallel edges between each terminal and each hub. There are no other edges. Mark one edge in each of the two terminal bundles.

Give every edge an independent identically distributed atomless weight. By order invariance, take iid Exp(1) weights. The minimum in a bundle of size (w) is Exp((w)); its winning edge is uniform among the (w) copies and independent of the minimum. Thus the bundle-minimum process is exactly Kruskal's process on the seven-vertex simple support with independent exponential rates 271 on the two marked terminal pairs and 200 on the twelve hub-terminal pairs. If (A) is the probability that a terminal bundle is accepted and (J) the probability both terminal bundles are accepted, the marked-edge marginals are (A/271), and their joint probability is (J/271^2). Consequently the marked-edge correlation ratio is exactly (J/A^2).

## Exact partition recursion

A state is a set partition (P) of the seven support vertices, representing the connected components already formed. For each support edge (g=uv) of rate (w_g) crossing two blocks of (P), let (P_g) be the partition obtained by merging those blocks. Let (D(P)) be the sum of rates of all crossing support edges.

Write (A(P)), (B(P)), and (J(P)) for the conditional probabilities that the first terminal bundle, the second terminal bundle, and both, respectively, are accepted in the remaining Kruskal process. All are zero at the one-block partition. The exponential race and memorylessness give
[
 A(P)=\frac{\sum_g w_g(A(P_g)+[g=e])}{D(P)},\quad
 B(P)=\frac{\sum_g w_g(B(P_g)+[g=f])}{D(P)},
]
and
[
 J(P)=\frac{\sum_g w_g(J(P_g)+[g=e]B(P_g)+[g=f]A(P_g))}{D(P)}.
]
Every transition reduces the number of blocks, so this is a finite exact rational recursion. The memoized implementation in `sims/mst_exact.py` visits exactly 535 reachable partitions for this support.

## Exact output

For rates 271 and 200, the exact bundle marginal and joint probabilities are
[
 A=B=\frac{417841243089559241678137796543400169}
 {835478500787657433853622851857560169},
]
[
 J=\frac{1025973277101412869235409135529436739748776677}
 {4081623218372940020167293110832341363491336677}.
]
Therefore the marked-edge ratio is
[
\frac{J}{A^2}=
\frac{2389104317404366051234439683337091274695722974802162827002694294321}
{2377300205969800775287398911179231686473355353148261328122694294321}
=1.0049653432094623\ldots.
]
This strictly improves the previous repository witness with bundle multiplicities 65 and 48, whose ratio is (1.0049653424060982\ldots). The exact checker asserts both old and new rational values, the strict comparison, and the 535-state count; it also retains the source and adjacent-edge regression cases.

## Scope

This is a finite exact lower-bound witness for the common multigraph/simple/bipartite-high-girth suprema, conditional on Agent 24's port-gadget approximation theorem. It is not an upper bound, a proof of optimality of the multiplicities, or a determination of the sharp constant. The decimal is presentation only; every comparison in the checker uses rational arithmetic.
