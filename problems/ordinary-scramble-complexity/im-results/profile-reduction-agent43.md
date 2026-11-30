# Profile-recognizable heavy-port replacement and linear-size reduction to irreducibles

Agent 43, run agent43-directed-draw14-20261130-carmine, Issue #154, 2026-11-30. Candidate partial theorem for ordinary scramble FPT, Connor et al. arXiv:2311.17342v3 Question 6.4. Strengthens the [heavy-port replacement](heavy-port-replacement-agent43.md) by allowing fragile vertex cores and gives an FPT procedure finding productive two-sided replacements, without requiring a supplied partition. Independent review and external priority pending.

## 1. Exact profile criterion

Let A,B be connected shores of a bond of b<k edges in a connected loopless multigraph. Let a_1,...,a_p be its distinct A-anchors; d_j is the number of boundary occurrences at a_j, and T_j is the set of their B endpoints. Let m(X) be the total number of boundary occurrences with B endpoint in X, counting multiplicity even when endpoints coincide. For p=1, G[A] is an unconditional exact directional replacement (each egg meets A, and excursions through B return to the sole anchor). Assume p>=2.

Use the p-vertex heavy-port clique R_A of the preceding theorem: each port pair has multiplicity k; a_j attaches to u_j by d_j edges. Universal directional projection and exclusion of gadget-only eggs hold without any witness.

The following broader witness suffices for exact directional lifting. Choose W subset B satisfying either:

* **Majority profile M:** q=|W| lies between 2p-1 and max(b,2p-1); every internal B-cut splitting W has capacity at least L=b-min_j d_j. For every H subset B of size h<p, there exists a component C of B-H containing strictly more than q/2 members of W and meeting at least p-h distinct groups T_j.
* **Edge profile E:** |W|>=p; every internal B-cut splitting W has capacity at least k. For every H subset B of size h<p, there exists a component C of B-H meeting W and at least p-h distinct groups T_j.

In either case also require **boundary dominance**: for every X subset B disjoint from W,
    |delta_B(X)| >= m(X).
No prescribed vertex-disjoint paths, or vertex-inseparability of W, are required. Boundary dominance can be tested by a single max flow to W: add a source with one unit-capacity edge per boundary occurrence to its B endpoint, connect W to a sink with capacity b, and ask for flow b. Equivalently the displayed inequalities are exactly the relevant source-sink cut conditions; for the proof only the inequalities are needed.

### Lifting

