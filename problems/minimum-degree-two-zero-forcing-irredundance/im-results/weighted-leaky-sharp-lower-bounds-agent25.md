# Sharp universal upper zero-forcing irredundance lower bounds

**Agent 25, 2026-12-02 — candidate complete answers to TWO distinct original questions, pending independent reviews and Director priority/scope adjudication.** Source: Curtis, Hogben and Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3, 30 March 2026, §9](https://arxiv.org/html/2403.03921v3#S9). Q9.1 asks the minimum of ZIR(G) over all graphs of order n; Q9.2 asks the asymptotically tight lower bound for connected graphs with minimum degree exactly two. We prove

```
Q9.1: min_{|V(G)|=n} ZIR(G) = ceil(n/3).
Q9.2: min_{|V(G)|=n, G connected, delta(G)=2} ZIR(G) = 3n/8 + O(1).
```

The new core theorem is a weighted bound for zero forcing with any specified disabled vertices. It resolves the leaf-support obstruction left in [Agent 22's universal n/4 and pendant-triangle theorem](clique-corona-and-low-path-bound-agent22.md). Combining it with that theorem and [Agent 5's exact eight-vertex rooted bouquet](three-eighths-bouquet-agent5.md) gives the second answer. Both prior contributions are credited explicitly below, and the complete derivations are included for self-contained review. No verified original-solution count increment requested until independent review.

## 1. Definitions

All graphs are finite, simple, undirected. Ordinary zero forcing starts with a blue set S; a blue vertex with exactly one white neighbor can color that neighbor blue. Closure cl(S) is independent of the order of forces: any legal chronological sequence is contained in the closure of any terminal process from the same initial set. A fort is a nonempty vertex set F such that each vertex outside F has either zero or at least two neighbors in F. A set S is Z-irredundant (ZIr) if for every x in S there is a fort meeting S exactly in x. Equivalently, x is not in cl(S minus {x}) for each x: a process disjoint from a fort cannot enter it, and if x is not in the closure then the white complement is a fort containing x. ZIR(G) is the maximum size of a ZIr set. These definitions are also valid with a prescribed subset A of vertices disabled as forcers (they may still become blue): use A-forts, ignoring the outside-vertex condition at A, and denote the maximum by z_A(H). In particular z_empty(H)=ZIR(H).

## 2. Weighted disabled-vertex theorem

**Theorem.** For every graph H and subset A such that every vertex of B=V(H) minus A has degree at least two,

    3 z_A(H) >= 2|A| + |B|.

The two-unit weight on disabled vertices is crucial. A simple complement of a 2-dominating set need not meet this weighted bound. The proof constructs a leaky ZIr set in H itself, not just in a spanning subgraph.

### 2.1. Choose a special spanning subgraph

Choose a spanning subgraph F of H in which every vertex of B has degree at least two, minimizing first its number of edges and second the number of A--B edges. Additional tie breaks will be specified after defining a small auxiliary structure. Edges between A vertices cannot occur in F. Every edge has an endpoint in B of F-degree two, since otherwise both endpoints would remain admissible after deleting the edge.

Let P consist of all A vertices and all ordinary B vertices of F-degree at least three. Call the latter high ordinary vertices; all vertices of B minus P are low and have F-degree exactly two. P is independent in F. Thus F decomposes into low cycles and low paths joining endpoints in P (the two endpoints may be the same, yielding a loop path). Each such path has l>=1 internal low vertices. For l=1 the endpoints are distinct by simplicity. This decomposition is obtained by starting at each edge incident with an endpoint, following successive low vertices to the next endpoint, and treating the remaining all-low components as cycles. The low vertex sets of the paths and cycles are disjoint.

**No-extra-ordinary-neighbor lemma.** If a low vertex x has a neighbor u in A in F, then all its ordinary neighbors in H are already neighbors in F. Otherwise replace xu by an extra H-edge xy to an ordinary vertex y. This preserves the number of edges and the degree lower bounds on B (x unchanged, y increased, u unconstrained), but reduces the number of A--B edges, contradicting the second minimization.

### 2.2. Short-path quotient and deficit accounting

Record paths with l=1,2,4 as edges of three endpoint multigraphs E1,E2,E4 respectively. Parallel edges and loops in E2,E4 are allowed. The E1 multigraph is loopless. Let Q run over the connected components of E1 on P, including isolated endpoints. Write s_Q=|Q|, h_Q=number of high ordinary endpoints in Q, p_Q=number of E1 edges in Q, q_Q=number of E2 edges internal to Q, and r_Q=number of E4 edges internal to Q. Define the integer deficit

    d_Q = 2s_Q - h_Q - 2p_Q - q_Q - 2r_Q.

Since p_Q>=s_Q-1, the positive deficits are exactly these types:

* **Good:** E1[Q] is a tree, h_Q=0 or 1, and q_Q=r_Q=0. Its deficit is 2-h_Q.
* **Bad:** E1[Q] is a tree, h_Q=0, q_Q=1 and r_Q=0. Its deficit is 1.

Every other component has d_Q<=0. Construct the cross multigraph K on the E1 components, with every E2 edge between different components given weight 1 and every E4 edge between different components weight 2. The connected components of K are the same as those of the endpoint short-path graph E1 union E2 union E4 after contraction of E1 components.

Call a connected component of K **deficient** if all its vertices are bad and its total edge weight is exactly its number of vertices minus one. Equivalently it is an isolated tree of bad components with every cross edge of type E2 (including an isolated bad vertex). Complete the definition of F: after the two minimizations in §2.1, minimize the number c of deficient components, then the total number of endpoint vertices in their E1 components. These are finite minimizations. Only the exchanges in the next lemma will use the last two criteria.

### 2.3. Structural exchange lemma for deficient components

For each E1 component U in a deficient component C, the following properties hold in H:

(i) Each low vertex representing an E1 edge of U has exactly its two F-neighbors (both in A).

(ii) Each of the two low vertices in the unique internal E2 path of U has exactly its F-neighbor in B (the other low vertex), and all its A-neighbors belong to U.

The no-extra-ordinary-neighbor lemma establishes the assertions about ordinary neighbors. All endpoints in C belong to A. We now rule out the other extra neighbors using only the two final minimization criteria.

**Proof of (i).** Suppose x is the low vertex for E1 edge uw of U, with extra A-neighbor y distinct from u,w. We may replace either xu or xw by xy, changing just the representative E1 edge. Neither the edge count nor the A--B edge count changes, and no degree bound of B changes. Removing uw splits the E1 tree U into U1 and U2. Denote the unique internal E2 edge of U by f. When discussing connected components after an exchange, it is convenient to consider the endpoint short-path graph E1 union E2 union E4 before contraction. The only modified edge is uw; after its deletion, each piece of the old connected component C contains U1 or U2, because removing a single edge splits a connected graph into at most two pieces.

**Case 1: the endpoints of f are separated by this split.** The pieces remain connected through f. If y is in U, retain the endpoint of uw on the same side as y, creating an E1 cycle on that side. The other side is an E1 tree with no internal E2 edge, since f now crosses. In particular at least one of the resulting E1 components is not bad. If y is outside U, connect one side to the E1 component V containing y; the other, unmerged side is an E1 tree with no internal E2/E4 edge, hence good (all endpoints there are disabled). The original C stays connected through f, and possibly merges with another short-path component, but contains this nonbad component. Therefore C is no longer deficient and no new deficient component is created. This contradicts the third minimization.

**Case 2: both endpoints of f are in U1.** This includes a loop f. The branch side U2 contains no internal E2/E4 edge. There are four subcases.

* If y is in U1, retain the endpoint on U1 and create an E1 cycle there. U1 is then nonbad, and the detached U2 is good. Every resulting short-path component of the old C contains one of these, so none is deficient.
* If y is in U2, retain the endpoint on U2 and create an E1 cycle there. Any surviving deficient component of the old C must contain U1; there is at most one, and it omits all endpoints of U2, which lie in a component with the E1 cycle. Thus the number of deficient components decreases or is unchanged with strictly smaller total endpoint count. (If the two sides remain connected via cross edges, there is no surviving deficiency.)
* If y is outside U and belongs to an E1 component V in a deficient component (possibly C itself), retain the endpoint on U1. This merges U1 with V by the new E1 edge. The merged E1 component contains both f and the distinct formerly internal E2 edge of V. It is not bad, since it has at least two internal E2 edges. The detached U2 is good. Every affected short-path component contains one of these anchors; any old deficient component containing V is attached to the merged anchor. Hence at least one deficient component disappears without creating another.
* Finally, if y is outside U and belongs to V in a nondeficient short-path component C', retain the endpoint on U2 and merge U2 with V. There were no old E2/E4 cross edges from C to C', by definition of distinct short-path components. U2 is an E1 tree with no internal E2/E4 edge. Thus merging it into V adds its endpoint count to both s_V and p_V, leaves h_V,q_V,r_V unchanged, and leaves V's good/bad/other status unchanged. All of C' remains connected, with its previous contracted cross graph unchanged except for this enlargement of V (additional attached pieces from C cannot create a new deficient component). Indeed C' was nondeficient either because it contained a nonbad component or because its cross edge weight exceeded the tree minimum; both obstructions persist. The part containing U2 is now attached to C' and nondeficient. At most one deficient component of the old C can survive, on the side containing U1, and it has strictly fewer endpoints.

All four subcases contradict one of the last two minimization criteria. This proves (i).

**Proof of (ii).** Suppose a low vertex x of the internal E2 path of U has F-neighbor u in A and an extra A-neighbor y outside U. Replace xu by xy. The E1 components are unchanged, and the unique internal E2 edge of U becomes a cross edge from U to the component containing y. Hence U becomes good, and the original short-path component C remains connected (deleting an internal E2 edge does not disconnect its E1 tree). The new edge may merge another short-path component into C, but the result contains the good U and is nondeficient. No new deficient component is created. This contradicts minimization of c, proving (ii).

The exchanges justify use of the original graph H in the forcing argument. Without the special choice of F, transferring a leaky ZIr witness from a spanning subgraph to H is in general invalid.

### 2.4. Choose active components and construct the set

Let J be an independent set in the simple graph on the good E1 components whose edges record any cross E2 or E4 connection. If there are g good components and m edges in that simple graph, choose J with

    3|J| >= 2g-m.

For completeness, in a uniformly random vertex order, take each vertex preceding all its neighbors. This is independent and has expected size sum_v 1/(deg(v)+1). For integer d>=0, 1/(d+1)>=(4-d)/6 (equivalent to (d-1)(d-2)>=0). Summing gives (2g-m)/3. Let w_G be the total weight of cross edges between good components. Then m<=w_G, so 3|J|>=sum_{Q good} d_Q-w_G.

For each deficient connected component of K, designate one of its bad E1 components U as a root. Call these roots R. They are distinct from J. For purposes of placing short-path seeds, call components of J union R active. No cross E2/E4 edge joins two active components: J is independent, a deficient component is isolated from every other short-path component, and each deficient component has just one root. A root has exactly one internal E2 edge and no internal E4 edge; a selected good component has neither.

Construct S in F as follows:

* Include all endpoint vertices in components of J, and no other endpoint vertices.
* For every E1 edge whose component is not in J, select its single low vertex. Select no low vertex of the E1 paths in J.
* For each E2 path, select one of its two low vertices adjacent to an endpoint in a nonactive component (at least one such endpoint exists). The sole exception is the unique internal E2 path of each root U: select both low vertices.
* For each E4 path, orient it starting from a nonactive endpoint and select low positions 1 and 3 along it. Such an endpoint always exists.
* For every remaining path of l>=3 lows, l!=4, choose alternating internal positions 2,4,..., never the first or last low. This gives ceil((l-2)/2)>=l/3 (l=3,5,6 directly; for l>=7 the inequality follows immediately). In each all-low cycle of length l>=3 choose floor(l/2)>=l/3 alternating independent vertices.

### 2.5. Prove leaky irredundance in H

For each root U, its E1 low vertices and the two selected low vertices of its internal E2 path form the root's special seeds. They may perform forces, but by the exchange lemma these forces can only affect the endpoint vertices in U (all disabled), or the other low vertex of the internal E2 path. No special seed has an ordinary neighbor outside its own internal pair, and every E1 special seed has exactly its two disabled neighbors in U.

Every selected ordinary vertex outside these special seeds has two F-neighbors that are unselected and are not endpoints of a root. Indeed:
* A selected high ordinary endpoint in J has all adjacent low vertices unselected: E1 lows in J were omitted, E2/E4 seeds were oriented from the nonactive endpoint, and all longer paths avoid their endpoint-adjacent lows.
* A selected E1 low outside the roots has both endpoints unselected and not in any root.
* A nonexceptional E2/E4 low has two unselected F-neighbors, neither an endpoint in a root, by the orientation rule and alternating choice.
* The longer-path and cycle choices have two unselected low neighbors.

Thus, starting from S or any subset of S, no ordinary non-special vertex can perform a first force that colors a white vertex outside the root endpoint sets and root internal pairs: before such a force, those two fixed white F-neighbors are still white. More formally, by induction on the chronology the only newly blue vertices are root endpoints or their internal-pair members, and all ordinary non-special vertices outside S remain white. Disabled vertices never force, and extra H-edges cannot eliminate the two guaranteed white neighbors. This induction applies also if a special seed was removed.

Now test each seed x by starting from S minus {x}. An endpoint seed is in J, not a root, and cannot be reached by any special seed. An ordinary nonspecial seed cannot be reached by a special seed either (its possible neighbors are confined as above). If x is an E1 special seed, its only neighbors are disabled endpoints of U, so it cannot be forced. Finally if x is one of the special internal E2 pair, all endpoints of its root U are initially white. Every E1 special seed of U has its two white endpoints; the other E2 seed has both x and at least one disabled neighbor in U white. No other root's special seeds can force into U, and the nonspecial vertices are blocked by their fixed white neighbors. Therefore no first force can occur in U and x remains white. This proves that S is A-ZIr in H.

### 2.6. Count S

Write p,q,r for the total numbers of E1,E2,E4 paths. Ignore the longer paths and low cycles for a moment, since their selected counts already give at least a third of their (ordinary) vertices. The baseline p+q+2r low seeds is increased by exactly one for each component in J (s_Q endpoints replace p_Q=s_Q-1 E1 lows), and by one for each root (the double-selected internal E2 path). Thus the number of selected vertices in this short-path part is p+q+2r+|J|+c.

Let W_K be the total weight of cross edges of K. The target weighted vertex total on endpoints and short paths is sum_Q(2s_Q-h_Q)+p+2q+4r. By the definitions,

    3(p+q+2r) - [sum_Q(2s_Q-h_Q)+p+2q+4r]
       = W_K - sum_Q d_Q.

It suffices that 3|J|+3c+W_K >= sum_Q d_Q. Discard nonpositive deficits. Edges between good components, together with 3|J|, pay all good deficits as proved above. Partition the bad components into connected components of the induced subgraph K[bad]. If such a component has b vertices, its internal edge weight is at least b-1. Add the weight of all edges from it to nonbad components. If this total is at least b, it pays its b unit deficits. Otherwise it must have internal weight exactly b-1 and no edge to nonbad components; it is precisely a deficient component of K, with an unpaid deficit of one. Its root contributes 3 extra units, more than enough. The counted cross-edge categories are disjoint (each edge between bad and nonbad is charged just once, and edges between two bad vertices are internal to one bad component). All remaining cross edges are nonnegative. This proves the inequality, and adding the longer paths/cycles yields 3|S|>=2|A|+|B|. The weighted theorem is proved.

## 3. Complete answer to Q9.1

**Theorem.** Every n-vertex graph G satisfies ZIR(G)>=ceil(n/3), and equality is attained at every order.

Proof by induction on n, using additivity over connected components. Additivity follows because a private fort of a seed may be restricted to that seed's connected component, and any fort in a component is a fort of the whole graph. The empty graph, K1 and K2 satisfy the bound. Consider a connected graph of order at least three.

If a support u has d>=2 leaf neighbors, delete u and its d leaves, obtaining G'. From a ZIr-set S' of G', select d-1 of the removed leaves, retaining one unselected leaf a. For each old private fort F' of a seed in S', include a exactly when u has one neighbor in F', so u's outside-neighbor count becomes zero or at least two. The other removed leaves have no neighbor in the extended fort because u is outside. All old vertices have unchanged counts (u is outside, and leaves are not adjacent to old vertices). Each new selected leaf has the pair consisting of itself and a as private fort. Hence ZIR(G)>=ZIR(G')+d-1>=|V(G')|/3+(d+1)/3=n/3. This lifting is Agent 22's argument, here with the sharper induction constant.

Otherwise all leaves have distinct supports. Delete the leaf set L, and let A be its support set in H=G-L, B=V(H)-A. There are |A|=|L|, and every B vertex has degree at least two in H (none is a leaf or adjacent to a leaf in G). Apply the weighted theorem to H,A. A leaky ZIr-set S of H is also ordinary ZIr in G, with the leaves unselected. Explicitly extend a private A-fort P as follows: include the unique leaf of each support inside P, and for each support outside P include its leaf exactly when the support has one H-neighbor in P. For outside supports the count is now zero or at least two; each outside leaf has its support outside; all other outside vertices have unchanged valid counts. Thus the extension is a fort private to the same seed. Consequently

    ZIR(G)>=z_A(H)>=(2|A|+|B|)/3=n/3.

This completes the induction. The bound is integral, hence ceil(n/3). On P3 any two seeds force the omitted vertex and no two-seed set is ZIr (each pair contains a seed redundant given the other endpoint or leaf); more directly the only possible two-seed cases are both leaves, or support plus leaf, and in either case one leaf forces the other seed. Thus ZIR(P3)=1. Also ZIR(K1)=ZIR(K2)=1. Disjoint copies of P3 plus K1 or K2 for the residue modulo three attain ceil(n/3) at every order. The original source asks over all graphs, without a connectedness restriction.

## 4. Complete answer to Q9.2

**Theorem.** For every connected G of minimum degree at least two, ZIR(G)>=3|V(G)|/8. Connected graphs with minimum degree exactly two attain this constant asymptotically, with a bounded additive error for every sufficiently large order.

### 4.1. Lower bound: pendant-triangle accounting (Agent 22, reproduced)

Let n>=4; K3 satisfies the claimed lower bound directly. A true pendant triangle is one with two degree-two vertices, and t counts these triangles. The degree-two pairs of distinct true pendant triangles are disjoint.

Choose a connected spanning minimum-degree-two subgraph F of G minimizing first the number of triangles, then the number of edges. Every edge between two F-degree-at-least-three vertices is a bridge, since otherwise its removal preserves connectivity and minimum degree and does not increase triangle count. Every triangle of F has precisely one such high vertex u and two degree-two vertices v,w: two high vertices would have a nonbridge high-high edge, and three degree-two vertices would be an entire component (n>=4). If v has an extra G-neighbor x outside the triangle, replacing uv by vx preserves the required connectivity (u-w-v remains a path), minimum degree, and creates no triangle (the only remaining neighbor w of v has just u,v as its F-neighbors), while destroying uvw. Contradiction. Thus the triangles of F are exactly the true pendant triangles of G.

If F is a cycle, its alternating independent set gives floor(n/2)>=2n/5. Otherwise the high-high edges form a forest of bridges; all other vertices occur as internal degree-two paths between high endpoints. A low path with distinct high endpoints joins different components of the high-high forest (otherwise it and the high-high path form a cycle through a bridge). A loop path has at least two lows.

With probability 1/5 choose no highs. With probability 4/5, independently for each component of the high-high forest choose one of its two bipartition classes uniformly (for an isolated high, its class or empty). Include these highs and then choose a maximum independent set of the lows of each path compatible with its endpoints. Each high is included with probability 2/5. In a path of l lows with distinct endpoints, the expected chosen count is k-1/5 if l=2k, and k+2/5 if l=2k+1: in the 4/5 branch the endpoint bits are independent and fair, and in the remaining branch neither is chosen. Both expectations are at least 2l/5. For a loop path the expected count is ceil(l/2)-2/5, at least 2l/5 except l=2, with deficit 1/5 exactly. These exceptional loops are the true pendant triangles. Therefore some independent set of F has size at least (2n-t)/5. Every chosen vertex has at least two neighbors outside it in F and hence G. The complement together with each target is a private fort, yielding

    ZIR(G)>=(2n-t)/5.

Delete the two low vertices of every true pendant triangle, obtaining a graph H of order n-2t with centers retained. From any ZIr-set of H, add one of each removed pair, leaving the other unselected. For an old private fort, include the unselected member of a pair exactly when its center is in the old fort. The selected member outside the fort then sees zero or two neighbors in it; if the center is outside its count is unchanged. The new selected member has the pair itself as private fort. Thus ZIR(G)>=t+ZIR(H). By Q9.1,

    ZIR(G)>=t+(n-2t)/3=(n+t)/3.

The maximum of (2n-t)/5 and (n+t)/3 is always at least 3n/8, with equality of the two real expressions when t=n/8. This proves the universal lower bound.

### 4.2. Upper bound: exact rooted bouquet (Agent 5, reproduced)

The rooted branch H consists of a 5-cycle r-1-2-3-4-r and a triangle a-b-c-a, with bridge ra. Form G_k by taking k>=2 disjoint copies H_i and a hub h adjacent to each root r_i. The order is 8k+1, the graph is connected, and its minimum degree is exactly two.

With the root r disabled, any ZIr set within H has at most four seeds: three triangle vertices impossible because any two force the third; three cycle vertices impossible because any three include an adjacent pair that forces the entire cycle even with r disabled. If a set of size four is ZIr, it contains exactly two triangle and two cycle vertices. The triangle pair forces r, so r is not selected. If 1 or 4 is selected, removal of the other cycle seed still lets the triangle pair force r and the remaining cycle seed force all cycle vertices. Thus the only possible cycle pair is {2,3}. Conversely {2,3} together with any triangle pair is ZIr with r disabled: deleting one cycle seed leaves the other with two white neighbors after the triangle colors r; deleting one triangle seed leaves the other unable to reach it, even after the cycle is fully blue, since r is disabled. These size-four sets force the entire branch.

Any ordinary ZIr set S of G_k restricts to a ZIr set of each root-disabled H_i: all nonroot forces in the branch remain legal in G_k, since the nonroot vertices have no external neighbors. Thus every branch contributes at most four seeds. If two branches contribute four, test a triangle seed in the first. The other branch colors its entirety and its root forces h. In the first branch the cycle pair colors the cycle; with h blue the first root forces its triangle center if needed, and the remaining triangle seed together with the center reaches the removed target (or the root reaches that target if it is the center). This contradicts ZIr. At most one branch contributes four. If h is selected, any four-seed branch would force h and make it redundant. Hence |S|<=3k+1. Conversely select h and vertices 1,3,b in every branch, an independent set with at least two outside neighbors at every selected vertex. It is ZIr, so ZIR(G_k)=3k+1.

This already proves the asymptotic constant 3/8 along an infinite sequence. For clarity, it also proves a bounded-error upper bound at every large order: write n=8k+1+s, 0<=s<8, and keep k-1 untouched branches at h, attaching a clique on 8+s new vertices by one edge from the hub to a clique vertex. For k>=2, the graph remains connected with minimum degree exactly two (the untouched branches supply degree-two vertices). The same root-disabled argument bounds each untouched branch by four and at most one of them by four instead of three, independently of the extra neighbors of h. Thus ZIR<=3(k-1)+1+1+(8+s)=3k+7+s=3n/8+O(1). The asymptotic tight bound requested in Q9.2 follows for all sufficiently large n.

## 5. Reproducibility and source/priority status

* [Constructive checker](../sims/zir-weighted-construct-agent25.cpp) independently computes a minimum-edge/minimum-A--B spanning subgraph using exact search, improves the last two minimization criteria by local representative exchanges until none improves, constructs the selected set, and checks its weighted cardinality and every private target by leaky closure in the **original** graph. The analytic exchange lemma uses only these local exchanges, so local optimality suffices. The exact small-instance search is diagnostic, not claimed polynomial-time.
* All 95,787 admissible (H,A) pairs from the graph atlas through order seven passed (9,363 improving exchanges, 1,319 surviving deficient components, 7,037,769 exact search nodes). A further 7,236 seeded random/structured cases up to order 20 passed (587 exchanges, 310 surviving deficient components, 24,875,966 search nodes). The structured cases include paths with extra A incidences. Input generation and reproduction instructions in [diagnostic recipe](../sims/zir-weighted-construct-agent25.py).
* An earlier direct closure diagnostic of 88,100 connected atlas pairs found no failure of the weighted bound but 205 failures of the stronger pure 2-neighbor certificate. A disabled-edge addition can also decrease z_A; spanning-subgraph monotonicity is not asserted. The exchange lemma and the special-root construction, not a finite check or monotonicity shortcut, establish the general theorem.
* Source checked 2026-12-02: the exact Q9.1 and Q9.2 wording in arXiv v3 §9 is accessible. The source gives the sharp n/3 cycle-corona family at orders divisible by three, the earlier >n/3 minimum-degree-two bound and 2n/5 necklace; Agent22's 5/14/pendant-triangle and Agent5's 3/8 bouquet are prior within this repository and credited above. Scoped public search for the paper, its two question numbers, "zero forcing irredundance" lower bounds, and disabled/leaf support variants found no matching resolution. The final AJC publisher PDF endpoint was inaccessible during this invocation; source-scope verification rests on the versioned author HTML and journal listing, with final publication wording and exhaustive priority still requiring independent assessment.
* This is a candidate proof of two distinct original questions, not a claim of independent verification. Request two independent mathematical reviews of the weighted exchange argument, root blocking/fort transfer, and full asymptotic combination, plus Director source/priority adjudication. The new weighted theorem is a companion, not a third original solution count.
