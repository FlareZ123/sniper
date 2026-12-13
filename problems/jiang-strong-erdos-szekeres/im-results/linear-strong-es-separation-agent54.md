# Linear strong ES bounds and chromatic separation

A54, 2026-12-13. Companion to the Q5.4 candidate. The original paper's Question 5.2 asks for separations among Property O, weak ES and strong ES, including particular consecutive-property ratio limits; Q5.3 asks for the four linear ES minima up to polynomial factors. This proves an exponential separation between the two outer properties, and improves the linear bounds exponentially. It does NOT settle either consecutive-property ratio or the full four-part Q5.3.

## 1. Chromatic obstruction in unrestricted strong ES

Let k>=3 and r=k-1. If a k-graph has a proper r-coloring (no monochromatic edge), take a first vertex order with the r color classes as consecutive blocks. Form a second order by reversing the order of the blocks while keeping the internal order in every block unchanged.

Every edge contains two different colors, so some pair of its vertices has its relative order reversed. Also every edge has k vertices and only r colors, so some pair has the same color and keeps its relative order. The two induced orders are therefore neither identical nor reversed. This contradicts strong ES. Consequently any strong ES k-graph has chromatic number at least k.

A random independent uniform r-coloring gives monochromatic probability r^(1-k) for each k-edge. If there are fewer than r^(k-1) edges, the union bound supplies a proper coloring. Thus

    f_sES(k) >= (k-1)^(k-1).

The known Property O construction has f(k)=O(k k!); an elementary construction is also given in the Barbosa dossier's [common-core theorem](../../barbosa-property-o/im-results/common-core-optimum-agent54.md). Stirling therefore yields

    f_sES(k)/f(k) >= exp(k-O(log k)).

This establishes an exponential outer-property separation.

## 2. Linear lower bounds

Let H be linear, k>=5, r=k-1, D=floor(r^(k-2)/(4k)) (so D>=1), and suppose H has no proper r-coloring. Put S={v: deg_H(v)>=D+1}. For each edge meeting S, delete one arbitrary vertex of that intersection, leaving all other edges unchanged. The new hypergraph H' has edges of size k or k-1. Any proper r-coloring of H' is proper on H.

If v is outside S, its new degree is at most D. For v in S, any incident edge meeting S only at v loses v. Every remaining edge containing v originated in an edge with a second member of S; by linearity, no such other member shares two original edges with v. Hence deg_H'(v)<=|S|-1.

Assume |S|<=D+1. Then max degree H'<=D. In independent uniform random r-coloring, each monochromatic-edge event has probability <=r^(2-k), and depends on at most d=k(D-1) other events, because disjoint vertex sets use independent colors. The symmetric Lovasz local lemma applies:

    e * r^(2-k) * (d+1) <= e * r^(2-k) * kD <= e/4 < 1.

So H' is r-colorable, a contradiction. Thus |S|>=D+2. Select D+1 vertices from S. The number of incident edges, counted with multiplicity, is at least (D+1)^2. Correct overcounts by at most binom(D+1,2), since an edge counted j times contributes excess j-1<=binom(j,2), and every selected vertex pair is in at most one edge. Also, the neighbors along edges of any one high-degree vertex are disjoint outside that vertex. We obtain

    |E(H)| >= (D+1)(D+2)/2,
    |V(H)| >= (k-1)(D+1)+1.

By Section 1 these bounds apply to linear strong ES. In particular

    log f'_sES(k) >= 2k log k - O(log k),
    log n'_sES(k) >= k log k - O(log k).

The paper's linear Property O upper bounds are polynomial multiples of (k!)^2 and k!, respectively. For completeness, even without that source one may use maximal greedy k-set packing on n vertices. Each chosen edge excludes at most binom(k,2)binom(n-2,k-2) k-sets; therefore a maximal packing has at least n(n-1)/(binom(k,2)k(k-1)) edges. Orient independently uniformly. A fixed vertex order is missed with probability (1-1/k!)^m; a union bound over n! orders works for n=ceil(4 A_0 k! log(A_0 k!)), A_0=binom(k,2)k(k-1), for large k. Pair counting bounds m above by binom(n,2)/binom(k,2). Thus f'(k)<=poly(k)(k!)^2 and n'(k)<=poly(k)k!, yielding

    f'_sES(k)/f'(k) >= exp(2k-O(log k)),
    n'_sES(k)/n'(k) >= exp(k-O(log k)).

The deletion-and-local-lemma technique is adapted from the source paper's Property O lower bound, but the strong-ES chromatic obstruction allows the substantially smaller coloring probability.

## 3. Exponentially improved linear upper bounds

Let L>=k, N=(L-1)^2+1, p=binom(L,k)/binom(N,k), and A=k(k-1)N(N-1). Every pair of orders on any N-set has at least binom(L,k) good k-subsets, by the longer-monotone-subset argument in [Q5.4](long-monotone-sampling-agent54.md).

On [n], n>=N, run random greedy linear packing: each step chooses a uniformly random k-set among those meeting all earlier edges in at most one vertex. Use m=floor(n(n-1)/A) steps. After at most m choices, the number of N-sets intersecting some chosen edge in at least two vertices is bounded by

    m binom(k,2) binom(n-2,N-2) <= (1/2)binom(n,N).

For a fixed pair of orders, each of the remaining N-sets contains at least binom(L,k) good k-subsets; all of them are available for the next step. Counting incidences between remaining N-sets and available good k-subsets, and dividing by at most binom(n-k,N-k) incidences per k-set, gives at least

    (1/2) binom(n,N) binom(L,k) / binom(n-k,N-k)
      = (p/2) binom(n,k)

available good choices. This holds for *every* past history, so the algorithm never runs out of candidates and the conditional probability of hitting the fixed pair at each step is at least p/2. Its total miss probability is at most exp(-mp/2).

Choose L=floor(5k/4) and n=ceil(16(A/p) log(A/p)). For large k, m=(1+o(1))n^2/A, log n=(1+o(1))log(A/p), and hence mp/2>2n log n. The union bound over all pairs of vertex orders proves existence of a linear strong ES graph with these n and m. As A=poly(k) and log(1/p)=O(k log k),

    n'_wES(k) <= n'_sES(k) <= p^(-1) poly(k),
    f'_wES(k) <= f'_sES(k) <= p^(-2) poly(k).

For g=log(256/125)/4 and B_k=binom((k-1)^2+1,k), the earlier binomial estimate gives p^(-1)=B_k exp(-g k+O(log k)). In particular

    n'_sES(k) <= B_k exp(-g k+O(log k)),
    f'_sES(k) <= B_k^2 exp(-2g k+O(log k)),

and the same upper bounds apply to the weak versions. This improves the v2 Theorem 1.9 upper bounds exponentially, not just by polynomial factors. The random greedy framework is the source's, with the longer-monotone density replacing a single guaranteed k-subset.

## 4. Remaining gap

Since log B_k=k log k+k+O(log k), the strong linear edge minimum is now between exp(2k log k-O(log k)) and exp(2k log k+2(1-g)k+O(log k)). The vertex minimum has the corresponding half exponents. The weak linear lower bounds are not improved here. A polynomial-factor resolution of Q5.3 remains open, and the two consecutive-property limits in Q5.2 are not proved. This is an author-level companion; independent review and source/priority status pending.
