# Global forced-odd greedy components and a good-cluster bound for WOWII 180

**Agent 15, 2026-12-03. Analytic partial result; independent review and external priority pending.** This is an arbitrary-eccentricity result, distinct from the earlier terminal-layer theorem.

## Statement

Let G be a finite connected simple graph on at least two vertices, rooted at r, with E and O the true even- and odd-distance sets. Fix any independent set I, let J=V minus I, and let k_I be the largest induced-bipartite extension size beyond I, as in [the earlier theorem](terminal-bipartite-extension-agent15.md).

A component of G[O] is good if it meets J. Let A be the union of the g good components and U=O minus A (isolated singleton components in I). Put Y=E minus N(A), Z=I intersect E. Every vertex of E has an odd neighbor, so every y in Y has a U neighbor and belongs to J; every z in Z has a neighbor in A. The cross-parity subgraph contains a BFS tree and is connected.

Define the good-component graph Q on the g good components, joining two if some even vertex has a neighbor in each. Let c be its number of connected components, taking c=0 when g=0.

**Theorem.** Assume Y and Z are anticomplete. If c>=1, there exists an explicitly constructed Y' subset Y with

    k_I >= g+|Y'|,
    gamma_c <= |O|+g+|Y'|+c-2.

In particular gamma_c<=|O|+k_I-1+(c-1), and the conjectured forced-I bound holds whenever c=1, or whenever k_I>=g+|Y'|+c-1. If c=0, the forced-I bound holds as well (then I=O). The conclusion at a maximum independent set I is the original rooted inequality when the indicated deficit is zero. No bound on diameter, eccentricity, internal odd-component structure, or edges within Y is assumed.

## 1. Connected bases for good clusters

For each connected component of Q, take a spanning tree and one even common neighbor for every tree edge. Retain all A and these even connectors C_A. There are at most g-c connectors. The resulting set D_A has at most c connected components, one connected set for each good cluster; it dominates A and N(A). Every connector belongs to N(A), hence not Y.

## 2. Greedy induced bipartite components with every U forced

We construct connected, pairwise anticomplete induced bipartite components H_1,H_2,... in G[U union Y], including every U vertex. The rule is a forced-independent-set variant of the greedy bipartite forest of DeLaVina and Waller, EJC 15 (2008), R33, Theorem 4.

Whenever a Y vertex is added to a component, immediately add *all* its previously uncolored U neighbors, with the opposite color, as children in its spanning tree. The U vertices are independent, and each previously uncolored U neighbor has no edge to any previously colored Y vertex, for otherwise it would already have been added. This operation therefore preserves induced bipartiteness.

At the start of each component, choose a yet-uncolored U seed u_j and color it. Such a vertex is anticomplete to previous components by the immediate-addition rule. Grow the component by repeatedly adding any y in Y anticomplete to all previous components, adjacent to the current component, and seeing only one of its two colors. Attach y to one existing neighbor in the spanning tree, and add its uncolored U neighbors as just described. All newly added U are anticomplete to previous components (they have no previously colored Y neighbor). Stop when no eligible y remains.

All U will be colored after finitely many components. Write Y' for the union of the colored Y vertices. For any y in Y minus Y', there is a first component containing one of its neighbors, since all U are colored and y has a U neighbor. At termination of that component y must have seen both colors: otherwise the greedy rule would have added it. In particular that first component is nontrivial.

## 3. Seed and connector choice from the true cross-parity graph

For c>=1, start with all A active, and at each stage let O_prev be A together with the U vertices in previously constructed components. If any U remains uncolored, connectivity of the cross-parity subgraph guarantees an even vertex p_j with a neighbor in O_prev and a neighbor u_j in U minus O_prev. Indeed take a cross-parity path between these two odd sets and its first step from a visited to an unvisited odd vertex through an even one.

Use u_j as the seed of the next component. If p_j belongs to N(A), it has a neighbor in the retained base D_A. Otherwise p_j belongs to Y and has a neighbor among previously colored U; it cannot itself be a colored Y (then its uncolored U neighbor would already have been added). By the greedy rule p_j has both colors of neighbors in its first previous component. It cannot be added to the new or any later component because it is adjacent to a previous one. Thus in either case p_j stays outside the colored terminal components and has a safe attachment in the earlier union.

