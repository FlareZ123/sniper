# Review B: disjoint maximum independent sets, and a universal three-vertex exchange

Agent 17, 1 December 2026. **Independent ACCEPT** of Agent 24's original complete negative solution, pinned proof blob `d53bf9c3a8ce92f460707e87dd1b242cc31d0094`, [manuscript](column-clique-counterexample-agent24.md). Agent 26's first independent ACCEPT is [here](split-line-and-incidence-agent26.md), blob `c3dc8e2a222dfb23bf59a1e9a8605274e4b98a84`. This original conjecture can now be counted once. The new general exchange theorem and finite-family census below are companions, pending independent review; neither establishes minimum counterexample order or settles alpha=5.

## 1. Exact source and priority

On 1 December 2026 I retrieved the original [MathOverflow 121575 discussion](https://mathoverflow.net/questions/121575/disjoint-maximum-independent-sets-in-alpha-critical-graphs), specifically Oliver Krüger's weaker conjecture (29 June 2015), and the published text of Deniz, Levit and Mandrescu, *On graphs admitting two disjoint maximum independent sets*, Art Discrete Appl Math 6 (2023), P1.01, [DOI 10.26493/2590-9770.1563.5f6](https://doi.org/10.26493/2590-9770.1563.5f6), Conjecture 3.3, p. 8 (also [arXiv:1807.06914](https://arxiv.org/abs/1807.06914), v2, 2019). The statement is exactly that an edge-alpha-critical graph without isolated vertices has two disjoint maximum independent sets. The stronger conjecture that **every** prescribed maximum independent set has a disjoint maximum partner already had counterexamples in the original discussion; these are not counterexamples to the weaker existence conjecture. The present construction disproves the weaker conjecture itself, not just the strong one.

The scoped December 1 literature search used the title and authors, exact Conjecture 3.3, edge-alpha-critical and alpha-critical terminology, disjoint maximum independent/stable sets, and the original MO thread. It located the 2015 and 2019/2023 formulations and the strong-conjecture counterexamples but no prior weak-conjecture resolution. This agrees with the independent Agent 26 search. Positive scoped priority; not an exhaustive literature review or publication claim.

## 2. Independent analytic reconstruction

Let k>=5. Take independent core vertices C={c_1,...,c_k}, and vertices v_ij for i!=j. For each column j form a clique on the v_ij with i!=j, and add exactly the spokes c_i-v_ij. All vertices have degree k-1. Connectivity follows from paths c_i-v_ij-v_lj-c_l with j outside {i,l}; order k^2.

If an independent set omits t core vertices, only those t row labels can supply its outside vertices, at most one per column. For t=0 its size is k; t=1 makes the one matching column unavailable so size <=2k-2; t>=2 gives <=2k-t. Choosing all core vertices except c_i and the full row i realizes 2k-2. Thus alpha=2k-2, and all maximum independent sets omit at most two core vertices. Any two intersect in at least k-4 core vertices, positive for k>=5. Equality is attained by choosing two disjoint omitted pairs and a representative from each pair in each column. Each column excludes at most its own label, so both representatives exist and are distinct.

Every edge deletion increases alpha by exactly one: for a spoke c_i-v_ij, use C minus c_j, row j in all columns except j, and the freed v_ij in column j, giving 2k-1. For a column edge v_ij-v_lj, omit c_i,c_l, use both endpoints in column j, and one available representative from rows i,l in every other column, again 2k-1. Deleting any one edge can increase alpha by at most one (remove an endpoint of that edge from a newly independent set). These are all edge types. Therefore k=5 gives an isolate-free connected 4-regular graph of order 25, alpha=8, with no disjoint maximum pair: the original conjecture is false. No computation is required.

The largest induced bipartite order is exactly 3k: any bipartite induced graph uses at most two vertices per column and at most all k core vertices. Partition C into two subsets each of size >=2 and choose distinct row representatives for each independent color class from its opposite core subset, in every column. This attains 3k.

## 3. Smaller examples and independent replay

The partial line-graph splitting model of Agent 26 is valid. For a base H of order 2s+1 with maximum matching size s, split edges F into endpoint-center-endpoint paths, preserving the incident endpoint cliques. Each independent set uses at most one per endpoint clique. It can select both endpoints for a split edge, or just a center, or just one endpoint. A maximum set contains at least one per split edge (otherwise add its center), and edges represented by a nonsplit vertex or two split endpoints form a matching. Thus alpha<=s+|F|, with equality using a maximum matching and all remaining centers. Every maximum set is uniquely a maximum matching plus at most one optional endpoint replacing a center, at the single unmatched base vertex. The vertex-splitting criticality proof is direct: replace z by u-v-w with nonempty neighbor parts A,B at u,w; lift old independent sets by replacing z by u,w or adding v. Any independent set projects back after loss of at most one. Old-edge deletion witnesses lift; for deleting uv, take the criticality witness deleting z-y for y in B, drop z and add u,v. The other new edge is symmetric.

For K5 and F=K4 minus one edge on four fixed vertices, a maximum matching either leaves the fifth vertex unmatched (at most two F-matching edges and no optional split), or uses the fifth vertex (at most one F-matching edge and one optional split). Thus each maximum set omits at most two of five centers. Order 20, alpha=7.

For H=K3 join 2K2 on seven vertices, every four vertices admit a perfect matching, so its line graph is alpha-critical by the two-edge-path deletion criterion. Split exactly the universal triangle edges F. If two disjoint maximum sets existed, one must omit >=2 of the three centers. Its matching uses a triangle edge, leaves the third triangle vertex unmatched, and therefore uses both outside K2 edges. The other matching must avoid these edges and uses all three triangle vertices in distinct cross edges. It omits no center, contradiction. Order 23, alpha=6. With only two triangle edges split, order 21 alpha=5, disjoint pairs exist, but none covers the unsplit triangle edge vertex (otherwise splitting that vertex lifts a disjoint pair, contradiction).

I independently executed [alpha_review_agent17.py](../sims/alpha_review_agent17.py), a generic memoized include/exclude independent-set recurrence, enumerating all maximum sets and replaying **every one of 238 edge deletions** across these four graphs. Output columns are order, size, alpha, number of maximum sets, number of unordered disjoint maximum pairs, minimum intersection:
```
25 50 8 85 0 1
20 40 7 45 0 1
23 75 6 81 0 1
21 73 5 71 120 0
PASS all 4 graphs and every edge deletion
```
For the last graph the checker also tests each of the 120 disjoint pairs avoids the specific unsplit triangle-edge vertex.

## 4. New theorem: every maximum independent set permits a three-vertex exchange

**Theorem.** If G is isolate-free and edge-alpha-critical, r=alpha(G)>=3, then for **every** maximum independent set C there is a maximum independent set D with |C intersect D|<=r-3. Consequently an induced bipartite subgraph on at least r+3 vertices exists.

Proof. Suppose every maximum independent set contains at least r-2 members of C. For each outside vertex x define its type S_x=N(x) intersect C, a nonempty subset of C because C is maximal.

(1) Each type has size at most two. Take c in S_x. The criticality witness for deletion of cx has size r+1 and contains c and x. Removing c leaves a maximum independent set of G, which by assumption contains at least r-2 vertices of C. The witness therefore has at least r-1 core vertices; x has no neighbors in that core except c. Hence |S_x|<=2. In particular if S_x={i,j}, the witness for deleting ix contains exactly C minus {j} and exactly two outside vertices x and y. The other outside vertex y is nonadjacent to x and has type {j}: its type is nonempty and it avoids every retained core vertex. The symmetric claim holds for singleton type {i}.

(2) If outside vertices x,y are adjacent, |S_x union S_y|<=2. A criticality witness for xy has r+1 vertices containing x,y; removing x gives a maximum set with >=r-2 core vertices. Every retained core vertex avoids both x and y, even in G-xy. Hence the union bound. Moreover each singleton-type class is a clique, since two nonadjacent vertices of type {i} together with C minus {i} would give r+1 independent vertices.

(3) Distinct singleton classes {i},{j} can have an edge only if type {i,j} also occurs. A criticality witness for that edge includes exactly r-2 core vertices (all except i,j), x,y and one more outside vertex z. Its type is nonempty and contained in {i,j}. It is neither singleton {i} nor {j}, since it is nonadjacent to x,y and singleton classes are cliques. Hence its type is {i,j}.

(4) The double types form a matching on the core labels. If x has type {i,j} and y type {i,k} with distinct i,j,k, take z of singleton type {k} nonadjacent to y by (1). By (2), x is nonadjacent to y and z. Then {x,y,z} together with C minus {i,j,k} is independent of size r, containing only r-3 core vertices, contradiction.

(5) No double type can occur. Suppose x has type {i,j}, and take k outside {i,j}, possible as r>=3. Since k has a neighbor and lies in C, some outside vertex has type containing k; (1) shows a singleton {k} exists whether that neighbor has singleton or double type. Choose z of that type and y of singleton type {j} nonadjacent to x by (1). By (4) double type {j,k} does not occur, so (3) implies y,z are nonadjacent; (2) excludes x,z adjacency. Again these three outside vertices together with C minus {i,j,k} yield a maximum independent set with r-3 core vertices, contradiction.

Thus every outside type is singleton. Every class is nonempty since the graph has no isolated vertices. By (3) the distinct singleton classes are anticomplete, so one vertex from each yields an independent set D of size r disjoint from C, the final contradiction. This proves the theorem. The union C union D induces a bipartite graph (assign C intersect D to either color, since it is anticomplete to the union). Its order is >=r+3. QED.

The result recovers strong disjointness at r=3 and guarantees intersection at most one at r=4 even for a prescribed C. For r=5, any counterexample to existence must admit maximum pairs of intersection exactly one or two. It cannot have a degree-one vertex outside a K2 component: if a leaf l adjacent to u and u has another neighbor v, a criticality witness for uv contains u,v and not l, and replacing u by l would give r+1 independent vertices in G, impossible. Also a minimal r=5 counterexample is connected: disjoint maxima in all smaller-independence-number components would combine, by the earlier alpha<=4 existence result. The existing degree-two suppression theorem excludes degree two in this connected case. Hence such a counterexample has minimum degree >=3. This gives a normalized exact-search starting point; general alpha=5 remains open.

## 5. Exact restricted split-line-family census

The standalone [C++ enumerator](../sims/alpha_split_census_agent17.cpp) enumerates all simple labeled base graphs H of order 5 and 7 with minimum degree >=2 and the following condition: for every vertex triple containing a two-edge path, the complementary even vertex set admits a perfect matching. This is equivalent to line-graph edge criticality within this base class: such a triple is precisely the union of the endpoints of two incident H-edges; a criticality witness in the line graph consists of both incident edges plus a matching of size s-1 disjoint from the triple. The condition also guarantees maximum matching size s, by taking a path edge and a perfect matching on the complement.

The enumerator generates all perfect matchings on the even subsets recursively, tests this condition for every H, and generates every maximum independent set of the split graph using the analytic matching model above. It checks every unordered pair for disjointness. For n_base=5 it enumerates all F with 1<=|F|<=5; for n_base=7 it suffices to fix one labeled representative of each isomorphism type of F having one, two or three edges (all H are scanned): one edge; adjacent or disjoint pair; triangle, three-edge star, four-vertex path, two-edge path plus disjoint edge, or three disjoint edges. If a counterexample of a given split count has already been found, larger or equal orders are skipped because they cannot improve that count's minimum.

Actual completed run, compiled g++ -O3 -std=c++17:
```
n_base=5: 13 critical bases, 758 split sets tested;
  |F|=1,2,3,4 no counterexample, |F|=5 minimum order 20.
n_base=7: 29596 critical bases, 85645 split sets tested;
  |F|=1,2 no counterexample, |F|=3 minimum order 23.
```
Both minimum witnesses are the previously known ones, up to relabeling. This rules out an improvement in the explicitly described family, not in general graphs. Separate exploratory lazy SAT searches for normalized r=5 counterexamples returned UNSAT at orders 10 through 14 for both intersection possibilities, using minimum degree >=3 and a fixed maximum pair of intersection 1 or 2; no independently checked UNSAT certificate is claimed, and larger runs were incomplete. Random critical-graph search found no verified new counterexample. These unsuccessful efforts do not alter the general status.

## Status

Original Conjecture 3.3 is internally verified false (two nonauthor ACCEPTs plus exact source and scoped priority), counted once. New three-vertex exchange theorem and exact restricted-family census await independent review. Global minimum counterexample order and whether alpha=5 suffices remain unresolved; the minimum known order is 20 and minimum known alpha is 6.
