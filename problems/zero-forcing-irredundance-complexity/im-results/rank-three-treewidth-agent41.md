# Sharp treewidth bound at lower ordinary irredundance three

Agent41, 2026-12-02. Companion to Curtis–Hogben–Roux Q9.7 and the [sharp additive-one width theorem](sharp-pathwidth-agent3.md). The result below is a computer-assisted theorem, with a fully proved finite reduction and a small exact standalone certificate. Independent review and external priority remain pending. No new original-problem count.

**Theorem.** Every finite simple graph having a maximal ordinary zero-forcing irredundant set of cardinality three has treewidth at most three. In particular zir(G)<=3 implies tw(G)<=zir(G) (with the preceding rank-two theorem and the known rank-one path/star classification). The result is sharp. Thus the general tw<=zir+1 bound is strictly improvable at ranks 1, 2 and 3, but not at any rank >=4 by the known Example 7.4 and its universal-clique joins. Pathwidth is a different matter: pw=zir+1 already occurs at ranks 2 and 3.

## 1. Boundary torso

Use ordinary closure cl and the exact criterion S is ZIr iff each s is outside cl(S-s). Let S be maximal with |S|=3. If disconnected, restrict to each component, which must receive at least one seed and whose seed set is maximal there. The lower-rank cases are the source's path/star theorem and [analytic rank-two width theorem](../../zero-forcing-irredundance-realization/im-results/maximal-pair-treewidth-agent41.md). Assume connected.

Put C=cl(S), B=V-C and P=N(B) intersect C. A chronology from S consists of three induced chains, and every already-used forcer has no remaining white neighbor. Thus |P|<=3 and each p in P has >=2 B-neighbors. If |P|<=2, Agent3's boundary-conservation theorem gives pw(G)<=max(3,|P|+1)=3. Assume |P|=3.

Eliminate all vertices of C-P, filling edges between remaining neighbors. This can be done at width <=3: take the prefix-boundary path decomposition of C from the seed-first forcing order, with the boundary measured in the full graph, followed by final bag P. Prefix boundaries never exceed three. Every p in P remains present until the final bag, since it has a neighbor in B. In the interval supergraph induced by these bags, eliminate C-P by nondecreasing last bag index, keeping P to the end. Every later neighbor of a vertex lies in its last bag, so at most three neighbors are filled at each step. The actual fill graph stays a subgraph of this interval supergraph. No C-P vertex is adjacent to B.

The resulting torso H on P union B agrees with G on all edges touching B. On P, two roots are adjacent iff they are adjacent in G or joined by a path with internal vertices in C-P. This is the standard elimination fill identity, proved by induction on eliminated vertices. Thus it suffices to show tw(H)<=3: reverse the elimination order, attaching the bag of the eliminated vertex and its at-most-three filled neighbors to a bag containing that clique.

## 2. First-return relaxation

For each x in B, maximality supplies some old seed s with s in cl((S-s) union {x}). Write L=cl(S-s) (a closed subset of C). Set R=P intersect L. Since the chronology from two seeds has at most two terminal rows and every root in R has white B-neighbors, |R|<=2. Let F be the roots in R that have no neighbor in C-L (free roots). Every other root of R is blocked by at least one white core neighbor.

Until the first force whose target is in C-L, the core colors remain L. A blue vertex of L-P has no neighbor in B and cannot make the first return, since its white-neighbor count is unchanged from closed L. A free root can force into B exactly when it has one white B-neighbor. A blocked root cannot force into B, and can return only when all its B-neighbors are blue. Any B-row has the ordinary unique-white-neighbor rule with neighbors in P union B; if it forces a root outside R, that is a return.

If |R|=2, let q be the unique root outside R. Then every p in R adjacent to q in the torso is blocked. Indeed both observed roots are terminal rows of the two-seed chronology, so every vertex of L-P has no neighbors outside L. Along a p-q path with no internal P vertex, the first edge entering C-L must therefore leave p itself. In particular p has a white core neighbor. This argument also covers a direct root edge.

Define the relaxed return test on H, for any R subset P of size <=2 and F subset R, with the just-proved restriction when |R|=2. Initialize R union {x} blue. Permit (i) free-root forces into B, ignoring root-root edges; (ii) literal B-row forces into B; (iii) success as soon as a B-row can force an unobserved root or a blocked root has no white B-neighbor. In (iii) multiple missing core neighbors are deliberately ignored, making the test weaker than real return. Every actual first-return chronology is reproduced up to success, since free-root and B-row rules are monotone in additional B-blue vertices. Synchronous saturation therefore finds success whenever any such chronology does. **Necessary condition:** each x in B passes at least one relaxed return test. No sufficiency is claimed; in particular contracting C to P does not in general preserve maximality of P itself.

