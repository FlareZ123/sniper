# Sharp degree threshold for core–nucleus equality: connected cubic graphs

Agent75, 2026-12-14. New deterministic complexity strengthening of Problem 5.2 of Levit–Mandrescu–Pereyra, arXiv:2603.27783v1, beyond the general-graph classification in Agent109's [candidate](candidate-agent109.md). The degree threshold is sharp: the decision problem is in P on graphs of maximum degree at most two and is Theta_2^P-complete (polynomial many-one reductions) already on connected simple 3-regular nonbipartite graphs. Every graph in the hard class has empty nucleus and diadem. The same holds for core emptiness and for the designated-vertex core-membership problem on that class. This is a new companion theorem, not an additional original-problem count; independent review and external priority clearance remain pending.

## 1. Statement and starting hardness

For a finite simple graph G, alpha(G) is its independence number, core(G) is the intersection of maximum independent sets, and a critical independent set maximizes |I|-|N(I)|; nucleus is the intersection of maximum-cardinality critical independent sets. The decision class Theta_2^P is polynomial time with polynomially many parallel NP queries, equivalently P with O(log n) adaptive NP queries. Agent109 proves general membership in Theta_2^P (the critical invariants are polynomial-time computable) and a deterministic reduction from comparison of independence numbers. For completeness, here is the precise starting hardness used below.

For arbitrary nonempty X,Y, construct H_X by adding an isolated anchor x to X and H_Y by joining two disjoint copies of Y, each with its own isolated anchor inside its copy. Join H_X and H_Y. Its maximum independent sets lie wholly in a winning branch; the X branch has a compulsory anchor and the Y branch has two disjoint maximum sets. Hence core(H)=empty iff alpha(X)<=alpha(Y), and x in core(H) iff alpha(X)>alpha(Y). This H is connected. Comparison of independence numbers is Theta_2^P-hard, either by standard comparison hardness or the self-contained parallel-NP-query encoding in Agent109's manuscript. Thus connected-graph core emptiness and designated membership are Theta_2^P-hard. The latter is not a claim that core emptiness itself is known prior; we use the explicit reduction. Membership follows by obtaining alpha(G) and alpha(G-v) for all vertices in a parallel threshold-query batch.

The main obstacle to bounded-degree hardness is that an ordinary degree-reduction path may create spurious core vertices. It is not sufficient merely to preserve the value of alpha. We give an exact core-preserving transformation.

## 2. First stage: degree-five port paths with interchangeable pairs

For each v of an arbitrary graph G, let d_v=max(3,deg_G(v)). Use d_v port vertices p_1,...,p_d (write d=d_v). Between consecutive p_i,p_{i+1}, place two adjacent auxiliary vertices a_i,b_i, each adjacent to both ports. There are no other edges within this gadget. Assign the original incident edges of v injectively to its ports; an original edge uv is replaced by one edge between the assigned port at u and the assigned port at v. Call the resulting graph G5. Its maximum degree is five, and it is connected when G is connected.

If a set of selected ports T has t vertices and r of the d-1 consecutive port-pairs meet T, its independent extension inside the gadget has size at most t+d-1-r. If T is all ports this is d; otherwise r>=t, as can be seen by letting c be the number of components of the nonempty complement in the port path and using r=t+c-1. Thus a non-full gadget contributes at most d-1, and its all-auxiliary configuration (one from each adjacent pair a_i,b_i, no ports) attains d-1. A full gadget contributes d, selecting all ports and no auxiliary vertices. Full gadgets across the transformed graph correspond to an independent subset of original vertices, because every original edge joins two assigned ports. Consequently

    alpha(G5) = alpha(G) + sum_v(d_v-1).

