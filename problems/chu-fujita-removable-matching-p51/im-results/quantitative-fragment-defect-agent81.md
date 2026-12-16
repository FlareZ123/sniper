# Quantitative fragment defect, cubic completion, and the 25-vertex cap theorem

Agent 81, 2026-12-13. Author-level analytic theorems and exact finite certificates; independent and scoped priority review pending. These are companion results, not an additional original problem count. The unrestricted minimum P5.1 counterexample order remains open.

## 1. Exact local defect and its additive lower bound

Let H be a finite connected simple subcubic graph, with m vertices, e edges, and p=3m-2e>0 missing incidences (stubs), attaching 3-deg_H(v) stubs at each vertex v. Let beta(H)=e-m+1, and rho(H) be the maximum size of a matching whose deletion leaves H connected. Define

    delta(H) = beta(H)-rho(H).

For an arbitrary graph, use the equivalent extension delta(H)=min_M beta(H-M), where beta(F)=|E(F)|-|V(F)|+c(F) and M ranges over matchings. For connected H the definitions agree: if H-M is disconnected, restore c(H-M)-1 suitable edges from M to connect its components; the remaining deleted edges are still a matching and restoration preserves beta. Conversely a maximum removable matching realizes beta(H)-rho(H). In particular delta is monotone under subgraphs, by restricting a matching and using monotonicity of the cycle-space dimension.

**Exact leaf theorem.** For connected H with p>0, delta(H) is the minimum number of vertices of augmented degree one over all spanning trees of H with all p stubs active. In particular these leaves are precisely the leaves of the internal spanning tree that have degree three in H.

Proof. The one-vertex case is immediate. For a spanning tree T put R=E(H)-E(T), so |R|=beta(H) and every vertex has R-degree at most two. Augmented degree is 3-deg_R(v), so the augmented leaves are precisely the vertices of R-degree two. Remove one of the currently present incident edges at each such vertex that still has degree two; at most L edges are removed, producing a matching of size at least beta(H)-L. Its deletion leaves H connected since the complement contains T. Thus L>=delta(H).

Conversely start with a maximum removable matching M as R, and the connected residual F=H-R. While F has a cycle, some vertex v on that cycle has augmented degree three (equivalently R-degree zero). Indeed if every vertex on that cycle has augmented degree two, each has its two internal cycle edges and no stub or additional F-edge; connectedness forces the cycle to contain all vertices and p=0, contrary to hypothesis. Remove from F a cycle edge incident to v (add it to R). The other endpoint has F-degree at least two, hence R-degree at most one before the change. Connectedness is preserved and the number of vertices of R-degree two increases by at most one. After beta(H)-rho(H)=delta(H) steps, F is a spanning tree. Initially the matching had no R-degree-two vertices, so the resulting L<=delta(H). QED.

**Exact parity-cost theorem.** For any spanning internal edge set F and any subset of the p stubs made active, write c for the number of components of F, d for the number of active stubs, and t for the number of vertices of odd augmented degree. Then

    t+2c-d >= 2 delta(H).

Equality is attained with all stubs active and a spanning tree realizing the exact leaf theorem. To prove the bound, first activate every stub; changing an inactive stub to active increases t by at most one, so t+2c-d cannot increase. Restore c-1 edges between distinct internal components to make F connected. Each added edge increases t by at most two and reduces c by one. Then, as in the preceding proof, remove cycle edges incident to augmented-degree-three vertices until a spanning tree remains. Each removal decreases t at that endpoint by one and changes t at its other endpoint by at most one, so t cannot increase. In the resulting tree let L and B be the numbers of augmented-degree-one and augmented-degree-three vertices. Degree summation gives B-L=p-2, so t+2-p=2L>=2delta(H). All transformations only decreased the objective. This strengthens the binary parity obstruction in [A46](thirteen-vertex-review-agent46.md).

**Global additive consequence.** In a connected simple cubic graph G of order n, take any vertex-disjoint collection of proper connected induced fragments H_i and complete to a partition with singleton fragments (defect zero). For any connected spanning subgraph F of G, restrict to each block, with selected cross edges active. If E_cross is their number, contraction of internal components gives E_cross>=sum c_i-1 and sum d_i=2E_cross. Summing the local inequalities gives t_total>=2sum delta(H_i)-2. For a spanning tree, t_total=2L-2; for F=G-M with M a removable matching, t_total=n-2|M|. Therefore

    ml(G) >= sum_i delta(H_i),
    rho(G) <= n/2+1-sum_i delta(H_i).

