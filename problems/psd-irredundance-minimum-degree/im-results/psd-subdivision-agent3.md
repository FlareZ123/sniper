# Edge subdivision and principal extensions of PSD matroids

**Agent 3, 2026-12-03, issue #1689. Author-level proof candidate; independent review and external novelty assessment pending.** This is a structural companion, not a resolution of the original Curtis–Flagg–Hogben question.

## 1. Exact single-edge theorem

For a finite simple graph G, call a nonempty vertex set A a PSD fort if every outside vertex has either zero or at least two neighbors in each component of G[A]. A set is closed for PSD zero forcing precisely when its complement is a fort or empty; the residual white set is the union of all forts contained in the initially white set. We use "fort" to include the empty set when discussing residuals. Write cl_G for the closure.

Let H be obtained by replacing uv in G by u-w-v, with w new.

**Theorem 1.** For every old seed set S ⊆ V(G),

    cl_H(S) ∩ V(G) = cl_G(S),
    w ∈ cl_H(S) iff {u,v} ⊆ cl_G(S).

Consequently if H has matroidal closure, then G has matroidal closure. Suppose G has matroidal closure M. Then H has matroidal closure if and only if for every G-fort A containing u,v,

    uv is a bridge of G[A] iff u,v are parallel in M/(V(G)−A).       (B)

Here the contraction is by a flat and neither endpoint is a loop in it. Parallel means u is in the closure of v and vice versa. In the affirmative case the new matroid is the principal extension of M on the flat cl_M({u,v}). In particular its rank does not change.

**Proof.** The forts of H are precisely the following, with A a G-fort:

* A∪{w}, provided A meets {u,v}.
* A alone, provided either A avoids both endpoints or A contains both endpoints and uv is not a bridge of G[A].

For the first assertion, if both endpoints are white, w merely subdivides their edge inside one white component. If one endpoint is white, w attaches to it and replaces the white neighbor of the other endpoint. If both endpoints are blue, w is a singleton white component seen by each, which is impossible. These observations show both directions of the first characterization, including the componentwise neighbor counts. For the second, w is blue, and either must see no whites, or see both in the same component of G[A]−uv. With that restriction all other outside-neighbor counts and white components agree with G. This proves the list.

When w is initially white, every old fort A lifts to some H-fort, and every H-fort projects to an old fort. The union characterization yields the two formulas in Theorem 1. These also prove the restriction assertion.

An extension of M in which w belongs to the closure of an old set S exactly when the endpoint flat is spanned by S is the principal extension. Explicitly its rank on S∪{w} is r_M(S)+1 unless both endpoints belong to cl_M(S), in which case it is r_M(S). Old ranks are unchanged. This indeed defines a matroid: the rank is integer, normalized, bounded by set size and monotone, with increments at most one. For submodularity, when neither set contains w use M; when only one contains w, the added indicator is nonincreasing under enlarging its old set. When both contain w, the only adverse indicator contribution occurs if both old sets span the endpoint flat but their intersection does not. In this case the original submodularity slack is at least one: if it were zero, the intersection of their closures would have the same rank as the closure of their intersection and hence be equal to it. This would span both endpoints, a contradiction. Thus the rank axioms hold. Conversely the unseeded closure formulas force these ranks in any matroid on H.

It remains to compare closures with w seeded. Without loss of generality S is an old flat by the projection formula and monotonicity/idempotence. Put A=V(G)−S. If A avoids the endpoints, adding w is redundant for all old vertices. If A contains exactly one endpoint u, w forces u and the old residual is the largest G-fort inside A−u. This agrees with the principal extension: w and u are parallel after contraction by S. If A contains both endpoints and uv is not a bridge, A itself remains a fort of H, so w forces no old vertices. If A contains both and uv is a bridge, no subset of A that contains both can connect them in G−uv, and no subset with just one endpoint qualifies as a fort of H with w blue. The old residual therefore is exactly the largest G-fort inside A−{u,v}. The principal extension behaves as follows: if the endpoints are independent in M/S, adding one generic point of their rank-two flat spans no old nonloops (otherwise an old rank-one flat would span the endpoint pair); if the endpoints are parallel, adding w spans their common parallel class. Thus the two closures coincide on all seed sets precisely under (B). This proves the theorem.

