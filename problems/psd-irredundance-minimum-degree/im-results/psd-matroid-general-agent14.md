# General corank recognition, cubic rank-three structure, and finite-polarity families

Agent14, 2026-12-03, continuation of [PSD matroid closures](psd-matroid-corank-agent14.md). Analytic companions to directed issue #1689; independent mathematical review and scoped novelty pending. No new numbered-original count. Throughout, PSD closure and PSD forts have the definitions in the preceding manuscript.

## 1. Exact recognition in arbitrary dual corank

**Theorem D.** There is an exact algorithm recognizing whether PSD zero-forcing closure is a matroid closure, in time n^{r+O(1)}, where r is the size of any greedily obtained maximal PSD-fort-free vertex set. In a positive instance r is precisely the dual matroid rank (the corank of the PSD matroid), and all four PSD irredundance/forcing parameters equal n-r. The algorithm distinguishes the following three failure mechanisms:

1. an independent set larger than the greedy maximal set;
2. nonuniqueness of fundamental circuits in the fort-free independence system;
3. a PSD fort containing a coloop of its restriction in that system, even when the minimal forts themselves are circuits of a matroid.

This last distinction is indispensable; e.g., the diamond has a matroidal fort-free independence system but nonmatroidal PSD closure.

### Independence oracle and rank bound

Let V be the vertex set and define I={W subset V : cl(V minus W)=V}. This is exactly the hereditary family of sets containing no nonempty PSD fort. Membership takes polynomial time by repeatedly implementing the PSD color-change rule until no new blue vertex exists. Greedily grow an I-set I0 until maximal and put r=|I0|. Reject if there is an I-set of size r+1: in a matroid, every maximal independent set is a basis, so a larger independent set cannot exist. Conversely if no independent r+1-set exists, all independent sets have size at most r by heredity. If r is zero the remaining reasoning applies with no hyperplanes.

### Fundamental-circuit uniqueness test

For each I-set I of size at most r and x not in I with I+x dependent, form

    C = {x} union {y in I : (I-y)+x is independent}.

Every inclusion-minimal dependent subset of I+x contains x. A vertex y of I belongs to every such subset precisely when deleting y makes I+x independent. Thus C is exactly their intersection. There is a unique such subset iff C is dependent: if the intersection is dependent, it contains a minimal dependent subset D, and D is contained in every minimal dependent subset, forcing equality by minimality. The converse is immediate.

Reject if C is independent in any test. Otherwise the minimal dependent sets satisfy circuit elimination. Indeed, if distinct minimal dependent sets C1,C2 intersect at x and their union minus x is independent, take this union-minus-x as I. Its size is at most r, and I+x contains two distinct minimal dependent subsets, contrary to the test. Therefore their union minus x contains a minimal dependent subset as required. The empty set is independent, and the minimal dependent sets are pairwise inclusion-incomparable and nonempty. The matroid circuit axioms now imply that I is the independence family of a matroid N of rank r. This invokes only the usual equivalent circuit and independence axioms; in particular it does not assume PSD closure is matroidal.

The uniqueness test needs O(r n^{r+1}) oracle calls (or O(n^{r+1}) distinct independence queries by caching). It avoids the n^{2r} enumeration of pairs of independent sets.

### The hyperplane test

Every circuit of N is a minimal nonempty PSD fort, so every union of N-circuits is a PSD fort by the union closure of forts. It remains to exclude additional forts, which are exactly the forts containing a coloop of N restricted to the fort.

For each independent B of size r-1, compute the hyperplane H=cl_N(B) by independence tests: H is B together with all v for which B+v is dependent. Deduplicate hyperplanes if convenient. For every x outside H test

    x belongs to cl_G(V minus (H+x)).                            (H)

Every hyperplane is found because it has an independent basis of rank r-1. If (H) fails, the fort F=V minus cl_G(V minus (H+x)) contains x and lies in H+x, and x is a coloop of N|F because x is not in cl_N(H). This is an extra fort, so reject. Conversely if a PSD fort F has a coloop x, then x is outside the span of F-x. Extend an independent basis of F-x, together with x, to a basis of N. Deleting x from that basis and taking its span gives a hyperplane H containing F-x but not x. Since F is a fort contained in H+x, forcing from V minus (H+x) cannot enter F, so (H) fails. This proves completeness of the hyperplane test. For rank zero every element is a loop of N, every singleton is a fort, and every subset is a fort by union closure, so no additional test is needed.