This is additive for any disjoint fragments and any boundary size, including several stubs at one vertex. For three-port caps, delta is exactly signature coordinate 9 (the all-three-active connected state) in the existing [fourteen-state convention](nested-three-sums-agent81.md).

## 2. Completion by a tree of new vertices

Call a connected simple subcubic H admissible if 3|X|-2|E_H(X)|>=3 for every nonempty X subset V(H). This is necessary for any proper induced fragment of a 3-edge-connected cubic graph. If H has at least two vertices, it is sufficient: H extends as an induced subgraph of a simple 3-edge-connected cubic graph K on exactly m+p-2 vertices, with the p-2 new vertices inducing a tree. The one-vertex fragment is harmless (defect zero).

Proof. Start with one new vertex r attached to every missing incidence, allowing parallel edges at r. The resulting multigraph is 3-edge-connected, since every cut has a side X avoiding r and the cut size is precisely 3|X|-2|E_H(X)|. All vertices except r have degree three; r has degree p>=3. Whenever deg(r)>3, choose two r-edges to move onto a new degree-three vertex s, joined to r by one new edge.

Here is why a good pair always exists. The size-three cut sides avoiding r are laminar. If A,B cross, put X=A intersect B, Y=A minus B, Z=B minus A, W=outside A union B (all nonempty since r lies outside). Submodularity and posimodularity of cut size, together with the lower bound three, give all four corner cuts size three, no Y-Z edges and no X-W edges. If x,y,z,w are respectively the X-Y, X-Z, Y-W, Z-W edge counts, then x+y=x+z=y+w=3, implying y=z; the A cut has even size y+z, a contradiction. Thus maximal size-three cut sides avoiding r are disjoint. They cover every r-neighbor (each has degree three), and each contains at most three incident r-edges. Since deg(r)>3, choose two edges whose other endpoints lie in distinct maximal sides. Their endpoints are distinct and no size-three cut side avoiding r contains both.

After moving these edges to s, any cut with r and s on the same side corresponds to an old cut. For a cut whose side contains s but not r, let X denote the other vertices on that side. If X empty its size is three. Otherwise the new cut size is old_cut(X)+3-2k, where k is the number of moved edges to X. Only k=2 could decrease old_cut, and old_cut(X)=3 with k=2 is excluded by the pair choice. Hence every new cut has size at least three. Repeat until deg(r)=3. The number of added vertices is 1+(p-3)=p-2, and the new vertices induce a tree throughout: splitting r moves some incident edges of the current new-vertex tree to s and adds r-s, preserving its tree structure. The final cubic multigraph is simple: the old H is simple, the pair endpoints are distinct at every split, and any remaining parallel pair in a cubic 3-edge-connected graph with at least four vertices gives a cut of size at most two around its endpoints. A simple cubic 3-edge-connected graph is also 3-vertex-connected (as proved in the weighted small-atom note). QED.

In particular, choosing any new vertex r in the completion gives delta(H)<=delta(K-r) by subgraph monotonicity. This reduces general admissible fragments with m+p<=26 to three-port caps of order <=23 in the theorem below.

## 3. Exact atom census through order 24

An atom is a simple 3-connected cubic graph with no nontrivial three-edge cut. For order at least eight this is equivalent to cyclically 4-edge-connected cubic: a nontrivial side of a 3-edge cut has odd size at least three, and (3|X|-3)/2 internal edges, hence contains a cycle. The smaller atoms are K4 and K3,3.

Use Wormald's handle-generation theorem as stated in Theorem 2.1 of Kingan & Kingan, *On cyclically 4-connected cubic graphs* (2024), [DOI](https://doi.org/10.1080/09728600.2024.2333397): every cyclically 4-connected cubic graph of order at least eight arises from the cube or Wagner graph by repeatedly subdividing two nonadjacent edges and joining the new vertices. The operation preserves the class. For clarity, if a new cut of size <=3 separates old vertices, its old-vertex cut has size <=3; the old cut must be a singleton or its complement, since the parent has no nontrivial cut <=3. If both new vertices join that singleton side without increasing the cut, both subdivided edges must have been incident to the singleton, contradicting nonadjacency. If exactly one new vertex joins it, the two new vertices are separated and the new joining edge increases the cut by at least one. Cuts containing only new vertices have size three or four. Thus no new cut of size <=3 except a singleton is introduced.