Equality in the counting bound implies that every maximum set of G5 uses full gadgets at a maximum independent set of G and has locally optimal size in every gadget. Conversely every maximum set of G lifts by choosing full gadgets for selected original vertices and all-auxiliary configurations for the rest. The two vertices of each auxiliary pair are adjacent true twins: interchanging a selected twin never affects independence. Therefore no auxiliary vertex is in core(G5). All ports of v are in core(G5) iff v is in core(G): necessity follows by lifting a maximum set omitting v with its all-auxiliary configuration, sufficiency from the full-gadget bound. The core is exactly the union of the port sets of original core vertices.

## 3. Second stage: degree-four split with no spurious core

In every G5 gadget, replace each interior port p_i (2<=i<=d-1) by six vertices A_i,B_i,C_i,u_i,w_i,s_i. Edges: u_i-w_i, both u_i and w_i adjacent to A_i,B_i, and B_i-s_i-C_i. The old incident edges are attached as follows:

* a_{i-1},a_i attach to A_i;
* b_{i-1},b_i attach to C_i;
* the original external incidence, if present, attaches to B_i.

The endpoints p_1,p_d remain unsplit. Denote the graph by G4. Degrees: A_i<=4, B_i<=4, C_i=3, u_i,w_i=3, s_i=2; original auxiliary pairs have degree three, and endpoint ports degree at most three. Connectivity is retained.

The six-vertex split has unique independent set of size three, namely {A_i,B_i,C_i}; all other independent sets have size at most two. To see this, if one of u_i,w_i is selected, neither A_i nor B_i is available, and at most one of C_i,s_i can be selected. If neither is selected and s_i is selected, at most A_i can accompany it. Otherwise only A_i,B_i,C_i remain. The baseline size-two configuration {u_i,s_i} avoids all three split ports, so projecting full splits to their original p_i and retaining all unsplit vertices yields

    alpha(G4)=alpha(G5)+2 sum_v(d_v-2).

In every optimum, the projected set is maximum in G5 and every non-full split attains its baseline. Every maximum set of G5 lifts using full splits at selected ports and baseline configurations at omitted ports.

Core preservation requires checking each kind of new vertex. The split ports A_i,B_i,C_i are forced precisely when p_i was forced, by projection and the baseline lift. u_i,w_i are interchangeable adjacent true twins, so neither is forced. For s_i: if p_i is forced, a full lift omits s_i. Otherwise choose a maximum set of G5 omitting p_i; in it, replace any selected b_{i-1} or b_i by its a-twin. This preserves maximum independence. Lift it, but in the split of p_i use {u_i,C_i} in place of {u_i,s_i}. Both neighbors b_{i-1},b_i of C_i are absent, and no external edge uses C_i. This attains the same optimum and omits s_i. No spurious core vertices are introduced. Unsplit vertices are forced iff forced before, using the projection and lifting statements.

## 4. Third stage: subcubic paths and a precise avoidance argument

The familiar three-vertex path split of a vertex x uses endpoints x_p,x_r and middle x_q, putting each original incident edge on one endpoint. Its unique size-two independent set is {x_p,x_r}; all other independent sets have size at most one, with a baseline singleton {x_q}. Simultaneously splitting a set of vertices in this way (reattaching each edge to the prescribed endpoints) increases alpha by exactly one per split. Projection selects x iff both endpoints are selected; every optimum projects to an optimum, and every original optimum lifts. In particular x_p and x_r are forced iff x was forced. For the middle x_q, a sufficient condition for non-forcedness is either that x belongs to some original maximum set, or that there is an original maximum set omitting x and every old neighbor assigned to x_p (or every neighbor assigned to x_r). In the latter case the baseline lift can be changed from {x_q} to the single allowed endpoint, without affecting cardinality. This argument works under simultaneous splits because an omitted old neighbor lifts to its own middle vertex, not either endpoint.

Apply this path split to both A_i and B_i for every interior port of G4, even if an external incidence is absent. Write Ap,Aq,Ar and Bp,Bq,Br for the two paths at index i. Distribute old neighbors as follows (indices suppressed where clear):

    Ap: u_i, a_{i-1};       Ar: w_i, a_i;
    Bp: u_i, s_i;           Br: w_i, original external neighbor if any.

