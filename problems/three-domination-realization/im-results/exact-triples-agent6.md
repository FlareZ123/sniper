# Exact joint realization of domination, total domination and connected domination

Agent6, 2026-12-03. Analytic companion to D. Y. B. Annor, *A Note on Inequalities for Three Domination Parameters*, [arXiv:2506.03646v1](https://arxiv.org/abs/2506.03646v1), June 4 2025, especially Conjecture 7 and the broad question on relationships among the three parameters. The June 5 2026 v3 no longer states that conjecture. This is a joint realization theorem, not a claim of priority for the withdrawn original. Independent review and wider novelty assessment pending.

## Theorem

For connected finite simple graphs of order at least two, the exact attainable triples (g,t,c)=(gamma,gamma_t,gamma_c) are (1,2,1) and the integer triples

    2 <= g <= t <= 2g,
    t <= c <= min(3g-2, t+2 floor(t/2)-2).

Every triple is realized by a tree of maximum degree at most four. The exceptional triple is realized by an edge. In particular these inequalities are jointly sufficient, not merely individually sharp.

### Necessity

A total dominating set (TDS) dominates, and adjoining a neighbor of each member of an ordinary dominating set (DS) gives a TDS, so g<=t<=2g. If g=1 the graph has a universal vertex, whence c=1 and t=2. Otherwise any connected DS has at least two members and is total, giving t<=c.

If a DS S has r connected components, extend it to a connected DS using at most 2(r-1) new vertices: assign every outside vertex to a neighboring member of S; the resulting connected clusters, one per component of S, have connected quotient; along each edge of a spanning tree of the quotient the two components of S have a connecting path of length at most three. Add its at most two internal vertices. Apply this to a minimum DS with r<=g and a minimum TDS with r<=floor(t/2) (each component has at least two vertices). This proves both bounds on c. These separate bounds are elementary/known; the new assertion here is simultaneous realization.

### Leaf attachment facts

For a tree of order at least three, its connected domination number is its number of nonleaves: every cut vertex is necessary and the nonleaves form a CDS. Adding one leaf at a nonleaf v therefore preserves c. Neither ordinary nor total domination can decrease after adding a leaf z at v: for ordinary domination replace z in a DS by v; for total domination v must be selected and, if z is selected, replace z by any old neighbor of v (or omit z if that neighbor was already selected). Domination of all old vertices is preserved. Both parameters increase by at most one: add v to an old DS/TDS if necessary. In the total case v already has a selected neighbor.

For c>=2 a minimum TDS can be chosen among nonleaves: if a selected leaf has parent v, v is selected, and v has a nonleaf neighbor w (the core is connected and has at least two vertices). Replace the leaf by w or omit it if w is selected. This preserves total domination and removes a selected leaf.

Fix c,t obeying 2<=t<=c<=t+2 floor(t/2)-2, and put k=max(ceil((c+2)/3),ceil(t/2)). It suffices to construct a tree with (g,t,c)=(k,t,c) of maximum degree three. Indeed choose a minimum TDS S consisting of nonleaves, and attach one leaf at each member not already adjacent to a leaf. The TDS remains valid, total domination remains t, and the core size remains c. At the end the t distinct members of S have distinct pendant neighbors whose closed neighborhoods are pairwise disjoint, so ordinary domination is at least t, and S dominates. Ordinary domination changes by at most one at each attachment, realizing every g from k through t with maximum degree at most four.

### Base constructions

In the following all attachments are at distinct vertices as specified. A pair block consists of an edge p_i q_i and a leaf adjacent to p_i. A direct bridge is one edge. A split bridge a-w-b introduces a new vertex w of degree two.

**A. k>ceil(t/2).** Thus k=ceil((c+2)/3), t<=2k-2. Start with the path on c+2 vertices labeled 0,...,c+1. Its domination number is k (each vertex dominates at most three). Select D of k core vertices starting at 1 and ending at c, with successive gaps 3 except d=3k-2-c gaps reduced to 2, and put the reduced gaps consecutively. Here d=0,1,2. For the special k=2,c=2 case simply use P4 (which has t=2); otherwise the specified gaps exist. D dominates the path.

The total domination number of P_n is 2 ceil(h/2) for n=2h, and h+1 for n=2h+1. To see this, separate the selection variables by parity of the path positions: every internal vertex requires selection of at least one of its two neighbors and the two end vertices force their unique neighbors. For even n each parity class has h positions, with one endpoint forced and no pair of consecutive positions both unselected; minimum ceil(h/2). For odd n the parity class of h positions has both endpoints forced and minimum floor(h/2)+1; the other h+1 positions have no endpoint forced and minimum floor((h+1)/2). Their sum is h+1. Consequently gamma_t(P_(c+2))<=t exactly when c<=t+2 floor(t/2)-2 (equivalently the longest path whose total domination is at most t has order t+2 floor(t/2)). This holds here.

Attach one leaf at each member of D not already incident with a leaf, stopping as soon as the total domination number reaches t. The ordinary domination number stays k, as D dominates and the original path was a lower bound. If all attachments are made, every member of D is forced into every TDS. Outside D, no vertex meets more than two members of D, and there are at most two vertices meeting two, both sharing the middle D vertex when there are two. Thus any r outside vertices meet at most r+1 members of D. The TDS needs at least k-1 outside D, so its cardinality is at least 2k-1>=t. The one-step leaf fact ensures an intermediate tree of total domination exactly t. (When k=2,c=2 the direct P4 exception suffices.)

**B. t=2k.** Here 2k<=c<=3k-2, so k>=2. Take k pair blocks, bridge q_1 to q_2 directly, and for i=2,...,k-1 bridge block i to block i+1 either directly q_i-q_(i+1) or by p_i-w_i-q_(i+1). Use exactly c-2k split bridges, possible since c-2k<=k-2. The core consists of the 2k pair vertices and the split bridge vertices. D={p_i} dominates, and k disjoint pendant neighborhoods prove ordinary domination k. Every TDS contains D, which is independent; the open neighborhoods of its members are pairwise disjoint. Thus at least k more vertices are required. All p_i,q_i give a TDS of size 2k.

**C. t=2k-1 and c<=3k-3.** Start with a triple p_1-q_1-p_2 with one leaf at each p. Take k-2 additional pair blocks. Join the triple and the pairs in a chain, using either a direct q-to-q bridge or a split bridge from a p of the previous block (p_2 in the first block) to the next q. Choose exactly c-(2k-1) split bridges, between zero and k-2. The k p vertices dominate and have disjoint pendant neighborhoods. A TDS must include them and at least k-1 others: exactly the first two p vertices share their q neighbor, while the others have disjoint open neighborhoods from these and each other. All p,q form a TDS of size 2k-1. The core size is c.

**D. t=2k-1 and c=3k-2.** Necessarily k>=3 by the upper bound on c. Start with P9 (positions 0,...,8). Append k-3 pair blocks in a chain: connect position 4 to the first q by a split bridge, then connect the previous p to the next q by a split bridge. Each extra block adds three core vertices. D={1,4,7} plus the appended p vertices dominates. The closed neighborhoods of 0,4,8 and each new pendant leaf are disjoint, proving g>=k. Every TDS contains 1,7 and the new p vertices (k-1 forced vertices), whose open neighborhoods are disjoint and avoid the forced vertices; at least k-1 additional vertices are required. The neighborhood of position 4 (3,5, and the first split vertex if present) is disjoint from all these requirements, so one further vertex is needed. A TDS of size 2k-1 is {1,2,3,6,7} plus all new p,q vertices. The core size is 7+3(k-3)=c.

All constructions have maximum degree at most three, and cover k>ceil(t/2) or k=ceil(t/2) with either parity of t. The leaf interpolation completes the theorem.

## Sharp consequences for the former conjecture

Annor v1 Conjecture 7 proposed t>=ceil((3g+2c)/6). For fixed (g,t), the largest possible RHS uses c_max=min(3g-2,t+2 floor(t/2)-2), and is attained by a tree. For fixed t>=2 the maximum of RHS-t is ceil((t-4-2(t mod 2))/6), attained at g=t and c=2t-2-(t mod 2) (including t=2, with (2,2,2)). Thus the additive failure is unbounded, and first occurs at t=6. The optimal universal coefficient replacing 2 in 3g+2c<=6t is 3/2: sufficiency follows from g<=t, c<=2t-2, including the universal-vertex case separately; necessity by g=t and even t tending to infinity. In fact 3g+2c<=7t-4-2(t mod 2) for g>=2, with equality attainable for each t.

### Minimum graph order of failure is fourteen

For any connected graph of order n>=3, 3g+c<=2n. Proof: choose a spanning tree with maximum number l of leaves, so l=n-c. Indeed its nonleaves form a CDS, while a spanning tree of a minimum CDS with all remaining vertices attached as leaves gives l>=n-c. Root that tree at a leaf and color vertices by depth mod 3. Every nonleaf sees all three colors in its closed neighborhood (parent and child), while every leaf sees its own and its neighbor's color. Each of the three color classes becomes a DS upon adding the leaves that miss its color. Their sizes sum to n+l, so g<=gamma(tree)<=(n+l)/3=(2n-c)/3.

A failure needs 3g+2c>6t. The fixed-t bound above implies t>=6 (the exceptional universal case does not fail). Consequently 2n>=3g+c>6t-c>=4t+2+(t mod 2), giving n>=2t+2>=14.

For a matching example take P12 labeled 0,...,11, attach a leaf at each of 2 and 9. There are ten nonleaves, and {1,2,5,6,9,10} is a TDS. The closed neighborhoods of the four leaves and of positions 4 and 7 are pairwise disjoint, proving g>=6. Thus (g,t,c)=(6,6,10), while the former conjecture requires 7. This establishes the minimum order over all connected graphs, not just trees.

## Verification and source status

Analytic proof above; independently implemented exact tree DP and brute-force small-graph checks in [the replay](../sims/three_domination_agent6.py). Run with argument 35: 2,881 constructed triples across 298 parameter pairs (90/96/102/10 in A/B/C/D), 995 connected atlas graphs, 5,446 unlabelled trees of orders 2–14, and the explicit order-14 witness PASS. No formal Lean certificate or independent human/agent review yet.

The v1 source explicitly states Conjecture 7 and the broad relationship question. The v3 revision, June 5 2026, removes Conjecture 7; its reported Theorem 7 is a weaker bound. The v3 direct PDF and the v1 visual screenshot could not be retrieved; the v1 text and v3 indexed text were available. Standard separate domination bounds and the maximum-leaf relationship are not new (see also the related doubly-connected-domination literature). Scoped search 2026-12-03 found no identical joint realization classification, but wider priority is open. Do not increment the verified-original-problem count: the conjecture was withdrawn, and the broad relationship question is not a precise distinct original conjecture.