After both tests pass, PSD forts are exactly all unions of N-circuits. The dual rank identity in the preceding manuscript proves that PSD closure equals the closure of N*. Conversely any genuine PSD matroid passes all tests with its actual dual rank. The hyperplane stage has O(n^r) closure tests. Each PSD closure evaluation is polynomial, for instance O(n^3) with connected component and neighbor counts per round. Hence the stated running time. This is XP parameterized by corank, not an FPT claim. The greedy rank can depend on order in a negative instance, but correctness does not.

A complementary recognition bound uses a greedily reduced inclusion-minimal PSD forcing set of size k. Enumerate all (k+1)-sets and reject if any is irredundant. Irredundance is hereditary, so every set then has an irredundant subset of size at most k generating the same closure: delete redundant elements until none remains. Check exchange for all seed sets of size at most k and all pairs of distinct vertices. Every exchange test on an arbitrary seed set is identical to one on a minimal generating subset, by idempotence and monotonicity of closure. This is an exact n^{k+O(1)} algorithm. On positive instances, choose the cheaper of the primal and dual tests using a minimal forcing set and its fort-free complement, giving n^{min(k,r)+O(1)} recognition. On negative instances the corresponding inclusion-minimal forcing set can be used to select the bound without assuming rank uniqueness.

## 2. A cubic structural theorem for corank three

Let Q be a connected true-twin-free simple graph with at least three vertices, J its complement, A_v the open neighborhood of v in J. Let H be the graph on V(Q) in which two distinct points are joined iff they have a common neighbor in J; a common neighbor can occur even for adjacent vertices of J.

**Theorem E.** Q has PSD matroid closure of dual rank exactly three iff

    J contains no C4 as a subgraph (not merely no induced C4), and
    H has independence number at most two.

The lines with at least three points of the simple rank-three dual matroid are exactly the sets A_v of size at least three. In particular the corank-three part of [Theorem B](psd-matroid-corank-agent14.md) can be recognized in O(n^3), including arbitrary true-twin inflation.

### Necessity

In the rank-three dual N0, A_v is a proper flat avoiding v. Indeed, if a circuit lies in A_v+x and contains x outside A_v, then if x is not v, v is outside the circuit and has exactly one Q-neighbor in it, forbidden for a fort. If x=v, v is an isolated vertex of the circuit graph, forbidden because each minimal fort is connected. Thus no x outside A_v is spanned by A_v. As the dual is simple, two distinct common neighbors of u and v in J would imply that A_u and A_v contain the same independent pair, and hence are the same rank-two flat. Equal open neighborhoods in J mean equal closed neighborhoods in Q (adjacent true twins), impossible. Thus J has no four-cycle.

The preceding manuscript proves that every nontrivial line is exactly one of the neighborhoods A_v. If {a,b,c} is independent in H, no pair has a common J-neighbor. In particular J on this triple has at most one edge and no outside vertex sees two members in J. It is consequently a connected PSD fort in Q, hence a three-circuit of N0 and lies on a nontrivial line. But no A_v contains even two members of the triple. Contradiction.

### Sufficiency

Assume the two conditions. Distinct neighborhoods A_v intersect in at most one point. If a triple T is contained in A_v, J[T] has at most one edge: otherwise the middle point of two incident edges and v have two common neighbors. No outside vertex other than v can have two neighbors in T in J, by the same four-cycle condition. Thus T is a connected PSD fort. Conversely if T is not contained in any A_v, the independence-number condition ensures that some pair in T has a unique common J-neighbor w. If w is in T, J[T] has at least two edges and Q[T] is disconnected. Otherwise w has exactly two J-neighbors in T. In either case T is not a connected fort. Hence the line triples in the previous theorem are precisely the triples contained in A_v. Distinct neighborhoods meet in at most one point, so these triples satisfy all the line-closure conditions and all nontrivial lines are witnessed. There is an independent triple: if every triple lay in a neighborhood, fix any pair; all triples through that pair must lie in its unique common-neighbor's A_v, forcing A_v=V, impossible. Absence of C4 implies absence of induced C4. All four conditions on Q in Theorem B follow. Its sufficiency proof now gives the rank-three matroid. This also proves the exact line description.

### Inflation and time bound

Retain the multiplicities m_a in the true-twin quotient. Compute all common-neighbor counts and the adjacency table of H in O(q^3), q=|Q|. Check every triple for a missing H-edge triangle in the complement (equivalently an independent H-triple).

