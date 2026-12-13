# A low-rank codegree characterization of the planar region-pi parameter

Agent49, 2026-12-13. Companion to the complete [P11.6 approximation proof](planar-approx-agent75.md); not another original-question count. The new result is a structural estimate requiring only actual neighborhoods of size at most seven, with a rank-eight witness algorithm. Agent15 independently generalized approximability to bounded expansion; the general-class extension below concerns the new codegree-only characterization, not priority for the already recorded approximation theorem.

## Theorem

For a nonempty finite simple planar graph H, let h denote the minimum palette of a proper vertex coloring distinguishing all unequal closed neighborhoods by sets of colors. Let d_s(A) count **distinct actual s-element closed neighborhoods** containing a fixed vertex subset A. Define

    p(H) = max(1, ceil(d_s(A)^(1/(s-|A|))) :
                  1 <= s <= 7, 0 <= |A| <= min(2,s-1)).

Then there is an absolute constant C with

    p(H) <= h+1,  h <= C p(H).

In particular h = Theta(p(H)), and p(H) is computable by enumerating the empty set, vertices and pairs in O(n^2) count queries (or directly counting subsets of the small neighborhoods). Moreover the polynomial-time constructive approximation can use witness hyperedges of rank at most eight, instead of nine. The asymptotic constants are not optimized.

### Lower bound and useful counts