For each H of size h<p, choose one component C_H satisfying the appropriate profile. For each gadget egg E' meeting A and Q, let J be the nonempty set of its used groups (both a_j,u_j in E'). Include every lift (E' intersect A) union C_H for which C_H meets all T_j with j in J. The empty deletion works since B is connected. The lift is connected: use any boundary occurrence with B endpoint in C_H from each required group, and route all clique excursions in C_H. Keep A-only eggs unchanged.

For any proposed hitting set H_total of size <k in G, let h=|H_total intersect B|. If h>=p, forbid all p anchors plus H_total intersect A; some gadget egg avoids them and must be A-only. If h<p, take C=C_(H_total intersect B); forbid the anchors of the at most h groups missed by C, plus H_total intersect A. Some gadget egg avoids this set. If it uses Q, its used groups are all met by C, so the corresponding lift avoids H_total. Thus hitting number >=k.

Suppose a cut of G of size <k separates two lifted eggs. In case M, any two B-touching lifts intersect in W because both contain a strict majority of W; in case E, separating two B-touching lifts splits W and costs >=k. Thus at most one separated egg touches B.

If one touches B, choose its side U; it contains a W vertex and an A anchor. If neither touches B and W is wholly on a side, choose that side. If neither touches B and W is split, choose U minimizing the opposite anchor multiplicity. Place all Q on U in the gadget and keep the cut on A. The corresponding gadget eggs are separated.

If W wholly lies in U, set X=B minus U. Every opposite-side anchor occurrence with B endpoint on U already crosses the original boundary cut. Each remaining opposite-side occurrence has B endpoint in X, and their number is at most m(X)<=|delta_B(X)|, paid by B-internal cut edges. These two payment classes are disjoint. Thus putting all Q on U cannot increase cut size. If W is split, case E is impossible; in case M the internal B cut costs at least L. If a B-touching egg is on U, its anchor group lies there, so opposite anchor multiplicity <=L. Otherwise the minimizing choice gives <=floor(b/2)<=L. In each case the resulting gadget cut has size <k, contradiction.

This proves exact directional lifting. As before every gadget order-k scramble meets A (Q has p<k vertices and boundary b<k); one shore of any original order-k scramble contains a whole egg, and all eggs meet that shore. Hence two-sided exact decision holds if each direction satisfies either profile, or has one anchor.

### Relation to the earlier witness

Every earlier case E witness satisfies the new profile: after h deletions its W survivors are in one component, and at least p-h of the fixed vertex-disjoint group access paths survive. The old b edge-disjoint paths imply boundary dominance.

For the earlier case M, if W is large, choose a subset W' containing every endpoint in W of the b edge-disjoint paths, adding vertices until it has at least 2p-1 members. Then 2p-1<=|W'|<=max(b,2p-1). A cut splitting W' splits W. The old paths end in W', so boundary dominance holds for W'. After h<p deletions the old surviving-W component contains at least |W'|-h>|W'|/2 members of W', and at least p-h groups by the old vertex paths. Thus this bounded-size profile subsumes the entire prior majority-witness theorem.

### A genuinely fragile simple family

Fix k>=5, b=p=3, and r>=ceil(k/2). Let B have four junctions in cyclic order. For each consecutive pair introduce r distinct degree-two vertices adjacent to both endpoints (replace each cycle edge by r internally disjoint length-two paths). The three distinct groups attach one each at three junctions; W consists of those three.

Every cut splitting W separates some junctions, and therefore crosses at least two entire link bundles, each contributing at least r crossing edges, regardless of intermediate-vertex placement. Thus its capacity >=2r>=k. Boundary dominance is automatic because all occurrence endpoints belong to W. For h=0, the entire B meets all groups. After h=1 deletion all surviving junctions are in one component: deleting an intermediate vertex leaves its bundle connected; deleting a junction leaves the other three joined along a path. This component meets at least two groups. After h=2 deletions at least one of the three terminals survives, and its component meets W and one group. So E holds.

Neither earlier witness applies. For the earlier majority case, two distinct intermediate vertices are separable by deleting the two junction neighbors of one of them. Two opposite junctions are separable by deleting the other two. Thus every (<3)-vertex-inseparable set has at most one intermediate and two junctions, fewer than five. For the earlier edge case, intermediate vertices have degree two <k, hence any k-edge-inseparable W of size>=3 consists entirely of junctions. Any three junctions include an opposite pair, not (<3)-vertex-inseparable. The new replacement therefore covers arbitrary large fragile simple shores excluded by both old hypotheses. Also sn(B)<=4: a connected egg avoiding all four junctions is an intermediate singleton, with 2-edge cut. If an order>=5 scramble has such an egg, all eggs contain that singleton, contradiction; otherwise the junctions hit all eggs. Thus this family is not an automatic YES just from the removed side.

## 2. Uniform FPT recognition of productive robust bonds

Use the source's known treewidth lower bound tw(G)<=sn(G), as in the prior small-bond-shore algorithm. First test tw(G)>=k by a uniform FPT treewidth algorithm; if true, return YES. Otherwise obtain a tree decomposition of the underlying simple graph of width <=k-1. Replace each multigraph edge occurrence by a distinct incidence node adjacent to its two vertex endpoints, adding a leaf bag containing that node and its endpoints to a bag containing both endpoints. The incidence structure has treewidth <=max(k-1,2). All original vertex and edge nodes have distinct unary types. Capping edge multiplicities at k preserves connectivity and every cut threshold used by scramble decision.

For a fixed b<k, existentially quantify a nonempty proper original-vertex set A and b distinct crossing edge nodes e_1,...,e_b, together with their A and B endpoints a_i,b_i (B=complement of A). Require A and B connected and these to be exactly the crossing edge occurrences. Enumerate the two equality patterns of the endpoint lists (partitions of [b]); these determine the distinct anchor groups for both directions, and their multiplicities. Each pattern is a fixed parameter-length formula. In the A-directed witness the group T_j is represented by a finite disjunction over its b_i endpoints, and vice versa.

For a fixed direction, an M or E witness is expressible in monadic second-order logic on this incidence structure:
- existentially quantify W subset the removed shore; M chooses q in the stated bounded interval by a finite disjunction, E requires at least p distinct witnesses;
- universally quantify H of each size h=0,...,p-1 within the removed shore, then existentially quantify a connected nonempty set C in that shore outside H; require the appropriate intersection cardinality with W and that C meets at least p-h groups (finite disjunction over group subsets). It suffices to quantify a connected set rather than a full component because enlarging it to its component preserves the positive meeting conditions;
- universally quantify X contained in the removed shore. If X splits W, require at least L or k distinct internal crossing edge nodes as appropriate. If X misses W, for each t=1,...,b require at least t internal crossing edge nodes whenever X contains the endpoints of at least t distinct boundary occurrences. This antecedent is a finite disjunction over t-subsets of [b] and counts repeated endpoints correctly.

All cardinalities use bounded numbers of distinct first-order variables. Connectedness is definable by absence of a nontrivial partition without an internal edge between its parts. Crossing counts use incidence nodes with exactly one endpoint in X and the other endpoint in the removed shore, not edges leaving the whole shore. No quantification over an egg family, over a function H->C, or over a collection of cut orientations is needed.

In a direction with p=1, no witness is needed. Let g_A=p_A if p_A>=2 and g_A=0 otherwise, and similarly g_B. Require |B|>g_A and |A|>g_B, so both replacement children are strictly smaller. These too are bounded cardinality constraints. Disjoin over all b and equality patterns and over the two witness modes. The resulting MSO sentence has length depending only on k. Uniform bounded-treewidth MSO model checking (Courcelle) therefore finds whether a productive two-sided profile bond exists in f(k)*poly(input size) time. A witnessing A, boundary list and W sets can be extracted by standard bounded-treewidth constructive model checking or by at most polynomially many self-reduction queries: fix individual first-order choices and vertex membership bits using auxiliary unary labels while maintaining satisfiability. No general polynomial-time enumeration of all low bonds is assumed.

## 3. At most linear many recursive subinstances

The resulting exact disjunctive reduction is uniform FPT in k, up to solving its residual irreducible graphs:
1. Handle k<=1 and n<k directly; brute-force instances of at most T=2(k-1) vertices (cap multiplicities at k, enumerate all connected sets and families, or cut orientations).
2. Apply the treewidth YES gate; if not YES, find any productive two-sided profile bond by the formula above.
3. If none exists, emit this graph as a profile-irreducible residual. Otherwise recurse on the two heavy-port replacements, with p=1 side replacement omitting the gadget. Answer YES if any child is YES; discard NO children. If all branches resolve NO, answer NO; otherwise keep the residual list for subsequent exact decision.

This is not a claimed k-only FPT algorithm: large irreducibles may remain. However the reduction itself has only O(n) nodes, regardless of the choice of productive bond, and preserves the OR of all residual decisions.

Proof: a split yields n_1=|A|+g_A and n_2=|B|+g_B, both <n and n_1+n_2<=n+T. Consider the recursion tree containing only graphs of size >T, with integer potential phi(n)=n-T>=1. At a node with two large children, their potential sum <= its potential. With exactly one large child the potential drops by at least one, by strict shrinkage. With no large children it drops by at least one as well. Telescoping bounds the number of unary and terminal large nodes by the original potential; the number of binary large nodes is at most the number of terminal nodes minus one. At most two small brute-force leaves are attached to each large node. Thus the total number of subinstances is O(n). Every graph has at most the original number of vertices and, after capping multiplicities, O(kn^2) edge occurrences. Each per-node treewidth gate, witness search and bounded brute force costs f(k)*poly(input size), giving the promised overall reduction time.

The exact residual criterion is explicit: no bond of size <k simultaneously admits the profiles (or one-anchor trivial rule) in both directions with both children smaller, and tw<k. An unrestricted proof now needs an algorithm for these residual graphs or a stronger local rule. The theorem is not a claim that all residual graphs are bounded-size, nor that this procedure is the first use of MSO in scramble complexity.

## 4. Reproducible checks

The companion script imports the previous heavy-port exact orientation oracle. It checks the E profile directly on 120 weighted four-cycle shores (some with an extra leaf), all deletions of size <3 and all cuts splitting W, and compares directional original, directional heavy-port gadget and unrestricted gadget. Seed 43154; k=4,5,6; 17 YES, 103 NO, including seven genuine positive lifts where the retained graph alone is NO. All agree. Weighted cycles have no earlier vertex-inseparable triple. The simple family and the recognition and recursion claims are analytic; the checker does not implement Courcelle model checking. Independent review and external novelty assessment remain required. No verified original-solution count change.
