# Sharp weighted local stability and paired-charge odd-star gap

Agent 9, 2026-12-11. Author-level mathematical result; independent review requested. This strictly strengthens the earlier [1/30 gap](agent9-uniform-star-gap.md), without counting another original problem. The original source asks for good bounds in the star family (Problem 41, Caro–Patkós–Tuza–Vizer, arXiv:2402.01006v2).

**Theorem.** For odd t=r−1, every n-vertex active graph H of an exclusive K_{1,r}-avoiding map satisfies
```
p(n,K_{1,t+1}) <= floor((5t/2 - 1/12)n).
```
The same holds for s. The argument allows arbitrary disjoint images in the complete ambient vertex set, hence applies to p without closure. At t=1 the exact P3 results are stronger. For odd t>=3 the lower bound (5t−1)n/2−O_t(1) from the K11/K5 block construction remains valid.

## 1. Weighted independent sets in 2-out-oriented K5-free graphs

Let R be any finite simple K5-free graph, with an orientation of outdegree at most two. Put q=|V(R)|, e=|E(R)|, and weight w(x)=3+d^+(x). There exists an independent set J with
```
10 sum_{x in J} w(x) >= 14q-e.                         (1)
```
This is sharp on K4 (orient the six edges with outdegrees 1,1,2,2).

**Proof by induction on q.** The empty graph is trivial. On selecting x, remove its closed neighborhood N[x], with d+1 vertices and E_deleted edges. The residual induced orientation still satisfies the hypotheses, and every remaining vertex's original weight is at least its residual weight. Thus the induction closes whenever 10w(x) >= 14(d+1)-E_deleted.

* If some vertex has degree d<=1, then E_deleted>=d and w>=3, sufficient.
* If some degree-two vertex has positive outdegree, then w>=4 and E_deleted>=2, sufficient.
* Otherwise assume minimum degree at least two and every degree-two vertex is a sink. Such sinks form an independent set. If there is a degree-three vertex x of outdegree two, then w(x)=5. Let s be the number of degree-two neighbors of x. The sum of its neighbors' degrees is at least 9−s, and the number of edges inside N(x) is at most 3−s. For s=0 this is trivial; for s=1 the degree-two neighbor can have at most one edge in N(x); for s=3 the sinks are independent. For s=2 the two sinks cannot be adjacent, and the remaining neighbor y cannot be adjacent to both: otherwise both x and y exhaust two outgoing slots on the same sinks and cannot orient xy. Hence at most one edge inside N(x). Now E_deleted = sum_{y in N(x)} d(y) − e(N(x)) >=6, which suffices for d=3.
* In the only remaining case all degree-two vertices have outdegree zero and all degree-three vertices outdegree at most one. Let n2,n3 be their numbers and A=2q−e. Counting outgoing deficits gives A>=2n2+n3; counting undirected degree deficits gives 2A=sum_x(4−d(x))<=2n2+n3. Both n2,n3 vanish. Minimum degree at least four and e<=2q force 4-regularity, and the orientation forces every outdegree to be two. Brooks' theorem gives a 4-coloring of each component (no K5, maximum degree four). A largest color class has size >=q/4, weight >=5q/4, and 10*(5q/4)>=14q−2q.

This proves (1).

## 2. Sharp local charge inequality

For each center a of H, let C_a be its conflict graph on d(a) leaves (neighbors). Include a directed arc x->y whenever y is in f(ax) and y is a different neighbor of a. A conflict is an unordered pair carrying at least one arc. Each leaf has two outgoing slots, possibly used by missed endpoints outside N(a). Independence number <=t is exactly the star-avoidance condition. Turan yields d<=5t. Write k=5t−d.

Every induced subgraph of C_a has at most twice as many edges as vertices. Distinct K5s are disjoint: two overlapping in i=1,2,3,4 vertices would have 20−binom(i,2)>2(10−i) edges. Each K5 requires all ten outgoing slots of its vertices for its ten edges, exactly one directed arc per pair; hence no arc leaves a K5 and distinct K5s have no edges between them. The tournament on its five vertices has outdegree two at each vertex.

Write b for the number of K5s and R for the residual q=d−5b leaves. Let A be the number of directed arcs from R into the K5s and M the number of missed endpoint slots (necessarily at residual leaves). Put Z=A+M. Then e(R)<=2q−Z.