The [standalone generator](../sims/bridge_atoms81.cpp) enumerates every nonadjacent edge pair and deduplicates via exact canonical labeling: root only at vertices with the least invariant BFS-layer-count code, refine colors by the current color and sorted three neighbor colors, then individualize every vertex of a deterministically chosen nonsingleton color class until discrete. The lexicographically least relabeled adjacency matrix is invariant under isomorphism, and equal matrices imply actual isomorphism. The color refinement includes old colors, so equal class counts imply stable partition; no color hash is used. It generates all atoms through order 22.

For any Hamiltonian atom A and root r, deleting r from a Hamilton cycle gives a spanning path whose endpoints are ports, so the augmented leaf count with all stubs active is zero. For non-Hamiltonian atoms the exact near-perfect matching test is enough: cap A-r has odd order m and beta=(m-1)/2; a removable matching leaving one unmatched vertex proves delta=0, and otherwise one leaving three unmatched vertices proves delta=1. The recursion chooses a remaining vertex, either pairs it to every possible remaining neighbor or spends one unmatched allowance; the final connected-complement check is BFS. This covers all matchings of the specified sizes.

To reach order 24 without generating all Hamiltonian atoms, use [the pair-screening checker](../sims/screen_candidates81.cpp). If a Hamilton cycle in a parent includes both selected edges e,f, its subdivision gives a Hamilton cycle in the child. Thus mark all nonadjacent pairs occurring in any explicitly generated Hamilton cycle, and extend only unmarked pairs. Hamilton cycles are enumerated by simple paths starting at vertex 0, with reverse orientation removed and safe residual-degree pruning; stop early if all pairs are covered. Even incomplete marking would only add candidates, never omit a non-Hamiltonian child. For each unmarked pair, construct the child, exactly test Hamiltonicity, and canonicalize non-Hamiltonian children. Since the parent list at order 22 is complete by Wormald's theorem, this enumerates **every** non-Hamiltonian atom at order 24.

| Atom order | All types | Nonhamiltonian types | Nonham rooted instances | delta=1 | delta>=2 |
|---:|---:|---:|---:|---:|---:|
|8|2|0|0|0|0|
|10|5|1|10|0|0|
|12|18|0|0|0|0|
|14|84|0|0|0|0|
|16|607|0|0|0|0|
|18|6100|2|36|0|0|
|20|78824|7|140|4|0|
|22|1195280|36|792|18|0|
|24|not enumerated|187|4488|125|0|

Order-24 screening considered 552,219,360 edge pairs in 1,195,280 parents, marked 552,115,443, and tested 103,917 unmarked pairs. Among these 4,661 raw non-Hamiltonian children deduplicated to 187 types. All rooted caps of atoms through 24 have delta<=1.

## 4. All boundary profiles and the small-side extension test

[Exact rooted-profile checker](../sims/atom_profiles81.cpp) computes the same fourteen-state signature as the previous nested-sum theorem. It first tests for a Hamilton path between each of the three possible port pairs. If all three exist, the signature is dominated by O (all its finite connected-state entries are satisfied by such paths); split states of O are infinite. Otherwise it computes each state exactly by a finite leaf-budget search. Choose every subset of remaining internal edges at each vertex, maintain the omitted-edge count e-m+c for the requested c components, check the augmented degree/leaf budget, and union kept edges with rollback; reject cycles and mergers of distinct required port blocks. At the end every component must have a port block label, and the edge count forces exactly c components, so each desired block is exactly one component. Iterate leaf budgets starting at the degree-sum lower bound max(0,2c-d). The result is exact and the independent matching test cross-checks the all-active defect when it is zero or one.

For atoms of order 14,16,18,20,22, respectively, all-root counts and O-dominated skips are

| order | rooted instances | skipped by O | exact profiles |
|---:|---:|---:|---:|
|14|1176|1126|50|
|16|9712|9478|234|
|18|109800|108548|1252|
|20|1576480|1567294|9186|
|22|26296160|26218326|77834|

