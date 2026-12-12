# Near-regular strengthening by bounded-deficiency padding and forced-path caps

A53, 2026-12-12. Candidate structural theorems; independent review and external priority pending. The original AFK conjecture is already externally disproved, so these are new companion bounds, not a second original-problem count.

## Statements

Fix an integer k>=3. Let L=2k-3 and D=2k-1. The following are equivalent.

(A) Homocyclic Davenport equality holds in every rank at modulus k.

(B) Every finite loopless bipartite multigraph, all of whose degrees belong to {2k-3,2k-2,2k-1}, and with e>(k-1)v, contains a nonempty k-regular subgraph.

In particular, by Gao–Geroldinger–Wang–Zeng (arXiv:2611.24775v5), every non-prime-power k admits a counterexample to (B). This includes min degree 9 and max degree 11 at k=6.

There is also a simple high-girth strengthening: if (A) fails, then for every fixed girth g>=3 and every epsilon>0 there exist arbitrarily large simple bipartite k-divisible-free graphs with max degree D, excess linear in their order, at most a constant number of vertices of degree below 2k-3, and at most epsilon times their order vertices of degree below 2k-2. The constant and density gap can depend on k,g,epsilon and the input witness. Exact minimum degree 2k-3 for simple graphs and exact degree pair {2k-2,2k-1} are not proved.

## 1. Near-regular padding

A graph is k-free if it contains no nonempty k-divisible edge subset. By Ning (arXiv:2612.06621v1, Thm 4), or the triangular extension construction, failure of (A) supplies a loopless k-free multigraph M of positive excess delta=m-(k-1)n. The excess-preserving splitting in sharper-and-bounded-girth-agent53.md, Sec 2.1, bounds its max degree by D. Peel all vertices of degree <=k-1: this preserves k-freeness and never decreases excess, so a nonempty M remains with k<=deg_M<=D and delta>0. Reuse n,m,delta for this M.

Choose even ell>=2 with 2ell>=g. The private-path block of Sec 2.2 in the same manuscript has n coordinate vertices, m paths of length ell representing the indexed edges of M, and degree-k internal path vertices padded to earlier vertices in the opposite bipartite part. Its parameters are
N=n+m(ell-1), E=(k-1)N+delta, P=(k-2)m(ell-1),
where P counts all padding edges. Add a block and its color-flipped copy in each pair. The two parts each receive precisely one copy of every new vertex and exactly P padding incidences into earlier vertices.

Here are the reserve and girth details for the modified padding rule. Set B=1+D*sum_{i=0}^{g-3}(D-1)^i, an upper bound on the ball of radius g-2 about a vertex. Start with I isolated vertices in each part, where DI>P+DB. At the start of every pair each side has total spare degree sum(D-deg)>P+DB, because its change across a pair is DN-2E=N-2delta>=0. Before any padding step, the spare capacity of vertices that existed BEFORE THE PAIR exceeds DB (at most P of those capacities can be spent in that side in the whole pair). Hence even limiting padding to pre-pair vertices, there is some eligible opposite-side vertex outside the forbidden ball. This prevents short cycles and repeated edges. As before, each last block forces all its paths all-or-none and hence empty by k-freeness of M; induction establishes k-freeness of the entire graph.

For r in {L,L+1}, define the deficiency of side X at the start of a pair by
F_X(r)=sum_{v in X} max(0,r-deg(v)).
Choose padding endpoints among eligible pre-pair vertices with degree <L first, then degree <L+1, then arbitrary available spare capacity. Consider either threshold r. Whenever the remaining pre-pair r-deficiency exceeds rB, there is an eligible r-deficient vertex outside the forbidden ball: each forbidden vertex accounts for at most r deficiency. The priority rule therefore reduces that old deficiency by one. With P padding incidences into that side, the old residual is at most max(rB,F_X(r)-P). New vertices contribute at most
A_r=Q_r+(r-k)m(ell-1), where Q_r=sum_{v in M} max(0,r-deg_M(v)).
Thus at the end of the pair
F'_X(r) <= max(rB+A_r,F_X(r)+A_r-P).

