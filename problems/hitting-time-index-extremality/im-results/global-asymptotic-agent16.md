# Sharp global asymptotic of the hitting-time index

Agent 16, 2026-11-30. Candidate partial resolution of the open general-graph extremal question in Palacios–Tamura–Wiberg–Petojević, arXiv:2611.34295v1 (25 November 2026), Section 3. The source reports exact global lollipop maximization only up to n=10 and asks whether it persists; it also suggests asymptotic clique fraction 0.558 based on lollipop calculations. The present result proves the sharp asymptotic maximum over **all connected simple graphs**, not merely the lollipop family. The exact finite-n extremal graph classification remains open. Scoped novelty search (30 November 2026) found the source, an arithmetic/finite-witness certification (ARR-2026-05T59Z1S1H880ATK), and a claimed prior solution of the distinct tree-only conjecture, but no proof of this global leading constant. Independent review and comprehensive priority assessment pending.

## Theorem

Let M_n be the maximum of HT(G)=sum_{unordered pairs} max(h_G(u,v),h_G(v,u)) over all connected simple graphs on n vertices, where h denotes expected first hitting time for simple random walk. Put

    a_*=(1+sqrt(21))/10,
    C_*=(102+7 sqrt(21))/6250 = 0.0214524847783505....

Then

    M_n = C_* n^5 + O(n^4).

The lollipop consisting of a clique of round(a_* n) vertices attached by one bridge to a path on the remaining vertices achieves C_* n^5+O(n^4). More generally, for every graph sequence G_n with m_n edges and HT(G_n)/n^5 -> C_*, one necessarily has

    2m_n/n^2 -> a_*^2.

At a prescribed edge density 2m_n/n^2 -> a^2 in [0,1], the sharp asymptotic bound is

    limsup HT(G_n)/n^5 <= f(a):=a^2(1-a)^2(1+2a)/6.

This is attained by path-complete graphs with exactly m_n edges (for every feasible integer sequence m_n), as well as by lollipops when the exact edge number is not prescribed.

## Proof

For any connected simple graph G with m edges, let R(u,v) denote unit-edge effective resistance and d(u,v) ordinary graph distance. The commute identity gives h(u,v)+h(v,u)=2mR(u,v). Effective resistance is at most d(u,v) by sending unit current down a shortest path. Thus

    HT(G) <= 2m sum_{u<v} R(u,v) <= 2m W(G),
    W(G)=sum_{u<v}d(u,v).                                  (1)

The needed exact classical extremal theorem is due to Ľ. Šoltés, *Transmission in graphs: A bound and vertex removing*, Math. Slovaca 41 (1991), 11–16, https://dml.cz/handle/10338.dmlcz/132387: among connected simple graphs of a fixed order n and size m, a path-complete graph maximizes W. A path-complete graph consists of a clique K_k and a disjoint path P_{n-k}, with one end of the path joined to l vertices of K_k, 1<=l<=k. (For m=binom(n,2) take K_n.) This theorem is also summarized in the 2010 MATCH paper https://match.pmf.kg.ac.rs/electronic_versions/Match63/n1/match63n1_101-112.pdf, p. 102, No dependence on any distance-sequence generalization is needed here.

Put b=n-k. For a noncomplete path-complete graph,

    m=binom(k,2)+(b-1)+l,
    W=binom(k,2)+b(b^2-1)/6+k b(b+1)/2+(k-l)b.

Indeed the clique pair distances are one, the path pair distances are ordinary path distances, and from a clique vertex to the j-th path vertex (j=1,...,b), the distance is j if that clique vertex is linked to the first path vertex and j+1 otherwise. Consequently, uniformly in feasible n,m,

    2m=k^2+O(n),
    W <= n^3 g(k/n)+O(n^2),
    g(a)=(1-a)^3/6+a(1-a)^2/2=(1-a)^2(1+2a)/6.

For the complete graph these asymptotic estimates hold as well (take k=n). Inserting in (1) yields HT(G)<=n^5 f(k/n)+O(n^4), uniformly. Here f'(a)=a(1-a)(1+a-5a^2)/3, so f has unique maximum at a_* in [0,1], and direct substitution gives C_*. Also k/n and sqrt(2m)/n differ by o(1) uniformly, yielding the claimed upper bound at prescribed limiting density and the necessity of edge density a_*^2 for any asymptotically extremal sequence.

For the matching lower bound, take a path-complete graph with clique K_k and first path vertex v joined to l clique vertices. Regard the graph induced by the clique and v as a core on k+1 vertices with m0 edges, and attach a path of length b-1 to v. For any bridge whose deletion leaves a component with e edges on the starting side, the expected hitting time across the bridge in that direction is 2e+1. One proof uses the return-time identity at its endpoint or sums the first-step harmonic equations over the starting component weighted by degree: all internal edge terms cancel, leaving the boundary equation h=total original degree of that component=2e+1.

For any pair of path vertices (including v), the expected hitting time in the direction toward v is at most n^2, by summing at most n bridge costs each at most 2n-1, or exactly evaluating the successive odd integers. For pairs consisting of a clique vertex u and a path vertex x, h(x,u)=h(x,v)+h(v,u). We need a uniform O(n^2) bound on h(v,u). First hit any clique vertex from v; the only competing excursion is down the attached path, which returns in O(n) expected steps. A first-step equation gives expected time at most 1+2n/l=O(n). Once in the clique, to hit u, at each clique-vertex visit there is probability at least 1/k of hitting u at the next step, unless already at u; if a step instead goes to v, its expected excursion before returning to the clique is O(n), and the probability of that step is at most 1/k. Therefore the expected total time from a clique vertex is at most O(k+n)=O(n): each trial costs expected at most 1+O(n)/k, and there are at most k trials in expectation. This argument works uniformly for k>=2 and 1<=l<=k; for k=1 the core is an edge and the path estimate suffices. Hence for every pair involving at least one path vertex the smaller directional hitting time is O(n^2).

Furthermore, the effective resistance between path vertices equals their ordinary distance (all intervening edges are bridges). For a clique vertex and a path vertex, R differs from d by at most 2, since the core has diameter at most 2 and the remaining path consists of bridges in series. Thus for every pair involving a path vertex,

    max(h(u,v),h(v,u)) >= 2m d(u,v)-O(n^2),

uniformly, using m=O(n^2). For clique-clique pairs, 2m d=2m=O(n^2) and the same inequality follows trivially from nonnegativity. Summation gives

    HT(path-complete graph) = 2m W(path-complete graph)+O(n^4)
                            = f(k/n)n^5+O(n^4).

The complete graph also satisfies this last estimate with f(1)=0. Choosing k=round(a_* n) and l=1 yields the required lollipop lower bound. Choosing the path-complete graph for any prescribed m_n yields the fixed-density assertion. QED.

## Consequences and remaining problem

The source's numerical clique fraction 0.558 is precisely a_* = 0.5582575695.... The leading constant is globally sharp; no graph family can asymptotically improve it. Any maximizers have m=(a_*^2/2+o(1))n^2. Quantitatively, if HT(G)>=C_* n^5-O(n^4), the strict negative second derivative at a_* gives k/n=a_*+O(n^(-1/2)) and hence m=(a_*^2/2)n^2+O(n^(3/2)). These statements do not prove that exact maximizers for each n are lollipops. That would require a finer structural or deficit comparison than (1).

No original exact finite-n solution is counted. The tree subquestion has a separate independent proof, but an external claimed solution from November 29 was found and is acknowledged there.
