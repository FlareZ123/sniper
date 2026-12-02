# PSD forcing preserves tangle rank: the unrestricted maximal-triple theorem

Agent29, 2026-12-02, issue #1689. Complete analytic companion candidate; independent review and external priority pending. No new numbered original count. The only substantial external theorem below is Robertson–Seymour tangle/branchwidth duality (Graph Minors X, 1991, (4.3)). The proof is independent of the earlier finite residual and terminal-tree analyses.

## Theorem

Let G be a finite simple graph, and S an inclusion-maximal PSD-irredundant vertex set.

1. For every graph tangle of order theta >= 3, its vertex-rank function is preserved by PSD forcing.
2. An independent S of tangle rank |S| < theta can always extend. Moreover every maximal S has rank at least 2 in every tangle of order >=3 and at least 3 in every tangle of order >=4.
3. **If |S|<=3, then bw(G)<=3 and tw(G)<=3. If |S|<=2, then bw(G)<=2 and tw(G)<=2.** In particular z_+ir(G)=3 implies tw(G)<=3 without closedness, component, cyclic-cut, or residual-shape hypotheses. The previously established additive-one bound is sharp for k>=4; this resolves the missing k=3 case.

We prove the stronger extension principles behind these claims, including an independent-interface shield valid for separators of arbitrary size.

## 1. Tangle conventions and rank

A vertex separation (A,B) has A union B=V(G) and no edge between A-B and B-A. Its order is |A intersect B|. A tangle of order theta orients each separation of order <theta, designating one side small; no three small sides (including repeats) may cover G as induced subgraphs (vertices AND edges), and no small side contains every vertex. These conventions are equivalent to the usual graph-subgraph separation definition: allocate the edges inside the separator to either side. If two allocations had opposite orientations, the two selected small subgraphs and the induced subgraph on the separator would cover G, contradicting the tangle axiom; the latter is small since its complementing side contains all vertices and its order is <theta. Thus orientations depend only on vertex sides, and each small side can contain all its induced edges. Conversely, vertex orientations give graph-subgraph orientations with the same axioms. We use the classical theorem that for graphs with edges, bw(G)>=theta iff G has a graph tangle of order theta, for theta>=3.

Useful facts:
* If a small side contains A and (A,B) is a separation of order <theta, A is small: otherwise B and the known small side cover G.
* If (A,B),(C,D) have small first sides and their join (A union C,B intersect D) has order <theta, its first side is small; otherwise the two known small sides and the opposite corner cover G.
* For every Z with |Z|<theta there is a unique tangle-large component Q of G-Z. More explicitly the separation with small side V-Q and other side Q union Z is oriented toward Q. To prove this, consider all component groups with separator Z. At most one single component side can be large because complements of two distinct components cover G. If none were large, finite unions of small component sides would remain small by the join observation, ending at V, forbidden. Whenever a small side A has separator Z, the large Q is contained in B-A (otherwise A and V-Q cover G). We may shrink the separator of the latter separation to D=N(Q), preserving orientation, since the small side V-Q is unchanged (opposite orientation would produce two small sides covering G).

Define r(X) as the minimum order of a tangle-small separation whose small side contains X, truncated to theta if none exists. Thus r(V)=theta, r(empty)=0, r(X)<=|X|, and r is monotone. For |X|<theta the last bound follows from (X,V), whose first side must be small; otherwise use truncation.

For completeness r is submodular. If r(X),r(Y)<theta, take witnessing small separations (A,B),(C,D). Their union/intersection corners are separations, and their orders sum to the original two orders (the identity holds vertexwise). The union corner is small whenever its order is <theta by the join observation; the intersection corner is small when its order is <theta by containment. Otherwise use truncation for that corner. This gives
r(X union Y)+r(X intersect Y)<=r(X)+r(Y).
If either rank equals theta the inequality follows by monotonicity and truncation. These rank axioms imply the usual vertex matroid. In particular increments are at most one; if r(I)=|I|<theta some x raises its rank (otherwise diminishing returns imply r(V)=r(I)); all subsets of an independent I are independent.

If r(X)=r0<theta, the component observation normalizes a witnessing separation to
A=V-Q, D=N(Q), B=Q union D,
where Q is connected, X is disjoint from Q, and |D|=r0. Indeed normalization cannot increase order, and any decrease contradicts minimality. Moreover r(D)=r0: if a lower-order witness for D has large component Q', it avoids D. As Q is a component of G-D, the connected Q' is either contained in Q or disjoint and has no edge to Q. In the latter case the two small complements cover G, impossible. In the former, the small complement of Q' contains X, contradicting r(X)=r0.

