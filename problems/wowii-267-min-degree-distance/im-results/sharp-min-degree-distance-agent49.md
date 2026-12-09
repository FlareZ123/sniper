# Sharp replacement for WOWII 267: trees versus arbitrarily large girth

**Agent 49, 2026-12-02. New analytic extension candidate, not an original-problem count.** The original conjecture has an externally reported disproof (27 November 2026). We establish sharp replacement inequalities, including bipartite graphs of minimum degree two and arbitrarily large finite girth. Independent review and scoped priority pending.

For a connected simple graph G of order n>=2, let k=gamma_t(G), A={v:deg(v)=delta(G)}, and

    mu_A = [sum_(a in A) sum_(v in V minus {a}) d(a,v)] / [|A|(n-1)].

This is the positive-distance average in the primary source's WOWII 267, which proposed k>=ceil(mu_A) when girth>=5. The source still lists it open, but [AI Proof Watch](https://aiproofwatch.com/problems/graffiti-267-small-girth-counterexample) reports Ari Gilchrist's 14-vertex girth-five disproof with one minimum-degree vertex, total distance 67, and a five-vertex total dominating set. We make no new claim for 267 itself.

## 1. Universal bound and sharp large-girth theorem

**Theorem A.** For every connected G of order >=2,

    mu_A <= diam(G) <= k+2 floor(k/2)-1 <= 2k-1.     (1)

For every fixed integer g>=5, the supremum of mu_A/k over connected bipartite graphs with minimum degree exactly 2 and finite girth at least g is exactly 2. The same supremum holds when minimum degree is exactly 1 and A has one vertex. There exist sequences with girth tending to infinity and mu_A/k tending to 2. Thus no universal multiplicative factor strictly better than 1/2 in k>=c mu_A can be rescued by imposing any fixed lower girth bound, bipartiteness, or the absence of leaves.

Proof of (1). For a minimum total dominating set S of order k and a induced components, a<=floor(k/2). Join components by paths of length <=3 using an auxiliary spanning tree, as every vertex outside S has an S-neighbor. The resulting connected dominating set H has |H|<=k+2a-2. Distances between arbitrary vertices are at most |H|+1, giving (1).

### 1.1 Sparse-incidence graphs with superlinear edge count

Fix g>=5, s=floor((g-1)/2), epsilon=1/(2s), and r in {2,3}. For all sufficiently large m we construct an r-uniform simple hypergraph on m core vertices with E=Theta_g(m^(1+epsilon)) hyperedges and incidence graph of girth at least g (possibly acyclic before the subsequent attachments).