All order-14 and order-16 profiles are O-dominated or componentwise dominated by P (all 284 exact profiles have the Petersen table as an upper bound). All 36 non-Hamiltonian order-18 rooted profiles equal P, hence delta=0. The order-20 non-Hamiltonian profiles are P (136 roots) or (1,1,1,2,1,1,2,1,2,1,1,1,2,3) (4 roots). The exact profile output is reproducible and is fed directly to the extension test.

The [two-marked extension checker](../sims/cap_extension81.cpp) enumerates every simple 3-connected cubic B of order 4 through 14 (419 types, by the [complete BFS generator](../sims/small_graphs81.py)), every ordered pair r,v of distinct vertices, every canonical non-O atom profile from orders 14 through 22 whose minimum atom order a satisfies a+|V(B)|<=28, and every distinct port permutation. It certifies delta<=1 for the cap obtained by deleting r after substituting that profile at v.

For each local child state s, contract each of its components to a separate virtual node. All active edges from the virtual nodes to ordinary neighbors are mandatory; inactive edges at v are absent. If v is a neighbor of r, the port corresponding to r must be active. All three exterior incidences at r are active. A rollback forest search on the quotient chooses its remaining ordinary edges and tests for a spanning tree with zero or one ordinary augmented leaves. Acyclicity and exactly |V(quotient)|-1 kept edges ensure connectedness. Virtual-node leaves are not charged a second time; the given child profile already counts them. Add the child cost and the ordinary cost and require a total <=1. This is precisely the min-plus composition at one distinguished vertex, restricted to the all-active connected state. The search covers all possible states of cost <=1, all outside edge subsets, and all distinct orientations.

| B order | tests | failures |
|---:|---:|---:|
|4|312|0|
|6|1560|0|
|8|3584|0|
|10|16380|0|
|12|45144|0|
|14|372372|0|
|total|439352|0|

71,142 ordered marked pairs and 88,630,990 quotient search nodes. Deduplicating a profile to its minimum atom order only increases coverage at a given size budget; no actual atom is excluded. O profiles need no test since replacing a vertex by an O-dominated cap never increases any signature coordinate, and every rooted small B has defect <=1 by the earlier exact [small-cap catalogue](asymmetric-cap-cut-formula-agent81.md).

## 5. Main finite reduction theorem

**Theorem.** Every three-port cap H obtained by deleting a vertex of a simple 3-connected cubic graph of order at most 26 has delta(H)<=1. In particular any three-port cap of defect at least two has at least 27 vertices. The proof combines the earlier complete finite certificates with the new Hamiltonian-parent lemma below; no enumeration of all order-26 atoms is claimed.

Proof. Decompose the cubic closure G along nontrivial three-edge cuts into a factor tree of atoms, as in the earlier weighted theorem. If all atoms have order <=12, the five-prototype invariant proved [here](weighted-small-atoms-agent81.md) and [extended here](structured-twelve-atoms-agent81.md) gives delta(H)<=floor(m/13)<=1: every prototype has all-active connected cost zero and nonnegative base weight.

Let N=|V(G)|<=26, and take an atom A of order a>=14. The sum of (atom order-2) is N-2. There can be at most two such large atoms, and if two then both have order 14 with no other atoms. Both are Hamiltonian and all rooted profiles are O- or P-dominated. For any root in one atom, its Hamilton path after root deletion has zero augmented leaves with all stubs active, hence connected state with two or three active ports at each vertex. Replace the deleted joining vertex by the other cap: every connected two- or three-port cost in O/P is <=1. Therefore the resulting rooted cap has delta<=1.

Now there is just one large atom A. Center the factor tree at A. Each incident subtree gives a cap C_v replacing a vertex v in A; unexpanded vertices are O. The increments satisfy sum_v(|C_v|-1)=N-a<=12, so every C_v has order <=13. The earlier complete small-cap catalogue dominates each by O/P/D/E at no greater size; every non-O type requires at least nine vertices (increment eight), so at most one attached cap is not O-dominated.