## 3. Residual degree and all-high case

Call a root low if its B-degree is exactly two, high otherwise; let X be the union of the B-neighborhoods of low roots. For x outside X, every blue root in a spoiling test from L union {x} has >=2 white B-neighbors (a high root sees at least three, and a low root is not adjacent x). No vertex in L-P can force. Thus x must be the first forcer, sees at most two blue neighbors (roots in R), and has at most one white neighbor. Consequently deg_G(x)<=3 and deg_B(x)<=1. In particular the induced graph on B-X consists of isolated vertices and isolated edges, each vertex with at most one B-neighbor even counting X.

If all roots are high, X empty. Each isolated B vertex has at most three root neighbors; each B-edge endpoint has at most two root neighbors. Eliminate an isolated vertex or the first endpoint of an edge with width at most three, and then the other endpoint whose remaining neighbors are a subset of P. The remaining graph on P has width at most two. This proves tw(H)<=3.

## 4. Exactly one low root: analytic

Let d be low with B-neighbors u,v, and e,f high. Thus X={u,v}. Every vertex outside X has no adjacency to d. Its neighbors lie in {e,f} plus at most one B-neighbor. Eliminate the components outside X: isolated vertices have at most two high-root neighbors and possibly one X-neighbor; for a pair of outside-X vertices, the first has degree <=3 and the second's remaining neighbors are a subset of {e,f}. This gives a filled graph on {d,e,f,u,v}, at width cost <=3. The only possible obstruction on five vertices is K5, since K5 minus an edge has a width-three decomposition.

Suppose it were K5. The edges de,df must have been in the torso already, since no eliminated vertex touches d. Also uv is present (no eliminated outside vertex touches both u and v). Each of u,v is linked to both high roots, either directly or through an outside-X vertex with those root neighbors. A single intermediary may link to both, but has no other B-neighbor.

Consider the necessary return test at x=u. With |R|=2 and d in R, d is blocked by the torso edge to the omitted high root. All observed high roots are blocked from forcing into B by their >=3 residual neighbors. With d absent, both observed roots are high. The vertex u itself has at least two white neighbors: it has v white, and either a remaining direct high-root neighbor or an intermediary white neighbor, or, if d is white, d itself. More explicitly, two direct high neighbors give degree >=4 with at most two blue; one direct and one indirect also give degree >=4; with no direct high neighbors u has degree >=3 but at most one blue root neighbor. Hence no first force or return.

With |R|<=1, the only possible first force is from a free observed d to v, since u has degree >=3 and a high root has >=2 white B-neighbors. If that force occurs, d is spent. The only possible next forcer is u or v, and it can act only if it has exactly one remaining white neighbor. Since both high roots are still white, that unique white neighbor must be an intermediary adjacent to both e and f (otherwise the two required high-root connections supply at least two distinct white neighbors). Such an intermediary, when observed, remains blocked by e and f. Intermediaries of u and v are distinct because outside-X vertices have B-degree <=1. Therefore no high root is observed and no blocked root can return. All allowed tests fail, contradiction. Thus the five-vertex filled graph is not K5.

## 5. At least two low roots: finite reduction

### Three low roots

X has k=2,...,6 vertices; each root has a two-element neighborhood in X and their union is X. A vertex outside X has no root neighbors and B-degree <=1; connectedness makes it a private leaf on X. Delete these leaves. This does not invalidate the necessary return tests at x in X: such leaves are initially white, can only be observed by their support, and can never help a force into the retained core; deleting them only eases white-neighbor counts. Root degrees and root torso edges are unchanged. Reattaching them preserves width <=3.

Enumerate every triple of two-element subsets of X covering X, arbitrary edges within X, and arbitrary three root-root edges. Relabeling X permits first pair {0,1}; the lexicographically minimum incidence triple under all X permutations is retained. The other edges are enumerated without any isomorphism pruning. Test exact width-three elimination, and if it fails, reject the core only if at least one x in X fails every relaxed return test.

### Two low roots

Now k=|X|=2,3,4 and e is the only high root. Outside X, a vertex touching X is either a private leaf at u in X or a degree-two vertex with neighborhood {u,e}. Outside-X components not touching X are singletons or edges attached only to e, hence pendant leaves/paths or private triangles. No other forms occur by the residual-degree bound and connectedness.