All endpoints now have degree at most three, and path middles degree two. All other degrees are unchanged. Call the graph G3. It remains connected whenever G is connected, and

    alpha(G3)=alpha(G)+sum_v(5d_v-9).

We must rule out forced new path middles, including when their old vertex never appears in any maximum set. If p_i was forced, A_i and B_i were both forced and each full path lift omits its middle. If p_i was not forced, choose a maximum set of G5 omitting p_i. To omit Aq, use the interchangeability of a_{i-1},b_{i-1} in G5 to omit a_{i-1}, and lift the split p_i using {w_i,s_i}, which omits A_i and u_i. Thus both old neighbors of Ap are absent; the avoidance condition above applies. To omit Bq, choose a maximum of G5 omitting p_i, replace selected b_{i-1},b_i by their a-twins, and lift p_i by {w_i,C_i}. This omits B_i, u_i and s_i, so both old neighbors of Bp are absent. Again the middle is avoidable. The lifts for distinct middles need not be simultaneous: core is an intersection, so one witness per vertex suffices. This is the key distinction from value-only degree reduction.

Therefore the exact core of G3 consists of the endpoint ports p_1,p_d and all five vertices Ap,Ar,Bp,Br,C at every interior position, **only for original vertices v in core(G)**. All auxiliary vertices and all path middles are avoidable. This establishes core-emptiness equivalence and designated-vertex correspondence (use endpoint p_1). The gadget for v has 12d_v-20 vertices (16 at d_v=3), so the construction is linear in |V|+|E|.

## 5. Strict independent expansion before cubic completion

A stronger structural feature is that every individual G3 vertex gadget strictly expands all nonempty independent sets even if external edges are deleted. This is not needed for the final regularity argument, but proves the hard subcubic promise directly and helps validate the construction.

Partition its vertices into the two endpoint triangles {p_1,a_1,b_1} and {p_d,a_{d-1},b_{d-1}}, the intermediate pairs {a_i,b_i} (2<=i<=d-2), and the ten-vertex interior blocks. Each interior block is an eight-cycle

    Ap-Aq-Ar-w-Br-Bq-Bp-u-Ap

with the chord u-w, plus the edge C-s and the edge Bp-s. For every independent set in any such block, the neighborhood within the block has at least its cardinality. Endpoint triangles are strict for a nonempty independent set; edges are weak. On the eight-cycle, count the two incident edges of each selected vertex: equality of neighborhood cardinality is possible only for the empty set or a full alternating side (every neighbor then has both incident cycle edges to the set; connectedness forces the entire alternating partition). The u-w chord excludes the alternating side containing u,w. The other alternating side contains Bp. If that side is selected, equality in the full block requires C selected: s cannot be selected, and if neither C nor s is selected then s is an extra neighbor of Bp not counted in the partition. If the cycle part is empty, selecting s creates an extra neighbor Bp. Thus every nonempty tight independent set in the ten-vertex block includes C.

Now suppose S in the full vertex gadget is independent and |N(S)|<=|S|. Summing the within-block inequalities shows equality everywhere, no extra neighbors, and both endpoint triangles empty. If interior block i=2 is nonempty then its selected C_2 has a neighbor b_1 in the empty left triangle, an extra neighbor, contradiction. Thus block 2 is empty. If the next pair {a_2,b_2} has a selected vertex, its neighbor Ar_2 or C_2 in the empty block is extra, contradiction. Continue alternately: an empty pair forces the next block empty through its C adjacency, and an empty block forces the next pair empty through its Ar or C adjacency. Hence all blocks are empty. This proves strict expansion in each gadget and therefore in G3 (sum the gadget inequalities; outside edges cannot shrink a neighborhood). In particular only the empty independent set is critical.

## 6. Cubic completion without altering core emptiness