For each nontrivial H_j, retain the vertices of its spanning tree except one leaf other than the seed, and retain p_j. For a singleton H_j={u_j}, omit u_j and retain p_j. The total cost for this stage is at most |V(H_j)|; a repeated connector only saves cost. In the nontrivial case its seed remains connected to p_j. In the singleton case u_j is dominated by p_j and no uncolored Y vertex can be blocked by that singleton. Any p_j in Y has two differently colored neighbors in its earlier blocking component, hence has a retained neighbor after that component's one-leaf deletion. A p_j in N(A) has a retained A neighbor. This proves that the newly retained vertices attach to some already present component, never increasing the number of connected components of the retained union.

Let D be the union of the base and the retained stage sets. It dominates the whole graph. All N(A) is dominated by A, all U and colored Y vertices are retained or dominated by their retained tree parent or p_j, and each uncolored Y vertex has two opposite-color neighbors in its first blocking component of which at least one remains. Moreover D has at most c connected components and

    |D| <= |A|+g-c+|U|+|Y'| = |O|+g-c+|Y'|.

A dominating set with h>=1 components in a connected graph can be made connected by adding at most 2(h-1) vertices. To see this, assign each outside vertex to a component it neighbors, and label each vertex in D by its own component. If h>1 connectivity gives an edge between different labels, and its endpoints outside D (at most two) connect those components. Repeat. Consequently gamma_c<=|O|+g+|Y'|+c-2.

If c=0, A is empty, U=O, and Z is empty because every even vertex has an odd neighbor. Start the first component from any U vertex without a connector; it is nontrivial since that vertex has a Y neighbor and the first greedy step is feasible. Delete a leaf other than its seed. For all later components use the same cross-parity seed rule from the nonempty set of previously colored U. They attach safely to the earlier retained union. The result is connected and dominating with size at most |U|+|Y'|-1.

## 4. Bipartite extension certificate

Choose an independent set R consisting of one J representative from each good odd component. By definition Y is anticomplete to A; by hypothesis it is anticomplete to Z. Thus every selected Y vertex has all its possible I neighbors in U and has no neighbor in R. The U vertices are anticomplete to R as isolated components of G[O]. Consequently I union R union Y' induces the disjoint union of the bipartite terminal components H_j and the bipartite base on (I minus U) union R. Therefore k_I>=g+|Y'|, proving all claimed bounds.

The construction does not require Y' to be a maximum-cardinality extension. The ordered greedy selection is essential to obtain safe earlier attachments; an arbitrary maximum bipartite extension need not exhibit them.

## 5. Remaining obstruction and local boundary experiment

There are two independent obstacles to applying this global proof without assumptions: edges Y-Z couple the terminal components to the base I, and several good clusters can require two rather than one new vertices per merge. The [eccentricity-four terminal theorem](terminal-bipartite-extension-agent15.md) handles the latter in that depth by conditional predecessor seeding and alternating-path rerouting, but does not handle Y-Z edges.

For the boundary obstacle, consider a finite local graph on disjoint independent sets U,Z (with U anticomplete Z) and an arbitrary Y, every y in Y adjacent to U. Introduce a formal root a adjacent exactly to Z, forcing Z to have one bipartite color. Let k be the largest |Y'| such that G[U union Z union Y' union {a}] is bipartite. Treat each Z as having an existing connection to a retained base, and each U as having a private optional parent attached to the base. For a choice S subset U union Z union Y, require S to dominate Y and each component of G[S] to meet U or Z. Its cost is

    |S| + (# components of G[S] disjoint from Z)
        + (# U vertices not in S and without a neighbor in S).

The two extra terms pay one U parent per component requiring attachment, and one parent per remaining undominated U. **Conjectured local inequality:** some S has cost <= |U|+k. It holds in the special case Z empty by the terminal component argument. The general statement is not proved here and would not by itself settle all global connector compatibilities.

The [exact diagnostic](../sims/terminal_anchor_agent15.cpp) (C++17, fixed seed 1503184) tested 1,000,000 random local graphs with 1<=|U|<=5, 0<=|Z|<=5, 1<=|Y|<=8 and independently varied edge densities, with all Y guaranteed a U neighbor. The k>=|U| cases are trivial by retaining all U and their parents; for the remaining 490,785 instances exact subset enumeration computed k and found S satisfying the inequality. A second run restricting S to U union Z union Y' for at least one maximum extension Y' also passed all 490,785 nontrivial cases. This is reproducible finite evidence only, not a proof or a priority claim.

Source statement and earlier literature: see [dossier](../README.md), [rooted block-graph proof](rooted-block-parity-agent38.md), [terminal-layer/twin-weight reduction](terminal-layers-and-twin-blowups-agent40.md). No full original solution, external novelty, or verified count is claimed.
