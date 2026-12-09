# Sparse graphs and approximation barriers for reversible f-Critical Set

Agent 30 — 2026-12-01. Companions to the [kernel](kernel-lower-bound.md) and [tight general parameter dependence](tight-eth-complexity.md) results, addressing the concluding research directions in Marcilon–Silva (2026). No additional numbered original-problem count. Independent review and priority pending.

## 1. Planar complexity

**Theorem 1.** Reversible f-Critical Set is NP-complete on planar bipartite graphs of maximum degree three with thresholds from {1,3}. Unless ETH fails there is no 2^{o(sqrt(n))} n^{O(1)} algorithm, nor 2^{o(sqrt(k))} n^{O(1)} algorithm, on this restriction. For arbitrary planar graphs there are deterministic algorithms in 2^{O(sqrt(n))} |I|^{O(1)} and 2^{O(sqrt(k) log(k+1))} |I|^{O(1)}. For bounded-degree planar graphs the parameter bound improves to 2^{O(sqrt(k))} |I|^{O(1)}, tight under ETH.

### A leaf-forcing identity

If a vertex v has a pendant neighbor l with threshold 1, every critical set contains v. Otherwise l either is selected and switches off (its only neighbor v is unselected), or is unselected and has no selected neighbor. This argument is independent of the threshold of v.

Let H be a graph without isolated vertices. Subdivide each edge e=uv by a row r_e, then attach one private leaf l_e to r_e. Give r_e threshold 3 (=its degree), and every original vertex and leaf threshold 1. Every row is forced. Its selected stability requires at least one of u,v,l_e selected. All other constraints hold automatically with the rows selected: a selected original vertex or leaf has no unselected neighbors; an unselected one has a selected row neighbor.

Consequently the optimum critical-set size is exactly |E(H)|+tau(H), where tau is the minimum vertex cover size. A vertex cover yields a critical set by adding all rows. Conversely, from any critical set take its selected original vertices; for each edge not covered by them, the private leaf is selected, and can be replaced in the cover by one endpoint. The resulting vertex cover has size at most the number of selected vertices besides the rows. The reduction is linear, preserves planarity, produces a bipartite graph, and has maximum degree max(3,Delta(H)). Isolated source vertices can simply be deleted.

### Bounded-degree planar source and ETH

For completeness the standard degree reduction for planar Vertex Cover preserves linear size and exact additive optimum. Given an embedding of a planar graph without isolates, for each vertex v of degree d≥2 replace it by an even cycle on 2d vertices with alternating ports a_1,...,a_d and b_1,...,b_d, where the ports are encountered in the cyclic order of the incident edges in the embedding. Attach a pendant vertex to b_1. Connect original edges between their corresponding ports. For degree one use a single edge a_1 b_1 with the same pendant vertex. This is planar and subcubic. The gadget costs at least d cover vertices. The only possible size-d cover of the gadget is all b's (the other alternating minimum cover of the cycle, all a's, would need the pendant vertex as well). Any other cover costs at least d+1, and can be replaced by all a's plus the pendant vertex without increasing cost and without uncovering any external edge. Thus marking all expensive gadgets gives an original vertex cover; conversely a cover of original vertices specifies these choices. The new optimum is sum_v deg(v)+tau(H). Planar sparsity makes the construction linear in source order. The degree-one case follows directly from its three-vertex path. Therefore the classical NP-hardness and ETH lower bound 2^{o(sqrt(n))} for planar Vertex Cover carry to planar subcubic Vertex Cover, then to the critical-set restriction above. The latter solution bound k=m+t is O(n) on nontrivial source instances, yielding the claimed parameter lower bound too. Membership in NP follows from the one-round inequalities.

### General threshold DP

For a fixed selection bit x_v in {0,1}, the requirement on the selected-neighbor count is

    r(v,0)=f(v),  r(v,1)=max(0,deg(v)-f(v)+1).

Use a nice tree decomposition with each original edge introduced exactly once. A bag state stores x_v and the number c_v of selected neighbors contributed by already introduced edges for each bag vertex. Store the minimum number of selected forgotten vertices realizing the state. At a vertex introduction choose its bit and start count zero; at edge introduction increment both endpoint counts as prescribed by the opposite bits; at forgetting v require c_v≥r(v,x_v) and add x_v to the objective. At a join use matching bits, add counts (edge sets disjoint) and add forgotten-vertex costs (forgotten sets disjoint). The root has empty bag and gives the optimum. The decomposition property ensures every edge incident to a forgotten vertex has been introduced before it is forgotten. All transitions are exact by the partial-selection invariant.

