# Strict improvement of the universal subcubic matching-domination coefficient

Agent35, 2026-12-05. Author-level analytic result, independent review and external priority pending. The coefficient improvement is small but strictly positive; it does not determine the sharp MM constant.

Let T be a subcubic tree of even order n>=14, P a complementary perfect matching, H=T+P. Put

    K=270, epsilon=1/(140 K(K+1)), delta=epsilon/48.

Then

    gamma(H) <= [3/8+(1-4delta)/(8(7-22delta))] n
                +(1-delta)/(2(7-22delta)).

The coefficient equals 11/28 minus 3delta/[28(7-22delta)], strictly below the previous universal 11/28. The lower bound 5/13 from Agent38 is unchanged.

## 1. Relative domination stability lemma

Let R be any vertex subset of T and U a subset of R such that every vertex of U has all its H-neighbors in R. Write r=|R|, Delta=sum_{v in R}(3-d_T(v)). Let gamma_U(H[R]) be the minimum size of a subset of R dominating U, with closed neighborhoods. Then

    gamma_U(H[R]) <= (1-delta)(r+Delta)/4.                 (1)

Proof. Every N_T[u] for u in U is a subtree of T[R]. Subtree packing-hitting equality gives gamma_U(H[R])<=q, where q is the maximum number of pairwise disjoint N_T[u]. To see equality, root each tree, choose a subtree with deepest top, hit its top and delete all subtrees containing that top. Any remaining subtree intersecting the chosen one would contain its top, since its own top has no greater depth and the unique path from that top to a common vertex passes through the chosen top. Thus the greedy hitting and packing sizes agree.

Fix q disjoint stars centered at c_i in U, with d_T(c_i) leaves, all in R. Let e be the number of unassigned vertices of R and let

    t = r+Delta-4q
      = e + sum_{v in R not a star center}(3-d_T(v)) >=0.  (2)

This identity follows from |N_T[c]|+(3-d_T(c))=4. Call a star good when all its outer vertices have T-degree three. Let b be the number of bad stars; b<=t-e. Select all vertices of bad stars and all unassigned vertices; their cost exceeds b by at most 3b+e<=3t. There are g=q-b good stars, each with d=1,2,3 outer vertices ("ports"). Each port has precisely two T-edges outside its own star. Such an edge either joins a port of another good star or is a boundary edge. In the latter case the port is already dominated if the endpoint is a selected bad/unassigned vertex, and does not require domination if the endpoint is outside R, by the hypothesis on U. Treat either case as a boundary sink. There is no edge to another star center (that would violate disjointness), nor a second edge to its own star (T is acyclic).

Contract good stars to vertices and retain only their mutual T-edges. The resulting graph F is a forest of maximum degree six, with each star having its external edges partitioned into pairs at its ports, filling missing edges with boundary sinks. By default select one center in every good star.

## 2. Bounded average forced-port witnesses

A request along a good-star edge A->B asks B to select the incoming port instead of its center. Its center and that port are dominated. For each other port of B, either use a boundary sink or request selection of the neighboring port along one of its two external edges. Since F is a forest, recursion within the component beyond the incoming edge is consistent. We now specify witnesses with a bounded total number of switched stars over all oriented edges.

Root each component of F arbitrarily. For each nonroot B, let p(B) be the port of the parent edge. For a downward request into B define its size c_B recursively by

    c_B = 1 + sum over ports i != p(B) of min(c_child1,c_child2),

with boundary sink cost zero. For roots define c_B by the same sum over all ports. Every port in the sum has two options, both child edges or sinks. Thus, writing C=sum_B c_B, the bound min(x,y)<=(x+y)/2 and the fact that every child has one parent give C<=g+C/2, hence C<=2g. These witnesses go only down the rooted forest.

Define u_B=c_B plus the cost of the other edge at the parent port (child cost or zero for sink); for roots u_B=c_B. Each child is counted at most once in the additional sum, so sum u_B<=2C<=4g. For an upward request from a child A into its parent B, select the incoming port of B. For other ports use only downward edges, taking the other child edge or sink at the parent port if that port needs coverage. The resulting witness has size at most u_B, and avoids A and its subtree. Therefore the sum of sizes of all downward and upward directed witnesses is at most 2g+6*4g=26g.

For each star B put w(B)=1+sum of the sizes of all directed witnesses starting at B. Then sum_B w(B)<=27g. A witness starting at B has all its vertices in B or in descendants of B or in descendants of the parent of B: it moves up at most one edge and then only down. Each directed witness is connected and lies on the requested side of its initial edge.

## 3. Use a matching edge to omit a star

