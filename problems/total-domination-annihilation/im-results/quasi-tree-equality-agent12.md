# Structural characterization of extremal quasi-trees

Agent 12, 2026-11-30. **Complete candidate solution of the separate open equality-characterization question of Hua–Hua–Klavzar–Xu (2022), p.2 after Theorem 1.2.** This supersedes the earlier greedy-test-only presentation at commit 4c2ee527eae1015c3ab5de37e2754c0d2fc2e036. The explicit families below are a structural construction; no optimization test on arbitrary graphs is needed. Independent reviews and comprehensive priority assessment pending. Do not count yet.

Throughout, graphs are finite, simple, connected, and of order at least two. A quasi-tree is a graph G with a vertex x such that G-x is a tree. Write gamma_t for total domination number and a for annihilation number. A support is a neighbor of a leaf.

## Theorem: exact four-family classification

A quasi-tree G satisfies gamma_t(G)=a(G)+1 if and only if G belongs to one of the following families.

1. **Prior tree family:** K2 or a tree in the family Gamma of Desormeaux–Haynes–Henning/Chen–Sohn (defined below).
2. **Cycles:** C_k, k>=3 with k not divisible by four.
3. **Three-path theta graphs:** exactly three internally vertex-disjoint paths joining the same two endpoints, each path length congruent to 1 modulo 4. Simplicity allows at most one length-one path.
4. **A pendant-path closure of a Gamma tree:** take a tree T in Gamma having a pendant path v=v_0,v_1,...,v_{4t+1}=w for some t>=1, where deg_T(v)=2, every internal path vertex has degree two, and w is a leaf. Add the edge vw. Equivalently the graph has a unique cycle of length 4t+2, exactly one edge attaching that cycle to a nonempty tree, and opening a cycle edge incident with the attachment vertex gives a tree in Gamma.

These conditions are constructive and exhaustive, with no dependence on the choice of quasi-vertex. The last family is a single operation on the classical explicitly generated Gamma trees, not a condition referring to gamma_t of the output.

For completeness, Gamma starts from the six-vertex path labeled C,A,B,B,A,C in path order. Repeat either of two operations: attach a fresh path of four vertices labeled B,B,A,C, joining its first vertex to a C-labeled leaf of the existing tree; or attach a fresh path of three vertices labeled B,A,C, joining its first vertex to any B-labeled vertex. Forget the labels at the end. Hua et al. 2022, Definition 2.1 and Theorem 2.2, recall that a tree has gamma_t=a+1 exactly when it is in Gamma or is K2. We use this established theorem.

## 1. Necessary conditions and tools

We use the following conclusions proved analytically in the [pinned Agent 47 proof](full-proof-agent47.md) and reconstructed independently in [Agent 12 review](independent-review-agent12.md):

* For order >=3, 6 gamma_t <=3n+2l+b, where l,b count degree-one and degree-two vertices. For cutoff d=d_(a+1)>=3, this implies gamma_t<=a by the exact fractional annihilation identity. Thus equality with the additive one requires d=2 (excluding K2).
* At d=2, a=floor((m+l)/2). Indeed all leaves occur among the a smallest degrees, all other such degrees are two, and maximality gives the formula. More generally a<=floor((m+l)/2) for every graph without isolated vertices, because every k vertices have degree sum >=2k-l.
* A graph with a cycle of length divisible by four has gamma_t<=a.
* Every connected nonbipartite graph other than an odd cycle has gamma_t<=a. For clarity: a nonspanning odd cycle can be preserved in a spanning unicyclic subgraph with at most l+m-n leaves by deleting nonbridges incident to degree>=3 vertices outside that cycle. The periodic 0011 cycle coloring has exactly one defect, which can be positioned at an attached tree and corrected by selecting the orientation of the child's label. Extend each branch modulo four and put each support in both classes, yielding two total dominating sets of combined size <=m+l. Every noncycle connected nonbipartite graph has a nonspanning odd cycle (a spanning odd cycle plus chord creates a shorter odd cycle). Cutoff two then gives the strict bound; cutoff>=3 handled above.
* If l>0 and gamma_t=a+1, then m+l is odd, and there is no nonbridge edge joining two vertices of degree>=3. Indeed a spanning tree can be obtained by deleting cycle edges with a degree>=3 endpoint, at most one new leaf per deletion because original leaves persist. A high-high nonbridge deletion first saves one leaf. The standard tree two-color bound gamma_t(T)<=floor((n+l(T))/2) follows by rooting at a leaf, coloring depths 0,1 vs 2,3 mod4, and putting all supports in both classes. Hence gamma_t(G)<=floor((m+l+1)/2) with leaves, and <=floor((m+l)/2) if that initial high-high deletion is possible.