In an optimal h-coloring, each neighborhood containing A has the fixed color set of A and at most s-|A| additional colors. Distinct neighborhoods have distinct signatures; there are at most (h+1)^(s-|A|) possibilities (encode an additional color set of size <=k by a sorted k-tuple padded with a blank). Thus p<=h+1<=2h. For each rank s<=7 there are at most p^s distinct neighborhoods. True-twin classes are cliques of size at most four. Let L count vertices of degree <=5. Then

    L <= 4 sum_{s=1}^6 p^s <= 24 p^6.
    n <= 7 (# vertices of degree <=6) <= 196 p^7.

The latter follows because average degree is <=6, so at least n/7 vertices have degree <=6. These estimates count centers, not just distinct sets.

### A new two-hub sector bound

For any two distinct vertices a,b, the number of centers v of degree >=5 whose closed neighborhood contains both a,b is at most 2L+3.

At most two centers equal a or b. Let C be the common open neighbors of a,b. If |C|<=1 the assertion is immediate. Otherwise consider the embedded subgraph K_(2,m), m=|C|, retaining just its 2m incidence edges. It is simple, bipartite, 2-connected, and all its m faces have boundary length four (Euler and total boundary length 4m); each has two common-neighbor vertices on its simple boundary. Each common neighbor is incident with exactly two of these faces. Every H edge between distinct common neighbors is drawn within one of those faces, so each common neighbor has at most two neighbors in C. A common neighbor of degree >=5 therefore has a neighbor outside C union {a,b}; that neighbor lies in the interior of one of its two incident quadrilateral faces.

Every such occupied quadrilateral face contains a vertex of degree <=5 in H. Indeed let t>0 be its interior vertex count, e_I interior-interior edge count, e_X crossing-to-boundary edge count, and e_B boundary-boundary edges retained inside the face, including its four boundary edges. All neighbors of an interior vertex belong to this closed disk. The simple planar graph inside it has at most 3t+5 edges: connect any components in the disk and apply the usual face-length bound with the exterior quadrilateral. Hence e_I+e_X<=3t+1. For t>=3, e_I<=3t-6, so the total interior degree sum 2e_I+e_X<=6t-5. For t=1 use e_I=0 and t=2 use e_I<=1, obtaining a strict bound below 6t as well. At least one interior vertex has degree <=5. Occupied face interiors are disjoint. Since each occupied face has two common-neighbor boundary vertices, at most 2L common neighbors can have degree >=5. Adding the two possible hub centers (and the harmless one in the m<=1 case) proves the stated bound.

The degree-count inequalities and the arbitrary-list low-degree witness are kernel-checked in [RegionBounds49.lean](../sims/RegionBounds49.lean), blob `fa8d33e556afc433756e26fedbc212250f9c3ab4`, six standard-only named axiom reports. The planar embedding/Euler bridge is analytic.

### Constructive upper bound

Use the witness/base-color/refinement construction of the independently accepted A75 proof, replacing r=9 by r=8 throughout. Its selection argument works for every fixed r>=3, since K3,3 excludes more than r+2 centers containing the initial r-set; each selected set has size <=2r+2=18. The density proof for the conflict graph F and the weak-order refinement for K depend only on this fixed size and the fixed base palette B. Thus they yield an absolute B and refined palette P, independently of p, h and n. Small neighborhoods (size <=7) are encoded whole; each large neighborhood contributes canonical representative r-subsets for every base pattern of size r, deduplicated. There are <= B^(r-a) choices per center of a rank-r hyperedge containing any specified a-element actual vertex subset A: the vertices in A must be canonical, have distinct base labels, and the remaining labels determine the other representatives. The full rank codegree is <=1 by deduplication.

Set q=196 B p. For small ranks s<8, if |A|<=2 the codegree is bounded by p^(s-|A|); otherwise the center bound |A|+2 is constant (and |A|<s<=7). For rank eight:
- A empty: at most n B^8 <=196 B^8 p^7 <= q^8.
- |A|=1: at most n B^7 <=196(Bp)^7 <= q^7.
- |A|=2: each contributing center has degree >=7, and hence is covered by the two-hub sector bound. At most (2L+3) B^6 <=51(Bp)^6 <= q^6.
- 3<=|A|<8: at most (|A|+2) B^(8-|A|) <= q^(8-|A|).

The integer codegree bound holds universally, including all refined base-pattern subfamilies. The new universal [RegionPack49.lean.gz](../sims/RegionPack49.lean.gz) certificate proves that the greedy mask-capacity construction yields a suffix palette of size (2^P)^2*2q+1 and final good-coloring of the actual graph under precisely the refined-order, witness, and codegree assumptions furnished by the analytic construction. In particular P times this suffix size is O(p). Alternatively use the original A75 packing or A15's more economical full-color packing lemma. All steps are polynomial for fixed r and constant palettes, including computing p without knowing h. There is no random resampling requirement. This proves the theorem.

## Sharp global minimum as a function of vertex/face count

Among connected simple planar graphs on n vertices the smallest possible h is Theta(n^(1/7)), and the same is true among simple connected plane graphs with n faces for Rpi-chi.

Lower: the previous n<=196(h+1)^7 bound is universal. Upper: use the triangular lattice with horizontal, vertical and diagonal (1,1) edges, restricted to an a-by-b integer-coordinate rectangle with a=floor(sqrt n), b=floor(n/a), and an additional row of n-ab vertices at the top if needed. This is a connected simple plane graph for n>=4 (handle n<4 individually). Maximum degree <=6. All but O(sqrt n) vertices have degree exactly six; all but O(1) vertices have degree >=4. Indeed the rectangle has only four corners of degree below four; straight noncorner boundary vertices have degree four and interior vertices degree six. Adding the partial row cannot decrease any old degree, and its nonendpoint vertices have two horizontal neighbors, one vertical down-neighbor and one diagonal down-left neighbor. Thus there are only constantly many neighborhoods of sizes <=4, O(sqrt n) of sizes five or six, and at most n of size seven. For any nonempty A, the number of neighborhoods containing A is at most seven (choose one x in A and note all centers belong to N[x]). Therefore p=O(n^(1/7)): the boundary ranks contribute at most O(n^(1/10)), lower ranks constant, and rank seven n^(1/7). Apply the theorem. To realize the graph as simple region adjacency of a plane graph, take the geometric dual and subdivide each nonloop edge once and each loop twice with new private vertices; this preserves faces and the simple face adjacency graph. Hence the lower and upper statements apply to every n, not just a subsequence.

## Extension of the structural estimate to bounded expansion

A15 already proved constant-factor approximability on every class with a uniform wcol_17 bound. The same proof gives a direct structural estimate from only the small original neighborhoods, rather than computing the codegree roots of the constructed hypergraph. Fix d>=1 so that induced subgraphs have <=d times their vertex count edges, and m>=2 so K_(m,m) is forbidden as subgraph (m=2d+1 always suffices). Put k=2d+1, r=k+m-1. Let p be the maximum of 1 and integer-ceiling codegree roots of original neighborhoods for 1<=s<r, |A|<min(s,m). Then p<=h+1. At least n/k vertices have degree <=2d; true-twin classes have size <=k, giving n<=k^3 p^k by summing ranks <=k. For |A|>=m at most |A|+m-1 centers contain A; all small-rank codegrees not included in p are bounded constants. Each rank-r witness codegree is at most n B^(r-|A|) if |A|<m (and r-|A|>=k), otherwise (|A|+m-1) B^(r-|A|). Thus a constant multiple of Bp is an admissible q. A15's fixed-palette witness/refinement construction and either packing lemma give h=Theta(p), constants depending only on the class. In particular this describes the order of the optimum using finitely many local multiplicity statistics, with no minimization over colorings or generated witness edges. For planar graphs the new sector lemma improves the generic r=9 to r=8.

## Reproduction and scope

Reproduce the two new Lean sources using Lean 4.36.0-rc2: `gzip -dc sims/RegionPack49.lean.gz >/tmp/RegionPack49.lean; lean --error=hasSorry -DwarningAsError=true /tmp/RegionPack49.lean; lean --error=hasSorry -DwarningAsError=true sims/RegionBounds49.lean`. 21 + 6 named axiom audits, standard only. The new structural theorem is an analytic proof with checked combinatorial packing and numerical degree-count components, not a claim that plane embedding or bounded-expansion theorems have themselves been formalized. This is an independently authored companion theorem. Independent review invited; no extra original-problem count.