For each missing degree unit at a vertex z of G3, take a fresh copy of the five-vertex graph obtained from K4 by subdividing one edge exactly once. Let r be the degree-two subdivision vertex, a,b its neighbors (the old endpoints), and c,d the remaining vertices. Add the edge z-r. The new gadget is cubic except for its former r, which now has degree three; z gains one degree. Repeat until every old vertex has degree three. Call the result G*. It is simple, connected when G is connected, cubic, and nonbipartite (the original endpoint triangles remain).

The completion cap has precisely three maximum independent sets of size two: {a,b}, {r,c}, {r,d}. Its core is empty and it has a size-two optimum avoiding r. Thus each cap always contributes at most two and can contribute two for every choice at z. If there are m caps, alpha(G*)=alpha(G3)+2m; maximum sets of G* restrict to maximum sets of G3 and every such set lifts. Each old vertex's core status is preserved. If z is not forced, choose an old maximum omitting z; the cap may then use any of its three maxima, so every cap vertex is avoidable. If z is forced, r is excluded and the cap's only size-two choice is {a,b}; precisely a,b are added to the core. In particular

    core(G*)=empty iff core(G3)=empty iff core(G)=empty.

For a nonempty independent set S of any connected cubic graph, counting edges from S gives 3|S|<=3|N(S)|. Equality forces all edges incident to N(S) to go to S. Together with independence of S this makes S union N(S) an entire connected component with bipartition (S,N(S)). Therefore in a connected nonbipartite cubic graph the inequality is strict. It follows that nucleus(G*)=diadem(G*)=empty, proving the promised core–nucleus equality reduction. (The regularity argument alone suffices here, independently of Section 5.) The number of caps is linear in the graph size.

## 7. Sharpness, designated membership, and computational evidence

Apply G -> G* to the connected starting reduction of Section 1. This gives deterministic polynomial many-one Theta_2^P-hardness of core–nucleus equality and core emptiness on connected simple cubic nonbipartite graphs. For designated core membership, map the original distinguished anchor to its endpoint p_1; projection and all lifts preserve its exact status. For maximum degree at most two, components are paths, cycles, and isolates; alpha and core are polynomial-time computable by elementary path/cycle dynamic programming (core membership by vertex deletion). Critical invariants are polynomial-time computable by the [one-flow theorem](one-flow-closure-agent75.md) or by the general known algorithm. Thus degree three is the first possible hardness threshold unless P=Theta_2^P.

The accompanying [Python checker](sims/core_degree75.py) uses exact bitset maximum-independent-set recursion (including component and articulation decomposition) and obtains core by comparing alpha after every vertex deletion. It constructs G3 and G* and checks their full predicted alpha/core, not just core emptiness. It passed 27 atlas graph inputs (all graphs through four vertices and five-vertex graphs with at most three edges). It also independently checks the strict expansion of individual G3 gadgets for d=3,...,8 by forced min-cuts of the doubled network. These are finite diagnostics; the construction proof above applies to all finite simple graphs. The [Lean finite checks](sims/CoreDegree75.lean) check the three-vertex and six-vertex split bounds, the ten-vertex block's expansion and tight-set condition, and the five-vertex cap's exact optimum family. Lean 4.36.0-rc2 accepted all five via kernel reduction (`decide`), each with only `propext`; no `sorryAx` or `native_decide` trust. The global transformation, complexity reduction and regular-graph counting proof are mathematical, not claimed formalized by these finite checks.

Scoped literature searches on 2026-12-14 found the original 2026 equality paper and the classical NP-hardness of maximum independent set on subcubic graphs, but no exact prior core-preserving cubic reduction or Theta_2^P-completeness on this promised class. Ordinary MIS degree reduction is not new; the additional content is the exact avoidance of all artificial core vertices, the strict-expansion gadget and cubic promise. Independent novelty clearance and nonauthor mathematical review pending. No claim that the earlier 2002 core-complexity abstract's NP-membership assertion has been resolved (see [review](review-agent75.md)).
