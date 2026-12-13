# Exact terminal path/cut-deficiency packing formula for mixed Petersen and D13 substitutions

**A81, 2026-12-13. Author-level analytic theorem, independent review and scoped priority check pending.** This is a new exact reduction for the minimum-order companion of the already verified negative Chu–Fujita P5.1 / GOVW Conjecture 3.4, not a second original solution. It extends [the terminal-path formula](terminal-path-reduction-agent81.md) and [the mixed cotree formula](mixed-cap-cotree-agent81.md) to a single connected-parity/cut formulation. The [asymmetric E-cap case](asymmetric-cap-cut-formula-agent81.md) is not asserted here.

## Theorem

Let H be any connected simple cubic graph of order N≥4, partition its vertices into ordinary O, P (vertex-deleted Petersen caps), and D (the thirteen-vertex caps of the verified A105 construction). Write S=P∪D and s=|S|. For a connected spanning subgraph K of H, define

    q(K)=|S symmetric-difference Odd(K)|,
    h_D(K)=max_{X⊆D} [ e_K(X)+c(K−X)−|X|−1 ].

Here e_K(X) counts edges induced by X and c(empty)=0. The empty subset gives h_D≥0. Write G for the expanded graph, with arbitrary port bijections. Then exactly

    ml(G)=max{2, 1 + min_K [ (s+q(K))/2 + h_D(K) ]}.       (1)

Moreover, let F range over collections of pairwise vertex-disjoint nontrivial paths of H with both endpoints in O, whose union of edges can be deleted while leaving H connected. (The empty collection is allowed.) Then equivalently

    ml(G)=max{2, N/2+1 − max_F [ |F|−h_D(H−E(F)) ]}.         (2)

The maximum in h_D may be restricted to X⊆D consisting of degree-three vertices of K. In (2) these are exactly D outside the chosen paths. Thus the original P5.1 bound for G of order n=N+8|P|+12|D|≥10 holds iff the maximum packing score |F|−h_D(H−E(F)) is at least N/2+1−ceil(n/16+1/2). No expanded-graph or port-permutation search is required.

## 1. Local states and exact lower bound

Use the fourteen boundary states and their proved local witness tables from [the mixed cotree formula](mixed-cap-cotree-agent81.md), with d active stubs, c local spanning forest components each meeting a stub. If L is the true local leaf count and B the true local branch count, then B−L=d−2c. The minimum special count L+B of a P cap is 1+[d=2]+2[c=3]. For D it is 1+[d=2]+2[d=3,c=1]+2[c=3]. In particular the latter has an additional two-unit charge at a D vertex of external degree three unless its cap is split into at least two components. Ordinary vertices contribute [external degree≠2].

Take a spanning tree of G, contract each whole cap to its skeleton vertex, and let K be the selected external skeleton edges. K is connected and spans H. Choose the unique local component having at least two active ports, when there is one, as the main component of each cap; otherwise choose any. Contract each forest component separately. This quotient is a tree; all nonmain components are pendant vertices with a single stub. Removing them and their edges leaves a spanning tree T of K. Two removed leaves cannot be adjacent, because the quotient has at least N≥4 vertices. Each removed edge is assigned to its nonmain cap endpoint. Any D vertex with external degree three and at least two local components receives at least one such edge. The total special count is at least s+q(K)+2 times the number of degree-three D vertices receiving no edge.

Suppress in K every ordinary vertex of degree two. Unless K is a spanning cycle with all vertices ordinary, this gives a nonempty connected subcubic multigraph L, retaining all caps and all parity-bad ordinary vertices. Each edge represents a path (possibly a loop with coincident retained ends) with internal vertices precisely suppressed ordinary vertices. A spanning tree T of K can omit at most one edge in each such path: two omitted edges would disconnect the nonempty intermediate segment. The fully retained paths form a spanning tree of L; the remaining paths correspond exactly to its cotree edges. Let D3={v in D: deg_K(v)=3}, also degree three in L. The assigned edge at every split D3 cap gives a distinct incident cotree edge of L (choose one if the cap has two nonmain components).

Let α be the largest size of a set of edges of L which can be deleted leaving L connected and assigned injectively to incident vertices of D3. The lower bound on 2ml(G)−2 is s+q(K)+2(|D3|−α).

## 2. Cographic–transversal intersection and the cut deficiency