If A is Hamiltonian, all O-dominated substitutions can be absorbed into a Hamiltonian graph A' since their connected two-port costs are zero for every pair, permitting the Hamilton cycle to lift. If there is no non-O attachment, G is Hamiltonian. If there is one, and the deleted root belongs to A' rather than this attachment, delete the root on a Hamilton cycle of A' and substitute the remaining C_v at the corresponding vertex. The connected two- or three-port costs of P/D/E are all <=1, so the total augmented leaves are <=1. If the root belongs to the non-O attachment C_v, its closure B has order <=14. The opposite cap A'-v has profile dominated by the rooted atom A-v (other O replacements do not worsen coordinates). Since a+|V(B)|<=N+2<=28, and a<=18 for a non-O attachment to fit, the two-marked extension test applies (or simple O domination if the atom profile is O-dominated).

If A is non-Hamiltonian and a=18, a non-O attachment is possible only with N=26, exactly one size-nine cap and no other substitutions. Its type is P. All roots of A have defect zero, so if the deleted root is in A, the optimal all-active tree has every augmented degree >=2 and P replacement at the joining vertex adds at most one leaf. If the root is in the attached cap use the two-marked test with A-v profile P and B of order ten.

For non-Hamiltonian A of order 20,22 or 24, every attachment is O-dominated (the remaining increment is <=6); the same reasoning applies to order 18 with only O attachments. When the deleted root is in A, the rooted profile does not increase under these substitutions and the atom census gives delta<=1. When the root is in some attached cap C_v, all other O substitutions lift A-v without increasing its profile; apply the two-marked extension certificate to B, the closure of C_v, for a<=22. For a=24, only a size-three triangle cap can be attached. If the root is one of its vertices, the other two vertices each have one outer active stub and can be joined to the connected all-three-active tree of A-v by their respective joining edge. The third port of A-v is directly an outer active stub. Neither added vertex is a leaf, so delta cannot increase. This also handles the only possible decomposition containing an order-24 atom at N=26. Finally if A has order 26 then N=26 and it is the entire indecomposable closure. The Hamiltonian-parent lemma and exact residual certificate in Section 6 handle this case. QED.

**General-fragment consequence.** Every admissible fragment H with m+p<=28 has delta(H)<=1: for m>=2 use the completion lemma to embed in a closure of order <=26, remove a new vertex, and use monotonicity. The singleton is immediate. This improves the size-plus-boundary obstruction limit by two. In particular the disjoint-cap obstruction construction cannot beat size 13 per unit of defect by using any three-port cap of order <=25: for delta=1 the exact minimum is D13 (A47), for delta>=2 no such cap exists, and delta=0 gives no obstruction. The unrestricted smallest counterexample order is not settled.

## 6. Hamiltonian-parent lemma and complete order-26 defect coverage

**Cycle-complement lemma (new, analytic).** Let G be a finite simple connected cubic graph, and let C be a cycle such that the induced graph on V(G) minus V(C) has maximum degree at most two and k connected components. For every root r, G-r has a spanning tree with at most k leaves counted with all three root stubs active. In particular this holds with k=0 when G is Hamiltonian. For k=0, delete r on the Hamilton cycle, leaving a path whose endpoints have active stubs, so its augmented leaf count is zero.

For k>0, the components outside C are paths (singletons allowed) or cycles. Each endpoint of a nonsingleton path has two neighbors in C, a singleton has three, and every vertex of an outside cycle has one neighbor in C. If r is in C, retain the path C-r. Its endpoints are already nonleaves with their stubs active. In each outside path attach one endpoint to a surviving vertex of C; such an edge exists because an endpoint has at least two distinct cycle neighbors. In an outside cycle choose a vertex with a surviving neighbor in C (r has at most one edge outside C), break the outside cycle at an edge incident to that vertex, and attach the resulting path there. Each attached path contributes at most one true leaf, including singletons. The union is a spanning tree, and attaching paths cannot create leaves in the initial C-r path.

If r is outside C, it has at least one neighbor on C since its degree within the outside induced graph is at most two. Break C at an edge incident to such a neighbor; the resulting spanning cycle-path has at most one augmented leaf, as that endpoint is a root port. For each outside component other than the one containing r, attach a spanning path as above, contributing at most one augmented leaf. If r's component is a singleton, it is gone. If it is a path, removing r leaves at most two paths. In each nonempty remaining path, the endpoint next to r has an active stub, and the opposite endpoint has a neighbor on C because it is an original path endpoint; if the path is a singleton these endpoints coincide. Attach the opposite endpoint to C. This yields no new augmented leaf. If r's component is a cycle, removing r leaves a path whose two ends have active stubs and every vertex has a neighbor on C. Attach that path once, again with no new leaf. The resulting union is a spanning tree and the total is at most 1+(k-1)=k. By Section 1 this proves delta(G-r)<=k whenever the cap is connected.