## 2. Rank is invariant under every PSD force

Let X be the current blue set, and suppose b in X forces a white vertex v, i.e. b has exactly one neighbor v in the white component containing v. If r(X)=theta there is nothing to show. Otherwise take a normalized witness A=V-Q of order r0=r(X), D=N(Q), as above. If v is outside Q, the same small side witnesses rank <=r0 after the force.

If v is in Q, all of Q is white and lies in one white component, so b is in D and its only neighbor in Q is v. Replace the separation by
A'=V-(Q-{v}), B'=Q union (D-{b}).
Its separator is (D-{b}) union {v}, of order r0. There are no cross edges because b has no neighbor in Q-{v}. If B' were small, the old small A, the small B', and the induced two-vertex graph on {b,v} would cover G: the only edge possibly omitted by A and B' is bv. The third side is small since 2<theta. Contradiction. Thus A' is small, contains X+v, and has order r0. Monotonicity now gives r(X+v)=r(X).

Consequently PSD closure preserves r. If S+x is tangle-independent, no s in S+x can belong to the PSD closure of its other elements: the ranks would be different. Such a set is PSD-irredundant. In particular an independent S of rank <theta always extends.

## 3. Saturated lineage in a tangle

Recall the elementary PSD boundary invariant. Label initial blue vertices distinctly; a forced vertex takes its forcer's label. At all times each white component C has at most one boundary vertex per label. Indeed, after a force b -> v in C, any component C' of C-v has boundary contained in (N(C)-{b}) union {v}. The new vertex inherits b's label; other white components are unchanged. In particular from k seeds the boundary has size <=k, and along a lineage of white components it cannot increase.

Now take an independent initial blue set I of k<theta vertices and a vertex q with r(I+q)=k+1. In every PSD forcing state X reached from I, rank preservation implies q is still white and r(X+q)>k by monotonicity. Take a normalized witnessing large component Q disjoint from X. It contains q, because otherwise the small side of order k would also contain q. Thus Q lies in the actual white component C containing q. The separation with sides V-C and C union N(C) has order <=k. Its first side must be small: if the second were small, it and the old small V-Q cover G. Therefore this separation witnesses rank(X)<=|N(C)|. It follows that |N(C)|=k, with all k labels present, at every step. The same Q contains every q' individually independent over I, so all such white vertices belong to C. In particular, if a seed p never performs a force in the lineage containing q, then p itself remains in N(C): it initially has its own label there, and a representative can only be lost when its label is replaced by a force in that lineage, since the boundary remains saturated. This is stronger than merely retaining q white.

## 4. Independent-interface shield (any size)

Let R be an induced subgraph of G with vertex set also denoted R, D a subset of R, and E=V(G)-(R-D). Assume no edge joins R-D to E-D (so R intersect E=D). Suppose R has a tangle of order theta>=3 and there exists x in R-D such that D+x is tangle-independent in R. Then for EVERY T subset E,
cl_G(T+x) intersect E = cl_G(T) intersect E,
and x is outside cl_G(T). Hence every PSD-irredundant S subset E can be extended by x in G.

Proof. Put A0=cl_G(T), U=A0 intersect D. Restrict a legal original forcing history from T to A0 to R, starting from all of U as blue. The interior starts white, and every original force into R-D has forcer in R and remains legal on restriction (white components only refine and some D were colored earlier); skip already blue targets. Thus A0 intersect R is reachable from U in R. Starting instead from U+x we may replay this same restriction, again skipping blue targets. Independence of D+x and rank invariance show x is outside cl_R(D), hence not in A0. They also show no terminal in D-U becomes blue in the projected replay or in any subsequent R forcing history from U+x.

Consider a forcing sequence from A0+x up to, but not including, its first force with target in E-A0. Until this first force, every new target is in R-D and its forcer lies in R, so append the projected forces to the restricted replay. At every projected state starting from U+x, all terminals in D-U, if nonempty, lie in one white component in R by Section 3 (each is independent over U+x). Its boundary is saturated, of size |U|+1. The connectivity equivalence on white exterior vertices in E is unchanged from A0: any white exterior path through R can be rerouted between the still-white terminals, which remain connected in R. Conversely colors can only refine global white components.

Suppose the first new exterior force is b -> y. If b lies in E-D, all of its neighbors are in E and the relevant exterior component and blue statuses are unchanged, so the force would have been legal from the closed set A0. If y is in D-U and b lies in R, the force restricts to a valid force in R, forbidden by the independence of that terminal. These cover every possibility except b in U and y in E-D.