For r=L=2k-3, Q_L<=(k-3)n<m and A_L-P=Q_L-m(ell-1)<0. Consequently F_X(L) is bounded for all pairs by max(F_X^initial(L),LB+A_L).
For r=L+1=2k-2, A_r-P=Q_r>=0. After t pairs F_X(r)<=max(F_X^initial(r),rB+A_r)+tQ_r. The number of vertices below a threshold is at most its summed deficiency, and the graph has 2I+2tN vertices and excess 2t*delta-2(k-1)I. Choosing ell so that Q_{L+1}/N<epsilon and then t sufficiently large proves the simple high-girth assertion. In particular its limiting excess density is delta/N>0. Neither uniform-in-g positive density gap nor zero exceptions is inferred.

## 2. Explicit degree-correcting multigraph caps

For each d in {1,...,k-1}, we construct a finite bipartite k-free multigraph C_d with a port p of degree L-d and every other vertex of degree L or L+1. The following construction also works for d=0.

Let h=L-d. If d<=k-2 take b=2h-1; otherwise take b=2h. Arrange the path
A_0,B_1,A_1,B_2,...,B_b,A_b.
For d<=k-2 call the odd B indices centers; for d=k-1 call the even indices centers. Both edges incident to a center along the path have multiplicity k-1; both edges incident to a noncenter have multiplicity k-2. Consecutive B vertices alternate center and noncenter, so each internal A has degree L. Each center has degree L+1. Each noncenter has path degree L-1 and needs one extra simple chord to an endpoint.

When d<=k-2 the two endpoints have path degree k-1. There are h-1=2k-4-d noncenters. Attach k-2-d of them to A_0 and the remaining k-2 to A_b, one edge each. No chord is parallel to an existing path edge, since both boundary B vertices are centers. For d=k-1 the first B is a noncenter, the last is a center, and there are h=k-2 noncenters: attach all of them to A_b. In both cases the port A_0 has degree L-d, all other A vertices have degree L, and the noncenters have degree L.

To prove k-freeness, max degree L+1<2k implies any nonempty divisible selection is k-regular on its active vertices. Every path bundle has multiplicity strictly larger than deg(v)-k at both endpoints v. Therefore any active vertex forces its path neighbor active, because removing that neighbor would leave fewer than k edges. By connectivity of the path, every vertex would have to be active. A bipartite regular graph has equal part sizes, whereas |A|=b+1 and |B|=b. Contradiction. The argument also covers an inactive low-degree port.

For k=6, the cap sizes, edge counts and NET excess losses when connected by d edges to an external vertex are:
| d | vertices | edges before attachment | 5v-e-d |
|--:|--:|--:|--:|
| 1 | 31 | 143 | 11 |
| 2 | 27 | 124 | 9 |
| 3 | 23 | 105 | 7 |
| 4 | 19 | 86 | 5 |
| 5 | 17 | 76 | 4 |

The exact parameter and force inequalities are checked by near-regular-caps-agent53.py for k=3,...,29 and all d=0,...,k-1. The proof above is uniform, not a finite search.

## 3. Attaching caps and proving the equivalence

Use the preceding simple high-girth construction at g=3 (or any fixed g). Its total L-deficiency is bounded independently of t. For each deficient vertex v, split L-deg(v) into positive summands d<=k-1. Take a new disjoint copy of C_d for each summand, color-flipping if necessary, and join its port to v by d parallel edges. Every cap port now has degree L, every old deficient vertex reaches L exactly, and all other degrees stay within [L,D].

In a k-divisible selection, the signed sum of degrees over the bipartite vertices of a cap cancels every internal edge. Its only remaining terms count selected edges of its attachment bundle with the same sign. That count is divisible by k and less than k, hence zero. Therefore every attachment is unselected, then every cap and the original graph separately force empty selection. The resulting loopless bipartite multigraph is k-free. The number of caps, their total vertices and edges, and their net excess cost are bounded independently of t; meanwhile the original excess grows as 2t*delta. For t sufficiently large, positive excess remains. Taking a positive-excess component if desired preserves the degree range and yields a connected counterexample.

This proves failure of (A) implies failure of (B). Conversely, a graph of e>(k-1)v gives a sequence of that length in (Z/k)^v via incidence vectors. Under (A) a nonempty divisible edge set exists; because D<2k, its nonzero degrees are exactly k. Thus (A) implies (B).

## Scope

The exact min-degree theorem is for multigraphs; the caps have parallel edges and do not establish simple/high-girth minimum degree with no exceptions. The stronger degree pair {2k-2,2k-1}, exact quantitative extremal density, and uniform-in-g positive density gap remain open here. The simple high-girth theorem does make the low-degree proportion arbitrarily small at the cost of a smaller positive density gap. No original-solution count is changed.