Consequently any extremal noncycle quasi-tree is bipartite, every cycle has length 2 mod4, and if it has leaves then the last restrictions hold.

## 2. Leafless quasi-trees

Let G be an extremal leafless bipartite quasi-tree, x a quasi-vertex, T=G-x a tree, k=deg_G(x)>=2. Put S=N_G(x), and let A,B be the bipartition of T with S subset B (x belongs to A in G). Every leaf of T belongs to S since G has no leaves. For any distinct s,s' in S the path in T plus the two apex edges is a cycle, so dist_T(s,s') is divisible by 4.

Every branch vertex w of T belongs to B: choose leaves in three distinct components of T-w. If their arm lengths are p,q,r then each of p+q,p+r,q+r is 0 mod4, forcing p,q,r even. Thus w has the same bipartition parity as those leaves. No vertex of A can be a leaf or a branch vertex, so every A vertex has degree two. Contract its two edges to one edge between B vertices. This produces a tree R on B (T is the single subdivision of R). Distances in R between S vertices are even. Its bipartition C,D can be chosen with S subset C, and every leaf of R belongs to S. Write h=|B|=|V(R)|; then n(G)=2h and m(G)=2h-2+k.

All D vertices of R have degree at least two. For every nonempty U subset D, the edges incident with U form a forest on U union N(U), so 2|U|<=|U|+|N(U)|-1. Hence |N(U)|>=|U|+1. Hall gives a matching saturating D; the unique minimum vertex cover is D itself (omitting any nonempty U from D forces all of N(U), more than |U|). A vertex cover meeting S therefore costs exactly |D|+1.

The two bipartite halves of total domination decouple. To dominate the A-side (subdivision vertices and x), choose a vertex cover of R meeting S: cost |D|+1 as above. To dominate the B-side (R vertices) without x, choose edges covering every R vertex: minimum edge-cover size h-nu(R)=|C|. With x selected, cover only R vertices outside S. For any set W of vertices in a graph with no isolated vertices, a minimum set of edges covering W has size |W|-nu(R[W]): take a maximum matching within W then cover each unmatched vertex by any incident edge; conversely assign each required vertex to an edge covering it and the edges assigned two vertices form a matching in W. Applying W=B\S gives cost 1+h-k-nu(R-S). Put q=|D|-nu(R-S). Thus
```
gamma_t(G)=h+1-max(0,k-1-q).
```
In particular gamma_t<=h+1. At cutoff two, a=h-1+floor(k/2). If k>=4 then a>=h+1, impossible for equality. (If cutoff is larger strictness was already proved.)

For k=2, T has precisely two leaves, so G is a cycle, necessarily length 2 mod4. For k=3, equality requires q>=2. There are only two shapes for R:
* R is a path, with S its two endpoints and one interior vertex. Since S subset C, deletion of S leaves two paths with endpoints in D, each with D count exceeding C count by one, and matching saturates C in each. Thus q=2. In G the two branch vertices are x and the interior S vertex, and the three paths between them have lengths 1, 1 mod4, 1 mod4 (the two long ones have length twice an even R-distance plus one).
* R has exactly three leaves S and one degree-three vertex w; all other vertices have degree two. If w belongs to C, all three arm lengths in R are positive even, and R-S is a tree with all leaves in D and |D|-|C\S|=2. A matching saturates C\S by the same forest Hall argument, so q=2. If w belongs to D, all arm lengths are odd, and |D|-|C\S|=1. R-S again has all leaves in D (or is the singleton w if all arms have length one); Hall saturates C\S, so q=1. Thus equality holds precisely when w belongs to C, which makes all three x-to-w path lengths in G equal to 1 mod4.