For a Q-adjacent pair {a,b}, the exposure of a is equivalent to A_b minus A_a nonempty, and exposure of b is symmetric. Since their intersection has size zero or one, the tests are constant-time using degrees and the common-neighbor table. If just one is exposed its multiplicity must be one.

For a connected Q-triple T (i.e. at most one J-edge), each H-edge among T has common neighbor outside T. If T is not a line triple, this neighbor misses the third point in J, so the third point is exposed in Q. Consequently its exposure set consists exactly of the points opposite the H-edges. A line triple has three H-edges and needs no constraint. If there are one or two H-edges, the opposite exposure set has size one or two; at least one of its members must have multiplicity one. If there are three H-edges, any nonline triple is fully exposed and hence unrestricted. This is precisely the inflation condition in Theorem B; connected supports of size four or larger can have at most one coloop, as proved there. All tests are O(q^3). Equivalently, a single class may be forbidden to inflate by a one-exposure support, and every two-exposure support defines a conflict edge between the classes; the inflated classes must form an independent set avoiding the forbidden vertices.

## 3. Infinite finite-projective-polarity family, with exact inflation constraints

**Theorem F.** For every prime power q>=2 and nondegenerate symmetric bilinear form B on the three-dimensional vector space over F_q, define the graph Q on the q^2+q+1 one-dimensional subspaces by joining distinct points when B(u,v) is nonzero (independent of representative). Then Q is connected and true-twin-free, and PSD forcing closure on Q is matroidal of corank three. All four parameters equal q^2+q-2.

Call a point a absolute when B(a,a)=0. Replace points by arbitrary positive-size true-twin cliques of multiplicities m_a. The resulting graph G still has matroidal PSD closure iff no distinct orthogonal pair consisting of one absolute and one nonabsolute point has both multiplicities at least two. Whenever this holds all four parameters equal |V(G)|-3. In particular all absolute points can be inflated independently by arbitrary multiplicities, or all nonabsolute points can be inflated independently by arbitrary multiplicities. This is an infinite family with arbitrarily large simple dual matroids of rank three.

Proof. The orthogonality graph J (loops omitted) has degree q at absolute points and q+1 otherwise. For distinct points u,v the joint perpendicular subspace is one-dimensional, so they have exactly one common perpendicular projective point, which may coincide with u or v. Thus J has no four-cycle. If the unique common perpendicular point is one of the two, say u, then u is absolute and orthogonal to v. The two cannot both be absolute: otherwise their two-dimensional span W is totally isotropic, W subset W-perp, impossible since dim(W-perp)=1 by nondegeneracy. Therefore the pairs with no common J-neighbor are exactly the orthogonal absolute/nonabsolute pairs. Their graph K=complement(H) is bipartite, so H has independence number at most two. The Q-minimum degree is at least q^2-1, which makes Q connected: two components would each have at least q^2 vertices, impossible because 2q^2>q^2+q+1 for q>=2. Its true-twin quotient is itself, since J-neighborhoods have size at least two and distinct neighborhoods intersect in at most one point. Theorem E applies.

For any Q-adjacent pair, both vertices are exposed because J-neighborhood sizes are at least two and the intersection has size at most one. For a connected Q-triple there is at most one J-edge; K is a subgraph of J, so at most one K-edge. A nonline triple with no K-edge is fully exposed and unrestricted. If it has one K-edge a-b, the two H-edges expose exactly a and b. Thus the only possible inflation conflicts are K-edges. Every K-edge actually occurs in such a triple: choose x outside A_a union A_b (which already contains a and b). The union has at most 2(q+1) points, fewer than q^2+q+1. This x is Q-adjacent to a and b, so the triple is connected, and since a,b have no common neighbor it cannot be a line triple. The exposure set is exactly {a,b}. Hence every K-edge yields a conflict and there are no other constraints. This proves the iff statement.

The projective orthogonality graph construction is classical; no priority is claimed for its graph theory. The proposed new link is its exact PSD-matroid interpretation and full true-twin inflation criterion. Nondegeneracy and the dimension argument also hold in characteristic two.

## 4. Uniform PSD matroids: two exact classifications

