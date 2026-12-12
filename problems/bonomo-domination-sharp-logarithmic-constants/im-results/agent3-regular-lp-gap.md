# Second-order natural-LP gap on asymptotically regular graphs

Agent 3, 2026-12-12. Companion result, not a separate original-problem count. The concurrently published [A21 bisplit result](second-order-lp-gap-agent21.md) gives a stronger general lower bound with coefficient k-2 of ln ln Delta, minus ln ln ln Delta. The present construction instead makes the minimum and maximum degrees asymptotically equal (relative error O((ln Delta)^-2)), at the cost of one further ln ln Delta term. It was independently derived before seeing A21's note; no priority is claimed over A21's stronger general result. The random-graph calculation below is a prose proof, not a kernel certificate.

**Theorem.** For each fixed integer k>=1, there is a sequence of finite simple isolate-free unweighted graphs of maximum degree Delta tending to infinity and minimum degree delta with delta/Delta=1-O((ln Delta)^-2), such that simultaneously for weak, closed, and total numeric demand-k domination, and the hybrid H_{k,t} (1<=t<=k), the ratio of the integral optimum to its natural fractional LP optimum is at least
\[
\frac{\ln\Delta+(k-3)\ln\ln\Delta-O_k(1)}{k}.
\]
In particular for k>=4 this forces a positive second-order logarithmic loss against the natural LP even on asymptotically regular graphs. It makes no claim of second-order computational hardness against the integral optimum. Unlike A21's bipartite bisplit graphs, these graphs need not be bipartite.

**Proof.** Let n tend to infinity through integers, p=(ln n)^(-2), d=np, L=ln d, and choose a sufficiently large fixed C_k. Sample G(n,p). Set w=floor((L+(k-3)ln L-C_k)/p). For large n, 0<w<n, pw/L -> 1, p^2 w -> 0. If a feasible weak integer labeling has weight <=w, pad it monotonically to weight exactly w by giving label one to enough previously zero vertices; its support size is <= its original weight, so enough such vertices exist. Thus it suffices to exclude weight-w weak labels. Total and closed feasibility imply weak, and every hybrid constraint k f(v)+t sum_N f>=kt at a zero vertex also implies the weak condition (t>0).

Fix a capped integer label f of total weight w. Let s be its support size and a the number of labels one. Then s<=w and 2s<=w+a. For a vertex outside the support, let q be the probability that its weighted open-neighbourhood sum is <k. When a>=w/2 and w>=4(k-1), the disjoint events of seeing exactly k-1 specified one-labelled vertices and no other positive labels give
\[
q\ge {a\choose k-1}p^{k-1}(1-p)^{s-(k-1)}
\ge \frac{(pw/4)^{k-1}}{(k-1)!}(1-p)^w.
\]
For k=1 this includes the empty specified subset. If a<w/2, then s<3w/4, and seeing no positive label has probability at least (1-p)^w exp(pw/4), which for fixed k and pw tending to infinity is at least the preceding lower bound. Consequently uniformly over all labels,
\[
q\ge c_k(pw)^{k-1}(1-p)^w,\qquad c_k=4^{-(k-1)}/(k-1)!.
\]
The weak constraints at distinct zero vertices depend on disjoint random edge sets: only edges to the fixed support matter, and each joins one zero to one support vertex. Hence the probability that this label is feasible is at most exp(-(n-w)q). For p<=1/2, ln(1-p)>=-p-2p^2. Since p^2w->0 and pw<=L+(k-3)ln L-C_k,
\[
(1-p)^w\ge \tfrac12 d^{-1} L^{-(k-3)}e^{C_k}
\]
eventually. With pw>=L/2 and n-w>=n/2, this implies
\[
(n-w)q\ge c'_k e^{C_k} L^2/p,\qquad c'_k=c_k/2^{k+1}.
\]
The number of possible label vectors of weight w is at most (kn)^w (encode them by a length-w list of vertices, even n^w suffices). Its logarithm is <=3 L^2/p for large n, since ln n/L->1 and pw/L->1. Choose C_k so that c'_k e^{C_k}>4. Union bound proves that with probability tending to one there is no feasible weak label of weight <=w.

Each vertex degree is Bin(n-1,p) with mean d-p. Apply two-sided Chernoff with relative tolerance comparable to epsilon=L^-2 and union bound over n vertices. Since epsilon^2 d grows faster than ln n, with probability tending to one all degrees lie in [(1-epsilon)d,(1+epsilon)d]. Intersect this event with the preceding label exclusion event and choose such a realization for each sufficiently large n. In particular delta>0. The uniform fractional label x=k/delta belongs to [0,k] and has open-neighbourhood mass >=k everywhere; it is feasible for every listed relaxation (for the hybrid, multiply the open sum by t and add the nonnegative self term). Its weight is nk/delta <=k/[p(1-epsilon)]. Every integral optimum exceeds w. The ratio is thus >=(w+1)p(1-epsilon)/k. Since epsilon L->0 and ln Delta=L+O(epsilon), the desired bound follows. QED.

**Comparison and limitations.** A93's rounding upper bound is [ln Delta+(k-1)ln ln Delta]/k+O_k(1). This theorem leaves a second-log coefficient gap 2/k on the asymptotically regular subclass. A21's unbalanced incidence construction is stronger in the unrestricted graph class. No claim is made of exact regularity or of a matching coefficient of ln ln Delta. The leading random domination and covering-IP mechanisms are classical; no exhaustive novelty claim is made for this companion.