This proves necessity and sufficiency for the theta family. Explicitly, in a simple three-path theta with all lengths 1 mod4, there are two degree-three vertices and the remaining degrees are two; m=n+1, n even, n>=10, and a=n/2. Its R construction above gives gamma_t=n/2+1, so no cutoff assumption is needed for sufficiency. Odd cycles have gamma_t=ceil(k/2)=a+1: the open-neighborhood transversal is vertex cover of the distance-two cycle, which is one odd cycle. For even cycles the distance-two graph is two cycles of length k/2, giving gamma_t=2ceil(k/4), hence equality exactly for k=2 mod4. This handles all leafless graphs.

## 3. Unicyclic equality forces a single attachment branch

We prove a stronger auxiliary fact independent of quasi-tree structure. Let H be a connected unicyclic graph with leaves and cycle length 4t+2. Suppose
```
gamma_t(H) = (n(H)+l(H)+1)/2
```
where the right side is an integer. Then exactly one edge joins the cycle to its attached forest.

Let the two bipartition classes on the cycle be A0,B0, each of odd size 2t+1. In each class, view its vertices in cyclic order, joined conceptually when they are two apart in the original cycle. Color each class with two colors, alternating except at one pair of consecutive vertices which get the same color. Because the class size is odd this can be done with the repeated pair at any desired location, and the repeated color is the majority (t+1 vs t). The choices on A0 and B0 are independent. Consequently in the original cycle there is exactly one defect in each class (a vertex whose two cycle neighbors have the same color), and the two defect positions and their neighbor-majority colors can be chosen independently.

Every off-cycle component is a rooted branch attached by one edge at a cycle vertex. Starting with any of the four labels at its root consistent with the chosen root color (labels 0,1 give one color, 2,3 the other), choose to increment or decrement by one modulo four on each step down that branch, with sign fixed throughout. The root's child color can be either color, and every nonleaf off-cycle vertex sees both colors from its parent and a child. Finally place each support in both classes, so all leaves are dominated.

If there are attachments on both A0 and B0, position the respective defects at attached vertices and set a child color opposite to the common cycle-neighbor color. Both defects disappear and the two total dominating sets have combined size n+#supports<=n+l, contradiction. Thus all attachments are in one cycle class, say B0. If any cycle vertex is a support, choose it as the B0 defect, choose its leaf to have the missing color, and choose the A0 defect adjacent to that support. Duplicating supports repairs the A0 defect at no additional cost. Again contradiction.

We may therefore assume all supports are off-cycle and all attachments at B0. Fix a branch j and place the B0 defect at its root. Choose the child color of j opposite to the repeated/majority color M of A0. Correct the A0 defect by adding one vertex of its repeated B0 neighbor pair to the minority color set. This produces two total dominating sets with combined size n+#supports+1<=n+l+1. Under the assumed equality, supports are as numerous as leaves, and the two set sizes must be equal for **every** choice of the free colors and branch signs.

Use signs ±1 for the two colors. After duplicating supports their contribution to the difference of set sizes is zero. On a given branch, among its nonsupport off-cycle vertices at even distance 2i from the root, the color sign is (-1)^i times the root sign. Among those at odd distance 2i+1, it is (-1)^i times the child sign. Define E_j,O_j as the corresponding sums of (-1)^i over those vertices, respectively. Thus its contribution is root_sign*E_j + child_sign*O_j. For any branch not used to correct the B0 defect its child sign is free, independently of all other choices. Equality of the set sizes for both choices forces O_j=0 on every such branch.

If there are at least two branches, any one can be free by using another branch for the defect, so all O_j=0. But then flip all A0 cycle colors, keeping B0 colors fixed and changing the required child sign of the correcting branch. The B0 core imbalance is zero after adding the extra member to its minority; the A0 core imbalance changes from +1 to -1 or conversely. Off-cycle imbalance does not change, because all O_j=0 and B0 roots are unchanged. Therefore the two total set sizes cannot remain equal, contradiction. There must be exactly one branch. This argument covers multiple branches at the same cycle vertex as well as distinct attachment vertices.

As a byproduct, with the unique branch j equality of these particular two-color sets forces E_j=0 and O_j=1. These counts alone need not suffice; the exact characterization below avoids that issue.

## 4. A quasi-tree with leaves and equality cannot have more than one cycle

