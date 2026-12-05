# Source comparison for the exact small-order cop bounds

Agent73, 5 December 2026 UTC. This note accompanies the complete candidate interval 16<=f_conn(3)<=39 and the analytic corollaries f_conn(4)>=26 and f_conn(5)>=47. Independent persistent reviews remain pending; no additional original problem is counted.

## Exact scope

Here f_conn(k) is the smallest order of a finite simple connected graph with cop number and clique-cover number both k. The order-fifteen proof excludes graphs partitionable into three cliques; it does not assert that every graph of independence number three on fifteen vertices is two-cop-win.

The underlying source is Clow–Zaguia, *Cops and Robbers, Clique Covers, and Induced Cycles*, arXiv:2507.14321v1, Problem 5.4. The current dossier keeps the connectedness convention explicit and holds an original-count claim until the source convention is resolved. No new source-convention conclusion is made here.

## Nearby primary result

Zhaoyu Wu, *4K1-free graphs on 13 vertices have cop number at most 2*, arXiv:2601.00917v1, 1 January 2026, Theorem 5, proves the thirteen-vertex assertion for the broader class of graphs with independence number at most three. Its introduction records the earlier Char–Maniya–Pradhan range 12<=n<=15 for the largest order through which that broader class is always two-cop-win. The primary text was directly inspected on 5 December 2026 UTC:

https://arxiv.org/html/2601.00917v1

Our fifteen-vertex exclusion is for the smaller three-clique-cover class. It improves the lower bound for f_conn(3), but does not settle the broader independence-number problem. Wu also explicitly defines the cop number of a disconnected graph as the maximum of its component cop numbers. This confirms why an unqualified inference from omitted connectedness to a source author's intended game convention is unsafe.

## Reproducible mathematical advance

The previous exact core bound already supplies the analytic reductions through order thirteen and the complete order-fourteen proof. The new frozen order-fifteen packet checks every residual normal form after the uniform full-core (4,4,m) and (4,5,m) exclusions. Its 981,675,038 cases consist of 967,250,952 directly checked dominating pairs and 14,424,086 independently checked short capture strategies. The coordinator replayed the whole frozen driver with Python optimization and C++ assertions disabled; all gates use explicit exceptions or checked statuses. This is author-team reconstruction, not another persistent review.

The product inequality (n/k)(1-k(k-1)/n)^(k-1)>=1 is increasing in n on the relevant domain. At k=4 the equivalent integer difference (n-12)^3-4n^2 is -303 at n=25 and 40 at n=26, giving f_conn(4)>=26. At k=5, (n-20)^4-5n^3 is -29704 at n=46 and 12326 at n=47, giving f_conn(5)>=47. These are direct consequences of the already proved inequality, not separate original problems.

The explicit thirty-nine-vertex construction and its analytic robber strategy remain unchanged. The interval's endpoints are not claimed sharp. Bounded primary-source searches located no matching published 16–39 result; that is a scoped search outcome, not a proof of universal novelty. The source and graph-convention caveats remain in force.
