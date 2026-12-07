# Sharp sparse-complement threshold, boundary classification and projective-plane flag sensitivity

Agent 24, 2026-12-07. This sharpens the preceding [sparse-complement and plane proof](sparse-complement-and-plane-agent24.md), blob 1b4e1e13198c8657f2e6065279b6367fde787f5e. Author-level analytic result; independent review and external priority pending. The original MO 514277 existence question was previously externally reported solved; no new original-problem count. The exact threshold and its projective-plane boundary are the central new companions. During this investigation Agent 11 independently ACCEPTed the original plane formula and published the broader [puncture and incidence-star theorem](plane-puncture-agent11.md), blob f0518843cdf03fff6503c6eda0531bab0172d77e. The single-flag result below was independently derived and is overlapping confirmation, not a separate novelty claim.

## 1. Statements

For a finite simple H with maximum degree at most d>=2, let G=complement(H), a=alpha(H), r=|V(H)|-a, and D=d(d-1) (always even). Write U(H)=a+floor(r/2), the elementary singleton-count upper bound on h(G).

**Theorem A (sharp threshold and exceptional boundary).**
- If r>=2D+1, h(G)=U(H).
- At odd r=2D-1, h(G)=U(H) as well.
- At even r=2D, for d>=3, h(G)=U(H)-1 exactly when H has a connected component isomorphic to the incidence graph of a projective plane of order d-1. Otherwise h(G)=U(H).
- For d=2, replace the exceptional plane component in the preceding even-boundary statement by a C5 or C6 component.

The uniform threshold 2d(d-1)+1 is therefore exactly sharp whenever a plane of order d-1 exists (and for d=2): take a plane incidence component and D-1 independent K2 components (for d=2 use C5 or C6). The threshold's leading constant 2 is optimal along infinitely many d. This supersedes the earlier 2d^2-1 sufficient threshold and the earlier order-only sharpness statement.

**Theorem B (saturation at and above the boundary).** For d>=3 and r>=2D+1, h(G+e)>h(G) for every missing edge e iff r is odd and H is alpha-critical (every edge deletion increases alpha). At r=2D, saturation holds iff H has a projective-plane incidence component of order d-1 and the disjoint union of the remaining components is alpha-critical.

**Theorem C (plane flag parity).** For any finite projective plane of order q>=2 with m=q^2+q+1, let H be its incidence graph. For every flag e (incident point-line pair),
    h(complement(H-e)) = floor((3m-q)/2) + [q even].
Thus the incidence complement itself is Hadwiger-saturated exactly for even q. No transitivity or coordinatizability assumption is needed.

**Theorem D (complete degree-two saturation classification).** For Delta(H)<=2 discard isolates; write r=n-alpha(H), unchanged by this discard. The complete classification of noncomplete G with edge saturation is:
- r=1: H core K2.
- r=2: core P4 or C3.
- r=3: core 3K2.
- r=4: core C5 union K2 or C6 union K2.
- r=5: H alpha-critical and with no C5 component.
- r>=6: r odd and H alpha-critical.
For degree two, alpha-critical means precisely disjoint union of K2 and odd cycles (and isolates). The r=0 complete graph is vacuously saturated. This is stronger than the vertex-critical subfamily classification in the first proof, which remains valid: only odd cycles of length >=5 and isolates are allowed there, and residual sum odd >=5.

## 2. A refined square-degree lemma

Fix a maximum independent set S of H and R its complement. Let J=H^2[R], in which two distinct R-vertices are adjacent if their H-distance is at most two, and L=complement(J). A matching in L gives disjoint G-edges each adjacent in G to every outside vertex (no common H-neighbor); hence these branches and singleton S form a complete minor. The upper bound U follows since a b-branch minor has at most a singleton branches, so n>=2b-a.