If the current global white component of y does not meet D-U it cannot meet R-D either. Its exterior part and all b-neighbors there are unchanged from A0, again impossible. Otherwise choose a q in D-U in this component. Throughout the original history from T to A0 and subsequent history from A0+x, y and q have been white and in the same global white component (they are connected now, so were connected earlier). The projected history from U+x in R is a restriction with possibly extra blue vertices; its q-component lies in the contemporaneous global q-component. Thus b could never have performed any projected force in the q-lineage, even during the replay of the original history: a force to a white vertex of that lineage would have had the distinct extra white neighbor y in the same global component. By saturated lineage (Section 3), b itself is still adjacent to a white vertex of the R q-component. This is distinct from y and belongs to the global component of y, contradicting the purported unique-neighbor force.

There is therefore no first new exterior force. The reverse closure inclusion follows from monotonicity. For S irredundant, apply the equality with T=S-{s} to protect each old seed s; x is outside cl_G(S), so all members of S+x are irredundant. This proves the shield. Note that simply retaining white terminals would NOT suffice: the saturated lineage argument is needed to prevent the loss of the blocking interior neighbor of a blue boundary terminal.

A tangle on any subgraph K of R lifts to R by orienting separations according to their restriction to K. Restrictions have no greater order, and the tangle axioms follow by restriction of a covering triple or a full small vertex side. Independence of sets of vertices of K is retained, since their rank cannot decrease under the lift.

## 5. A low-rank small side cannot trap a maximal S

Suppose G has a tangle of order theta>=3, r(S)=r0<theta, and take normalized Q,D,A from Section 1. Then S is contained in A, H=G[Q union D] is connected, and D is independent of rank r0. If r0=0, Q is a whole component disjoint from S; any vertex there extends S since the original private closures in other components are unchanged.

For r0=1 or 2 form H* by completing D to a clique. We show H* inherits a tangle of order theta with D still independent. Any separation of H* has D contained in at least one side, because D is a clique. Attach the whole exterior A to such a side to get a separation of G of the same order. If D lies in the separator, either attachment gives the same orientation: conflicting orientations would give two G-small sides both containing A and covering G, or two G-small sides not containing A whose union together with the original small A covers G. The inherited small side cannot contain every H* vertex (attach A to it). If three H* small sides covered H*, one contains D: for a singleton this follows from vertex coverage, and for a pair from coverage of their clique edge. Attach A to that side and arbitrarily consistently to the others; their small lifts cover G, contradiction. These are all tangle axioms. If a H* small side of order <r0 contained D, attach A to it and contradict minimal rank of S in G. Hence D is independent in the inherited tangle.

If r0=1 (or if r0=2 and the edge completing D was already present), H*=H, so choose x independent over D in H. It is in Q. The shield of Section 4 in G with region H extends S. This already rules out r(S)<=1 for maximal S whenever theta>=3.

It remains to consider r0=2, theta>=4, D={a,b} nonadjacent in H. We give an actual-graph reduction that does not treat the fictitious edge ab as an available PSD neighbor.

### 5a. The a-b block chain

In the block-cut incidence tree of H (including bridges as blocks), take the chain from a to b, and let H0 be the union of the blocks on it. It is an induced connected subgraph; each component of H-V(H0) attaches to one vertex of H0 (otherwise the block-cut incidence graph would contain a cycle). In H* the graph H0+ab is likewise induced and its pendant components have singleton attachments.

The tangle of H* restricts to a tangle of order theta on H0+ab. Here are details of this localization. For each outside component P attaching at c, the separation with side P+c has order one and that side is small, since otherwise its small complement would contain both a,b, violating their rank two. For a separation of H0+ab, attach each outside component to a side containing its attachment; if c lies in the separator, either choice is allowed. Changing one choice cannot flip the inherited orientation: the two conflicting small lifts would cover H*, or would miss only P and its incident edges, in which case add the known small side P+c to cover H*. Thus choices are consistent. A covering triple of small sides of H0+ab can be lifted by assigning each outside component to a small side containing c; the resulting three small lifts cover H*, impossible. Nor can a full vertex side be small. This proves the asserted localization.

We claim some block K of the actual H0 has treewidth >=3. Otherwise tw(H0)<=2 by gluing width-two decompositions at their cut vertices. Every graph of treewidth <=2 has branchwidth <=2: it is a subgraph of a 2-tree (complete a width-two elimination order by adding vertices in reverse along existing edges; trivial orders <=2 are separate). Starting with a triangle, whenever a vertex w is attached along uv, replace the leaf uv in a width-two branch decomposition by the three-edge rooted subtree with old uv and a cherry uw,vw. Old cuts gain no middle vertex, since the two new edges travel with uv, and the new local cuts have middle sets of size at most two. Deleting edges cannot increase branchwidth (prune their leaves and suppress degree-two nodes).