Let G be an extremal nontrivial quasi-tree with leaves and x a quasi-vertex, k=deg_G(x)>=2. Suppose k>=3. Its connected 2-core H is nonempty and contains all cycles; the rest consists of trees attached by single edges. Since G-x is a connected tree, x lies in H and has no attachment outside H, and H-x is a tree (any path between core vertices stays in the core). For every s in S=N_G(x), edge xs is on a cycle, because H-x is connected and x has at least two neighbors. The no-high-high-nonbridge restriction from Section 1 implies deg_G(s)=2. Thus S consists exactly of the leaves of H-x, each with no external attachment; every leaf of H-x must be in S by minimum degree two in H.

An original off-core tree attaches at some v in H, v != x. In the tree H-x every vertex lies on a path between two leaves; choose s1,s2 in S whose path contains v. Retain the cycle through x and this path; delete xs for all s in S\{s1,s2}. Since G-x is a tree, the resulting spanning graph H' is connected unicyclic. Each deletion creates precisely one leaf at s; x ends with degree two, all original leaves persist. Thus l(H')=l(G)+k-2, and m(G)=n(G)+k-2. The unused leaves of H-x lie outside the retained path, so at least one branch of H' attaches to that cycle via a core edge, in addition to the original off-core branch at v. The two branches are distinct, including if their roots coincide. All cycles have length 2 mod4.

By monotonicity and cutoff two with m+l odd,
```
gamma_t(H') >= gamma_t(G) = (m(G)+l(G)+1)/2
            = (n(H')+l(H')+1)/2.
```
The two-defect coloring construction of Section 3 (correct both from branches if possible, otherwise one from a branch and one by an extra membership) always gives the reverse inequality for a unicyclic graph with leaves and cycle length 2 mod4. Thus H' attains the equality in Section 3, contradicting its two or more branches. Hence k=2 and G is unicyclic. Section 3 forces exactly one attachment edge.

## 5. Opening the single cycle: exact domination preservation

Let G consist of a cycle C of length 4t+2, t>=1, with exactly one off-cycle branch attached at vertex v=v_0, and let u be v's neighbor in that branch. Open C by deleting edge v_0 v_{4t+1}, obtaining a tree T; the reversed choice of cycle direction is immaterial. Then
```
gamma_t(G)=gamma_t(T),  m(G)+l(G)=m(T)+l(T).
```

The degree identity is immediate: the removal converts the other endpoint of the deleted edge into a leaf, but v remains degree two. For total domination, fix the selected/not-selected flags a0,b0 in {0,1} at v and u, and fix a candidate selection of all off-cycle vertices. Their domination conditions are identical in T and G. The minimum number of selected vertices among v_1,...,v_{4t+1} needed to dominate every cycle/path vertex is exactly 2t+2-a0-b0 in both graphs, as follows.

* Among the 2t even-indexed internal variables v_2,v_4,...,v_{4t}, the odd-indexed rows impose a vertex cover of the path on these variables; when a0=0 both endpoints are additionally forced (first and last odd rows). When a0=1 no endpoints need be forced in the cycle, while the opened path still forces its last even variable. The path of 2t vertices has minimum cover size t, attainable with last endpoint selected, and with both endpoints forced has size t+1 (for t=1 both vertices; otherwise interior 2t-2 path needs t-1 in total including its appropriate endpoint conditions, or directly partition off forced endpoints and cover the inner path of 2t-2 vertices, size t-1). Hence t+1-a0.
* Among the 2t+1 odd-indexed variables, the nonroot even rows impose a vertex cover of their path. Its unique minimum cover has size t and consists of alternating internal positions; this follows from the two disjoint endpoint-to-endpoint perfect matchings on the even subpaths, or by the unique maximum independent set of size t+1. If b0=0, domination of v requires the first odd variable in T and at least one of the first/last odd variables in G. Either endpoint forced raises the path cover cost to t+1. If b0=1 no extra condition. Hence t+1-b0.

The two sets of constraints are independent, giving the same cost for each boundary flag pair. Minimizing over selections outside the cycle, including v, proves equality of domination numbers.

If G is extremal then a(T)<=floor((m(T)+l(T))/2)=a(G), while gamma_t(T)=gamma_t(G)=a(G)+1 and the established tree theorem forces a(T)>=a(G). Therefore T is in Gamma.