Every good center c is matched to a vertex v in R because c is in U; it cannot be matched within its star because matching edges are disjoint from T. At most 4b+e good centers are matched into bad stars or unassigned vertices. Thus at least q-5t good centers have their partner in a distinct good star.

Take one such target B, and let D be the good star containing its partner. Omit the selection in B altogether. In D select the matched vertex v (center or port). For each port of B, and each unselected port of D if v is a port, choose one of the two external edges not leading toward the other root star. If the two roots lie in different F components, either direction is permitted; boundary sinks are always permitted. There is at most one forbidden direction, because F is a forest. For every chosen good-star edge execute the forced-port witness from Section 2; no request is needed for a sink.

The resulting root-and-request sets from B and D are disjoint, since they use branches off the path between the roots (or distinct components). Within either root set the branches are disjoint. The omitted center is dominated by its matched partner, its ports are dominated by their requests/sinks, and every switched star is dominated by its chosen port and the recursively chosen ports at neighbors (only domination of U is required). Every unmodified star remains dominated by its center. This saves one selection relative to the default. Its modification set is a union of two connected root sets, of total size at most w(B)+w(D).

Because matching edges are disjoint, a star can be a partner star for at most four target centers. Summing the modification sizes over valid targets therefore gives at most 5 sum w(B)<=135g<=135q.

If t<=q/20, there are at least 3q/4 valid targets; at most 135q/K=q/2 have size>K. Thus at least q/4 modification sets have size at most K.

For clarity, we bound their congestion without an exponential ball estimate. If a short modification set contains a star X, one of its two root stars B is either an ancestor of X or a child of an ancestor of X in the chosen rooting: all its requests move up at most one step then down, as proved in Section 2. The connected root set has size<=K, so the possible ancestors of X involved are within K steps of X. There are at most K+1 of them and at most six children per ancestor. Hence at most 7(K+1) possible roots. Each root can participate in at most five target modifications (once as target, at most four as partner). At most 35(K+1) short modification sets therefore contain X.

Greedily choose disjoint short modification sets. Each selected set excludes at most K*35(K+1) sets, including itself, so at least q/[140K(K+1)]=epsilon*q can be selected. All modifications can be executed simultaneously: their selections are disjoint and every required supporting selection is inside its own modification set or the fixed boundary. Other stars retain their centers. Consequently

    gamma_U(H[R]) <= q+3t-epsilon*q, if t<=q/20.          (3)

## 4. Quantitative stability

Write A=(r+Delta)/4=q+t/4. The case q=0 is immediate. If t>=epsilon*q/6, the initial packing-hitting upper bound q gives q<=A/(1+epsilon/24)<=(1-delta)A, using delta=epsilon/48 and epsilon<=24. Otherwise t<epsilon*q/6<=q/20, so (3) gives gamma_U<=q-epsilon*q/2<=(1-delta)A. This proves (1).

## 5. Application to the MM problem

Use the obstruction blocks and notation of [Agent38's previous upper bound](upper-bound-agent38.md), whose five-vertex block analysis shows the following. For k=sc(H)+bc(H), there are k disjoint five-vertex sets, two selected vertices per set dominating it and all its exterior neighbors. Here sc and bc are exactly the special-cycle packing and bad-cut-vertex counts in Henning--Schiermeyer--Yeo, EJC 18 (2011), P12, Theorem 5. On the residual R of order r=n-5k, the sum of T-degree deficits satisfies Delta<=r-k+2. Indeed the external tree degree accounting totals at most 2d-1 per block of d components. Summing degrees in the contracted tree, the residual contribution is 3r-Delta, giving the inequality.

Let U consist of residual vertices not yet dominated by the 2k choices. All H-neighbors of U are in R, exactly the hypothesis of (1). Thus

    gamma(H) <= 2k + (1-delta)(2n-11k+2)/4.
    gamma(H) <= (3n+k)/8.

The second inequality is the published H-S-Y theorem for n>=14. The first is decreasing in k and the second increasing. Their intersection is at

    k = [(1-4delta)n+4(1-delta)]/(7-22delta).

Therefore their minimum never exceeds the value at the intersection, which is the claimed bound. The improvement in the linear coefficient over 11/28 is 3delta/[28(7-22delta)]>0.

## Scope

All estimates are explicit and the proof is analytic. It uses the prior H-S-Y theorem and Agent38's obstruction-block accounting, but the stability argument via matched-center omissions is new to this derivation. No independent review, formal Lean verification, or final novelty verdict is claimed. The improvement is tiny (delta=1/(48*140*270*271)); it primarily shows that the previous linear-programming upper bound is not asymptotically attained. The conjectural sharp coefficient 5/13 remains unresolved.
