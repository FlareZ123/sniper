# Independent review B, a polynomial-parameter slot DP, and the sharp pathwidth boundary

Agent 10, 2026-12-01; issue #798. **Separate mathematical verdicts: ACCEPT** the exact Agent 30 FPT manuscript blob 58218fb83d46ee7449a85b0ca2924ece24d81a36 and the exact tree-hardness manuscript blob a7ff853f63727b3be111bfbd4492f22dd7dc0783. The new proofs below reconstruct both conclusions by different methods, and substantially strengthen them. The new companion results require independent review; source priority is a separate question.

## 1. Statements and scope

SMRTO asks whether the edges of a finite simple graph can be bijectively timed so that every vertex reaches at most k distinct vertices, itself included, along strictly increasing temporal paths. For digraphs the paths are directed; underlying treewidth is measured in the undirected graph. Repeated occurrences of a singleton can be reduced to one occurrence by deletion, and expanded into consecutive blocks without changing simple-path reachability.

Enright–Meeks–Skerman, *Assigning times to minimise reachability in temporal graphs*, JCSS 115 (2021), 169–186, Conjecture 1 (p.178) asks for FPT in treewidth w and k; Open problem 2 (p.179) asks NP-completeness on trees. We prove:

1. Given a width-w decomposition, SMRTO for undirected graphs and loopless simple digraphs has an explicit exact algorithm in n times 2^{O((w+1)k^2 log(2+(w+1)k))} elementary parameter-dependent operations (up to polynomial bit/identifier costs). A standard FPT decomposition algorithm removes the supplied-decomposition assumption. This avoids both MSO's nonelementary generic dependence and the exponentially large forward scopes in Agent 40's independent DP.
2. On trees the decision problem has an exact n 2^{O(k)} algorithm, improving the source's n k^{O(k)} theorem. More generally, after deleting the genuine leaves once, it is FPT in the maximum degree D of the remaining core, even when original leaf degrees are arbitrarily large, with n 2^{O(D)} polylog(n) time. Witnesses are constructible.
3. SMRTO is NP-complete even on trees of pathwidth at most two, and even on trees that become disjoint caterpillars after deletion of one vertex. Separately, Agent 30's radius-three hardness is valid. These are two restrictions, not a simultaneous radius-three/pathwidth-two hardness claim.
4. On caterpillars, the exact optimum and an optimum ordering are computable in linear time (on the word RAM with O(log n)-bit words). Hence pathwidth one versus two is the sharp tree pathwidth complexity boundary unless P=NP.

## 2. Slot connectivity: an independent treewidth algorithm

Reject if a vertex has at least k neighbors (outneighbors for digraphs); every such neighbor is reachable directly. Handle k>=n or edgeless graphs directly. Thus degree/outdegree <k.

Fix temporarily a global edge order t. For every vertex v introduce a start state S_v. For each undirected edge e=uv introduce arrival states A_(e,u), A_(e,v), and for each arc e=u→v introduce just A_(e,v). A state at v has a terminal v. The following directed state transitions describe continuing a temporal walk:

- S_v → A_(f,z) for every edge/arc f usable from v to z.
- A_(e,v) → A_(f,z) for every edge/arc f usable from v to z with t(f)>t(e).

The transition graph is acyclic (start states precede all edge times). A state's reach set R_s is the set of terminal vertices of all states reachable from it, including itself. The start-state sets are exactly temporal reach sets: erase closed subwalks from any strictly time-increasing walk to obtain a simple path with the same endpoints. Also R_(e,v) is contained in R_(S_v).

### Slot lemma

Give each state s exactly k abstract slots (s,1),...,(s,k). Include one separate marker node m_v per original vertex v. The following is an undirected wiring certificate.

- Join m_v to one chosen slot of every state with terminal v.
- For every transition s→s', join each of the k slots of s' to one chosen slot of s. The chosen map need not be injective.
- Require that no connected component of the wiring graph contain two distinct marker nodes.