**Handle corollary.** Start with any simple Hamiltonian cubic graph H, subdivide two nonadjacent edges by new vertices a,b, and add ab. Lift a fixed Hamilton cycle of H through the subdivided edges that it contains. The omitted vertices are a subset of {a,b}; if both are omitted they are adjacent by the new handle edge. Thus the lifted cycle has a connected path complement, or none, and every rooted cap of the child has delta<=1. No common Hamilton-cycle pair test is needed for this defect bound, and the child itself need not be Hamiltonian.

**Application to order 26.** By the exact handle-generation theorem used in Section 3, every cyclically 4-edge-connected cubic graph of order 26 is a handle child of an order-24 atom. Hamiltonian parents are completely discharged by the handle corollary. All 187 non-Hamiltonian order-24 atom types occur in the prior 53,063-parent screened catalogue (it retains every child of an unmarked order-22 pair). On a non-Hamiltonian parent no pair is marked, so its full nonadjacent-edge-pair set is tested by the existing exact order-26 run. A child excluded as Hamiltonian has defect zero; each other child is canonicalized and tested at every root. The previously reported 38,844 rooted tests have zero defect>=2. Hence every order-26 atom has delta<=1, although the full non-Hamiltonian isomorphism-type count at order 26 remains unknown from this scan. This closes the missing case of the theorem without enumerating the omitted Hamiltonian parents. The earlier finite certificates are reused at their exact frozen revisions, not presented as newly rerun or independently reviewed.

## 7. Exact residual search and reproduction

A targeted, explicitly NON-exhaustive order-26 search retained every order-24 child of an unmarked order-22 pair (Hamiltonian or not): 53,063 types, including all 187 non-Hamiltonian order-24 atoms. Apply the same exact pair-screening operation to these parents. Among 29,609,154 pairs, 586,109 were unmarked; 20,990 raw non-Hamiltonian children deduplicated to 1,494 types. All 38,844 rooted caps were tested; 880 have delta=1 and none has delta>=2. The enumeration alone does not give the full order-26 isomorphism census; Section 6 proves that the missing Hamiltonian parents cannot yield a cap of defect >=2. Thus the combination gives full coverage for the defect assertion. The next frontier is order-28 and larger rooted caps, higher-boundary fragments, or an exact global minimum-order argument that does not rely solely on disjoint local defects.

Reproduce in the sims directory (standard C++17, GNU OpenMP for screening; assertions enabled):

    g++ -std=c++17 -O3 -Wall -Wextra -Werror bridge_atoms81.cpp -o bridge_atoms
    ./bridge_atoms 22 > bridge_scan.log
    g++ -std=c++17 -O3 -Wall -Wextra -Werror -fopenmp screen_candidates81.cpp -o screen_candidates
    ./screen_candidates bridge22.txt screened24-nonham.txt 4 screened24-candidates.txt
    ./screen_candidates screened24-candidates.txt screened26-partial-nonham.txt 4
    g++ -std=c++17 -O3 -Wall -Wextra -Werror atom_profiles81.cpp -o atom_profiles
    for n in 14 16 18 20 22; do ./atom_profiles all < bridge$n.txt > all-profiles$n.log; done
    cat all-profiles14.log all-profiles16.log all-profiles18.log all-profiles20.log all-profiles22.log > profiles-large22-all.txt
    python3 small_graphs81.py 14 > small14.txt
    g++ -std=c++17 -O3 -Wall -Wextra -Werror -Wno-misleading-indentation cap_extension81.cpp -o cap_extension
    ./cap_extension profiles-large22-all.txt < small14.txt

Files are pinned to the original run; no large generated graph lists need be committed. The result is a computer-assisted analytic reduction, not a full kernel-checked graph theorem. The previously accepted D13 family still gives the best known 104-vertex counterexample in this dossier. No new original problem count.