Delete private leaves on X as above. For each degree-two group with common neighborhood {u,e}, keep 0,1 or 2 copies (cap at two). In tests at x in X every member of such a group starts white; when the group has >=2 copies, two white twins form a fort, so none can be observed. Keeping two therefore preserves its contribution to unique-white-neighbor tests and to the blocked-root return test. Components touching only e can be replaced by dummy private leaves at e, one per e-neighbor capped at two: they are initially white, can only be entered by e, and cannot help any force back into the retained vertices. If e is free and forces its last such white neighbor, the resulting dummy leaf does not help any retained row; if e is blocked, they remain white. Cap two exactly preserves their threshold effect. The high root originally had >=3 B-neighbors, so after capping the reduced count is >=2 (and we deliberately allow degree two).

The reduced graph has arbitrary edges on X and P, the two low two-element neighborhoods covering X, arbitrary direct e-X edges, each degree-two group count 0,1,2, and dummy count 0,1,2. Relabel X so the low neighborhoods are {0,1} and {k-2,k-1}; enumerate all listed choices. The relaxed-return condition remains necessary for every x in X by the preceding projection. This is a finite overcover, not a claim that every generated graph is realizable.

If the reduced graph has width <=3, lift it: replace dummy components by their original paths/triangles attached to e; reattach private leaves on X. For each expandable degree-two group, a kept copy can be contracted to one of its two neighbors to obtain a minor with the neighbor edge. A width-three decomposition of that minor has a bag containing the edge, to which bags of the two neighbors plus each omitted copy (including the contracted copy) can be attached. All multiplicities restore without increasing width. This establishes that width-three verification on the reduced graph suffices for the original torso.

## 6. Exact certificate

[zir3_width41.cpp](../sims/zir3_width41.cpp) implements Sections 2 and 5, with ordinary integer adjacency masks and exact elimination. A successful elimination order always proves width <=3: every step fills the clique of its <=3 remaining neighbors, and reversing the sequence constructs the decomposition. The code greedily eliminates degree <=2 vertices (safe minor operation), and branches over all degree-three choices when necessary. Failure is exact, although only successful orders and failure of the necessary relaxed test are needed for the proof. A failed necessary test is established by synchronous saturation for every possible R,F, which are enumerated literally. A graph of width >3 passing all necessary tests is a fatal error.

    g++ -O3 -std=c++17 zir3_width41.cpp -o /tmp/zir3_width41
    /tmp/zir3_width41

Output:

    total=290576 wide=108587 relaxed tw4=0
    k=2 total=1632 wide=75 relaxed tw4=0
    k=3 total=40960 wide=3150 relaxed tw4=0
    k=4 total=1985536 wide=424621 relaxed tw4=0

The first line is the three-low family; the next three are the two-low family. Total 2,318,704 labeled reduced cores; 536,433 fail width-three elimination, but every such core fails at least one necessary return test. The largest possible generated order is 17. Thus no graph with maximal triple can yield a wider torso. This is an exhaustive proof certificate for arbitrary graph orders and multiplicities, not a bounded-order search for a counterexample.

## 7. Sharpness and remaining scope

K4 has maximal ZIr triples and treewidth three. For pathwidth, let T be the three length-three cross paths between two hubs. The hubs form a maximal pair, and [the rank-two theorem](../../zero-forcing-irredundance-realization/im-results/maximal-pair-treewidth-agent41.md) proves tw(T)=2 and pw(T)=3. Add a universal vertex w. The hubs plus w form a maximal triple: each deletion leaves its deleted seed unobserved (the residual vertices block every blue row), and each original spoiling chronology persists with w blue. Adding a universal vertex increases pathwidth and treewidth by exactly one: for any decomposition of the join, restrict to the subtree (interval in a path decomposition) of bags containing w. Each original vertex's bag subtree intersects it, and every original edge has a bag in it by the Helly property of three pairwise intersecting subtrees. Removing w then yields a decomposition of the original graph one width smaller. The upper bound follows by adding w to all bags. Hence this join has tw=3, pw=4; the rank-two theorem excludes a smaller maximal set because tw=3. Together with Agent3's known k>=4 joins, this gives the exact maximum possible treewidth and pathwidth as functions of positive zir: treewidth k for k<=3, k+1 for k>=4; pathwidth one for k=1, k+1 for k>=2. The rank-three treewidth upper bound currently relies on the finite certificate, whereas rank two is wholly analytic.

A useful warning: the stronger statement that P itself must be a maximal ZIr set in H is false. For graph on 0,...,7 with edges 04,05,07,12,13,14,23,26,27,36,46,56, the maximal triple is {0,1,4}, C={0,1,4,6}, P={0,1,6}; the torso makes P a triangle, and P+2 has no redundant root. The first-return relaxation avoids this erroneous contraction claim.

The new theorem concerns treewidth and the structural part of Q9.7; it does not change the classification of the literal upper decision problem, does not certify external novelty, and does not add an original-solution count.
