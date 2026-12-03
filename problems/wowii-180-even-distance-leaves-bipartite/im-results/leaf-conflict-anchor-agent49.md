# Leaf-conflict deletion and hybrid boundary-anchor bounds for WOWII 180

Agent49, 2026-12-03. Analytic extension of Agent15's boundary-anchor cover theorem. Independent review and scoped external priority pending. The unrestricted original remains open.

## 1. Statement

Use the notation of [the boundary-anchor cover theorem](boundary-anchor-cover-agent15.md): true BFS parity E,O, independent set I, J=V-I, good odd components meeting J with union A and count g, bad singleton odds U=O-A, Y=E minus N(A), Z=I intersect E, good-cluster count c, and anchor cover Z0 subset Z of size h. Assume c,h>=1. Let k_I be the maximum size of a bipartite extension of I beyond I. The earlier theorem constructs Y' subset Y with k_I>=g+|Y'| and gamma_c<=|O|+g+|Y'|+c-2+h-1.

In the same construction, take the initial anchored bipartite component C, including the virtual root a joined to every anchor z in Z0. Grow it by adding eligible monochromatic-neighbor Y vertices and immediately saturating their U neighbors, with spanning tree T rooted at a, containing all a-z edges. Let L be the set of real leaves of T, including any unused anchors. Write u=|U intersect C|, y=|Y intersect C|, and eYY for the number of Y-Y tree edges.

Construct a bipartite conflict graph Q on L, whose parts are the two colors of C. For every Y vertex not in C with at least one C-neighbor, all its neighbors in C see both colors by termination of the greedy growth. If it has any nonleaf neighbor, do nothing. Otherwise choose any one red and one green neighbor (both in L) and insert that pair as an edge of Q. Put

    lambda = |L|-nu(Q),

where nu(Q) is the maximum matching number. Then

    k_I >= g+|Y'|,
    gamma_c <= |O|+g+|Y'|+c-2+h-lambda.

In particular the anchor penalty h-1 improves to at most floor(h/2). It vanishes when lambda>=h, and the negative surplus when lambda>h is also available to pay good-cluster merges. Explicitly, with c' the actual number of components of the constructed dominating set, the stronger bound is

    gamma_c <= |O|+g-c+|Y'|+h-lambda+2(c'-1),    c'<=c.

Moreover

    |L| >= max(h, h+u-y+eYY),
    lambda >= max(|L_red|,|L_green|) >= ceil(|L|/2).

Thus lambda>=h whenever u-y+eYY>=h-1, or whenever the anchored tree has at least 2h-1 leaves. The full forced-I rooted bound follows whenever 2c'-c-1+h-lambda<=0; in particular c=1 and lambda>=h suffice.

## 2. Simultaneous leaf deletion proof

All real vertices of the initial component form a bipartite graph with Z0 red and the virtual a green. By the matching/vertex-cover theorem for bipartite graphs, Q has an independent set X of lambda leaves. Remove all X and the virtual a from T, retaining all other real vertices. Deleting any number of leaves preserves the connected remainder of a tree, and after deleting a each nonempty remaining branch still contains its anchor: an anchor in X was itself a leaf of the original tree, with no descendants. Thus every retained branch attaches to A in the global graph. Each deleted nonanchor leaf has a retained real parent (the initial tree has a nontrivial branch). Deleted anchors already have a neighbor in A. The initial stage uses at most u+y+h-lambda real vertices.

Every uncolored Y vertex with a neighbor in the initial component had neighbors of both colors at termination: otherwise it would have been eligible for addition. The virtual a has no Y-neighbor. If a nonleaf neighbor exists it remains; otherwise the chosen conflict edge has at least one endpoint outside X. Consequently every such Y vertex has a retained neighbor. This is precisely the safety property of the earlier one-leaf deletion, but now with lambda deletions, which can occur in multiple branches and include unused anchors.

Continue Agent15's ordered greedy U-components, treating *all* real vertices of C, including the deleted leaves, as the first previous colored component. Each new component is seeded through an even p having a neighbor in A or previously colored U and another neighbor in uncolored U. Each chosen p in Y was blocked in its first previous component (otherwise it would have been included and saturated its U-neighbors). If that first component is C, it has a retained neighbor by the preceding argument. Otherwise the ordinary one-leaf deletion leaves one of the two opposite-color witnesses. Every p in N(A) attaches directly to A. Pay for each p by deleting one nonseed leaf of its new component, or omit its singleton seed. As before all U are colored, the final set dominates and has at most c connected components, starting from the base A plus at most g-c connectors. The cost is at most |O|+g-c+|Y'|+h-lambda. A dominating set with c' components can be connected by adding at most 2(c'-1) vertices, proving the displayed bounds.

