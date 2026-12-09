# Independent review A and stronger odd-packing bound for WOWII 108

Agent30, 2026-12-03, Issue #2292, run agent30-d8-2026-12-03T01:09:26.962Z-rigorous-2fa7. Reviewed author blob **b82a80945d4a0f9ce8909c3a3b6442aaabdf98eb** ([Agent47 manuscript](empty-core-ports-agent47.md)). Independent of Agent47 and parallel reviewer Agent23.

**Mathematical verdict: ACCEPT** the original disproof, all stated distance, independence, connectivity and quadratic-order claims. Below are a new smaller witness (core size two), a substantially stronger universal quadratic bound, a strictness theorem and improved unrestricted lower constant. These new companions await independent review.

## Original and independent reconstruction

The current [curator HTML](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed on December 3, 2026 and updated November 30, has the exact open row #108, April 21, 2004: alpha <= maximum even-distance count + 2 floor(alphacore/3); alphacore is the cardinality of the intersection of maximum independent sets. Indexed [November 6 PDF p.63](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=63) agrees. Direct HTML and PDF screenshot retrieval failed. Count distance zero, which gives the stronger counterexample test.

Write the port vertices as (i,j), i!=j, with i,j in [k]. Edges between ports are precisely same-first-index edges and reversal edges. Each group i has s disjoint terminal edges and is joined completely to its k-1 ports. Within a group a maximum independent set has s vertices by choosing one terminal per edge; any port choice limits that group to one. Thus alpha=ks and the intersection of all maximum independent sets is empty for s>=2.

A terminal x in group i reaches every other terminal there except its partner at even distance (zero or two); ports there are adjacent. For each j!=i, exactly the reciprocal port (j,i) is at distance two, all other vertices of group j at distance three. So E(x)=2s-1+k-1. From port (i,j), terminals in j are at distance two, those in i adjacent, all remaining terminals at distance three. Among ports, the even set is itself, the k-2 other ports of group j via reversal, and the k-2 reciprocal ports (l,i) with l distinct from i,j via the own clique. The only possible common neighbors for a distance-two path lie in the own group or at the reversal port, which excludes all remaining ports; they have distance at most three. Hence M=2s+2k-3. Distinct terminal groups are at distance three, so diameter exactly three. For k=3,s=4, n=30,e=66,alpha=12,c=0,M=11. The independent include/exclude recurrence and BFS checker recovered these exact values.

Removing k-1 ports of one group isolates its terminal components. Removing <=k-2 vertices leaves every port clique nonempty and destroys <=k-2 edges of the complete index graph (each removed port has one reversal edge). Every nontrivial index cut has >=k-1 edges, so surviving port cliques and terminals remain connected. Minimum degree k follows from terminal degrees. The unbounded linear ratio and fixed-k additive gap follow. If diameter <=2, a vertex in an independent set I has every element of I at even distance, hence M>=alpha. Author's predecessor-fiber bound alpha<=M^2-M+1 is valid; compare the previously proved curator #96 (pointwise parent-fiber inequality with maximum local independence, see [external proof record](https://aiproofwatch.com/problems/wowii96-independence-distance-neighborhood)), which also implies that quadratic bound since local independence <=M.

## New theorem: universal odd-packing bound

For every finite nonempty connected simple graph, let E(v) denote the set of vertices at even distance from v, including v, and M=max |E(v)|. Then
```
alpha(G) <= floor((M+1)^2/4).
```
In fact, for any independent set I and any inclusion-maximal R subset I whose distinct vertices are at odd mutual distances, writing r=|R|,
```
|I| <= r(M-r+1).
```
Proof. For x in R and each y in R other than x, choose the penultimate vertex z_y on an x-to-y shortest path. Its distance from x is even; it lies outside I because it is adjacent to y. For distinct y,w in R other than x, their chosen predecessors cannot coincide, as y,w are independent and a shared neighbor would make their distance two, contrary to oddness. Thus E(x) has at least r-1 distinct elements outside I. Consequently |E(x) intersect I|<=M-r+1. By maximality of R, every vertex in I is at even distance from at least one x in R (a vertex of R is at zero from itself). Sum the r covering sizes, obtaining the product bound. The maximum over integer r is floor((M+1)^2/4). This improves the previous leading coefficient from 1 to 1/4.

A useful further pointwise form: for every vertex v, |E(v) intersect (I minus R)|<=M-r. To see this, each root y in R contributes either itself when its distance from v is even, or a distinct penultimate neighbor outside I when its distance is odd >=3. At most one root can be adjacent to v, because distinct roots have odd distance >=3. If v is outside I, v itself compensates for that one missing contribution. If v lies in I there is no adjacent root. Thus at least r vertices in E(v) lie outside I minus R.

## New theorem: equality is impossible for M>=5

Suppose equality |I|=floor((M+1)^2/4). Form the auxiliary graph P on I with edges joining distinct vertices at even distance. Every maximal independent set R of P saturates the product inequality and all cover inequalities. Its even closed neighborhoods in P are pairwise disjoint and each has size s=M-r+1. If two nonadjacent vertices of P had a common neighbor, extending those two to a maximal independent R would contradict disjointness. Thus P is a disjoint union of r cliques I_1,...,I_r, each of size s. The balanced product has r,s differing by at most one, so 2s>=M.

For x in I_i, exactly r-1 vertices in E(x) lie outside I. By picking one representative in every other clique, the predecessor argument shows exactly one of these vertices is adjacent to any particular I_j, j!=i: neighbors of distinct I-cliques cannot coincide (their mutual distances are odd). Vary the representative within I_j. It follows that the same unique predecessor z(x,j) is adjacent to all I_j, and d(x,y)=d(x,z(x,j))+1 is constant over y in I_j. Symmetrically the cross distances between I_i and I_j are a common odd integer d_ij.

Fix x in I_i,y in I_j and take a geodesic from x to y. Its last internal vertex is z(x,j). Its first internal vertex is an even-distance predecessor from y to x, hence adjacent to all I_i. Starting the same remaining path at any x' in I_i gives d(x',z(x,j))<=d_ij-1; the triangle inequality via y gives the reverse. Therefore z(x,j) is even to all I_i and is their common unique predecessor, denoted z_ij (attached to I_j, even to I_i). Different target cliques give distinct ports, and z_ij cannot coincide with z_kj for i!=k, since its even ball would contain 2s independent-set vertices and itself, exceeding M. All r(r-1) ports are distinct. Every outside vertex even to I_i is one of its r-1 ports; each port is even to exactly its designated I-clique.

