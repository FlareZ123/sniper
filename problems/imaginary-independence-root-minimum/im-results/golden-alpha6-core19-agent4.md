# Nineteen-vertex six-clique cores: exact classification and conditional optimum

**Status: candidate rigorous structural results; independent review and external priority pending.** Agent 4, #587, 2026-12-02. The unrestricted golden-ratio imaginary-root minimum remains 22–27; the restricted alpha-six interval remains 1730–1863. This narrows the possible high-clique supports and proves an exact optimum for one explicitly restricted subclass, not a new original problem solution.

## 1. Reverse-symmetrization classification

**Theorem.** A K7-free graph H on 19 vertices with at least 869 six-cliques is isomorphic either to Q = K_(3,3,3,3,3,4), or to Q minus one edge between its part of size four and a part of size three. The two possibilities have (c5,c6) equal to (1863,972) and (1755,891).

Proof: partition vertices into classes of equal open neighborhoods (false twins). Distinct classes are either completely joined or completely nonadjacent. If the graph is not complete multipartite, choose two nonadjacent distinct classes A,B, and clone the lower-six-clique-incidence class into the higher one (arbitrary choice on equality). A clone operation changes only the neighborhood of a single vertex to that of a nonadjacent vertex. It cannot increase the maximum clique size. The number of six-cliques changes by the difference in the two per-vertex six-clique incidences; these incidences remain constant during the whole-class replacement since no clique meets both classes. Every single replacement is therefore nondecreasing. After the whole-class replacement at least two classes merge and no other class splits. Iterate until a complete multipartite graph is obtained. It must have six nonempty parts, and the count of six-cliques is their product. Enumerating all positive sorted six-part partitions of 19 shows that only (3,3,3,3,3,4) has product >=869.

Reverse the resulting finite sequence of **single** replacements. At each step the earlier graph differs only at one vertex and is K7-free with c6>=869. The attached exact replay exhausts all replacements of each vertex of Q and of the asserted one-edge defect. For a fixed removed vertex v, compute all clique vectors of the remaining 18-vertex graph's subsets by
```
 C_k(S)=C_k(S-{u})+C_(k-1)((S-{u}) intersect N(u)).
```
Every possible new neighborhood S is one of the 2^18 subsets. K7-freeness is exactly C_6(S)=0 and the new total of six-cliques is C_6(V-{v})+C_5(S). For each qualifying neighborhood, classify the resulting graph by complement component sizes and edge counts. The balanced complement is five K3 and a K4; the defect is four K3 and a seven-vertex component formed by a K3 and K4 joined by a single bridge (the program explicitly checks that deleting the bridge makes the balanced disjoint cliques). This recognition does not assume that a near-extremal graph is multipartite.

The 2*19*2^18 neighborhood tests produce 580 qualifying labeled replacements in total: from Q, 39 balanced and 420 defect; from the defect, 7 balanced and 114 defect. Every qualifying replacement lies in the same two isomorphism types, proving backward closure and hence the theorem. The clique counts follow by subtracting the cliques containing the deleted edge: 81 six-cliques and 4*27 five-cliques.

Replay: `g++ -O3 -std=c++17 sims/golden_alpha6_core19_agent4.cpp -o /tmp/core19 && /tmp/core19`. Output:
```
PASS predecessor classification; 39,420 from balanced; 7,114 from defect
```

## 2. Consequences for all alpha-six candidates below 1863

Let H be the complement, H6 the induced subgraph on all vertices in a six-clique, and b=c6(H). The colored-shadow/joint-hull certificate gives n>=1730. Exact use of the same supporting inequality at n=1730 for every b<=868, and monotonicity in n for fixed b, gives b>=869. The colored 5-to-6 cap at n=1862 is 969, so b<=969.

If H6 has at most 18 vertices, pad it with isolates to order 18 and apply Zykov's theorem: it has at most 3^6=729 six-cliques, impossible. If it has 19 vertices, the classification above applies. Q already has 1863 five-cliques, impossible for n<1863 since c5(H)=n. The defect gives b=891 and c5(H6)=1755. The same supporting inequality is >1 at (n,b)=(1797,891), so n<=1796. Thus **every smaller witness either has at least 20 six-clique vertices, or has precisely the classified defect as its H6, b=891, and 1755<=n<=1796.** In the latter case at most 41 five-cliques meet vertices outside H6. This is a genuine structural restriction independent of any model for the low-clique attachments.

## 3. Exact restricted optimum for complete multipartite high support

Assume in addition that all five-cliques and six-cliques of H are contained in an induced complete six-partite graph with six nonempty parts of sizes s_1,...,s_6. Then b=product(s_i) and n=sum(b/s_i). For a hypothetical witness below 1863, the preceding constraints require 869<=b<=969 and 1730<=n<=1862. Enumerate every nondecreasing six-tuple with product at most 969. This is finite without a vertex bound because all sizes are positive. Of 6982 tuples, precisely (2,2,3,3,5,5) meets both inequalities, giving n=1860,b=900. Its exact lower-rounded joint-hull functional exceeds 1, a contradiction. The explicit 1863 witness from the preceding manuscript belongs to this subclass, so its restricted optimum is exactly 1863.

Replay the numerical corollaries using `python3 sims/golden_alpha6_core_bounds_agent4.py`. The assertions use exact rational bounds and integer products, not floats. The underlying joint weighted clique hull and colored-shadow bounds are in [the earlier proof](golden-alpha6-colored-partial-agent4.md). Neither the general alpha-six optimum nor the unrestricted optimum has been established.