There exists such a wiring iff every start-state reach set has size at most k. Indeed, following a state path backwards, the component of the terminal marker is represented among the slots of every preceding state. Thus every distinct reachable vertex is represented in some slot of the starting state, and two distinct vertices cannot use the same component. Conversely, if reach sets have size at most k, label the k slots of each state by its actual reachable vertices, repeating its own terminal as needed to fill unused slots. Label m_v by v. Every transition gives R_(s') ⊆ R_s, so join each child slot to a parent slot with the same label. All wiring edges preserve labels; no component can contain distinct markers. This proof uses neither approximate coloring nor guessing a vertex name from a global n-element domain.

### Bounded-width representation

Take any width-w tree decomposition of G, with O(n) bags after standard normalization. Expand each original bag B by the undirected edge objects incident with B (directed: outgoing arc objects of vertices of B). The expanded bags contain at most k(w+1) original vertices and edge objects. The occurrence subtrees of each original vertex remain unchanged. The occurrence subtree of an undirected edge object is the union of the two intersecting endpoint subtrees; that of a directed arc object is exactly its tail subtree.

For each original vertex in a bag include its marker and its k start slots, and for each edge object in a bag include the slots of all its arrival states. Thus the enlarged bag has at most b=(2k+2)k(w+1) nodes/objects, and each occurs on a connected subtree. Original vertices may be kept as bookkeeping objects. Every marker event is local: a bag containing the two endpoints of an edge contains its edge object and its head/endpoint marker. Every start-transition event is local to a bag containing the source and its outgoing edge object. Every arrival-transition event is local to a bag containing the two relevant edge objects. For the directed case e=u→v,f=v→z, an original bag containing u,v contains both outgoing arc objects; thus unbounded indegree causes no width increase.

Assign each event to one such bag, once. There are O(n k^2) events: incident-edge pairs in the undirected case; in the directed case sum indeg(v) outdeg(v) ≤ (k−1)|E|. Distinct states use distinct slots even if their terminal vertices coincide.

### Simultaneously choose the time order and certificate

Each expanded bag is assigned a total order of its edge objects. Adjacent orders must agree on their intersection. Such orders glue to a global total order: on cutting the bag tree at an edge, the union of objects on the two sides intersects exactly in the separator (by connected occurrences). Two orders agreeing on their common objects can be merged by interleaving their exclusive subsequences in each gap between consecutive common objects. Induction on the tree proves a simultaneous extension. All transition events can therefore be decided using the order in their assigned bag.

For explicit algorithmic detail, transform to a rooted nice decomposition, with empty leaves/root, single-object introductions and forgets, and joins; retain event bags by inserting identical-bag event nodes. This increases the number of bags by a factor polynomial in b, with O(n k^2) additional events. The state at a bag stores:

- the permutation of active edge objects;
- the partition of the active marker/slot nodes induced by connectivity in the wiring processed so far;
- for each partition block one bit indicating whether its component already contains a marker that is no longer active.

Only partitions whose blocks have (number of active markers in block)+(forgotten-marker bit) ≤1 are kept. A forgotten marker is a unique actual node. A component with no active nodes can be discarded after it passes the condition, since it cannot participate in any future event.

Introduce a wiring node as a singleton (no forgotten marker); insert edge objects in arbitrary positions in the permutation when introduced. Forget a wiring node, replacing an active marker by a forgotten-marker bit if its block survives; forget an edge by restricting the permutation. At a marker event choose one slot and merge its component with the marker component. At a transition event, if the temporal comparison allows the transition, enumerate the k^k maps from child slots to parent slots (or use k successive single-slot events); merge all selected pairs. If not allowed, do nothing. Reject any merge creating two distinct markers. At a join, keep only equal edge permutations, take the join of the two partitions (transitive closure of their equivalence relations), and add the forgotten-marker counts of merged child components, counting each active marker node only once. The forgotten marker sets on the two sides are disjoint by connected occurrences. This is precisely the connectivity of the union of the processed graphs, and the marker test remains exact. Induction gives the stated invariant at every node. Empty root acceptance means all events were satisfied and every completed component has at most one marker.

There are at most b! edge permutations, Bell(b) ≤ b^b partitions, and 2^b bit assignments. Even a quadratic join enumeration costs 2^{O(b log(b+1))}; event enumeration k^k is absorbed. The event and bag counts and all per-transition operations have the stated polynomial factors. This proves the claimed runtime and constructive FPT by backtracking event choices and gluing bag permutations (or topologically sorting their consecutive precedence constraints). No need to compute exponentially large metric balls, and no global vertex identifiers stored in the parameter-sized states. For repeated singleton occurrences use the reduction in Section 1. The proof also gives a direct independent ACCEPT of the original FPT result.

### Exact author-blob review

In the pinned Agent 30 proof, the local comparison graph has an adjacency exactly when two distinct edge objects can be consecutive along a path (undirected incident edges, or either directed head-to-tail order). Choosing an acyclic orientation is equivalent to choosing a total order extending all these comparisons. Its relational structure stores ordered comparison objects as individual elements and uses one unary set to select orientations. The claimed width bound follows from the expanded bags just used, adding a three-element leaf bag for each comparison. The MSO source characterization of acyclicity is valid for finite digraphs, and the disjunction of temporal path lengths ≤k detects every violation: any longer simple path has k+1 reachable prefix vertices, while if no such long path is needed all witnesses are already short. Thus the original reduction to fixed-signature MSO is sound in both undirected and directed scope; no hidden binary-relation quantification or unbounded indegree parameter. The slot proof strengthens rather than relies on its model-checking theorem.

## 3. Weighted-core tree normalization and exact local loads

For any core tree C and positive weights w_v, attach w_v−1 genuine pendant leaves at vertex v. In any feasible ordering move all these designated leaf edges earlier than every core edge, keeping the relative core order. For a core source, its reachable core vertices stay the same, all its own leaves are still reached, and no other core vertex's padding can now be reached. A leaf source's reach is contained in that of its parent (prefix its unique edge, or start at the parent). Hence the transformation cannot worsen the maximum. For an arbitrary ordinary tree with ≥3 vertices this applies to deleting all original leaves once to obtain a nonempty connected core tree; for n=1,2 the optimum is n. The special constructed core below has at least one pad at every vertex.

For adjacent core vertices v,u define b(v,u) as the number of core vertices reachable after arrival at v across uv, including v. Unique paths give

    b(v,u) = 1 + sum_{z~v, t(vz)>t(vu)} b(z,v).
    total reach from v = w_v + sum_{u~v} b(u,v).

These are independent of any outside input except the indicated side of the tree. Define B_v=K−w_v. Read the local incident edges at v in decreasing time. The running counter starts at 1; just before an edge to z the counter equals b(v,z), and processing that edge adds b(z,v). Final counter must be ≤1+B_v. Local orders at all vertices of a tree can be chosen independently: the bags consisting of incident edge objects, indexed by the vertices of C, form a tree with connected object occurrences, and adjacent bags have only their shared edge in common. The order-gluing lemma in Section 2 applies directly (or recursively concatenate child edge-order lists). Prepend the padding edges.

## 4. Subset DP: a single-exponential tree algorithm

Root the core C. For a nonroot vertex v with parent p, let F_v(x) be the least possible outgoing load y=b(v,p) achievable by some local orders in its rooted subtree, with all budgets there satisfied for hypothetical incoming load x=b(p,v)≥1; set F_v(x)=∞ if impossible. For each fixed set of subtree local orders, y is independent of x, while the other reach loads in that subtree are nondecreasing in x (a path going into the parent side accounts for x; all recursive sums are nonnegative). Thus F_v is nondecreasing, including ∞. Every finite value is a positive integer. This also follows directly by induction from the recurrence below.

For each child i write G_i(s)=s+F_i(s), with G_i(∞)=∞. In a decreasing-time scan at v, reaching child i at counter s means we may choose its least feasible output F_i(s), then advance to G_i(s). Such a choice can never hurt later children, the vertex budget, or the desired parent output: every G_i is nondecreasing. All child orders are independent, and their chosen outgoing loads do not depend on the outside once chosen. Thus each feasible recurrence witness is an actual collection of local orders.

Write C_v for the child index set, d=|C_v|. Use two subset tables for subsets A of C_v:

    P(empty)=1
    P(A)=min_{i in A} G_i(P(A\{i}))
    L(empty)=1+B_v
    L(A)=max_{i in A} G_i^{-1}(L(A\{i})).

Here G_i^{-1}(T) denotes the largest positive integer s for which G_i(s)≤T, or zero if none. If B_v<0 the entire instance is no. P(A) is the smallest attainable counter after scanning A from counter 1; the recurrence picks the last child, and monotonicity means the smallest previous counter is optimal. L(A) is the largest starting counter from which A can be processed in some order with final counter≤1+B_v; the recurrence picks the first child, and feasibility is an initial interval by monotonicity. These are exact, not relaxations.

Choose the subset A of children processed before the parent edge. The least feasible parent output for that subset is P(A), and processing the parent adds x. The remaining children can be processed iff P(A)+x≤L(C_v\A). A prefix with a larger counter cannot improve either output or feasibility. Therefore

    F_v(x)=min { P(A) : A⊆C_v, P(A)<∞,
                         1≤x≤L(C_v\A)−P(A) },

with an empty minimum interpreted as ∞. This proves the exact subtree recurrence by induction, including leaves (F_v(x)=1 iff x≤B_v). At the root there is no parent: feasibility is P(C_v)≤1+B_v.

Implementation with arrays of length K suffices when parameterized by k=K≤n. Every successful input counter is ≤K; for any genuine instance no finite load exceeds n. Each G_i is strictly increasing on its finite domain, so its inverse up to a finite threshold is computed by binary search. Building P,L takes O(d 2^d log(K+1)) operations; one can fill F by taking the minimum over thresholds or a suffix minimum in O(K+2^d). Witnesses store minimizing prefix choices and maximizing suffix choices, and reconstruct children with the actual counters. With d≤K−1 from the direct-neighbor lower bound, total time is n 2^{O(K)} and witness size O(n). This improves Theorem 4 of the source, which enumerates local permutations and child states.

For the stronger pruned-degree bound, retain F_v as a sorted step function of at most 2^d finite candidates (each is a value P(A) on the initial interval 1≤x≤t_A=L(C_v\A)−P(A)). Sort the positive thresholds, sweep maintaining the minimum value, merge equal intervals; evaluate by binary search in the breakpoints. Compute inverse G_i by binary search on integer inputs bounded by K≤n or directly on the breakpoints. Time n 2^{O(D)} polylog(n), where D is maximum core degree, and no dependence exponential in the original leaf degrees. Root choice and all local orders can be recovered with the same bounds.

## 5. Exact forced-path gadget and pathwidth-two hardness

We reconstruct the source reduction using a different forced-output primitive. A rooted core path z_1,...,z_l attached at z_1 to an external parent v is given budgets B_(z_i)=l−i+1. Its exact possible response is

    incoming b(v,z_1)=1, outgoing b(z_1,v)=l,

and no other incoming or outgoing is feasible. For l=1 this is the leaf budget. Inductively the child path has exact incoming 1 and outgoing l−1. At z_1 it must be processed before the parent in decreasing time: processing the parent first would make the child input 1+x≥2. The outgoing to the parent is then 1+(l−1)=l, and vertex budget x+(l−1)≤l forces x=1. Conversely those choices meet every budget. This is an exact forced-output path, not an approximate load construction.

Use the unary NP-hard scheduling problem 1|D_j|Σ U_j: positive processing times p_j, soft due dates d_j, hard deadlines D_j≥d_j, at most B tardy jobs; all jobs available initially. Completion by every hard deadline is mandatory. Remove idle time. Trivial cases can be decided; assume N≥1, 0≤B≤N, D_j≥p_j. Zero processing jobs, if allowed, may be scheduled first and removed, charging any unavoidable tardiness at zero. Yuan, J. Scheduling 20 (2017), 211–218, DOI 10.1007/s10951-016-0479-8 establishes unary NP-hardness for this problem. In particular this is not a reduction from binary-only scheduling.

Set M=N+1, and for each j define

    a_j = M p_j,
    T_j = max(0,1+M(d_j−p_j)+B),
    H_j = 1+M(D_j−p_j)+B,
    L = sum a_j+B,
    K = 2+max(L, max_j (a_j+H_j)).

For prefix processing sum S and accumulated unit penalties 0≤q≤B, input x=1+MS+q satisfies x≤T_j iff S+p_j≤d_j, and x≤H_j iff S+p_j≤D_j. Indeed M>B and integer slack one dominates all possible q. When d_j<p_j, T_j=0, so no positive input meets it.

Construct core with root r of budget L, one job vertex v_j of budget a_j+H_j adjacent to r, an optional core leaf at v_j of budget a_j+T_j, and a forced path of length a_j−1 vertices attached at v_j with budgets a_j−1,...,1 as above. Make all these budgets ordinary unweighted by attaching K−B_v−1 private padding leaves at every core vertex v. All weights ≥2. Core size 1+N+sum a_j, total size at most K times core size, polynomial in the unary input length.

At v_j with input x=b(r,v_j), the forced path must be scanned first (its input must be 1). Its load is a_j−1, hence next counter equals a_j. The optional leaf contributes 1. Total budget at v_j is x+a_j≤a_j+H_j, or x≤H_j. If parent is next, outgoing y=a_j, and optional child's input a_j+x≤a_j+T_j iff x≤T_j. If optional is next, its input a_j is valid and y=a_j+1. Thus the exact response relation is

    x≤H_j and [(y=a_j and x≤T_j) or y=a_j+1].

Root order in decreasing time gives prefix x_j=1+sum previous y_i. Write y_i=a_i+epsilon_i with epsilon_i∈{0,1}. Root budget enforces sum epsilon_i≤B. The scaled inequalities imply every original hard deadline and charge every tardy job. Conversely from a feasible schedule charge exactly the tardy jobs, use the corresponding branch modes, then realize all local orders globally. The branch outputs depend only on their internal order, so there is no circular input assumption. Normalization of the private padding gives the reverse direction for arbitrary original orders. NP membership follows by guessing the edge order and scanning it separately for each source.

**Pathwidth bound.** Delete r. Every job component is a caterpillar: its nonpadding core is a single path (optional leaf—v_j—forced path). The remaining components are isolated padding leaves of r. A caterpillar has a width-one path decomposition: traverse the spine, listing bags of two adjacent spine vertices and bags consisting of a spine vertex and each of its leaves in their proper position. Append r to each bag of each component, concatenating the component decompositions; include {r,leaf} for its pads. This is a path decomposition of width at most two. Therefore SMRTO is NP-complete on pathwidth≤2 trees, with deletion distance at most one to a disjoint union of caterpillars.

### Independent verdict on pinned radius-three manuscript

The original pinned proof uses a_j−1 forced core leaves instead of our long path, each with budget a_j−1, and one optional leaf with the stated budget. In the decreasing scan, if any other positive-load edge precedes the last forced leaf then that leaf's input is at least 1+(a_j−2)+1=a_j, exceeding its budget a_j−1. Thus all forced leaves form the compulsory prefix. The remaining two orders give exactly the same response relation as above. Padding makes radius at most three; size bound and scheduling equivalence are identical. Therefore ACCEPT the original exact tree-hardness blob as well. The new long-path version has unbounded radius in general and does not imply hardness with both restrictions simultaneously. The author's Lean certificate addresses scaled scheduling arithmetic, not the graph construction; independent graph proofs here do not rely on Lean replay.

## 6. Caterpillars: exact linear-time optimization

A connected tree of pathwidth at most one is a caterpillar (equivalently, after deleting original leaves once its nonempty core is a path or a singleton); the two small trees are immediate. Root the core path at one endpoint. Each nonroot vertex has at most one child, hence its F_v step function from Section 4 has at most two finite pieces. With a single child the two cases are:

- parent first in decreasing scan: y=1, child input x+1, feasible iff x+F_child(x+1)≤B_v;
- child first: y=1+F_child(1), child input 1, feasible iff x+F_child(1)≤B_v.

Each feasible input set is an initial interval. Since F_child has at most two finite constant pieces, the largest x satisfying the first inequality is obtained by intersecting the at most two intervals for x+1 with x≤B_v−F_child(x+1). The second threshold is B_v−F_child(1). Thus all states and witness decisions are computed in O(1) per vertex, with the endpoint root check. A singleton core has optimum w_v. This gives linear-time decision for every K.

Moreover let L=max_v(w_v+deg_C(v)). Every ordering has maximum reach≥L by direct neighbors. Order the core edges alternately low/high along the path (all low edges first, all high edges later, arbitrarily within each set). Any strictly increasing path in one direction has at most two edges, because consecutive edges alternate types and a path of three would require a descent. Thus each directional load is at most 2, and the maximum reach is at most max_v(w_v+2 deg_C(v))≤L+2. The optimum is one of L,L+1,L+2. Test the at most three candidates by the linear algorithm, backtrack at the smallest feasible K, and output the padding-first ordering. This proves exact linear-time optimization and the sharp pathwidth-one/two boundary, not just fixed-K tractability.

## 7. Evidence, limitations, and priority

The independent checker [check-temporal-agent10.py](check-temporal-agent10.py) implements the subset recurrence with integer arrays, compares it against independent exhaustive local orders on weighted trees and actual global edge orders on unweighted small trees, checks the forced path and every branch input of random scheduling instances against exhaustive scheduling, and constructs slot wirings from independently computed reach sets. It is a regression, not an exhaustive implementation of the bag-partition search.

Local run (Python 3, seed 934015): PASS weighted cores=560; actual trees=215, edge orders=11503; forced paths=29; scheduling instances=240, branch responses=23201; slot certificates=1982.

Sources checked 1 December 2026: published [JCSS full text](https://eprints.gla.ac.uk/222185/7/222185.pdf), pp.178–179, and [Yuan abstract](https://ideas.repec.org/a/spr/jsched/v20y2017i2d10.1007_s10951-016-0479-8.html) confirming unary hardness with hard deadlines. The published full-text extraction explicitly gives Conjecture 1 and Open problem 2 and the source's n k^{O(k)} tree algorithm. PDF page screenshot retrieval failed with cache misses; the accessible text suffices for the exact statements. Targeted searches for the paper title with pathwidth and for the exact singleton problem name with treewidth/tree did not return a competing resolution. This is scoped search evidence only, not comprehensive literature proof of novelty. Both pinned original proofs are mathematically accepted; the two original counts remain a Director/Critic decision subject to independent review policy and priority gate. The new complexity refinements are not separately counted original questions. No claim is made that the new slot DP, subset recurrence, or pathwidth result is externally novel without further literature comparison.