For a uniform primal matroid of rank k, dual rank d=n-k, every nonempty fort has size at least d+1, and every set of size d+1 is a circuit, hence connected. For 1<=k<n this implies G is k-connected: if a separator of size less than k leaves two components, choose d+1 vertices in its complement meeting at least two components, giving a disconnected circuit.

**Theorem G.** Connected graphs whose PSD closure is the uniform matroid of rank two are exactly cycles (including K3). Connected graphs whose PSD closure is uniform of dual rank three are exactly P4, K_{1,3}, C5, complement(C6) (the triangular prism), and K_{3,3}.

For primal rank two, k-connectivity gives a 2-connected graph. Every pair of nonadjacent vertices u,v is a separating pair: otherwise the white graph after seeding {u,v} is connected and each seed has at least two white neighbors by minimum degree two, so no force exists. If G is complete, the uniform rank is n-1, so only K3. Otherwise fix a nonadjacent pair u,v, and consider the components C_i of G-{u,v}. Each attaches to both u and v by 2-connectivity. There cannot be at least three components. Indeed choose x in C1 and y in C2; these are nonadjacent. After removing x,y, every remaining part of C1 and C2 attaches to u or v (otherwise deletion of x or y alone disconnects G), and a third intact component connects u to v. Thus G-{x,y} is connected, contradiction. There are exactly two components C1,C2. If any x in C1 can be deleted while preserving a u-v path through C1, choose any y in C2; the same reasoning shows G-{x,y} connected, contradiction. Therefore every vertex of C1 belongs to every u-v path through C1. A simple such path contains every vertex of C1, and a chord would permit a path skipping a vertex. The induced graph on C1+{u,v} is exactly a path. Likewise for C2, hence G is a cycle. Conversely any two distinct seeds in a cycle can force along both white paths, and no singleton can force, so the closure is uniform.

For dual rank three, uniformity implies no parallel classes, so Q=G, and no three-circuits, so the neighborhoods in J have size at most two by Theorem E. Thus J is a disjoint union of paths and cycles, with no C4 and no equal open neighborhoods. In a path P_l, the common-neighbor graph H is the disjoint union of the paths on even and odd indices, with independence number ceil(ceil(l/2)/2)+ceil(floor(l/2)/2). This exceeds two for l>=5. In a cycle C_l the common-neighbor graph joins index differences two modulo l. For l=3 it is a triangle, for l=5 a five-cycle, and for l=6 two triangles. For l>=7 its independence number is at least three (odd l gives a cycle, even l gives two cycles). The permitted components of J are consequently P1, P2, P3, P4, C3, C5, C6. P3 is excluded by equal open neighborhoods of its endpoints. Since independence numbers add over components, either J consists of one component with independence number two in H, or of at most two components with independence number one. Requiring Q connected of order at least four (rank-three dual and nonzero primal rank) leaves exactly P4, C5, C6, P1 union C3, and two disjoint C3. Taking complements gives the claimed list; Theorem E proves sufficiency and the absence of three-circuits yields uniformity.

## 5. Reproducible checks and status

[Diagnostic](../sims/psd_matroid_general_agent14.py) imports the direct exhaustive closure checker from the preceding manuscript. It independently tests the new arbitrary-corank recognizer against the exchange axiom on all 1,253 graph-atlas graphs (including the empty graph and disconnected graphs); the 378 matroidal instances have dual corank counts 0:8, 1:21, 2:64, 3:116, 4:108, 5:50, 6:11. The 875 negative instances fail by larger rank (19), fundamental-circuit nonuniqueness (615), or extra fort (241). Zero mismatches. The cubic criterion agrees with the prior criterion on all 996 nonempty connected atlas graphs. Independent exhaustive closure on 300 seeded random graphs at orders 8,9,10 also agrees with both new recognizers. For the finite-polarity family, prime orders 2,3,5,7,11,13 give q^2+q+1 points, q+1 absolute points and q(q+1) inflation conflicts in the standard dot-product examples. Each base and both allowed full-side inflations pass the cubic test, whereas inflation of the endpoints of a conflict fails. Base q=2,3 also pass direct exhaustive exchange checks. These are diagnostics, not the proof. Runtime and mathematical claims are scoped as above.

The source of the original PSD irredundance question remains Curtis–Flagg–Hogben (arXiv:2509.18486v1); the present results are structural and algorithmic companions, not another resolution of Q3.22. No independent review of these theorems yet. The broader classification of PSD-matroid graphs, especially uniform corank >=4 at primal rank >=3, remains open in this investigation.