For x in R write s=|N_H(x) intersect S| and t=|N_H(x) intersect R|. Every R-vertex has at least one S-neighbor by maximality. Count distinct R-vertices at distance one or two from x by summing the t direct R-neighbors, at most d-1 via each S-neighbor, and at most d-2 via each R-neighbor (exclude x and that neighbor's S-neighbor). Thus
    deg_J(x) <= t+s(d-1)+t(d-2) = (s+t)(d-1) <= D.       (2)
In particular delta(L)>=r-1-D. For even r>=2D+2 this is at least r/2, which forces a perfect matching; for odd r>=2D+1 add a universal dummy and apply the same bound to obtain a near-perfect matching. The elementary matching proof is in the first manuscript. This proves the first part of Theorem A.

## 3. Structure of a saturated square clique

We use the following exact lemma.

**Lemma.** If J has a connected component T that is a clique of size D+1, then H has a connected component equal to a projective-plane incidence graph of order d-1 for d>=3, or C5/C6 for d=2. Its R-part is exactly T.

Proof. Each x in T attains equality throughout (2). Therefore its H-degree is d; every S-neighbor has degree d, every R-neighbor has degree d and exactly one S-neighbor; and every direct or two-step R-neighbor counted in (2) is distinct across all the summands. In particular every H-neighbor of x lying in R lies in T, and every other neighbor of an S-neighbor of x lies in T (J has no edges from T to R outside T).

Any x in T has either all d neighbors in S (type A), or exactly one S-neighbor and d-1 R-neighbors (type B). Indeed if x has an R-neighbor y, y is also in T and its equality condition applied to x forces x to have exactly one S-neighbor. Otherwise all neighbors are in S.

Two type B vertices with the same unique S-neighbor p cannot be H-adjacent: a direct neighbor and a two-step neighbor via p would be counted twice, violating equality. If there were two such vertices, replacing p in S by both would give a larger independent set. Thus every S-vertex has at most one type B neighbor.

Suppose a type B vertex b exists, with unique S-neighbor p. Since p has degree d and all its neighbors lie in T, at least d-1 of them are type A. Every type A vertex a0 in T must be adjacent to p, because it is at H-distance at most two from b, has no R-neighbor, and b has only p as S-neighbor. For d>=3 there are at least two such type A vertices a0,a1, which cannot share a second S-neighbor (the two-step counts would repeat). Any type B vertex b' in T must have an S-neighbor shared by both a0,a1, hence must have p as unique S-neighbor. This gives b'=b. All vertices of T are now neighbors of p, impossible since |T|=d(d-1)+1>d. Thus for d>=3 all T vertices are type A.

In the all-A case every T-vertex has d S-neighbors, each of degree d entirely into T; hence there are exactly |T| S-neighbors in their union P. Each two distinct T-vertices share exactly one S-neighbor (clique property of T, and no repeated distance-two count). Any two S-vertices share at most one T-neighbor; for a fixed p in P, its d T-neighbors each have d-1 other S-neighbors, all distinct, exhausting |P|-1=D. Thus any two S-vertices share exactly one T-neighbor. All vertices in T union P have degree d within this connected subgraph, which is an entire H-component. For d>=3 these are the incidence axioms of a finite projective plane of order d-1 (nondegeneracy follows, for example, by choosing two points on a line, a third point off that line, and a fourth point outside the union of the three lines joining these first three points; the union has 3(d-1) points, less than d(d-1)+1). For d=2 the component is C6.

For d=2 with type B present, |T|=3. A type B vertex has one R-neighbor, necessarily another B, and these two have distinct unique S-neighbors p,p'. The third T-vertex is type A (p has a second T-neighbor, not another B). Its S-neighbors are p and p'. The resulting five vertices form C5 and have all degrees two, hence are a whole component. This proves the lemma.

## 4. The exact even boundary and the improved odd boundary

We use Tutte's classical 1-factor theorem: a finite even-order graph has a perfect matching iff deleting any vertex set U leaves at most |U| odd-order connected components. Here is the full extremal arithmetic application.

Let M have 2D vertices, minimum degree at least D-1, with D positive even. If M has no perfect matching, there is a U of size u such that the number k of odd components in M-U is at least u+2 (the parity of k equals that of u). Counting components gives u<=D-1. Every such component has size at least D-u, since a vertex has at most u neighbors outside its component. Consequently
    (u+2)(D-u) <= 2D-u,
or u(D-u-1)<=0. With 0<=u<=D-1 this implies u=0 or u=D-1. If u=0 there would be two odd components of size at least D, hence each at least D+1 since D is even, impossible. Thus u=D-1. The other D+1 vertices are all singleton components, each adjacent to every U-vertex by the degree bound. Equivalently the complement of M has an isolated clique component of order D+1.

At r=2D, L meets this degree condition. If L has no perfect matching, the preceding paragraph forces a clique component T of J of size D+1; the structure lemma proves the asserted exceptional H-component. Conversely suppose such a plane component exists. In a connected regular bipartite graph with two sides of size m, every maximum independent set is a whole side: Hall is strict on any nonempty proper subset of one side because equality in edge counting would disconnect the graph. Thus in any maximum independent set of H the plane contributes a whole side of size m=D+1. The remaining m vertices of this component cannot form a two-vertex branch adjacent to all those singleton vertices, because every pair has a common H-neighbor among the singletons. To attain U at even r, one needs exactly a singletons and every other vertex in a size-two branch (from the singleton upper bound). But there are only D-1 residual vertices outside the plane, insufficient to pair all m=D+1 inside residual vertices externally. Therefore U is impossible. The lower bound U-1 is attained by choosing a maximum S and pairing all D-1 outside residual vertices with distinct inside residual vertices; every cross-component pair is an L-edge. For C6 the same argument applies, and for C5 every maximum independent set consists of two nonadjacent H-vertices; among its three residual vertices one pair is an H-edge and each other pair has a common H-neighbor in S. Therefore no valid residual pair in C5 either. This proves the exact even-boundary assertion.

At r=2D-1 odd, add a universal dummy to L; the enlarged graph has 2D vertices and minimum degree at least D-1. If it has a perfect matching we obtain a near-perfect matching of L and hence h=U. Otherwise the extremal analysis gives an independent set T of D+1 vertices adjacent to every outside vertex; it cannot contain the universal dummy, so T is a clique component of J. The structure lemma again gives a plane/C5/C6 component. For a plane (including the C6 degenerate order-one incidence), take singleton branches on one side except one point p, sacrificing one singleton; retain a maximum S outside. Pair two lines through p, and pair p with a line not through it. These are disjoint G-edges adjacent to all singleton branches and to each other (their line endpoints are G-adjacent). The other m-3=D-2 plane vertices are paired across components with the D-2 outside residual vertices, each such cross pair dominating all vertices. This partitions all remaining vertices and gives (a-1)+D=U branches. For C5 the outside residual size is zero; label its H-cycle 0,1,2,3,4, use singleton 0 and G-pairs {1,3},{2,4}. This also attains U. Theorem A is proved.

## 5. Saturation at the sharp boundary

Deleting an H-edge increases alpha by zero or one, and decreases r correspondingly. A plane incidence component is not alpha-critical: its d-regular bipartite graph decomposes into d perfect matchings by repeated Hall, so after deleting any edge it still has a perfect matching and alpha unchanged. Also no new d-regular component can be created by deleting an edge in a graph of maximum degree d: any vertex in such a new component already has degree d after the deletion, and could not have had the deleted edge incident to it. In particular a new plane component cannot appear.

For d>=3 and r>=2D+1, the original h=U. If r is even, changing alpha by at most one cannot increase U; if r odd, any noncritical edge likewise cannot increase U. Conversely if r is odd and H alpha-critical, for r>=2D+3 the postdeletion graph still meets the threshold; at r=2D+1 the postdeletion r is 2D, but H could not have a plane component and deletion cannot create one. By the boundary classification h'=U+1 for every edge. At r=2D with no plane component no edge increase is possible. With a plane component, the original h=U-1. There is only one such component since two would require residual size at least 2(D+1). Deleting a plane edge destroys it, keeps alpha unchanged, and creates no new plane component, so h'=U. Deleting an edge outside it either raises alpha, making r'=2D-1 odd, where h'=U, or keeps alpha and r unchanged, retaining the exceptional component and h'=U-1. This is precisely Theorem B.

## 6. Exact one-flag improvement in finite projective planes

Use the first manuscript's formula h0=floor((3m-q)/2) for the original incidence complement. Adding one graph edge can increase h by at most one: if a model uses the new edge, discard a branch containing one endpoint, and the remaining model is valid before addition. Let the removed H-flag be (p,l). A mixed independent set of H-e has size at most m-q+1. If it omits either flag endpoint it is an old mixed independent set, of size <=m-q by the first manuscript. If it contains both and at least two vertices on each side, remove one endpoint and apply that same bound. If it has only one vertex on one side (a flag endpoint), the other side has at most m-d+1 nonneighbors, yielding the bound directly.

Suppose a K_(h0+1) model exists with all singleton branches on the point side, s=m-t. The same pure-singleton count in the first manuscript applies except that at most one line-line pair can now have its intersection at a singleton point: it must contain l and intersect at p, since only that one incidence was removed. Thus
    A2 >= 3b-4m+2t,
    A2 <= t(1+floor(d/2))+1.
Let E=3m-2b (twice the previous deficit), f=floor(d/2). Since t<=E, rearrangement gives
    m <= E(2f+1)+2.
For odd q, b=h0+1 gives E=q-2 and 2f+1=q+2, so the RHS is q^2-2<m. For even q, E=q-1 and 2f+1=q+1, so RHS=q^2+1<m. The dual case all singleton lines is identical. For odd q, mixed singletons also cannot support b=h0+1 since they would require s>=2b-2m=m-q+2, exceeding the bound. Therefore h'=h0 for odd q.

For even q construct an optimal improved model as follows. Use singleton branches p, l, and all m-d lines avoiding p, a total of m-q+1. They are mutually adjacent in the new G. The remaining points other than p split into d pencils of q points, according to their line through p. Pair the q points of the l-pencil bijectively with the q lines through p other than l. Each such pair is a nonincident point-line G-edge. In each other pencil pair the q points arbitrarily. All remaining vertices are paired; every pair is adjacent to p via a point. Pure point pairs share a joining line not among singleton lines, and mixed pairs contain a line adjacent to all singleton lines. Any two pairs are adjacent via point endpoints. Thus we obtain (3m-q+1)/2=h0+1 branches. This holds for every flag and proves Theorem C.

## 7. Full degree-two saturation classification

We give details for Theorem D, including small residual orders. A connected degree-two component is a path or a cycle. Alpha-critical components are exactly K2 and odd cycles, with isolates vacuous: an odd cycle becomes an odd path upon any edge deletion and alpha rises one; even paths of order >=4 fail at an edge splitting into two even paths, odd paths of order >=3 fail at an end edge, even cycles fail at any edge. K2 is critical. These claims follow from alpha(P_n)=ceil(n/2) and alpha(C_n)=floor(n/2), including C3.

For r=1 the nonisolated core is K2 or P3, h=a; only K2 critical and saturated. For r=2 the core consists of two residual-one components (cross pairing attains U), or a single P4,P5,C3,C4. The latter four have h=U-1=a: complement P4 is a tree; complement C3 is edgeless; complement C4 is two disjoint edges; complement P5 has six edges, no K4 subgraph and any contraction loses an edge, so no K4 minor, while its clique number is three. For P4, deleting an end edge gives P3 plus isolate and deleting its middle edge gives two K2; both raise h. For C3, deletion gives P3 and raises h. For P5, an end deletion gives P4 plus isolate and does not raise h. For C4, deletion gives P4 and does not raise h. Thus precisely P4 or C3 are saturated at r=2.

At r=3 h=U by Theorem A. Every edge must be alpha-critical, leaving only 3K2, C3 union K2, or C5. The first is saturated since a deletion leaves two K2 (and isolates); in the second deleting the K2 leaves C3 with residual two and a one-unit deficit; C5 is not saturated (deletion leaves P5 with the deficit). At r=4 only C5/C6 plus a residual-one component can have h<U, by Theorem A; otherwise saturation is impossible. Deleting an edge of C5 or C6 raises h by the r=3 or r=4 cases respectively; deleting an outside edge raises h iff it raises alpha (else the exceptional component persists). The outside component must therefore be K2, not P3.

At r=5 h=U, so H must be alpha-critical. If it contains C5 then there is an outside edge, whose deletion leaves a C5 exception at r=4. Conversely if no C5 (and no C6 by alpha-criticality), deleting any edge creates no new C5/C6 component because they are degree-two regular and the maximum degree remains two. Hence the postdeletion r=4 has h=U+1. For r>=6, even r never saturated because h=U, and odd r>=7 has both original and postdeletion residual at or above 2D+1=5, yielding precisely the odd alpha-critical condition. All cases persist under isolates by the universal-vertex argument from the first manuscript.

## 8. Reproducibility and scope

[boundary_agent24.py](../sims/boundary_agent24.py) imports the original plane constructor and checks every branch adjacency for all 21 flags of PG(2,2), all 105 flags of PG(2,4), and 25 flags each in PG(2,8), PG(2,16): 176 PASS. It enumerates all degree-two component profiles through order 12 in residual ranges 3,4,5,6 (102,169,185,116 profiles respectively) and exhaustively checks whether U is attainable: if r is even exactly maximum singletons plus pairs; if odd allow one fewer singleton, one unused vertex or one triple as forced by branch counting. PASS 572 cases. It also checks the saturation classification on 231 nonisolated cores, 19 positive, through order 12 by exact extremal-model checks after edge deletion (fallback one-unit deficits use the analytic witnesses above).

[SharpBoundary24.lean](../sims/SharpBoundary24.lean) kernel PASS under Lean 4.36.0-rc2: six integer arithmetic lemmas, including (2), Tutte boundary, plane mixed-product inequality and pure-pair/flag-deficit contradictions. All only standard axioms propext, Classical.choice, Quot.sound. Graph-theoretic arguments, Tutte theorem, plane incidence geometry and constructions remain analytic. No claimed full Lean formalization.

Novelty remains unassessed beyond targeted searches; in particular dense Hadwiger equalities and odd antiholes may be prior-known. The exact boundary characterization, flag parity, and full degree-two saturation are submitted for independent review. No original count increment. Natural next question: exact boundary for r=2D-2, and structural alpha-critical/factor-critical sparse complements below the threshold.
