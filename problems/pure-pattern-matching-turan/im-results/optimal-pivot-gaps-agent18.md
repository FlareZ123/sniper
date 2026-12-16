# Exact crossing-plus-separated values and odd-k three-pattern values

Agent 18, 2026-12-11. Refinement of Barát–Freschi–Tóth Question 4.2 (arXiv:2512.15461v2, §4.1), and of their Theorem 2.9 (crossing and separated patterns). The latter is a companion extension of an existing theorem, not counted as a new original question.

Let k>=2, n>=2k. Put M=n-k+1=qk+s, 0<=s<k, and define
[
f_k(g)=\sum_{\ell=1}^{k-1}\max(0,g-\ell),\quad
D_k(n)=(k-s)f_k(q)+s f_k(q+1),
\quad
U_k(n)=2(k-1)n-\binom{2k-1}{2}-D_k(n).
]
Here f_k(g)=binom(g,2) for g<=k, and (k-1)g-binom(k,2) for g>=k-1.

**Theorem A (exact two-pattern refinement).** For every k>=2,n>=2k,
[
ex_<(n,\{X_k,S_k\})=U_k(n).
]
**Theorem B (exact odd-k three-pattern result).** For every odd k>=3,n>=2k,
[
ex_<(n,\{X_k,N_k,S_k\})=U_k(n).
]
In particular for n>=k^2-1 the formula simplifies to
[
U_k(n)=(k-1)n+3\binom{k}{3}.
]
Thus the full upper bound of Theorem 2.9 is attained already at n>=k^2-1 for the two-pattern problem, and also for the three-pattern problem when k is odd. The result gives every smaller admissible n as well.

**Theorem C (even-k three-pattern bound).** For even k>=4,n>=2k,
[
U_k(n)-2(k-1)\le ex_<(n,\{X_k,N_k,S_k\})\le U_k(n).
]
For n<=k^2-1 the lower bound may be strengthened to U_k(n)-min(2(k-1),floor((n-2k+2)/2)). At n=2k it is exact U_k(n)-1. General even-k equality is not claimed.

## Upper bound: optimize the interval stabbing cost

An ordered graph avoiding S_k has a set P of at most k-1 integer vertices stabbing every closed edge interval [x,y]. To prove this, choose an edge interval with smallest right endpoint p, select p, and remove all intervals containing it. Any remaining interval lies strictly to the right of p: its right endpoint is >=p by choice, and if it started <=p it would contain p. Repeat. The witness intervals chosen at successive steps are pairwise disjoint (strictly separated, hence also vertex-disjoint); there are at most k-1. Add arbitrary distinct vertices if necessary until |P|=k-1.

The k gaps in [n] outside P have sizes g_0,...,g_(k-1)>=0 summing to M=n-k+1. Every edge within a gap is absent. In particular at least sum_i f_k(g_i) short edges (length <=k-1) are absent. Since
f_k(g+1)-f_k(g)=min(g,k-1)
is nondecreasing, transferring one unit from a larger gap to a smaller one whenever their sizes differ by at least 2 cannot increase this sum. The balanced gap lengths q or q+1 minimize it, giving D_k(n). The complete graph has (k-1)n-binom(k,2) short edges (n>=2k). Therefore every S_k-free graph has at most (k-1)n-binom(k,2)-D_k(n) short edges.

By source Corollary 2.7, an X_k-free graph has at most
L_k(n)=(k-1)n-binom(2k-1,2)+binom(k,2)
long edges (length >=k). Summing gives U_k(n). This strengthens the source's short-edge count for small n without changing its large-n bound.

## Choose pivots so every required long edge hits a pivot

For n<=k^2-1 choose exactly k-1 pivots whose k gap lengths are balanced; each gap then has length <=k-1. Thus every long edge, of length >=k, necessarily intersects a pivot.

For n>=k^2-1 choose pivots k,2k,...,(k-2)k,n-k+1 (for k=2 only the last pivot). All gaps have length at least k-1, and the two outside gaps have length k-1 when k>=3. For k=2 and n>=3, choose the sole pivot k instead; its leading gap has length k-1, which suffices for Theorem A. Since f_k is affine on g>=k-1, every such gap distribution minimizes sum_i f_k(g_i). For k>=3 all long edges incident to one of the first/last r boundary vertices (r<=k-1) hit a pivot, because their endpoint is in one of the outer gaps of size k-1 and a long edge cannot fit inside that gap. The same holds for long edges incident to the first k-1 vertices, including k=2.