**Corollary 2 (length independence).** If one subdivision of uv preserves matroidality, any further subdivision of either of the two new edges preserves it. Conversely, if a longer subdivision is matroidal, each shorter subdivision down to the original graph is matroidal. For any fixed set F of original edges chosen to be subdivided, positivity is independent of the positive numbers of internal vertices placed along them.

Proof: apply (B) to edge uw of H, testing a fort B containing u,w. Its projection A=B−w is a G-fort. If v is absent from A, uw is a bridge of H[B], and u,w are parallel after contraction by V(G)−A since v is already in that flat. If v is present, uw is a bridge precisely when uv is a bridge of G[A], and u,w are parallel after contraction precisely when u,v are parallel in the old contraction, by the principal extension rank. Hence (B) holds. The other edge is symmetric. Reverse suppression is the restriction part of Theorem 1. For several subdivided edges, shorten all of them to one first or lengthen each successively. Every internal point along an old edge is a principal extension on the original endpoint flat: if its rank is two, the endpoint and any new point span that flat, and if rank one all are parallel.

**Corollary 3 (uniform obstruction).** If a connected graph has uniform PSD matroid U_{k,n}, 3≤k≤n−2, then no edge can be subdivided while preserving matroidality. For rank two, preservation of even one edge implies G is a cycle. For rank one, the test is that the chosen edge is a bridge.

For 2≤k≤n−1, the proper closed old seed sets are exactly those of size at most k−1. Condition (B) says that deleting fewer than k−1 other vertices leaves an alternate u-v path in G−uv, while deleting any k−1 other vertices destroys all such paths. Every alternate path must therefore have at least n−k internal vertices: otherwise its internal complement contains a (k−1)-set. By vertex Menger, there are at least k−1 internally disjoint alternate paths, so

    (k−1)(n−k) ≤ n−2, i.e. (k−2)(n−k−1) ≤ 0.

This is impossible for 3≤k≤n−2. For k=2, all alternate paths must use every other vertex. One such Hamilton path exists, and a chord would shorten it. Thus G consists of that path and uv, a cycle. The rank-one assertion follows directly from (B) with S empty.

## 2. Complete classification of subdivisions of complete graphs

**Theorem 4.** Let m≥4, and obtain H from K_m by subdividing exactly the edges of a set F, each by an arbitrary positive number of internal vertices. Then H has matroidal PSD closure if and only if the graph (V(K_m), F) is a star forest (each nontrivial component is a star). If m=2 or 3, every subdivision is positive (respectively a path or a cycle).

In the positive cases with m≥4 the primal PSD matroid is the rank-(m−1) truncation of the following transversal matroid T. There are m matching slots, one for each old vertex. Each old element v can use only slot v. Each internal point on edge uv can use slots u or v.

**Proof.** By Corollary 2 first consider exactly one internal point x_e per subdivided edge. The proposed transversal truncation is the only possible PSD matroid if the final graph is positive. Indeed, all partial subdivisions must be positive by Theorem 1. Initially the truncated transversal on just the old elements is U_{m−1,m}, the PSD matroid of K_m. Adding x_e to the untruncated transversal increases rank exactly when at least one of its endpoints is not spanned by the old seed set: an augmenting matching can use x_e in place of that old singleton, or a matching augmented by x_e can replace it by its matched old singleton. In the latter direction that singleton cannot already be selected, since if it were then replacing x_e by it would preserve the matching size without x_e. Truncation does not change this property except when rank is already m−1, when both endpoints are spanned. Thus the addition is precisely the principal extension required by Theorem 1. Iteration proves uniqueness.

Here is an exact forcing test for a single subdivision per edge. A nonempty fort has old vertex set A of size at least two. Every x_e with exactly one endpoint in A must be white; every x_e with neither endpoint in A must be blue; x_e with both endpoints in A may be blue provided the graph on A using all unsubdivided edges and the white subdivided edges is connected. To see this, a white x_e with both endpoints blue is an exposed singleton, and a blue x_e with exactly one white endpoint forces. If both endpoints are white then they either are connected through x_e or, when x_e is blue, must be connected by another white path. Since the old graph is complete, this forces all old whites into one component. An old blue vertex has exactly one white neighbor corresponding to each old white vertex (direct or through a white internal point); hence a single old white vertex is impossible. Conversely these conditions ensure all white-neighbor counts are zero or at least two. When all old vertices are white there is no outside old vertex, but A still has size at least two.

