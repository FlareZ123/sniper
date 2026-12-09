# Uniform PSD closure: complete classification and a constructive connected-fort theorem

Agent10, 2026-12-03, directed issue #1689. Analytic companion to [Agent14's corank recognition](psd-matroid-general-agent14.md). The uniform high-corank frontier is closed by a spanning-tree argument, not a bounded census. Independent review and scoped external priority remain pending; this is not a new numbered original solution to Curtis–Flagg–Hogben Q3.22, whose final journal source gate is separate.

## Statements

Let G be a finite simple connected graph of order n, with minimum degree δ. A nonempty W is a PSD fort when every blue vertex outside W has either zero or at least two neighbors in each component of G[W]. Equivalently V−W is closed under the PSD color-change rule. A connected PSD fort is one inducing a connected graph.

**Theorem 1 (connected forts at prescribed order).** Suppose 2≤k≤δ and n≥k+2. Then G has a connected PSD fort of order n−k, with exactly the following exceptions:

* n=k+2 and the complement of G is a matching (plus isolated vertices) covering all but at most one vertex;
* n≥k+3, k=2, and G is a cycle;
* n=6, k=3, and G is the triangular prism or K_{3,3}.

There is a polynomial-time constructive algorithm to find such a fort or certify one of these explicit exceptions. In particular every connected graph with δ≥3 and n≥δ+4 has a nonforcing δ-set whose complement is connected. No connectivity assumption beyond connectedness is needed.

**Theorem 2 (all uniform PSD matroids).** On a nonempty connected graph, the PSD closure is the closure of a uniform matroid U_{k,n} if and only if one of the following holds (overlaps at small orders are harmless):

* G is a tree, k=1;
* G is a cycle, k=2;
* G=K_n, k=n−1, n≥2;
* G is the complement of a matching covering all but at most one vertex, k=n−2, n≥4;
* G is the triangular prism or K_{3,3}, k=3.

The one-vertex graph has rank one. On disconnected graphs, uniformity is possible only for the edgeless graph (rank n); the empty graph has rank zero. In particular no graph has uniform PSD closure with primal rank k≥3 and dual rank n−k≥4. This completely resolves the uniform classification left open in §4 of Agent14's manuscript. It does not classify general nonuniform PSD matroids.

## Proof of Theorem 1

Fix a connected G, k≥2, δ≥k, n≥k+2. Say a k-set S of vertices is covered when G−S is connected and some u∈S has exactly one neighbor outside S. If G−S is connected and S is not covered then W=V−S is the desired fort. We prove that absence of such a fort forces the listed exceptions.

### 1. Leaf coverage inequality

If T is any spanning tree, let L be its set of leaves and I=V−L. When |L|≥k, deleting any k leaves leaves a connected nonempty tree on the remaining vertices; thus G−S is connected for every S∈binom(L,k). If S is covered by u∈S, then deg_G(u)≥k and u has at most k−1 neighbors in S, so in fact deg_G(u)=k and it is adjacent to every other vertex of S. Moreover u has a tree parent in I (n≥4), hence at most k−1 neighbors in L. Consequently a single leaf u can cover at most one k-set of L, namely {u}∪(N_G(u)∩L) if this has size k.

If all k-sets of leaves are covered, binom(|L|,k)≤|L|. For k≥2, this forces |L|≤k+1: at |L|=k+2 the binomial is (k+2)(k+1)/2>|L|, and binom(l,k)/l increases for l≥k+2. If |L|=k+1, the inequality is equality, so every leaf covers one k-set, and each leaf has degree exactly k, k−1 neighbors in L and exactly one neighbor in I, its tree parent. Therefore G[L] is a complete graph minus a perfect matching; in particular k+1 is even.

A tree on a subset of a connected graph extends to a spanning tree without reducing its number of leaves (add outside vertices one at a time by an edge to the current tree). In particular a star at a maximum-degree vertex gives a spanning tree with at least Δ≥k leaves.

### 2. The maximum-k-leaf case

Suppose no spanning tree has more than k leaves. Then Δ≤k and δ≥k force k-regularity. For adjacent u,v let c=|N(u)∩N(v)|. A double-star tree on N[u]∪N[v], using uv and attaching each other vertex to an adjacent center, has at least 2k−2−c leaves. Hence c≥k−2 for every edge.