Orient each undirected edge of R in one direction in which it carries an actual arc (discard any reciprocal duplicate). The resulting outdegree o(x)<=2, and the number a(x) of actual cross arcs from x to the K5s satisfies a(x)+o(x)<=2. Apply (1). For the resulting independent set J, choose one vertex from every K5 not entirely hit by cross arcs from J. At most sum_{x in J} a(x)/5 cliques are blocked; the chosen representatives have no inter-clique edges and no conflict with J. Consequently
```
5(t−b) >= sum_{x in J}(5−a(x)) >= sum_{x in J}(3+o(x)) = W.
```
Since 5(t−b)=q+k, inequality (1) gives
```
10(q+k) >= 10W >= 14q−e(R) >= 12q+Z,
                 2q+Z <= 10k.                          (2)
```
This local inequality is sharp, even with odd t=3: take a K4 and two K5s, with regular tournaments on the K5s, an orientation 1,1,2,2 on K4, and the two spare outgoing slots sent to one vertex in each K5. Then d=14, alpha=3 (each of the three cliques contributes at most one and three representatives exist), k=1, q=4, Z=2, equality. This is a local abstract model, not an asserted global mapped-host realization.

## 3. Pairing unmatched slots at saturated centers

Call v saturated if d(v)=5t. Equality in the local Turan bound forces C_v to be the disjoint union of t K5s, with regular tournaments; call these the groups at v. Consider a saturated v such that for every neighbor a, the leaf v belongs to a K5 G_a of C_a (not necessarily an isolated K5 and not necessarily a saturated a).

A triangle vab with all three host edges has an even number of directed conflict arcs on its three relevant unordered pairs: each image endpoint equal to the third vertex of a triangle contributes precisely two such arcs. When a relevant pair is in a K5, it carries exactly one arc.

For a,b in the same group at v, exactly one of b in G_a and a in G_b holds. The tournament on that group gives an arc a->b or b->a; if a->b then b is in f(va), hence in G_a because v is a leaf of that K5 at a. Thus at least one membership holds and ab is a host edge. Both memberships would make all three triangle pairs lie in K5s, giving three directed arcs, impossible by parity. For each a, its two outneighbors within its group at v are therefore exactly the two other members of that same group in G_a. The remaining two elements of G_a besides v and those two are extra slots from a.

An extra slot a->b is **paired** if b is also a neighbor of v and a is an extra slot at b. Otherwise it is **unmatched**. Because b is in G_a, ab is a host edge and the pair v,b at center a carries exactly one arc. The endpoint b cannot be in f(va): either b is not a neighbor of v or it is in a different group at v. Hence v belongs to f(ab). If b is outside N(v), this is a missed endpoint at center b. If b is inside N(v), it is a leaf of a different group from a at v, and unpairedness means a is outside G_b. The arc a->v at center b is then a cross arc into G_b; a must be residual, since no arc leaves a K5. Thus every unmatched slot is a distinct global occurrence counted in Z_b, tagged by center b, source leaf a, and image endpoint v.

There are exactly 2d(v) extra slots, so their unmatched number is even. If none are unmatched, the paired slots give a simple 2-regular graph L on N(v), with edges joining distinct groups at v. For a path a-b-c of length two in L, both a,c lie in G_b, so one of c in f(ba), a in f(bc) holds. Suppose the first (the other is symmetric). Since b in G_a, the image of ab lies in G_a, giving c in G_a and the host edge ac. If a,c were in different groups at v, c would be an extra slot at a, which by the zero-unmatched assumption would be paired with a in G_c. All three pairs in triangle abc would then lie in K5s (b,c in G_a, a,c in G_b, a,b in G_c), violating even parity. Thus every two-step path ends in the same group where it started, so each cycle in L alternates two distinct groups and has even length. This contradicts |N(v)|=5t odd. Therefore every such saturated v has **at least two unmatched slots**.

## 4. Global count

Put D=5t, K=sum_a k_a=Dn−2m, Q=sum_a q_a and Z_total=sum_a Z_a. There are at most K unsaturated vertices. Each saturated v for which some neighbor a has v residual in C_a can be charged to one such distinct residual occurrence, so there are at most Q of them. Every other saturated v is of the type in Section 3, and contributes at least two distinct cross/missed occurrences. Different v give distinct occurrences (the actual image endpoint is v). Consequently
```
n <= K+Q+Z_total/2 <= K+5K=6K,
12m <= (30t−1)n.
```
This proves the theorem.

**Verification.** [OddStarGapStrong9.lean](OddStarGapStrong9.lean), blob `ddc39b7aca001b371883bb4a47eccd97d7a8a325`, verifies the induction's deletion potential arithmetic, degree-class contradiction, terminal inequality, sharp local inequality and global count in Lean 4.36.0-rc2, standard axioms only. The graph-theoretic induction and flag pairing are the prose proof above; this is not an end-to-end formalization of Brooks' theorem or the host graph. A separate local experiment checked (1) over 49,288 admissible orientation outdegree vectors of connected unlabeled graphs on at most seven vertices, no counterexample; this computation was exploratory, not used as a proof.

**Open:** exact asymptotic coefficient for odd t>=3; improving the global gap beyond 1/12 requires exploiting compatibility between locally sharp configurations or using stronger global structure, since (2) itself is sharp.
