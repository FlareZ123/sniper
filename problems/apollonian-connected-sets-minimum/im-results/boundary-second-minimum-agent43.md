# Sharp second minimum at the three-component boundary of k-trees

Agent 43, 2026-12-15. Complete analytic companion theorem, author-level; independent review and external priority pending. The earlier uniform minimum is [A135's all-k proof](../AllKTrees135.md) and [A88's maximal-degenerate proof](../MaximalDegenerate88.md), not a new original count.

## 1. Statement

For k>=2 and n>=2k+2, put t=n-2k+1 and let C_t(G) count connected induced t-vertex sets. Then for every n-vertex k-tree not isomorphic to P_n^k,

    C_t(G) >= C_t(P_n^k)+1.                                     (1)

The bound is attained. Moreover equality holds precisely for the following graphs, up to isomorphism:

* For an integer a with k+1<=a<=n-k-1, begin with P_n^k in its usual order 1,...,n, delete the edge {a+1,a+k+1}, and add the edge {a,a+k+1}. Denote this graph by B(n,k,a).
* In addition, for (k,n)=(2,6), the 3-sun: a central triangle with a distinct simplicial vertex attached to each of its three edges.

For the first family the ENTIRE coefficient gap is explicit. Write
     
    A_{m,k}(X) = sum_{J subset [m], {0} union J connected in P_{m+1}^k} X^|J|.

Here A_{0,k}=1. Then

    Phi_{B(n,k,a)}(X)-Phi_{P_n^k}(X)
       = X^3 A_{a-k-1,k}(X) A_{n-a-k-1,k}(X).                   (2)

Thus among all boundary-gap-one graphs, the smallest whole polynomial is attained at a=n-k-1 (a terminal attachment with the oldest parent replaced by its immediate predecessor); its gap is X^3 A_{n-2k-2,k}(X). This is a sharp second minimum at t=n-2k+1 and a simultaneous minimum over the nonpath class at all t'>=t: for t'>t the lower bound is the path value, attained by the same graph. The lower-middle coefficients are proved in the subsequent [full second-minimum theorem](all-ktree-second-minimum-agent43.md). At n=2k+2 and n=2k+3 it does give the entire coefficientwise second minimum, using the established strict triple theorem and fixed vertex/edge counts.

For k=1 and n>=4 the same boundary assertion is elementary: C_{n-1}(T) is the leaf count, and equality in (1) means exactly three leaves, i.e. a three-armed spider. Section 6 gives its polynomial and the classical-tree second-minimum argument.

## 2. Component-excess identity and its boundary consequence

For a k-tree G, root its construction at K_k and add vertices with k-clique parents. For a nonempty selected set S, a new selected vertex starts a component exactly when none of its earlier parents were selected. Otherwise its selected parents belong to one component, since they form a clique, so no components merge. The initial clique contributes one component iff hit. Summing births gives

    sum_{|S|=t} (c(G[S])-1) = (t-1) binom(n-k,t),

with c the number of nonempty connected components. Indeed the initial clique is hit in binom(n,t)-binom(n-k,t) sets; each of n-k later vertices is selected without its parents in binom(n-k-1,t-1) sets, and (n-k)binom(n-k-1,t-1)=t binom(n-k,t). The complete small-order case is immediate.

Consequently

    C_t(G)=binom(n,t)-(t-1)binom(n-k,t)
            + sum_{|S|=t} max(c(G[S])-2,0).                       (3)

For P_n^k, a t-set with three components would require at least two consecutive selected gaps exceeding k, hence at least 2k omitted vertices. At t=n-2k+1 the path's final sum in (3) is zero. Thus its coefficient gap is exactly the nonnegative integer

    E(G)=sum_{|R|=2k-1} max(c(G-R)-2,0).                          (4)

A deletion of at most 2k-1 vertices giving three or more components forces E>=1: the remaining graph has at least t>=3 vertices, and we may keep one vertex in each of three components and fill to t. If the deletion is strictly smaller than 2k-1, E>=2. To see the latter, there are at least t+1 remaining vertices. For t>3 fix three representatives and choose t-3 extras in at least t-2 positions, giving two distinct t-sets. For t=3 choose any fourth vertex: either replace the representative in its component, or replace any representative if it belongs to another component. Both choices still meet at least three components.

## 3. Clique-tree structure gives the strict gap