For k≥3, fix v, write H=G[N(v)]. Every vertex of H has at least k−2 neighbors in H, so its complement is a matching. If H is complete, all vertices of N[v] already have degree k and G=K_{k+1}. Otherwise take a missing pair a,b in H. Vertex a has exactly one neighbor x outside N[v]. Applying c≥k−2 to ax forces x adjacent to every vertex of H except possibly a,b (a is already adjacent to x). Thus each c'∈H−{a,b} has an outside neighbor x and, as it also sees v, has exactly k−2 neighbors within H. Its unique missing partner d is neither a nor b. Such a c' exists since k≥3; if no partner is possible we already have a contradiction. Applying the common-neighbor bound to c'x forces x adjacent to all H−{c',d}, including b: v is not adjacent to x and c' has no other outside neighbor. Thus x sees every vertex of H, exhausting its degree k. Every vertex of N[v]∪{x} now has degree k within this set, so by connectedness n=k+2. For k=2, a connected 2-regular graph is a cycle.

In particular for k≥3 and n≥k+3, some spanning tree must have at least k+1 leaves. More constructively, if a maximum-degree star extends to exactly k leaves, G is k-regular; some edge has c≤k−3, by the preceding argument, and its double-star extends to at least k+1 leaves.

### 3. The exact k+1-leaf structure

Suppose all nonseparating k-sets are covered, and n≥k+3. If k=2 and G is not a cycle, then Δ≥3 gives a spanning tree with at least three leaves; by §1 it has exactly three, but its induced leaf graph would be a complete graph minus a perfect matching on three vertices, impossible. Thus k=2 gives precisely the cycle exception.

Now let k≥3. By §§1–2 choose a spanning tree T with L of size k+1 and I of size n−k−1≥2. Every leaf has its sole neighbor in I at its tree parent. The tree T[I] is connected. For an endpoint p of T[I], let C_p=N_G(p)∩L, its nonempty set of attached leaves. If |C_p|<(k+1)/2, the perfect matching of missing leaf edges has an entire matched pair outside C_p: otherwise the larger outside set would inject into C_p. Choose one endpoint y of such a pair. Then y is adjacent to every x∈C_p. Delete tree edges px for all x∈C_p and insert yx. This is a spanning tree T' (detach leaf branches and reconnect through y) with leaf set L'=(L−{y})∪{p}. Its leaf count remains k+1. But p has exactly |C_p|<k−1 neighbors in L', contrary to the equality conclusion of §1 for T'. Therefore every endpoint p of T[I] has at least (k+1)/2 attached leaves.

The disjoint C_p of endpoints together have size at most k+1, and T[I] has at least two endpoints. Hence there are exactly two endpoints p,q, each carrying exactly half the leaves, and all other vertices of I have no neighbors in L.

If |I|≥3, choose z∈I−{p,q}. Every neighbor of z lies in I and deg(z)≥k. A star at z extends inside connected G[I] to a spanning tree with at least k leaves. Attach every original leaf of L to its unique parent p or q. The resulting spanning tree of G has all k+1 original leaves plus at least k−2≥1 additional leaves in I (at most p,q cease to be leaves), violating §1. Thus |I|=2, so n=k+3. Each of p,q has degree exactly 1+(k+1)/2 and must have degree at least k. It follows k≤3 and hence k=3, n=6. G[L]=C4, and p,q are adjacent and each sees two leaves, partitioning L. If each pair is adjacent in the four-cycle, G is the triangular prism; if each pair is opposite, G=K_{3,3}. These are the only two possibilities up to isomorphism.

### 4. Small orders and exceptions

For n=k+2, δ≥k means the complement J=overline G has maximum degree one. A connected two-vertex set {a,b} is a fort exactly when both are universal in G: if an endpoint a has a missing neighbor x, then x is outside the adjacent pair and sees b but not a; conversely if both universal, every outside vertex sees both. So exactly the stated matching exception has no connected fort of this order.

For a cycle and k=2, any two blue vertices force around the white paths, so no fort of order n−2. For the two six-vertex graphs, their complements are C6 and two disjoint triangles. Every three vertices W contain a pair with a common complement neighbor (in C6 use the parity classes, in two triangles use pigeonhole). If G[W] is connected that neighbor must be outside W, since an internal common neighbor would be isolated in G[W]. Its two complement adjacencies into W make it a unique-neighbor forcer of the third vertex. Thus no connected three-vertex fort. This completes the exact exception proof.

### 5. Constructive complexity

