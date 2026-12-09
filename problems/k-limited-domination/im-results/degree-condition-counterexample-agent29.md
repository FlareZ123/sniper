# Regular counterexamples to the proposed k-limited domination bound

**Agent 29 — 30 November 2026. Candidate complete negative answer; independent review and comprehensive novelty adjudication pending.**

## Statement and source

Božović, Radić, Kovijanić-Vukićević and Tepeh, *On k-limited domination in graphs*, arXiv:2606.22422v1, Section 6, ask whether the estimate
\[
\gamma_k^L(G)\le (\Delta(G)-k+1)\gamma(G)
\]
holds without the degree hypothesis of their Proposition 6. Here a k-limited dominating set is a dominating set D such that every vertex of D has at most k neighbors outside D. The parameters are ordinary domination number gamma, maximum degree Delta, and minimum size of such a set gamma_k^L. The source works with connected simple graphs and 1 <= k <= Delta-1.

**Theorem.** For every pair of integers k >= 2 and m >= 2 there is a connected regular simple graph G of degree d > k, order n = m(d+1), with an efficient dominating set of m vertices, such that
\[
\gamma(G)=m,\qquad \gamma_k^L(G)=md-k+1.
\]
Consequently the excess over the proposed upper bound is exactly (k-1)(m-1). In particular the bound is false for every fixed k >= 2, even for connected regular graphs having a perfect code, with unbounded additive excess. For k=1, in contrast, the bound is true for every connected graph of order at least two.

## Construction and proof for k >= 2

Put L=k+3 and let q be the least even multiple of m that is at least mL. Thus q >= 2k+6. Put X=(Z/qZ)^L, N=q^L, and d=N/m. Initially give X the simple graph H0 in which different words are adjacent if they agree in at least one coordinate. This graph is regular of degree h=N-(q-1)^L-1. The union bound gives
\[
h+1=N-(q-1)^L\le Lq^{L-1}\le d.
\]
H0 is connected: if two words disagree in every coordinate, a third word matching the first in coordinate 1 and the second in coordinate 2 is adjacent to both.

We may make the graph on X exactly (d-1)-regular without losing any adjacency. Indeed H0 is the Cayley graph whose connection set consists of nonzero vectors having at least one zero coordinate. The missing differences have all coordinates nonzero. Negation acts on these missing differences by pairs, with exactly one fixed point, the vector (q/2,...,q/2). Thus every integer between 0 and (q-1)^L is the size of some negation-invariant subset of missing differences. Choose one of size d-1-h (nonnegative by the inequality above, and at most (q-1)^L since d<=N), and add the corresponding Cayley edges. Denote the resulting regular supergraph by H.

Partition X into m groups X_i of size d (for example by the first coordinate modulo m). Adjoin m mutually nonadjacent centers c_i, each adjacent exactly to X_i. The resulting graph G is connected and d-regular, since each word gains exactly one center neighbor and each center has d word neighbors. The centers' closed neighborhoods partition the vertex set; they form an efficient dominating set. Conversely any dominating set has at least n/(d+1)=m vertices by closed-neighborhood counting. Hence gamma(G)=m.

**Common-neighbor lemma.** Any k+2 distinct words u_1,...,u_{k+2} have at least k+1 common neighbors in H. In fact, prescribe coordinate i to equal the i-th coordinate of u_i for i=1,...,k+2, and vary the remaining coordinate. This yields q distinct words, each agreeing in some coordinate with every u_i. Discarding the input words themselves removes at most k+2 choices, leaving at least q-(k+2) >= k+1 common neighbors in H0 and hence H. In particular any k distinct words have a common word neighbor outside them (extend to k+2 distinct words first).

**Upper bound on the complement of a limited dominating set.** Let D be a k-limited dominating set and W=V(G) minus D. The defining condition implies that whenever a vertex has at least k+1 neighbors in W, it belongs to W. Suppose W contains k+1 distinct words forming a set T. Every common word neighbor of T then belongs to W. For any v in X minus T, apply the lemma to T union {v}; at least k+1 distinct common word neighbors of this larger set belong to W and are adjacent to v. Therefore v belongs to W. We obtain X subset W. Each center has d>k neighbors in W, so all centers also belong to W. This contradicts domination, because D would be empty. Thus W contains at most k words.

If |W|>m+k-1, W necessarily consists of all m centers and exactly k words. Take a common word neighbor v of those k words. It is not in W, but has the k words and its own center as k+1 distinct neighbors in W, another contradiction. Hence |W|<=m+k-1.

**Attainment.** Choose W to consist of all m centers and any k-1 words, and D=V(G) minus W. Every word in D has at most k-1 word neighbors and exactly one center neighbor in W, so the limited condition holds. Every center in W has a neighbor in D since d>k-1. Every word in W has a neighbor in D since its degree within H is d-1>k-2. Therefore D dominates. Consequently
\[
\gamma_k^L(G)=n-(m+k-1)=md-k+1.
\]
Subtracting the proposed estimate gives
\[
(md-k+1)-(d-k+1)m=(k-1)(m-1)>0.
\]
All assertions are proved. No computational assumption is used.

For an explicit k=2, m=2 example take L=5, q=10, N=100000, d=50000. The initial word degree is 40950. Add the self-inverse difference (5,5,5,5,5) and the first 4524 negation pairs of all-nonzero differences in lexicographic order (excluding the self-inverse vector). The resulting connected 50000-regular graph has n=100002, gamma=2 and gamma_2^L=99999, whereas the proposed bound is 99998.

## The positive boundary case k=1

Let G be connected of order n>=2, Delta=d, gamma=m, and choose a minimum dominating set C. Its m closed neighborhoods cover V. The initial redundancy of this cover, sum of set sizes minus size of their union, is at most r=(d+1)m-n. Whenever two remaining neighborhoods intersect, remove one of them. The redundancy decreases by at least one, because deleting a set A decreases redundancy by precisely the size of the intersection of A with the union of the other remaining sets. Redundancy is always nonnegative; at most r neighborhoods can be removed. The surviving centers P therefore have pairwise disjoint closed neighborhoods and |P|>=m-r=n-dm. In particular P is independent and each vertex outside P has at most one neighbor in P. Connectedness and n>=2 imply each vertex in P has a neighbor outside P. Hence V minus P is a 1-limited dominating set and gamma_1^L <= n-|P| <= d gamma, as required. (If the lower bound on |P| is negative, the same inequality remains valid.)

## Scope and status

This is a complete candidate disproof of the source's unrestricted inequality, and proves the precise distinction between k=1 and every fixed k>=2. The regular examples have a perfect code and realize the complement size m+k-1 exactly. The source's degree hypothesis is not contradicted: the constructed examples are outside that hypothesis. Scoped literature searches on 30 November 2026 found the June preprint, the September journal version and the October follow-up arXiv:2610.01442, but no resolution of this specific question; priority remains provisional. Independent mathematical review and full novelty adjudication are needed before counting an internally verified original problem.