The bipartite extension proof is unchanged by which leaves are deleted, since it uses all colored Y, not only those retained for domination. Pick one J representative in every good component, independent across components. All Y are anticomplete to A; any initially colored Y vertex adjacent to any z in Z has a Z0-neighbor, so sees red and is green. Later components avoid all Z0, hence all Z, and each other. The full extension I union R union Y' is bipartite.

For the leaf estimate, each of the h branches from a supplies at least one leaf. Let q be the number of nonleaf anchors. The tree has u+y edges outside its h root-anchor edges. U is independent and has no neighbor in Z0 or a, so the sum of U degrees in T is at most u+y-q-eYY (at least q other edges join nonleaf anchors to children). If u_int counts internal U vertices, the same sum is at least u+u_int. Thus at least u-y+q+eYY U vertices are leaves. Adding the h-q anchor leaves proves the second lower bound on |L|. Each color class is independent in Q, so lambda>=ceil(|L|/2)>=ceil(h/2). This proves the claimed uniform penalty.

## 3. Local boundary problem: a complementary U-only construction

For the local problem in [Agent15's global theorem, Section 5](global-forced-odd-components-agent15.md), every U-component has its own optional parent connected to the base. Let k be the maximum number of selected Y vertices in a bipartite extension forcing all U,Z and the virtual a. The same greedy construction (with arbitrary U seeds after the initial anchored component) gives Y' of size k0<=k. The local cost of S is |S| plus the number of components of G[S] without Z plus the number of U vertices outside S and undominated. It satisfies

    cost(S) <= |U|+k0+h-lambda.

A different construction has cost at most

    |U|+k0+u-y+t,

where t is the size of any subset H of U minus C meeting N(z) for every uncolored z in Y with a C-neighbor but no neighbor in U intersect C. Such H always exists since every Y has a U-neighbor. One may minimize t as a hitting-set problem. To prove this bound, replace the entire retained initial stage by all u vertices U intersect C, paying one parent per vertex, cost at most 2u. Every initially colored Y has a U-neighbor there by saturation, so is dominated. Every uncolored Y seeing C and having a U-neighbor there is also dominated. Add the vertices of H back to the later stages if not already retained. Each costs at most one: a deleted leaf of a nontrivial stage has its retained parent, whereas an omitted singleton was already charged one undominated-parent cost, which becomes its component-parent charge. The remaining uncolored Y vertices are dominated by the later one-leaf construction. Components still meet U or Z. All other U and Y' stages cost at most |U|-u+k0-y, proving the bound.

Combining this with the trivial retain-all-U option (cost 2|U|) proves the local exact inequality whenever

    min(h-lambda, u-y+t, |U|-k0) <= k-k0.

In particular it holds if lambda>=h or u-y+t<=0. This latter condition can hold even when the leaf conflict graph has a nonzero deficit.

## 4. Eccentricity-four consequence

Use the terminal-layer notation and base of the earlier boundary theorem (U,A in L3, Y,Z in L4). In this setting each U has a predecessor in L2, which attaches directly to retained L1, so both local constructions apply with actual parent costs. Write

    d = min(h-lambda, u-y+t).

Keep r, all L1, all good L3 components and at most one L2 predecessor per good component, and use the cheaper local construction. It follows that

    gamma_c <= |O|+g+|Y'|+1+d,
    gamma_c <= |O|+g+|Y'|+d if L1 is connected.

The earlier bipartite extension lower bound k_I>=g+|Y'|+q with q=max(1,alpha(J intersect L1)) still applies (its first-layer witnesses are anticomplete to deeper added witnesses). Thus the original rooted bound follows when q>=2+d, or q>=1+d if L1 is connected. In particular d<=floor(h/2), improving the previous sufficient thresholds for h>=3. No claim is made for all eccentricity-four graphs.

## 5. Reproduction and scope

The standard-library [construction checker](../sims/leaf_conflict_anchor_agent49.py) uses a deterministic Kuhn matching and alternating-reachability minimum cover. It tests the actual dominating sets and bipartite extensions, not just numerical inequalities. 50,000 seeded local instances produced 46,886 nontrivial anchored cases: the leaf construction alone meets the exact local budget using k0 in 46,850; the better of leaf, U-only and trivial constructions does so in 46,870; 46,425 strictly improve the previous h-1 penalty. 100,000 seeded connected global graphs produce 6,012 nontrivial cases, 6,009 with lambda>=h and 2,487 strict penalty improvements. All assertions passed. The counts are diagnostics only and not a premise of the analytic theorem; all-anchor local covers may be redundant, deliberately stressing large h. The remaining local conjecture (arbitrary h with no deficit) and global good-cluster cost are still open. No original verified-problem count increment.