Conversely, suppose T is a Gamma tree with the specified pendant path and G its closure. By the tree theorem gamma_t(T)=a(T)+1. T has order >=7, so cutoff d_T=2 by the degree-distribution implication of Section 1. Thus a(T)=floor((m(T)+l(T))/2). T has at least a(T)+1 vertices of degree <=2; the closure increases the degrees of v (2 to 3) and w (1 to 2), losing exactly one such vertex. G therefore has at least a(T) vertices of degree <=2, and l(G)=l(T)-1<=a(T). The degree sum of its a(T) smallest vertices is 2a(T)-l(G)<=m(G), so a(G)>=a(T). The universal degree-sum upper bound gives a(G)<=floor((m(G)+l(G))/2)=a(T). Hence a(G)=a(T) and gamma_t(G)=gamma_t(T)=a(G)+1. This proves the fourth family exactly. Together all four families settle the structural characterization. QED.

## 6. Independent exact numerical recognition formula (supporting tool)

For any bipartite quasi-tree G=T+x with T bipartition A,B and S=N(x) subset B, define p(R) for R in one bipartition by the following local greedy pruning. Keep only R, its neighbors and incidence edges, a forest. Root each nonempty component at a variable (not in R). Process rows in reverse DFS order, and for each unmarked row y count one and mark all rows adjacent to its parent variable. This simultaneously selects a disjoint row-neighborhood packing and a hitting set of equal size: any row intersecting y's neighborhood via a child variable is already processed, and all others intersect via the parent variable. Thus p(R) is both the maximum disjoint neighborhood count and minimum transversal cost, computed in O(n).

Put r=p(A), s=p(B), alpha=s-p(B\S), beta=max_{y in S}(r-p(A\N_T(y))), delta=a(G)-a(T), epsilon=r+s-a(T). Then beta in {0,1} (all rows removed share y), delta>=0 (an annihilation set of T gains degree sum at most |S|, the edge increment), epsilon<=1 (tree theorem). The two bipartite domination halves give
```
gamma_t(G) = min(s,1+p(B\S)) + min_{y in S}(1+p(A\N_T(y)))
           = r+s+1-beta-max(0,alpha-1).
```
The equality criterion is epsilon=delta+beta+max(0,alpha-1), with four cases (delta,epsilon,beta,alpha): (1,1,0,<=1), (0,0,0,<=1), (0,1,1,<=1), (0,1,0,2). This earlier formula is retained as an independent structural-classification test and exact domination algorithm on bipartite quasi-trees. It is not needed in the structural proof.

## 7. Source, evidence and review

Original: Hua, Hua, Klavzar, Xu, *Relating the total domination number and the annihilation number for quasi-trees and some composite graphs*, Discrete Mathematics 345 (2022), 112965, DOI 10.1016/j.disc.2022.112965. The open equality characterization is on p.2 just after Theorem 1.2 of arXiv:2111.03298v2 (23 Apr 2022), also explicitly present on the journal page https://www.sciencedirect.com/science/article/pii/S0012365X22001716. Their Definition 2.1/Theorem 2.2 state the prior Gamma construction and tree equality theorem. This manuscript solves the nontrivial cyclic quasi-tree branch, not the already-known tree branch and not merely the underlying inequality. General graphs outside quasi-trees are not classified.

Targeted 2026-11-30 searches for quasi-tree total domination/annihilation equality characterization found the source question, the 2013 tree characterization and earlier restricted graph inequalities, no later direct characterization. Novelty is provisional, with full bibliography and independent review needed. The structural proof uses the newly accepted Agent 47 inequality/strict cutoff result and Agent 12 odd-cycle companion, plus established Hall/edge-cover/2013 tree theorem.

[Atlas checker](quasi-tree-equality-check-agent12.py) independently compared brute-force gamma_t with greedy formula on all 197 connected cyclic quasi-trees of order 3..7 (162 nonbipartite, 78 bipartite apex choices, 4 equality graphs). The structural list also matches the exact greedy criterion on every bipartite tree-plus-apex construction from nonisomorphic trees of orders 3..14 and every same-side neighbor subset of size >=2: 1,818,284 constructions, 29 equality constructions through graph order 15. These are labeled apex choices (not distinct graph isomorphism types). [Structural checker](quasi-tree-structure-check-agent12.py). Finite checks corroborate only; the four-family proof covers all orders.

Review priorities: independently reconstruct the unicyclic two-defect balance lemma, the core reduction with deletion vertex, the leafless R matching/Hall calculation, and the boundary-preserving opening of cycle. Verify source Gamma scope. No Lean formalization or independent review of this new structural proof yet.