Use Edmonds' standard matroid intersection rank formula on the cographic matroid and the transversal matroid of the incidence bipartite graph between E(L) and D3. A set of edges is cographic-independent exactly when deletion leaves L connected. For Y⊆E(L), its cographic rank is |Y|+1−c(L−Y). The rank of E(L)\Y in the transversal matroid is

    min_{X⊆D3} [ |D3|−|X| + |Inc(X)\Y| ],

by the bipartite matching deficiency formula. Here Inc(X) denotes all edges incident to X, including loops once. Adding missing Inc(X) edges to Y in the sum of ranks does not increase that sum: the cardinality |Y∪Inc(X)| is unchanged and the component count cannot decrease. Removing any Y edge outside Inc(X) also does not increase the sum, because |Y∪Inc(X)| falls by one and the component count falls by at most one. Hence Y=Inc(X) is a minimizing choice for each fixed X. Since all vertices of X have degree three,

    |Inc(X)|=3|X|−e_L(X),
    c(L−Inc(X))=|X|+c(L−X),

where the first deletion is edge deletion and the last is vertex deletion. It follows that

    |D3|−α=max_{X⊆D3} [ e_L(X)+c(L−X)−|X|−1 ].

For X consisting of retained vertices, e_L(X)+c(L−X)=e_K(X)+c(K−X): each suppressed path with both ends in X counts once as an induced L edge; it contributes either one direct K edge (if length one), or one isolated nonempty internal-path component after deleting X. All other components of K−X correspond bijectively to components of L−X. This also covers a loop at a deleted vertex and the case L−X is empty. Thus the last maximum equals the same expression on K over X⊆D3.

Finally if v∈X has deg_K(v)≤2, put Z=X\{v}. Let i be its number of neighbors in Z and t the number of components of K−X joined by edges to v. Then e_K(X)=e_K(Z)+i and c(K−X)=c(K−Z)+t−1. Since i+t≤deg_K(v)≤2, the expression for X minus that for Z is i+t−2≤0. Iterating permits restriction to D3 with no loss. Consequently |D3|−α=h_D(K), proving the lower bound in (1). When there are no retained vertices, K is an all-ordinary spanning cycle and the general lower bound ml≥2 handles it.

## 3. Realizing the bound from any K

If L is nonempty, choose an optimal cographic-independent/transversal set F0 of α edges, extend it to the full cotree of a spanning tree of L. That cotree has maximum degree two when L has at least two vertices: each vertex has at least one tree edge. Its components are paths (singletons included) and cycles (including a loop or double edge); if L has one vertex it has at most one loop. In a path component, the α assigned vertices cannot include every vertex, because the component has one fewer edge than vertex. Orient the entire path towards any vertex not already assigned, assigning each edge to its tail. In a cycle orient cyclically and assign every vertex. Thus all cotree edges have distinct assigned retained endpoints and at least α of the assigned vertices belong to D3.

For each cotree edge of L, omit the first edge of its corresponding K path incident to its assigned endpoint. All other K edges form a spanning tree T of H: fully retained paths represent the L tree, and every broken path hangs from one or both retained ends without connecting them. At a cap assigned an omitted edge, retain that edge as an additional selected external edge, with the cap's assigned port made a singleton local component and all other selected ports in its main component. At a parity-bad ordinary vertex assigned an omitted edge, actually delete it. Let D0 be the latter edge set and K'=K−D0. It contains T. The local states for all caps have one or two components and are realized by the proved witnesses; their quotient is T with pendant singleton components, hence a spanning tree of G.