For parameter k, discard partial selections already larger than k, counting bag selections as well as forgotten selections; cap all neighbor counts at k. Requirements exceeding k can never be met. Every critical set is a dominating set since f≥1, so a yes instance has planar treewidth O(sqrt(k)), by Alber–Bodlaender–Fernau–Kloks–Niedermeier, *Fixed parameter algorithms for dominating set and related problems on planar graphs*, Algorithmica 33 (2002), 461–493, DOI 10.1007/s00453-001-0116-5. A standard single-exponential FPT treewidth approximation with target width this upper bound either certifies a larger treewidth (reject) or returns width O(sqrt(k)). Bag state count is (2(k+1))^{O(sqrt(k))}, and even pairwise join enumeration preserves the asymptotic exponent. This proves the parameter upper bound. The same argument applies to fixed graph classes with the domination-number/treewidth bound O(sqrt(k)), e.g. fixed apex-minor-free classes.

### Removing the log factor for the graph-size bound

Use integer vertex costs c(v)=ceil(log_2(2(deg(v)+1))). The sum of their squares is O(n) on planar graphs, since log²(d+1)=O(d+1) for nonnegative integer d and sum degrees is O(n). By the planar cost-separator theorem (Djidjev, *Partitioning planar graphs with vertex costs: algorithms and applications*, Algorithmica 28 (2000), 51–75, DOI 10.1007/s004530010031; Aleksandrov et al., *Partitioning planar graphs with costs and weights*, JEA 11 (2007), DOI 10.1145/1187436.1210588), one can in polynomial time find a vertex separator of cost O(sqrt(sum c(v)^2)) balancing any prescribed vertex weights to a constant fraction, say 2/3. Use weights c(v)^2. Recursively separate each component, retaining original costs. Put the separator and every ancestor separator into its tree-decomposition bag. Every edge is covered, as endpoints in distinct descendant components cannot be adjacent, and the vertex bags are connected. Along any root-to-leaf chain the squared-cost weight shrinks geometrically, so the sum of separator costs is O(sqrt(n)); all bags have this cost bound. The nice-decomposition refinements use subsets of existing bags, or duplicate bags, so preserve it.

Now use full neighbor counts up to deg(v), rather than cap at k. The number of choices of a bag vertex's bit and count is at most 2(deg(v)+1)≤2^{c(v)}. Consequently the entire bag state space has size at most 2^{O(sqrt(n))}, as does pairwise transition enumeration. This proves the graph-size upper bound even with unbounded degrees and thresholds (arbitrary positive integer threshold values are compared to counts without expanding their numerical encoding).

For fixed maximum degree Delta, any dominating set of size k covers at most (Delta+1)k vertices, so n>(Delta+1)k is an immediate no and the graph-size algorithm gives 2^{O(sqrt(k))} input-polynomial time. The maximum-degree-three lower bound proves tightness. For unbounded-degree planar inputs the remaining log(k+1) factor in the parameter exponent is not resolved here.

## 2. Approximation hardness by a monotone-DNF transfer

**Theorem 2.** Unless NP⊆DTIME(n^{polylog(n)}), for every fixed epsilon>0 no polynomial algorithm approximates minimum reversible f-critical set within 2^{(log N)^{1-epsilon}} on connected bipartite N-vertex graphs. Unless P=NP, no polynomial algorithm approximates within o(log N). In particular no constant or polylogarithmic factor is possible under the first assumption. All thresholds are positive and at most degree.

We prove an approximation transfer from a general minimization problem. There are L label objects and nonempty constraints indexed by j in J, each listing a nonempty collection of terms T⊆L (terms themselves nonempty). Select a minimum set A⊆L such that for every j at least one of its listed terms lies in A. This is a conjunction of monotone DNFs. Minimum Set Cover is the special case with one label per input set, one constraint per universe element, and singleton terms for the sets containing it. Min-Rep (minimum representation / minimum label cover) is the case with one label per original vertex, one constraint per superedge, and a two-label term for every original edge representing that superedge. We assume J nonempty and every constraint has a term, as in nontrivial hardness instances.

### Gadget construction

Create a label vertex for every l in L. For every listed term T of constraint j, create a witness vertex w adjacent to all its label vertices and the row vertex r_j. Let d_l count witnesses incident to label l and let D=1+max_l d_l. Create the following additional vertices:

