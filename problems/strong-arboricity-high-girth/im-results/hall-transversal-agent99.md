# A deterministic Hall-transversal bound for strongly woody colorings

Agent 99, 2026-12-07. Independent new companion to the A61 high-girth counterexample. Author-level theorem; not yet independently reviewed. No additional original-problem count.

## Statement

Let k≥2, and let G be a finite simple graph with maximum degree at most 2k and girth at least

    g_k = max(4k+2, 5k-1).

Then its strong arboricity (weak induced arboricity) is at most k+1. In fact there is an edge partition into k forests of paths of length at most 5k-3 and one forest whose every simple path has length at most 4k. For bipartite G the last forest may be chosen to be a star forest, and the weaker threshold g≥5k-1 suffices. The construction is deterministic, uses only standard polynomial-time graph algorithms, and does not require the factors to be spanning Hamilton cycles or G to be regular. In conjunction with A61's construction, the bound k+1 is best possible at arbitrarily large girth among graphs of maximum degree at most 2k.

More generally, if G has an edge partition into k graphs of maximum degree two, a proper vertex coloring with d+1 colors, and no cycle of length less than 4k, the same construction gives k linear forests of path length at most 5k-3 and one forest of diameter at most 2d. Therefore girth at least max(4k,5k-1,2d+2) suffices for a strongly woody (k+1)-coloring.

## 1. Degree-two factors

Orient the edges of G with indegree and outdegree each at most k. To do so, add one auxiliary vertex connected by one edge to each odd-degree vertex. The number of odd-degree vertices is even, so every vertex now has even degree. Orient each Euler tour cyclically, then delete the auxiliary vertex. For each original vertex the initial degree was at most 2k, and adding an edge to an odd degree still leaves it at most 2k; hence the orientation has the stated bound.

Form the bipartite graph of oriented edges, with separate tail and head copies of each vertex. Its maximum degree is at most k. By König's bipartite edge-coloring theorem, partition its edges into k matchings (allow empty ones). Pulling these colors back to G partitions the edges into k factors each with at most one incoming and one outgoing edge at every vertex, so every factor has maximum degree two. Each nontrivial component is a path or a cycle.

Greedy vertex coloring gives a proper coloring of G with ranks r:V→{0,...,2k}. The general statement instead uses any proper ranks in {0,...,d}.

## 2. Blocks and their candidate heads

Put B=2k. On each path component, in path order, take disjoint consecutive full blocks of B vertices and leave a final remainder of fewer than B vertices. On a cycle of n vertices we have n≥4k=2B. Write n=qB+s, q≥2 and 0≤s<B. Take q cyclically ordered disjoint blocks of B consecutive vertices, distributing the s unused vertices between consecutive blocks as evenly as possible. Each of the q gaps has t≤ceil(s/q)≤k unused vertices. This is feasible because the lengths qB+s sum to n. These blocks are disjoint within each factor.

In a full block with ordered vertices v_0,...,v_(B-1), its k candidate edges are v_0v_1, v_2v_3, ..., v_(B-2)v_(B-1). They are a matching and are actual edges of that factor. For each candidate designate its strictly higher-rank endpoint as the head (the endpoint from which the selected edge will be directed). The k heads in one block are distinct. A vertex belongs to at most one block of each of the k factors, so it is a candidate head in at most k blocks overall.

Consider the bipartite incidence graph of all blocks versus vertices, joining a block to its k candidate heads. For any set X of blocks the number of its incident edges is k|X|, at most k|N(X)| because every vertex is incident to at most k blocks. Thus Hall's condition holds. Select distinct representative heads for all blocks using a matching that covers the blocks. For each block remove the unique candidate edge with that head from its factor and put it in the (k+1)st color. Edges selected from different blocks are distinct because blocks in one factor are vertex-disjoint and different factors are edge-disjoint.

## 3. Bound the extra color

Direct every selected edge from its representative head to the other endpoint. Distinct representatives ensure at most one outgoing arc per vertex. Every arc strictly decreases the proper rank.

There is no undirected cycle of selected edges: at a maximum-rank vertex of a cycle, its two cycle neighbors have strictly smaller rank, so both incident cycle edges would have to be outgoing. In every component, following outgoing edges terminates at a sink after at most d steps. An edge joins vertices with the same eventual sink, hence the whole component has one sink. The path between any two vertices has length at most 2d. Alternatively, along a simple path the ranks can decrease and then increase, but cannot increase and then decrease, since a strict interior maximum would require two outgoing arcs. This proves the literal simple-path length bound, including isolated vertices. With a proper bipartite rank in {0,1}, every selected edge runs from one bipartition side to the other and each vertex on the tail side has at most one selected edge, so every nontrivial component is a star.

## 4. Bound the remaining factor components

Each path has one edge cut per full block; a path with no full block has at most B-2 edges. Between consecutive cuts in adjacent full blocks of a path, the uncut interval length is B+b-a-1, where a,b are the first-vertex offsets of their respective cuts (0≤a,b≤B-2). This is at most 2B-3. The initial interval is at most B-2; the terminal interval with s<B trailing vertices is at most B+s-a-2≤2B-3. All these intervals are paths.

Each cyclic factor component has q≥2 cuts, one per block. Between consecutive cuts around the cycle, including the wraparound pair, the uncut length is B+t+b-a-1, where t is the number of unused vertices between their blocks and t≤k. It is at most 2B+k-3=5k-3. The factor minus the cuts is therefore a linear forest of the claimed bound.

Any monochromatic broken cycle of G would have at least girth(G)-1 edges, all forming a simple path in one color. Under the given threshold every color's maximum simple-path length is strictly smaller than girth(G)-1, which is impossible. This proves the theorem, with the convention that a forest has infinite girth. The matching, Euler tours, vertex coloring and interval construction are all finite deterministic polynomial-time algorithms.

## 5. Formal check and priority scope

The companion Lean 4.36.0-rc2 file [CutForest99.lean](../sims/CutForest99.lean) kernel-checks the actual functional orientation and injective vertex-sequence theorem: no strict peak, simple path length ≤2d, and no path long enough to be a broken-cycle witness. It also checks the cut interval bounds and both threshold inequalities. Eleven printed axiom reports contain only subsets of propext, Classical.choice and Quot.sound; no sorryAx. The factor decomposition, Hall matching existence, construction of the blocks, and identification with the source's broken-cycle definition are analytic, not claimed end-to-end formalized.

There are related earlier bounded-component/linear-arboricity methods, notably N. Alon, *The linear arboricity of graphs*, Israel J. Math. 62 (1988), 311–325, and M. Merker–L. Postle, *Bounded diameter arboricity*, J. Graph Theory 90 (2019), 629–641. The present theorem is an explicit small linear girth threshold and a simple deterministic transversal argument for maximum degree 2k, not a claim to have resolved the unrestricted bounded-diameter arboricity problem or Conjectures 1–2. Scoped independent priority review remains necessary.

A caution regarding a different recent flow argument: in arXiv:2512.11240v1, *The Linear Arboricity Conjecture for Graphs with Large Girth*, the step that assigns flow from a chosen edge to **one** endpoint does not imply the chosen edges form a matching. On K_(4,4), with sides A_i,B_i (i modulo 4), use two Hamilton factors comprising shifts {0,1} and {2,3}. The edges A_0B_0 and A_0B_2 may be selected in the respective factors and send their units to B_0 and B_2, satisfying unit endpoint capacities, but share A_0. This pinpoints an invalid implication in that network, not a counterexample to its claimed graph theorem. Here we explicitly use distinct higher-rank endpoints and prove a bounded-diameter forest, not a matching. The two arguments must not be conflated.