The deletion D0 does not increase q: its edges were injectively assigned to distinct parity-bad ordinary vertices of K, and since T spans, D0 has maximum degree two. In any nontrivial path component of D0, at least one endpoint must have been parity-bad; otherwise all assigned vertices in that path would have to be internal vertices, fewer than the edges. Only endpoints flip parity. Cycles flip none. Thus q(K')≤q(K). Every degree-three D vertex of K' was already degree three in K; at least α original D3 vertices received a cotree assignment, and if they retain degree three they use two local components, paying no extra charge. The total special count is at most s+q(K)+2(|D3|−α). Together with the lower bound this proves (1). If K is a spanning cycle with no retained vertices, removing one edge yields ml=2; the outer maximum accounts exactly for this exception. All parity arithmetic is integral since N is even and every odd-degree set is even.

## 4. Restoring irrelevant deleted paths and cycles

Let F=E(H)\E(K). Because K is connected spanning, F has maximum degree two. Its components with edges are nontrivial paths and cycles. Since H is cubic, q(K)=|O symmetric-difference Odd(F)|. We show that restoring every cycle and every path not having two ordinary endpoints cannot increase the objective in (1).

Fix one such path R, let K+ be K with its edges restored, and for any X⊆D let Y be the internal vertices of R in X, Z=X\Y. All internal vertices of R are leaves in K (degree one), and no two leaves of connected K of order at least four can be adjacent. Removing the leaves Y from K−Z removes exactly a isolated components, where a is the number of Y vertices whose unique K-neighbor lies in Z. All other removed leaves are attached to a remaining vertex, so do not change the component count. Therefore

    e_K(X)=e_K(Z)+a,
    c(K−X)=c(K−Z)−a.

Adding the edges of R outside X can only further decrease the component count. Write e_R(X) for restored edges induced by X. Consequently

    e_K+(X)+c(K+−X)−|X|−1
    ≤ e_K(Z)+c(K−Z)−|Z|−1 + e_R(X)−|Y|.

An induced subgraph of a path is a forest, and e_R(X)≤|Y|+1 if both endpoints belong to X, and ≤|Y| otherwise (also when the induced vertex set is empty). Thus h_D(K+)≤h_D(K)+1 if both endpoints belong to D, and h_D(K+)≤h_D(K) otherwise. For a cycle use Y=X∩V(R), with all vertices of R leaves in K; the same cancellation holds and e_R(X)≤|Y|, giving h_D(K+)≤h_D(K).

Restoring a cycle changes no parity, restoring a path with one ordinary endpoint and one cap endpoint leaves q unchanged, and restoring a path with two cap endpoints decreases q by two. The possible one-unit increase in h_D in the last case is exactly paid for. Connectivity is retained throughout. After restoring all such components, the only deleted edges form vertex-disjoint O-ended nontrivial paths, say k of them, and q=|O|−2k. Formula (1) becomes (2). In particular restoring even an O-ended deleted path never increases h_D (though it increases q by two), so h_D(H−E(F))≥h_D(H) for every feasible path packing.

## 5. Consequences and limits

* For D empty, h_D=0 and (2) is the existing exact terminal-path formula including the all-ordinary Hamiltonian exception.
* If |O|≤1, no nonempty O-ended packing exists, so (2) gives the existing all-cap/one-ordinary exact cut formula without any assumption of collapsibility.
* When D is independent, h_D(K) is the restricted component excess max_{X⊆D}(c(K−X)−|X|−1). For 3-edge-connected H, h_D(H)=0 in that case: each component of H−X has at least three boundary edges and the total boundary is 3|X|. However h_D(H−E(F)) can be positive, so this is not a reduction to pure Petersen substitution. On the cube, taking one bipartition class as D and the other as O gives ml=4 rather than the pure-P optimum 3 (the finite diagnostic below includes this case). The simultaneous terminal packing and cut-deficiency condition is essential.
* A useful certificate of the original inequality is now one O-ended path family with connected complement K and a cut-deficiency upper bound. The latter is polynomial-time computable by matroid intersection on the suppressed graph. The overall path-family optimization is not asserted polynomial-time or solved in general.

## 6. Reproducible checks and remaining frontier

[MixedPacking81.lean](../formal/MixedPacking81.lean) checks the general path/cycle induced-edge inequalities by induction on arbitrary Boolean lists, cancellation arithmetic, removal of low-degree cut vertices, and parity-objective inequalities. All seven reported declarations pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only propext and Quot.sound. Graph suppression and matroid intersection are analytic bridges, not claimed kernel-formalized.

[Exact differential checker](../sims/mixed_packing81.cpp) compares (1), (2), and the previous exact cotree formula by exhaustive enumeration of all connected spanning edge subsets, all O/P/D colorings and all cut subsets. The max-zeta transform is exact; it also checks on every K that the cut maximum is unchanged by excluding non-degree-three vertices. [Graph input](../sims/mixed_packing_graphs81.txt) is the complete eight connected simple cubic isomorphism types of orders 4,6,8 (including non-3-connected graphs). Total 34,344 colorings, no mismatches. Reproduce in the problem directory with g++ -std=c++17 -O3 -Wall -Wextra -Werror -pedantic sims/mixed_packing81.cpp -o /tmp/mixed_packing81; /tmp/mixed_packing81 < sims/mixed_packing_graphs81.txt. The small finite check is a differential diagnostic, not a substitute for the unbounded proof above.

No new original count. The global minimum counterexample order remains open. Next use the cut-deficiency penalty to design simultaneous terminal-path certificates in larger skeletons, or derive universal inequalities for the mixed packing score. The source matroid intersection theorem is standard; independent scoped priority review of this specific combined formula remains pending.