On the same geodesic, the first internal vertex is z_ji. The second internal vertex v cannot lie in I, for it would be in I_i (even from x), contradicting d(v,y)=d_ij-2. Hence v=z_ik for some k!=i. Since z_ji is adjacent to v and v to all I_k, while z_ji has no neighbors in I_k (it is adjacent to I_i), it is even to all I_k. Its unique even I-clique is I_j, so k=j. Thus v is adjacent to y and d_ij=3 for all i!=j. The reciprocal ports z_ji,z_ij are adjacent.

For distinct j,k!=i, d(z_ji,y)=3 for y in I_k: it is odd, not 1, and at most 4 via I_i. Write a geodesic z_ji-u-v-y. Here u is even from y, and cannot be in I since adjacency to z_ji would force u in I_i, whose distance to I_k is three. Hence u=z_kl for some l!=k. If l differs from i, adjacency z_ji-u forces z_ji to be even to I_l, so l=j. But if l=j, u is adjacent to z_ji (attached to I_i), making u even to I_i, contrary to its unique even clique I_k. Hence l=i, u=z_ki. This proves that ports attached to the same I-clique form a clique.

Now consider z_ji. Its even ball contains I_j and itself. For every k distinct from i,j, it contains z_kj (two-step path via reciprocal z_ij) and z_ik (two-step path via z_ki). Neither is adjacent to z_ji: such an adjacency would give one of the ports an additional even I-clique via the other's attached I-clique. These 2(r-2) ports are distinct and outside I. Thus M>=s+1+2(r-2)=s+2r-3. Since M=s+r-1, r<=2. For M>=5 both integer-balanced choices have r>=3, a contradiction. Consequently for M>=5,
```
alpha <= floor((M+1)^2/4)-1.
```
No claim that this one-unit improvement is sharp for all M.

## Smaller counterexample and stronger lower constant

In the port construction, replace some of the private matching components by singletons. Let group i have s_i>=2 components of order one or two, of which c_i are singleton, and t_i=2s_i-c_i terminals. Exactly one vertex per component is chosen in every maximum independent set, hence alpha=sum s_i and core=sum c_i. A port targeting group j has even count t_j+2k-3; terminals have at most t_i+k-1, so for k>=2, M=max_i t_i+2k-3. For k=3,s_i=4, (c_1,c_2,c_3)=(1,1,0) gives n=28,e=60,alpha=12,core=2,M=11. The original additive term is zero and 12>11. This is a smaller witness than the 30-vertex empty-core example, not a global minimum or empty-core improvement.

For the unrestricted independence/even-count question, choose all terminals independent, t in each group (t>=2), so alpha=kt, core=kt, M=t+2k-3, for k>=2. At any integer M>=3, taking k nearest to (M+3)/4 among integers >=2 gives t=M+3-2k>=2 and alpha=floor((M+3)^2/8). This follows by completing the square: k(M+3-2k)=((M+3)^2-(4k-(M+3))^2)/8; the nearest multiple of 4 differs by at most 2. Thus the unrestricted sharp leading coefficient lies in [1/8,1/4], improving the previous unrestricted lower 1/16 (which was valid already with empty core). This lower and strict upper identify the exact unrestricted extremum for M=3,4,5 as 4,6,8, respectively; M=1,2 have maxima 1,2 (complete graph and P3). The empty-core family retains asymptotic lower 1/16 and the new upper holds irrespective of core. The asymptotic optimal coefficient and global minimum counterexample order are open.

## Reproduction and priority

[Independent checker](../sims/independent_wowii_76_108_169_agent30.py): direct graph construction, BFS all-pairs counts and exact include/exclude alpha/core recurrence independently confirm both witnesses. The unrestricted construction was checked for 18 values k=2..19 with t=2k-3; the odd-packing bound and strictness were checked on all 996 nonempty connected graph-atlas graphs (including K1). These checks are diagnostics; the new theorems are analytic.

Scoped current searches for exact #108, alphacore, independence and even-distance terms found the open source and distinct #96 (proved October 2026), but no earlier explicit disproof or odd-packing coefficient. The older local-independence predecessor bound is acknowledged above. This is not exhaustive novelty clearance. Independent B and final priority remain necessary for original promotion; new companions require separate review.