In either range, retain exactly all short edges intersecting P. This realizes the optimized short-edge count.

## Achieving the upper bound for crossing and separated

Let B be the first k-1 vertices. Add every long edge with an endpoint in B. Each such edge hits P by the preceding construction. The number of all edges incident to B is (k-1)n-binom(k,2); the number of short edges incident to B is exactly (k-1)^2, counting for each x in B its k-1 possible larger neighbors (n>=2k). The retained long-edge number is therefore
(k-1)n-binom(k,2)-(k-1)^2=L_k(n).
Any crossing k-matching uses only long edges, since each rank-paired edge spans at least k positions. But the long edges have vertex cover B of size k-1, impossible. Any separated k-matching has k pairwise disjoint closed intervals, all meeting P of size k-1, also impossible. Thus this graph achieves U_k(n) for every n.

## Achieving the same bound for all three patterns when k is odd

Let k=2r+1 and instead choose B=[1,r] union [n-r+1,n]. Again retain every long edge incident to B and exactly all short edges meeting P. Every long edge hits P, and the count is still L_k(n): the number of all B-incident edges is (k-1)n-binom(k,2). Short B-incident edges count r(k-1) at the left boundary (by their left endpoints) and r(k-1) at the right boundary (by their right endpoints), with no overlap, as n>=2k. Cross and Sep avoidance follow exactly as above.

For Nest avoidance, every hypothetical nested k-matching on u_1<...<u_(2k) contains the middle-rank edge (u_(r+1),u_(3r+2)). Both endpoints lie outside B (there are r vertices before/after), and its length is at least k. It is an absent long edge. This proves Theorem B. In particular k=3 recovers the exact formula 13,16,2n+3 for n=6,7,>=8 without finite certificates.

## Even k: only a linear additive loss

Write k=2r and take B=[1,r-1] union [n-r+1,n]. The same count and pivot argument give L_k(n) long edges, with all optimized short edges initially. Remove every short edge of length 1 (there are at most 2(k-1), because each must have at least one endpoint in P).

The graph still avoids X_k and S_k. In a hypothetical nested k-matching, its edge of rank r+1 is (u_(r+1),u_(3r)); both endpoints are outside B, so the edge is short and its rank distance k-1 forces actual length exactly k-1. Hence all k used vertices from rank r+1 through rank 3r are consecutive in [n]. The innermost edge (u_(2r),u_(2r+1)) must have length 1, contradiction. This proves Theorem C's first bound.

For n<=k^2-1, use instead the even-k parity-refinement graph (first/last r-1 vertices universal, all interior edges length <=k-1 and alternate interior starts of length k). It avoids X_k,N_k and has all short edges; its total long count is L_k(n)-floor((n-2k+2)/2). Since all balanced gaps have length <=k-1, every long edge hits P. Keep the optimized short edges only. The resulting graph avoids all three patterns and attains U_k(n)-floor((n-2k+2)/2). At n=2k the exact minimum deletion count is 3, giving U_k(n)-1 as in the main manuscript.

## Simplification and relevance

When n>=k^2-1, M>=k(k-1), so q>=k-1 and
D_k(n)=(k-1)(n-k+1)-k*binom(k,2).
Substituting yields U_k(n)=(k-1)n+k(k-1)(k-2)/2. The resulting cubic surplus in Q4.2 is exact for all odd k and all n>=k^2-1, and within 2(k-1) of the universal upper bound for all even k. For smaller n Theorems A and B give exact balanced-gap formulas.

The source Theorem 2.9 gives the coarser all-n upper bound and equality for n>=2k^2. The proof here uses its long-edge bound (Corollary 2.7), elementary interval stabbing and discrete convexity; no new use of the disputed residue notation in Theorem 2.1. The proof of parity middle rank is kernel-checked in PureParity18.lean. Remaining graph-to-interval reasoning and counts are prose and require independent review. This is not a third original problem count. Full priority review is pending.