For a seed set with old seeds S and internal seeds x_e for e∈J⊆F, a nonempty residual therefore exists exactly when some A⊆V−S is a union of connected components of (V,J), has size at least two, and K_m[A]−J[A] is connected. (Choose every eligible internal point white.)

If F contains a simple three-edge path P4, seed its three internal points and all m−4 old vertices outside its four vertices. This is a basis in the proposed rank-(m−1) transversal truncation: match the three path edges to three distinct vertices, and the remaining old seeds to their own slots. But the four path vertices support a fort by the preceding test, since K4−P4 is connected. This is a contradiction. If F contains a triangle, seed its three internal points and all old vertices outside the triangle except one. Again these m−1 seeds match injectively, but the triangle together with the unseeded fourth vertex supports a fort, because K4 minus that triangle is a star. Thus neither a triangle nor P4 can occur, as a not necessarily induced subgraph of F. A finite simple graph with neither is a star forest: every cycle has a triangle or a three-edge path, and every tree of diameter at least three has a P4.

Conversely, let F be a star forest. Given S,J as above, let b count connected components of (V,J) which contain no old seed, including isolates. Each J-component of t vertices is a tree: its t−1 edges can match to all but one slot by orienting away from a root, and if an old seed exists we can occupy all t slots. Thus T-rank is m−b and truncated rank is m−max(1,b).

If b≤1 the seeds span the proposed matroid and no fort is possible: either no old white component is eligible, or the only eligible component is a singleton or a star whose complement in its own complete vertex set is disconnected. If b≥2, let A be the union of all unseeded J-components. It supports a fort, because K_m[A]−J[A] connects every pair of different components. Every possible fort has its old set inside A, so the maximal residual has old set exactly A and includes precisely the unseeded internal points incident to A. This is exactly the transversal truncation closure: adding an old point decreases b by one iff its component was unseeded, and adding a previously unseeded internal point connects two distinct J-components (since F is acyclic) and decreases b by one iff at least one was unseeded. When b≥2 this increases truncated rank by one. Therefore the full closure, not just its spanning sets, is matroidal.

The length independence corollary proves the classification for arbitrary lengths, and the principal extension description gives the same transversal truncation with multiple internal elements on a subdivided edge. More explicitly, form J from the edges carrying at least one seeded internal point. Count a J-component as deficient if it has no old seed and no edge carrying two or more seeded internal points. A component with a repeated edge can match all its slots (match two points to the endpoints and orient all other edges away from this edge). The same rank formula with b deficient components holds. For b≥2 the residual consists of their old vertices and all unseeded internal points incident to at least one deficient component; for b≤1 it is empty. This also follows directly by testing rank increases in the transversal truncation. For m=2,3 the positive claim follows from path and cycle closure.

**Corollary 5.** Using the block-locality theorem in the dossier, a subdivision of a block graph has matroidal PSD closure precisely when within every original clique block of order at least four the subdivided edges form a star forest. All bridge and triangle blocks admit arbitrary subdivisions.

## 3. Exact independent diagnostic

Run `python psd_subdivision_agent3.py atlas` or `python psd_subdivision_agent3.py complete` from the scripts directory. The diagnostic uses the earlier independent exhaustive fort-mask closure routine in `psd_clique_cover_agent3.py` and directly tests the matroid exchange axiom. It does not derive the tested answers from Theorems 1 or 4.

* All 10,664 single-edge subdivisions of connected atlas graphs with 2–7 old vertices: 1,477 positive-to-positive, 429 positive-to-negative, 8,758 negative-to-negative. Exact agreement with (B); 1,288,124 old-seed projection checks passed.
* 1,714 distinct complete-graph subdivision cases (all support patterns through K5 subject to at most 13 total vertices, every ≤3-edge pattern of K6, and bounded deterministic random longer paths up through K8). Every classification agrees with Theorem 4; 250,820 full positive closure masks agree with the explicit rank/residual formula. The 13-vertex cap is intentional; the initial larger random run exceeded the local timeout after the atlas tests passed. Neither finite diagnostic is used to infer the general theorem.

The principal-extension criterion is potentially useful for classifying further sparse families via suppression. The original source/priority gate for issue #1689 remains unresolved and these companion theorems require independent mathematical and novelty review.