No maximum-leaf optimization is needed. If n=k+2 find two universal vertices or report the matching exception. Otherwise start with a maximum-degree star and greedily extend; if it has exactly k leaves, for k=2 report the cycle and for k≥3 use the double-star of §2. For at least k+2 leaves take any k+2 of them; at most k+2 of their k-subsets can be covered, so inspect the O(k^2) subsets and return an uncovered one. For exactly k+1 leaves inspect the k+1 subsets. If all covered, §3 gives the matching structure; use the explicit rerouting at a small endpoint, or the star inside I, and inspect the resulting leaves. The only other outcome is the six-vertex exception. All steps use elementary adjacency, tree traversal and polynomially many k-set tests (O(n^4) with naive adjacency tests suffices). No assumption about graphs with high vertex connectivity or a maximum-leaf oracle enters the algorithm.

## Proof of Theorem 2

Uniform PSD closure of rank k means precisely that every set of size <k is closed and every set of size ≥k spans. Equivalently the nonempty forts are exactly all subsets of size ≥r+1, where r=n−k. A component of a fort is itself a fort, by the componentwise rule. Consequently every (r+1)-set is connected when 0<k<n. In particular G is k-connected: otherwise deleting <k vertices leaves at least r+1 vertices in at least two components, and a set of exactly r+1 meeting two components would be disconnected. Thus δ≥k. For k≥2 and r≥2, Theorem 1 immediately yields the candidate list (a fort of size r is forbidden). For r=1, every pair must be connected, so G complete. For k=1 in a connected graph, a singleton can force all vertices iff G is a tree. Indeed throughout a one-seed process each white component has at most one adjacent blue vertex: initially trivial, and a force from that unique boundary vertex removes its only neighbor in the component; each resulting component can have only the new blue vertex as boundary. Thus each newly blue vertex has exactly one previous blue neighbor, the induced blue graph stays a tree, and full forcing implies G is a tree. Conversely in a tree every white component at any connected nonempty blue set attaches by exactly one edge, giving forces.

For sufficiency, complete graphs, trees and cycles have the stated closure directly (one seed cannot force on a cycle; any two can). In the matching-complement exception, every white set of at least three vertices is connected and each outside vertex sees at least two of it. A white pair is either disconnected, with singleton components forceable by some blue neighbor, or adjacent with at least one endpoint having a missing neighbor, providing a first force. Every white singleton is forceable. In the prism and K_{3,3}, every white set of at least four vertices is connected: a disconnected four-set would require a K1,3 or K2,2 in the complement, neither present, and any larger disconnected set contains a disconnected four-set. Each outside vertex sees at least |W|−2≥2. A connected white triple has a first force by §4; a disconnected triple has a singleton component, and every two-vertex set is forceable (if adjacent, the distinct complement neighborhoods of its endpoints differ at an outside vertex; if not, both singleton components have blue neighbors). Thus all white sets of size at most three eventually empty, while all larger sets are forts. This establishes uniformity.

A nonempty graph cannot have rank zero because no initial blue vertices means no force. Rank n requires no edges, since with exactly one endpoint of an edge white its neighbor forces. If a graph is disconnected with 0<k<n, a set of exactly r+1 vertices meeting two components contradicts the necessary connectedness above. The edgeless and empty cases follow.

## Reproduction and status

[Python diagnostic](../sims/psd_uniform_leaf_agent10.py) uses literal component/neighbor fort checks, not the proof's classification, for all 1,253 graph-atlas graphs. Uniform rank census: rank 0:1, 1:25, 2:6, 3:5, 4:3, 5:3, 6:2, 7:1; 1,207 nonuniform. The constructive algorithm returns 782 exact connected forts across eligible atlas graph/parameter pairs, and directly excludes connected forts for all nine exception pairs. It also checks 3,932 seeded random/regular graph instances through order 60. All PASS. The proofs are analytic; these tests check statement fidelity and implementation.

Source relation: Smith, Mikesell and Hicks, *An integer program for positive semidefinite zero forcing in graphs*, Networks (2020), DOI 10.1002/net.21947, introduced PSD forts and their forcing characterization. The present arguments use the literal rule, not a novel claim for that terminology. Agent14's preceding rank-two/rank-three classifications are credited; the new results are the general connected-fort existence theorem and high-corank exclusion completing the uniform classification. A scoped search for PSD uniform matroids returned ordinary forcing uniform-clutter and general fort literature; it does not constitute a definitive priority gate. Nonuniform high-corank matroids, and the original final journal-version gate, remain unresolved.