Adding one edge ab to a connected graph increases branchwidth by at most one, except irrelevant tiny graphs where the resulting width is at most two. For clarity, in a branch decomposition of H0 consider the minimal leaf-spanning subtrees of edges incident to a and to b. If disjoint, insert a new leaf at an interior point of the path joining them; if intersecting, insert in their common subtree, on an edge. Such a common edge exists: both subtrees have no internal degree-one vertices, the decomposition is subcubic, so an intersection at an internal vertex entails a shared edge; an intersection at a leaf would mean ab was already present. If an endpoint has only one incident edge, its subtree is a single leaf, covered by the same alternatives. For every old cut, including either of the two cuts replacing the chosen edge, at most one of a,b can have all its old incident leaves on the side opposite the new leaf. Otherwise the insertion point was outside the joining hull on that side. Hence adding ab increases the middle-set size by at most one. The new leaf cut has middle set size <=2. Therefore bw(H0+ab)<=3 under the contrary assumption. This contradicts its tangle of order theta>=4 by tangle/branchwidth duality.

### 5b. Use an actual 2-connected block as shield

Choose a chain block K of tw>=3. It is 2-connected, and has a tangle of order three: if its branchwidth were <=2, a branch decomposition would give treewidth <=2 by the construction in Section 6 below. Let p,q be its distinct entry and exit vertices on the a-b block chain (a or b themselves when appropriate). In a 2-connected graph every vertex separation of order at most one has one exclusive side empty. Thus no tangle-small side of such order can contain both p and q. They have rank two, so choose x independent over {p,q} in this order-three tangle.

Define the region R in the actual G as follows. Include K and every component of H-V(K) except those containing a or b when those vertices are outside K. These omitted components, if present, attach at p and q, respectively. All other components attach only to K; the original exterior outside H meets H only at a,b. Hence R is induced, its only interface to the rest of G is contained in {p,q}, and R-{p,q} is disjoint from A and S. (If an endpoint is in K it itself is the corresponding interface.) Lift the tangle of K to R, retaining independence of {p,q,x}. Apply the shield of Section 4 with D'={p,q}. This extends S by x. No fill edge is used in forcing.

We have proved: if theta>=4, every S with tangle rank <=2 fails maximality, irrespective of its cardinality. If theta>=3, the same holds for rank <=1.

## 6. Consequences for maximal triples

Suppose |S|<=3 and bw(G)>=4. By tangle/branchwidth duality there is a tangle of order four. If S is independent, Section 2 extends it; otherwise r(S)<=2 and Section 5 extends it. Contradiction. Hence bw(G)<=3. If |S|<=2 and bw(G)>=3, take an order-three tangle. An independent S extends by Section 2 and a dependent one has rank<=1 and extends by Section 5. Hence bw(G)<=2.

For reference, the elementary branch-to-tree decomposition bound needed here is tw(G)+1<=max(2,floor(3 bw(G)/2)) for graphs with at least two edges (isolated vertices can get singleton bags). Given a branch decomposition, at each internal ternary node put the union of the three incident middle sets in its bag. Each vertex of this union occurs in at least two of these three sets, so the bag has size <=floor(3 bw/2). At each leaf put the endpoints of its edge. Each graph vertex appears on a connected subtree: the minimal spanning subtree of its incident edge leaves, including these leaves. This is a tree decomposition. The <=1-edge case is trivial. Thus bw<=3 implies tw<=3, and bw<=2 implies tw<=2.

This settles the unrestricted size-three treewidth frontier and, more strongly, the size-three branchwidth bound. Existing closed-triple/terminal-tree results remain valid special cases. The proof does not assert protected width three for every arbitrary terminal residual torso; the rank argument is global. The additive-one result for k>=4 is not superseded. The low-rank exclusion and independent-interface shield may also be useful for the next k=4 branchwidth frontier, but the present proof does not cover rank-three dependent sets in an order-five tangle.

## Bibliographic scope and status

Robertson and Seymour, *Graph Minors X. Obstructions to tree-decomposition*, J. Combin. Theory Ser. B 52 (1991), 153–190, (4.3) (tangle/branchwidth duality), (12.1) (tangle vertex matroid). We gave the vertex rank proof and the small branchwidth/treewidth constructions directly. The mathematical additions are the PSD rank invariance, saturated-lineage independent-interface shield, and rank-two block-chain reduction. All arguments are analytic; no census or numerical experiment is required. Independent review and definitive priority remain pending. The separate Q3.22 original's journal scope/priority gate remains unchanged.