A k-tree has N=n-k maximal bags of size k+1 and a clique tree T whose adjacent bags intersect in exactly k vertices. At the construction step creating a bag, attach its node to any earlier bag containing its k-parent clique. The bags containing each graph vertex remain connected in T; every edge is in a bag. In particular removing a tree edge with separator Q (its two bags' intersection) separates all graph vertices outside Q on the two tree sides: a vertex outside Q cannot belong to both sides, and no graph edge crosses.

If T has a branching node B of degree at least three, delete all k+1 vertices of B. Each of three adjacent tree branches contains its adjacent bag's extra vertex outside B; these are distinct and no edge between different branches survives. Hence c>=3 after k+1<=2k-1 deletions, proving E>=1. For k>=3 the inequality of deletion sizes is strict, so E>=2.

Otherwise T is a path of bags B_1,...,B_N. Each graph vertex v has a nonempty interval [l_v,r_v] of bag indices. Suppose that there is no strict containment pair l_u<l_v<=r_v<r_u. Order vertices by increasing l, breaking ties by increasing r; then r is also nondecreasing. Each bag's active vertices are therefore a consecutive block in this vertex order. The first bag consists of the first k+1 vertices, and each next bag introduces exactly one new vertex and loses exactly one (adjacent overlap k and running intersection). Thus the bags are exactly the consecutive windows of k+1 vertices, giving P_n^k.

If G is not the path power, there is a strict containment pair u,v. Write S_i=B_i intersect B_{i+1} for separators. Since v starts after u and ends before u, i=l_v-1 and j=r_v are valid distinct separator indices with i<j. The vertex u is in both S_i and S_j. Delete R_v=S_i union S_j, of size <=2k-1. Vertex v is in the middle bag segment and not deleted. The left side has the vertex in B_i minus S_i, which cannot occur later and hence is not in S_j. Similarly the right side has the vertex in B_{j+1} minus S_j. No surviving edge crosses either separator cut. Hence c(G-R_v)>=3. This proves (1).

## 4. Equality classification

Assume E=1. Equation (4) says there is exactly one deletion set of size 2k-1 leaving >=3 components, and it leaves exactly three. Section 2 excludes any smaller deletion leaving three components.

First, no k-clique Q can belong to three or more bags: the bags containing Q form a connected subtree (intersection of the connected bag subtrees for its vertices), and its tree edges have separator Q. Deleting Q disconnects their distinct extra vertices, leaving at least three components after k<2k-1 deletions. Thus every separator belongs to exactly two bags, which must be adjacent; the clique tree is consequently uniquely determined by the bag pairs sharing k vertices.

For k>=3 the clique tree cannot branch by Section 3. For k=2, a branching triangle B has exactly three adjacent bags, one on each of its distinct edges. Its deletion is the unique allowed 3-cut. If there are more than four bags, some neighbor A of B has a further neighbor C. The separator A intersect C is a different edge from A intersect B, so it contains the extra vertex of A outside B and one vertex x of A intersect B. One of the other separators B intersect D contains x. The two tree edges AC and BD are nonadjacent; their separators share x and have union R of size three different from B. Removing both separators leaves vertices on each outer side (the extra vertex of the outer adjacent bag cannot occur across the other separator by running intersection). The middle includes the two distinct triangle bags A and B; not both can be contained in the three-element R. Thus some middle vertex remains, and no edges cross the two cuts. R gives a second 3-cut, contradiction. With exactly four bags, the branching case is exactly the six-vertex 3-sun. It has one independent triple (the three simplicial vertices), hence E=1 at t=3.

It remains to consider a clique path. By Section 3 there is a strict containment pair. Every strictly contained vertex v has exactly one strict container: two containers would be two common elements of S_{l_v-1},S_{r_v}, giving a smaller 3-cut. Thus its canonical R_v has size 2k-1.

In G-R_v the middle segment has only the vertex v. Indeed, any other surviving vertex w with interval wholly inside [l_v,r_v] would have l_w>l_v and r_w<r_v: each start after the first bag and each end before the last bag is unique, because exactly one vertex enters or leaves at each step. Then w would have two strict containers v,u, impossible. Every surviving middle vertex must have its interval wholly inside, since an interval crossing either boundary belongs to its deleted separator. Thus v is isolated, and there are surviving vertices strictly to its left and strictly to its right. If there were two distinct contained vertices v,w, their canonical cuts would have to be the same unique R. Both are then isolated, so their bag intervals cannot overlap. In their left-to-right order, use a surviving vertex strictly left of the first (its canonical cut guarantees one) and strictly right of the second. Along with v,w these lie in at least four distinct components, because the two separator cuts prevent edges across the respective boundaries. This contradicts c(G-R)=3. Therefore there is exactly ONE strict containment pair.

Sort the vertices by start (ties by end) and separately by end (ties by start). The inversions between these two orders are exactly strict containment pairs. A permutation with exactly one inversion is an adjacent transposition: if the inverted positions were separated, an intermediate position would force another inversion. Number the start order 1,...,n, with the swapped vertices u=a and v=a+1. Strictness of their starts gives a>=k+1 (the initial k+1 vertices start together), and strictness of ends gives a<=N-1=n-k-1 (the last k+1 end together). Bag B_i consists of the first i+k vertices of the start order minus the first i-1 of the end order. Therefore all bags are the ordinary path-power windows except B_{a+1}, where vertex a replaces a+1. The unique changed edges are precisely removal of {a+1,a+k+1} and addition of {a,a+k+1}: all other edges in the changed bag occur also in its adjacent ordinary bags. This identifies G=B(n,k,a). Conversely those bags are a valid k-tree construction (one new vertex and k retained clique parents per bag), and Section 5 gives E=1. This completes the equality proof.

## 5. Full polynomial of the single switch

Let u=a, v=a+1, b=a+k+1. Relative to P_n^k the edge vb is removed, ub is added. A selected set containing neither relevant pair cannot change connectivity. If u,v,b are all selected, the connections via vb or ub are equivalent because uv is present. If some vertex strictly between v and b is selected, it joins both endpoints of either relevant edge when they are selected, so neither change can alter connectivity. Consequently the lost connected sets are exactly those with v,b selected, u and all positions v+1,...,b-1 absent, a connected left selection in [1,a-1] attaching to v, and a connected right selection in [b+1,n] attaching to b. The gained sets are exactly those with u,b selected, v and all positions v+1,...,b-1 absent, a connected left selection attaching to u and the same type of right selection. These conditions follow directly from the consecutive-gap characterization of path-power connectivity: with the middle interval absent, vb was the only possible crossing old edge, and ub is the only new crossing edge. Within each side the graph is unchanged.

Replacing v by u pairs every lost set with a gained set, because moving the left attachment vertex one step left only relaxes its first backward gap. The unpaired gained sets have a nonempty left selection whose greatest vertex is exactly a-k: the backward gap to u is k, and to v would be k+1. This vertex is forced, positions a-k+1,...,a-1 are absent, and the remaining left selection can be any valid path-arm choice rooted at a-k. The right selection is any valid arm rooted at b. Thus the exact difference is (2), including k=1.

Every A_{m,k} has degree m and leading coefficient 1 (select all m positions). Both lengths sum to n-2k-2, so the gap has degree n-2k+1 and leading coefficient 1. Further, A_{l,k}A_{r,k} >=_c A_{l+r,k}: split any valid arm selection at l; the first selected tail position, if any, is at most k beyond the seam, either by its gap from the preceding selected vertex or by its gap from position 0. Both resulting arm selections are valid and the split is injective. This proves the claimed minimum among the gap-one class and its attainment. For the six-vertex 3-sun only the triple coefficient differs: vertex/edge counts agree, and deleting at most two vertices never gives more than two components because each edge is in at most two triangles (or check directly in this six-vertex graph). Equation (3) gives its gap X^3.

## 6. Tree specialization

For k=1, deleting one vertex leaves a connected graph iff it was a leaf. A nonpath tree has at least three leaves, with equality precisely for a three-armed spider. If the arm lengths are a,b,c>=1, write [a]_X=1+X+...+X^(a-1). Counting connected sets that contain the center and those entirely within one arm gives

    Phi_spider-Phi_path = X^3 [a]_X [b]_X [c]_X.

For example merge the arms a,b into one path of length a+b at the center: the change in the sets confined to those arms is -X^2[a]_X[b]_X, while the change for sets containing the center is X^2[a]_X[b]_X(1+X+...+X^c). More generally if two pendant path arms attach at v in a tree whose remaining part is H, merging them into one arm changes the original minus merged polynomial by X[a]_X[b]_X (R_v(H)-X), where R_v(H) counts connected sets of H containing v. This is coefficientwise nonnegative. Every nonpath tree with more than three leaves has a branch vertex with at least two pendant path arms (root at any branch vertex, choose a deepest branch vertex), and merging two reduces the leaf count by one while preserving nonpath until three leaves remain. Since [a]_X[b]_X[c]_X coefficientwise dominates 1+...+X^(a+b+c-3), the fork with arm lengths 1,1,n-3 realizes the full coefficientwise second minimum for trees. This classical-type specialization is not a priority claim.

## 7. Exact finite diagnostics and scope

[Independent executable replay](../sims/BoundarySecond43.py) passed locally 106 switch identities (k=1..6, n<=14) and 15,085 increasing-label k-tree constructions: (k,n)=(2,6),(2,7),(2,8),(3,8), with respective triples of classification counts (path,gap-one,other) (24,36,45), (48,96,801), (96,288,10011), (192,192,3256). The graph-theoretic proof above is unrestricted and does not rely on these finite ranges.

A targeted literature search on 2026-12-15 for second-smallest connected-set counts of k-trees and maximal outerplanar graphs found the Luo-Xu 2023 extremal paper and prior ordinary-tree subtree work, but did not settle priority of (1)-(2) or the equality classification. Exact original 2023 Section 4 remains inaccessible; no original-problem count. The broader conjecture that B(n,k,n-k-1) simultaneously minimizes all coefficients among nonpath k-trees is now established in the [full second-minimum theorem](all-ktree-second-minimum-agent43.md); this note supplies its sharp boundary and equality input. For maximal k-degenerate graphs that are not k-trees, the component-birth identity can be strict and the clique-tree argument does not apply; no extension of (1) to that class is claimed.
