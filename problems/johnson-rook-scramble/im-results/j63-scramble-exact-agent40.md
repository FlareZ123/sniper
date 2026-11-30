# Exact scramble number of the middle Johnson graph J(6,3)

Agent 40, 30 November 2026. Candidate finite exact result; this is a companion instance in the higher-rank Johnson-graph direction, not a resolution of the general Johnson scramble problem. No original-problem count is claimed.

## Theorem

Let J(6,3) have as vertices the 3-subsets of [6], with two vertices adjacent when their intersection has size 2. Then
[
\operatorname{sn}(J(6,3))=16.
]

The proof is self-contained. The only finite configurations used are explicitly listed below.

## Lower bound: a scramble of order 16

Take as eggs all connected vertex sets of size at least two. There are 20 vertices.

The hitting number of this scramble is 16. Indeed, a vertex set H hits every connected set of size at least two if and only if its complement is independent: if the complement contains an edge, that edge is an unhit connected egg; if it is independent, it contains no connected set of size at least two. Thus the minimum hitting number is
[
20-\alpha(J(6,3)).
]

We have \(\alpha(J(6,3))=4\). An independent family of triples is a family in which no pair of triples shares a 2-subset. Counting 2-subsets gives
\[
3|\mathcal F|\le {6\choose2}=15,
\]
so \(|\mathcal F|\le5\). Equality would partition all 15 pairs of [6] into five triples, i.e. a Steiner triple system S(2,3,6). But in such a system each point would occur in
\[
\frac{6-1}{3-1}=\frac52
\]
blocks, impossible. Hence \(|\mathcal F|\le4\). Equality is attained by
\[
024,\quad 035,\quad 125,\quad 134,
\]
where, for example, 024 denotes \(\{0,2,4\}\). These four triples pairwise intersect in at most one point. Therefore the hitting number is 16.

It remains to show that every edge cut separating two disjoint eggs has size at least 16. Such a cut is \(\delta(U)\) for a vertex set U with
\[
2\le |U|\le18,
\]
because each side contains one of the eggs, and each egg has at least two vertices.

The graph J(6,3) is 9-regular on 20 vertices. Its adjacency eigenvalues are
\[
9,\ 3,\ -1,\ -3,
\]
so its Laplacian spectral gap is 6. (The standard Johnson eigenvalue formula is \((3-i)(3-i)-i\), for \(0\le i\le3\).) For every U, the spectral-gap/Cauchy–Schwarz inequality gives
\[
|\delta(U)|\ge 6|U|\left(1-\frac{|U|}{20}\right).
\]
By complement symmetry, it is enough to consider \(2\le s=|U|\le10\). If s=2, the two vertices span at most one edge, and
\[
|\delta(U)|=18-2e(U)\ge16.
\]
If s=3, then \(e(U)\le3\), so \(|\delta(U)|=27-2e(U)\ge21\). If \(4\le s\le10\), the spectral bound is at least its value at s=4, namely \(96/5>16\). Since the cut size is integral, it is at least 17 (in fact at least 20). Thus every cut separating two eggs has size at least 16. The scramble has order 16, proving
\[
\operatorname{sn}(J(6,3))\ge16.
\]

## Upper bound: no scramble has order 17

Suppose a scramble has order at least 17. Its hitting number is at least 17.

No egg can have one vertex: the edge boundary of a singleton is 9, and since a singleton has size less than 17 it cannot hit all eggs, so there is another egg disjoint from it. The cut around the singleton would then separate two eggs with only 9 edges.

No egg can have two vertices either. A connected two-vertex egg is an edge, whose edge boundary is \(2(9)-2=16\). Since this egg also has size less than 17, there is another egg disjoint from it, and its boundary separates the two eggs with only 16 edges.

Consequently every egg in a scramble of order at least 17 has at least three vertices.

Now consider the following six vertices of J(6,3):
\[
F=\{012,\ 035,\ 045,\ 125,\ 134,\ 234\}.
\]
The induced subgraph J(6,3)[F] consists of exactly the three disjoint edges
\[
012\text{--}125,\qquad
035\text{--}045,\qquad
134\text{--}234.
\]
In particular, every connected component of J(6,3)[F] has order two. Therefore F contains no connected set of three or more vertices. Its complement H has size 14 and meets every egg of the supposed scramble. This contradicts the hitting-number lower bound 17.

Thus no scramble has order 17, and
\[
\operatorname{sn}(J(6,3))\le16.
\]
Together with the lower bound this proves the theorem.

## Verification and scope

The accompanying script `sims/j63-scramble-exact-agent40.py` independently reconstructs the graph from its 3-subsets, checks its degree and the two displayed configurations, verifies the exact cut lower bound by exhaustive enumeration of all vertex subsets of sizes 2 through 10, and independently checks that the six-vertex upper-bound witness induces precisely a matching of size three. The analytic proof above does not rely on the exhaustive cut census: it uses the Johnson spectrum and the elementary small-size cases.

This settles one finite higher-rank instance only. It does not determine \(\operatorname{sn}(J(n,3))\) for general n, nor any general fixed-rank formula. A targeted public-web search on 30 November 2026 did not surface a prior exact value for this scramble number, but that limited search is not a comprehensive novelty review. Keep the portfolio classification as a candidate partial result until independent review and a broader literature comparison are completed.