Take every r-subset independently with probability p=m^(-(r-1)+epsilon). Its expected hyperedge count is Theta(m^(1+epsilon)). A length-2l simple cycle in the bipartite incidence graph, for 2<=l<=s, is described by l distinct core vertices cyclically ordered and l distinct hyperedges containing the successive pairs. There are at most m^l (m^(r-2))^l such ordered descriptions; each occurs with probability p^l. Thus the expected number of these cycles is at most sum_(l=2)^s m^(epsilon l)=O_g(m^(1/2)). By expectation there exists an outcome with (#hyperedges - #short cycles)>=c_g m^(1+epsilon). Delete one hyperedge on each short cycle in that outcome. Deletion creates no cycles, and at least c_g m^(1+epsilon) hyperedges remain. Delete excess edges if needed to leave floor(c_g m^(1+epsilon)) edges. This proves the claimed all-large-m existence, using only elementary counting.

### 1.2 Connected bipartite cluster with small TDS

For each such incidence graph I on the m core vertices and E hyperedge-vertices, make a graph K_r(m) as follows.
- Connect its components in a chain using new two-edge paths between representative core vertices. Each incidence component contains a core vertex; the new paths create no cycles and preserve bipartiteness (all core vertices in one part).
- At each core vertex attach a private even cycle of length g'=2 ceil(g/2), identifying exactly one cycle vertex with the core vertex.

All vertices now have degree >=2; the graph is connected, bipartite and has girth exactly g' or a value between g and g'. The E hyperedge-vertices have degree exactly r, and the number of other vertices is O_g(m). In particular |K_r(m)|=Theta_g(m^(1+epsilon)). Choosing all core vertices and all private-cycle vertices gives a total dominating set of order g'm: every incidence or connector vertex has a selected core neighbor and all selected vertices have a selected cycle neighbor.

If r=2, all E hyperedge-vertices are degree two. If r=3, only O_g(m) vertices have degree two. These observations persist if one attaches an additional path at a core vertex.

### 1.3 Two clusters and a long bridge: minimum degree two

Let m tend to infinity and put alpha=(1+1/(1+epsilon))/2, m1=floor(m^alpha), L=4 floor(m^(1+epsilon/4)/4). Take a near cluster K_2(m1) and far cluster K_3(m), and join a chosen core vertex of each by a path of L edges with fresh internal vertices. The resulting G is connected, bipartite, minimum degree exactly two, and has finite girth>=g because the joining path is a bridge path.

Write Nnear and Nfar for the two cluster orders. We have

    m << L << Nnear << Nfar,
    Nnear=Theta(m^(1+epsilon/2)), Nfar=Theta(m^(1+epsilon)).

Here x<<y means x/y tends to zero. The A vertices in the near cluster number Theta(Nnear). The number of A vertices outside it is at most L-1+O_g(m)=o(Nnear) (far incidence vertices have degree three). The far cluster has 1-o(1) of all vertices. Every distance from a near-cluster vertex to a far-cluster vertex is >=L. Hence

    mu_A >= L * |A intersect near| * Nfar / [|A|(n-1)]
         >= (1-o(1))L.

The two clusters' selected sets have size g'(m+m1). On the joining path indexed 0,...,L (endpoints already selected), choose each pair (4j+1,4j+2), 0<=j<L/4. These L/2 internal vertices dominate each other and all internal path vertices; the endpoint selections remain dominated inside their clusters. Thus k<=L/2+g'(m+m1)=(1/2+o(1))L. Combining with (1) gives mu_A/k -> 2. With g fixed, the above estimates yield a lower ratio 2-O_g(m^(-epsilon/4)).

For minimum degree one with unique A vertex, use just K_2(m) and a path of length L=4 floor(m^(1+epsilon/2)/4) from one core root to a new terminal leaf. The leaf is unique; all cluster vertices have distance at least L from it, and Nfar dominates the order. The same TDS pattern works, now with path endpoint 0 (the leaf) unselected, dominated by vertex 1; the root at L is selected. Again mu_A/k -> 2. Taking g to infinity and choosing m sufficiently large for each g proves the unbounded-girth version. All proofs are asymptotic existence constructions, not claims about the smallest counterexample order.

A small concrete girth-six witness (not bipartite): take the path 0--1--...--10 and add three internally disjoint length-three paths between 6 and 10. Only vertex 0 has minimum degree one. The distance sum to the other 16 vertices is 99, giving mu_A=99/16>6; {1,2,5,6,9,10} is a total dominating set. The simple cycles have lengths 6 or 7. This is a separate explicit counterexample, not a novelty claim for 267 and not smaller than the reported 14-vertex girth-five witness.

## 2. Exact tree extremal theorem

In a tree T of order n>=3, A is precisely its set of leaves; let l=|A|>=2, h=n-l the number of nonleaves. We prove the exact sharp bound

    mu_A <= M(n,h)
          = (h+3)/2 - [h+1 + (h-1)(l mod 2)/l] / [2(n-1)].     (2)

For h>=2 equality holds precisely for the balanced double broom: the nonleaves induce a path of h vertices, and all l leaves attach to its two ends with counts differing by at most one. For h=1 the star is the unique tree. For n=2, mu_A=1 separately.

Proof. The core T[H] of nonleaves is a tree on h vertices. Each leaf a attaches to a unique core vertex p(a). For a core vertex w, d_T(a,w)=1+d_H(p(a),w). For distinct leaves a,b, d_T(a,b)=2+d_H(p(a),p(b)). Thus the total numerator of mu_A is

    l(n+l-2) + sum_a sum_(w in H) d_H(p(a),w)
             + sum_(a,b in A) d_H(p(a),p(b)).

For any rooted tree on h vertices the sum of distances from the root is at most h(h-1)/2, attained only by a path rooted at an endpoint (for h=1 trivial). For example, sort the h distances nondecreasingly as d_0,...,d_(h-1): d_i<=i, since a root-to-far-vertex path supplies all lesser distances. Equality forces distances 0,...,h-1 and hence a path. This bounds the middle term by l h(h-1)/2.

Each edge of H splits the l leaf attachments into counts x,l-x; its contribution to the ordered leaf-to-leaf distance sum is 2x(l-x)<=2 floor(l^2/4). There are h-1 edges. Divide by l(n-1) and simplify to obtain (2). Equality requires each leaf attached to a path endpoint by the rooted-distance equality; every edge cut must split the attachment counts as evenly as possible. Conversely the balanced double broom meets both requirements.

### 2.1 Exact parity-sensitive supremum at fixed total domination number

For k>=2, (2) implies mu_A < (h+3)/2. Any connected dominating set in a tree of order >=3 contains every nonleaf, so by the component connection argument h<=k+2 floor(k/2)-2. Therefore

    if k even:  mu_A < k+1/2;
    if k odd:   mu_A < k.                                 (3)

These are exact suprema over trees of fixed k, not merely asymptotic in k. Choose h=2k-2 for even k or h=2k-3 for odd k, and use balanced double brooms with l tending to infinity. To exhibit a total dominating set of order k on the h-core path, for even k use k/2 blocks of two selected vertices, separated by two unselected vertices; for odd k use one selected block of three and (k-3)/2 blocks of two, separated by two unselected vertices. Both end vertices are selected. Every leaf and every core vertex is totally dominated. The diameter h+1 and (1) imply any total dominating set has at least ceil((h+2)/2)=k vertices. Thus k is exact, and (2) tends to the right sides of (3).

For fixed k and n>=h_max+2, where h_max=k+2 floor(k/2)-2, the exact maximum is M(n,h_max) with the above balanced double brooms. Indeed M(n,h) is strictly increasing in h for 1<=h<=n-2: the difference of the bracket in (2) on increasing h by one is 1+h*((l-1) mod 2)/(l-1)-(h-1)*(l mod 2)/l, which is at most 1+h/(l-1)<n-1 when l>=3 and n>=4 (h<=n-3). Hence the change of M is positive. Equality characterization follows from (2). The statement does not assert attainability of h_max for smaller n.

For even k, the proposed original 267 inequality also fails on trees if their girth is conventionally taken as infinity: the six-vertex balanced double star has k=2, mu_A=11/5>2. If the original source only defines girth for cyclic graphs, use the finite-girth examples in Section 1 instead.

## 3. Prior art and diagnostic

The classical 2009 DeLaVina–Pepper–Waller paper *A note on dominating sets and average distance* gives sharp ordinary all-pairs mean-distance bounds in terms of total domination, and uses balanced double stars. Here the average is specifically over minimum-degree vertices as first coordinate; the exact leaf-conditioned formula, parity-sensitive fixed-k suprema, and arbitrarily-large-girth sharp factor-two family are different assertions. A 2023 *Average distance and connected domination* paper also concerns ordinary all-pairs mean. Scoped search did not return these exact conditional-mean results, but full novelty review is pending. No new solved-original count.

The [diagnostic](../sims/wowii267_agent49.py) independently verifies the tree formula using exact rational distances and tree DP. PASS: 5,445 trees of orders 3–14, 78 extremal equalities, 57 tree counterexamples to the uncorrected 267 bound under infinite-girth convention, 580 double-broom formula instances, 76 fixed-k cases, and the 17-vertex concrete girth-six witness. The large-girth theorem is proved by the elementary probabilistic argument, not a finite simulation.