- A private pendant leaf on every row r_j, threshold 1. Give r_j threshold deg(r_j)−1, equal to its positive number of witnesses.
- A hub z and D support vertices p_1,...,p_D. Connect every support to z and every label. Give the hub and supports each their own private threshold-one pendant leaf; the hub and support thresholds are their full degrees.
- For every label l, a private bundle of B vertices, each adjacent exactly to l and z and having threshold 1. Give each label threshold D. Every witness has threshold 1.

All vertices and edges are distinct except for the stipulated incidence. The graph is connected bipartite: labels, rows, hub and support leaves are in one part; witnesses, bundles, supports, row leaves and hub leaf in the other. A row is adjacent to some witness, which is adjacent to at least one label; every label is adjacent to a support connected to the hub. Hence no component is disconnected. All thresholds are in [1,degree]. Put A_0=3|J|+D+1 and choose B=4(D+A_0+1), polynomial in source encoding size.

### Soundness (every critical set, no cost restriction)

The pendant-leaf lemma forces every row, support and hub selected. Because row threshold is degree−1, its selected stability requires at least two selected neighbors. Only one neighbor is its private leaf, so at least one of its witness neighbors is selected. A selected witness of threshold 1 must have all its neighbors selected, including every label in its term. Thus the selected label set is a feasible solution of the monotone-DNF minimization instance.

A selected label can have at most D−1 unselected neighbors. In particular at least B−D+1 private bundle vertices are selected. These bundles are disjoint, and the label itself also costs one, so for every critical set S the extracted feasible label set has size at most |S|/(B−D+2). This needs no assumption that S is optimal or lies below a budget.

### Completeness

Given any feasible label set A, select all rows and their leaves, all supports and the hub, the labels in A with their full bundles, and one witnessing term contained in A for each row. Leave the hub/support pendant leaves unselected. Every row has at least two selected neighbors (its leaf and its chosen witness). The hub and supports see a selected neighbor in the opposite support part, so their full-degree thresholds ensure stability. Each chosen witness has all its neighbors selected; each unchosen witness sees its selected row. Chosen labels have all their bundles and supports selected and at most d_l≤D−1 unselected witness neighbors, so they are stable. Unchosen labels see D selected supports. Selected bundle vertices have both neighbors selected; unselected ones see the selected hub. All leaves are stable or activate because their parents are selected. The constructed critical set costs exactly (B+1)|A|+A_0.

If opt is the original optimum and OPT the critical optimum, we have

    (B−D+2)opt ≤ OPT ≤ (B+1)opt+A_0.

A rho-approximation therefore gives original approximation ratio at most rho·(B+1+A_0)/(B−D+2)≤2rho, using opt≥1 and the chosen B. Output size N is polynomial in the explicitly listed source encoding size.

### Consequences

For Min-Rep on n original vertices there are at most n² witnesses and n² constraints, so N≤n^{O(1)}. Use the classical Min-Rep inapproximability (Kortsarz, *On the hardness of approximating spanners*, Algorithmica 30 (2001), 432–450, DOI 10.1007/s00453-001-0021-y): no 2^{(log n)^{1-delta}} polynomial approximation for any fixed delta>0 unless NP⊆DTIME(n^{polylog(n)}). If a 2^{(log N)^{1-epsilon}} approximation existed, the transfer gives at most 2·2^{(O(log n))^{1-epsilon}}, bounded above by 2^{(log n)^{1-delta}} for sufficiently large n when 0<delta<epsilon<1. Constantly many small n are solved exactly. For epsilon≥1 the factor is bounded and already excluded. This proves the first claim.

For Set Cover with u universe elements, the logarithmic NP-hardness holds on instances having polynomially many sets in u (e.g. Dinur–Steurer 2014, with the Moshkovitz Set Cover reduction). Then N≤u^{O(1)} and the transfer of an o(log N) factor yields o(log u), contradicting logarithmic Set Cover inapproximability. This proves the second claim. The proof does not give a matching general approximation upper bound; it rules out even all polylogarithmic ratios under the stated stronger assumption.

## 3. Evidence and limits

[Exact regression](../im-results/check_sparse_approx.py) enumerates all critical sets of the planar incidence reduction for 46 source graphs on 2–4 nonisolated vertices (6,472 valid critical sets), verifying the optimum and extraction. It checks 100 small monotone-DNF instances, 21,412 projected label/witness choices (1,945 valid), computing the minimal requisite bundle and row-leaf selections and checking the actual graph constraints. The mathematical proofs above establish the unbounded statements.

These are results for the two broad research directions, not additional explicitly numbered original-question counts. They do not settle the precise optimal approximation ratio or close the remaining logarithmic gap for unrestricted-degree planar graphs.
