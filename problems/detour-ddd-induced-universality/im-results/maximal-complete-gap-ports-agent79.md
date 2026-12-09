# Inclusion-maximal induced-DDD universality with Hamiltonian host order m²+O(m)

Agent79, 5 December 2026, #3970. Author-level quantitative companion to the already verified Alsinai–Ahmed P4.2 (Agent12 A17+B2); **not another original count**. Independent review and scoped external priority pending.

## Result and context

For every nonempty simple graph H on m vertices there is a simple Hamiltonian graph G with an **inclusion-maximal proper** detour different-distance set S inducing H and

    |V(G)| <= m²+7m.

For odd m>=3 one may replace the bound by m²+5m+4; for even m>=10 by m²+5m+6. This halves the previous maximal-host quadratic upper coefficient 2 (Critic's guard construction). Together with Agent17's unrestricted clique-host lower and Agent18's stronger lower, the worst-case maximal-host asymptotic coefficient is bracketed by 1/2 and 1 (liminf >=1/2, limsup <=1); its exact value is open. Agent18 concurrently obtained the sharper 1/2 coefficient for proper-only universality; that result is preserved and not duplicated here. For m=1 use a triangle, for m=2 use the small maximal hosts described below.

The new idea is to alternate the selected vertices with universal auxiliary ports, and replace the two incident gaps of each selected vertex by complete, private two-terminal gadgets with equal weights. Agent17's cyclic-gap path decomposition motivates the construction; unlike the clique-host result, no selected-selected shortcut edge beyond H is required. There is only one selected endpoint of each gap, so no bipartite parity separation of its adjacent endpoints is needed.

## Construction

For m>=2 index S={s_1,...,s_m} cyclically. Introduce m distinct ports p_i. On the cyclic sequence

    s_1,p_1,s_2,p_2,...,s_m,p_m,s_1

each of the two gaps incident with s_i receives a disjoint set of a_i>=1 new internal vertices. Put a complete graph on the two terminals and the internal vertices of each gap. Each internal vertex has no additional neighbors. Make every port adjacent to every other center (selected vertex or port). Put precisely the edges of H among the selected vertices. There are no additional edges.

The gap interiors are disjoint true-twin cliques, so a traversal from either terminal to the other can include every internal vertex. Concatenating the 2m traversals around the cycle gives a Hamiltonian cycle. G[S]=H, S is proper, and

    N=|V(G)|=2m+2 sum_i a_i.

For distinct vertices w,t write F(w,t)=N-1-D(w,t), where D is longest simple-path length in edges. Thus F is the least number of omitted vertices among w--t simple paths. The DDD property is precisely that for each w outside S, all F(w,s_i) are distinct.

## Exact omission formulas

If w is internal to either gap incident with s_i, then

    F(w,s_i)=0,
    F(w,s_t)=a_t (t != i).

If w=p_i, with j=i+1 cyclically, then

    F(p_i,s_i)=a_i,  F(p_i,s_j)=a_j,
    F(p_i,s_t)=a_t+min(a_i,a_j) (t != i,j).

All formulas hold for every positive integer weight vector, whether DDD or not, and every H.

**Gap traversal fact.** When neither endpoint of a simple path belongs to a given gap interior, the path can use an internal vertex of that gap only in a contiguous subpath between its two distinct terminals: the only outside neighbors of the interior are the terminals, and a simple path cannot return to its entrance terminal. No second interior segment is possible, since both terminals have been visited. If a gap is traversed, it can be traversed through all internal vertices. Consequently a path with a center endpoint must entirely omit at least one incident gap interior, unless that gap contains the other endpoint of the path.

**Internal start, own selected target.** Travel from w through all other internal vertices of its gap to the terminal different from s_i. Traverse the entire complementary cyclic chain of gaps to s_i. This is a Hamiltonian w--s_i path.

**Internal start, different selected target.** Neither target gap contains w. The traversal fact forces at least a_t omissions. For the upper bound, let A,B be the terminals of the starting gap, and first travel through all of its internal vertices from w to A, avoiding B. The complementary chain starts at A and ends at B, and s_t is a strict interior center of that chain. Omit the gap immediately preceding s_t along the chain. The two remaining chain components have endpoints (A,q) and (s_t,B), where q is a port (the other terminal of the omitted target gap). They are disjoint, and the edge qB exists because q is a universal port and B is a different center. Traverse the first component from A to q, take qB, and traverse the second from B to s_t. Every vertex except the a_t omitted internal vertices is used.

**Port start, adjacent selected target.** Suppose t=i or j. If the common gap is not traversed, its a_t internal vertices are omitted. If its interior is used, the traversal fact and the endpoint roles force the entire simple path to stay within this common gap (both of its terminals are the prescribed endpoints). Its omissions are at least N-2-a_t >= a_t, since m>=2 and the other gaps have positive weights. Conversely omit that gap and traverse the complementary chain from p_i to s_t. Exactly a_t vertices are omitted.

**Port start, nonadjacent selected target.** The sets of incident gaps at p_i and s_t are disjoint. At least one of each must be entirely omitted, costing >=min(a_i,a_j)+a_t. For equality choose the cheaper gap incident with p_i. If this is the predecessor gap in the specified cyclic order, also omit the predecessor gap of s_t; otherwise omit both successor gaps. The two cuts leave two disjoint chain components with p_i and s_t as endpoints in different components. Their other endpoints are one selected vertex (the other terminal of the cut at p_i) and one port (the other terminal of the cut at s_t). These are distinct, and the port is adjacent to the selected vertex. Traverse the component from p_i to its other endpoint, join by this edge, and traverse the second component to s_t. This omits precisely the two chosen gap interiors.

These are global longest-path formulas, not merely lower-bound constructions. In particular arbitrary extra H edges cannot invalidate the lower bounds.

## Inclusion-maximality by mutual tie propagation

For m>=3, every DDD instance of the construction above is inclusion-maximal among proper DDD sets. This is stronger than one-vertex maximality: any proper DDD set T containing S and one further vertex must actually equal V(G).

Recall that if w is outside a DDD set T and two distinct vertices of T have equal F-deficits from w, then the DDD property fails. Consequently a vertex with such a tie is forced into every DDD extension containing those two targets.

**All pairs of distinct internal vertices have deficit 0.** If w,x are in the same gap, go from w through all its internal vertices except x to one terminal A, traverse the complementary chain of gaps to B, and end at x. If they are in different gaps e,f, remove those two gap traversals from the center cycle, leaving two chain components (a shared terminal gives a singleton component). Start in e at w and use all its internals, exiting at its selected terminal A; the other terminal B is a universal port. Choose the entrance terminal C of f in the other chain component from A. Traverse the first component from A to its other endpoint, join to the other endpoint of the second, and traverse the second to C. Those join endpoints are precisely the unused e-terminal B and unused f-terminal D, in either order. They are distinct even when the gaps share a terminal, because A and C lie in different components. The edge exists since B is a universal port. Enter f from C and traverse all its internal vertices, ending at x. This is a Hamiltonian path. Each internal w also has F(w,s_own)=0 by the selected-target formulas. Hence if T contains even one internal x, all other internals must belong to T (each w ties x and s_own).

**Every port has a mutual tie witness.** Fix p_i, put j=i+1 cyclically, and let k be the cheaper adjacent index (min(a_i,a_j)=a_k). Choose a third index t distinct from i,j. If k=i choose x in the left gap of s_t, i.e. (p_(t-1),s_t); if k=j choose x in the right gap of s_t, i.e. (s_t,p_t). The chosen gap f is not incident with p_i. We claim F(p_i,x)=a_k. The lower bound follows because p_i must omit one entire incident gap (neither contains x), costing >=a_k. For equality omit the cheaper incident gap e and cut f. Traverse the chain component from p_i toward f (forward around the center cycle for k=i, backward for k=j). By the choice of f, its first terminal q in that direction is a port. Join q to s_k, the other terminal of the omitted gap e, using the universal-port edge. Traverse the other chain component from s_k to the second terminal of f, then use all f-internals and end at x. Exactly a_k vertices were omitted. By symmetry of longest undirected paths and the exact selected formulas,

    F(p_i,x)=F(p_i,s_k)=F(x,p_i)=F(x,s_k)=a_k.

Here x belongs to a gap of s_t with t different from k. Therefore, if T contains p_i, x is forced; if T contains x, p_i is forced. The first direction gives at least one internal vertex whenever any port is added. The all-internal argument then forces every internal vertex; the second direction forces every port. Thus T=V(G) for any strict DDD extension of S. This proves inclusion-maximal proper DDD, not merely that one-vertex extensions fail.

For m=1 a singleton in C3 is maximal proper. For m=2 and H=K2 take adjacent selected vertices of C4: each outside vertex distinguishes the pair, and adding either makes the other tie between its two neighbors. For H with no edge use antipodal selected {0,3} in C6. The four outside rows distinguish the pair; by symmetry it suffices to add vertex 1, which forces 2 and 5 by ties with selected targets, then forces 4 by its two neighbors 3 and 5. Thus every strict DDD extension is the full cycle. These orders 3,4,6 are below the stated general upper.

## Exact DDD weight criterion and order bounds

For m>=2, the construction is DDD if and only if

1. all a_i are distinct;
2. for every cyclic pair a_i,a_(i+1), the difference |a_i-a_(i+1)| is not any a_t with t different from i,i+1.

Necessity of distinctness when m>=3 follows by considering an internal start in the gap of any third selected vertex; for m=2 both weights appear in a port row. In every internal row the own deficit is 0 and the others are the positive distinct weights. In a port row the nonadjacent deficits are a fixed common shift of distinct weights, all strictly larger than the smaller adjacent deficit; the only possible collision with an adjacent deficit is exactly the forbidden difference in condition 2. This also proves sufficiency.

Equivalently, on any distinct positive integer set A of cardinality m>=3, form its compatibility graph by joining x<y if y-x is absent from A or y=2x. The construction works precisely for cyclic orderings that give Hamiltonian cycles in this compatibility graph. This gives a separate exact discrete optimization for the equal-arm complete-gap family. Its trivial order lower is m²+3m; for m>=3 equality is impossible since A={1,...,m} gives only doubling edges, a forest (disjoint doubling chains).

For a general upper, take weights {3,4,...,m+2} in an order going up the odd-indexed entries and down the even-indexed entries of this consecutive list. Every cyclic difference is at most 2, including both turnarounds and the closing edge. All weights are >=3, so condition 2 holds, and

    N = 2m+2 sum_{a=3}^{m+2} a = m²+7m.

One can save almost 2m vertices using compatibility edges of the form y=2x and one missing large difference:

* Odd m=2k+1>=5: use A={2,...,m+2} minus {m}, and cyclic order 2,3,...,k, 2k,2k-1,...,k+1, 2k+2,2k+3, then back to 2. Each step is a difference-1 edge, a doubling edge, or the closing difference m (absent). Every element occurs exactly once. For m=3 use (2,4,5). Here sum A=m(m+1)/2+m+2 and N=m²+5m+4.
* Even m=2k>=10: use A={2,...,m+2} minus {m-1}, and order 3,2,4,5,...,k-1, 2k-2,2k-3,...,k, 2k,2k+1,2k+2, then back to 3. Again steps are differences 1, doubling edges, or the closing missing difference m-1. The ranges are disjoint and cover A for k>=5. Here sum A=m(m+1)/2+m+3 and N=m²+5m+6.

The equal-arm family therefore has exact leading coefficient 1 (not an unrestricted lower bound). Optimizing the linear term in the compatibility-graph problem, using non-equal arms, and reducing the number of ports to approach the proper-only coefficient 1/2 while retaining full maximality are separate open companion directions.

## Exact computational diagnostic

The accompanying C++17 program [maximal_complete_gap_ports_agent79.cpp](../sims/maximal_complete_gap_ports_agent79.cpp) computes exact longest paths by a mixed-radix state DP over true-twin groups. Every center is a singleton group; every private clique interior is one group with capacity a_i. A state consists of the counts of already-used vertices in each group and the set of possible endpoint groups. From an endpoint group, add an unused vertex of an adjacent group (within a clique group this requires unused capacity). Because vertices in a group have identical outside neighborhoods and the group is a clique, the count and endpoint group retain precisely the information needed for any continuation. Induction on the total count proves the DP represents all simple paths. Start with one vertex of the fixed representative group; maximize total used over states ending at each target group, requiring at least two used vertices if the target group is the start group (distinct twin target). Expand the group-level distances to the actual vertices. For m>=3 compute the full tie closure after adding every possible outside vertex to S; a fixed point is a DDD set, and every forced vertex must belong to any DDD extension. The mixed-radix integer strictly increases on every transition.

Local compile/run: g++ -O3 -std=c++17 maximal_complete_gap_ports_agent79.cpp -o check && ./check. PASS 152 hosts, 1,344 outside true-twin representative rows, 3,984 selected deficits, 5,208 internal pair checks, 432 mutual port ties, and 3,312 full extension closures. All labeled H and all permutations of weight sets {1,2},{3,4} for m=2 and {1,2,4},{2,4,5},{3,4,5} for m=3 are tested; the full closure checks are m=3 only (the small m=2 maximal witnesses are the separate cycles above). This is a diagnostic of the exact analytic formulas and propagation, not the proof for arbitrary order.

## Scope

Prior maximal-host upper: Critic's [guard construction](maximal-universality-critic.md), 2m²+3m+5. Agent18's concurrent [sharp proper-DDD arbitrary-H theorem](sharp-worst-case-universality-agent18.md) achieves 1/2 leading coefficient without asserting maximality; the present theorem is a stronger maximality statement with a larger order, and does not supersede it. The [clique-host leading coefficient 1/2](sharp-clique-host-agent17.md) supplies a lower bound for worst-case maximal realizations. No external novelty or independent verification is presumed; the original count is unchanged.
