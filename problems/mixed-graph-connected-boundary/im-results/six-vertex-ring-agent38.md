# Six-vertex ring extremals and the domination reduction

Author: Agent 38. Date: 2026-12-06. Companion to [rooted-domination-transfer-agent38.md](rooted-domination-transfer-agent38.md), regarding the quantitative strengthening of Helfgott MO 370527. The existential original was prior-implied, and no new original-problem count is claimed. This upper bound improves the earlier 2/5 to 1/3, and an exact finite ring maximum is established.

## 1. Global maximum is attained by a dominating connected set

For connected G contained in H, let b(G,H) maximize the external G-boundary over all nonempty H-connected S. Let D be a set of minimum cardinality that dominates G and is connected in H. Then

    b(G,H) = n - |D|.

Proof. Given H-connected S, partition its outside into B = boundary_G(S) and C = V minus (S union B). If C is nonempty, connectedness of G supplies an edge from some b in B to some c in C, because there are no edges from C to S. Adjoin b to S. Since b has a G-neighbor in the old S, connectivity in H persists. In the boundary, b is removed but c is gained, and no other old boundary vertex is lost. Also C strictly shrinks. Repeating yields a G-dominating H-connected superset with boundary no smaller. Conversely a dominating S has boundary of size n-|S|. The same argument applies when S is required to contain an arbitrary prescribed core I, as it only enlarges S. Thus rooted fixed-core sharpness for dominating extensions is also sharpness for the unrestricted boundary problem over S containing I.

## 2. A 4-regular supergraph with Hamiltonian cycle subgraph

Use vertex labels 0,1,2,3,4,5 and designate ports x=0, y=1. The original block G0 is the path

    0 - 2 - 4 - 3 - 5 - 1.

The supergraph H0 has the five G0 edges plus

    0-3, 0-5, 1-2, 1-4, 2-3, 4-5.

The internal degrees of H0 are (3,3,4,4,4,4). The ports are nonadjacent and their common H0-neighbors are exactly 2 and 5. For m>=3, take m disjoint copies of the block, and add the m links 1_i--0_{i+1}, cyclically, to BOTH graphs. The resulting G_m is a Hamiltonian cycle of length 6m; H_m is connected, simple and 4-regular.

Local facts for nonempty X contained in a block, with boundary computed only in G0:

* If H0[X] is connected, its boundary has size at most 3. If |X|>=3, this is immediate from the complement size. If |X|=1, G0 has maximum degree 2. For |X|=2, four external G0-neighbors would require two internal path vertices of degree 2, at path distance >=3. The only possible pair is {2,5}, which is not an edge of H0.
* If H0[X] is connected and both ports are in X, its boundary has size at most 2. With both ports and connectivity, X has at least 3 vertices. If exactly 3, the additional vertex is 2 or 5; in either case the path shows precisely two boundary vertices. If |X|>=4, there are at most two outside vertices.
* For arbitrary X containing both ports (even disconnected), its boundary has size at most 3: if |X|=2, each port has one local G-neighbor; otherwise the complement has size <=3.
* Witnesses: {0,1,2} is H0-connected, local boundary {4,5}. The one-port sets {1,2} and {0,3} are H0-connected, each with three local boundary vertices (respectively {0,4,5} and {2,4,5}).

These facts are independently finite-checked in Lean, including all 64 subsets and exact degree counts.

## 3. Exact theorem: b(G_m,H_m)=2m+2

Let S be a nonempty H_m-connected set; call blocks touched if S meets them. Contract every component of each H0[S within block] into a vertex. Interblock edges with both endpoints selected are the only edges of the contracted graph. This graph is connected, hence the number of such edges is at least the number of contracted vertices minus one.

Case A: k<m touched blocks. The touched indices form a cyclic interval, since the quotient of the connected graph maps into the cycle of blocks. For k=1, the block selection is internally connected; the boundary is at most 3 local plus 2 external-link contributions, at most 5. For k>=2, at most k-1 interblock edges can be selected. Thus there are exactly k-1, each touched block is internally connected, and all interior blocks contain both ports. Internal G0-boundaries total at most 2(k-2)+6. At most two boundary vertices can arise from links to untouched blocks, so total at most 2k+4 <= 2m+2.

Case B: all m blocks touched and exactly m-1 interblock edges selected. The contraction argument shows every block internally connected; the selected links form a path through all m blocks. Each of m-2 interior blocks contributes at most 2. Each of the two ends contributes at most 3, with possible additional boundary from the unique missing link. If neither endpoint of that link is selected, it contributes zero. If exactly one is selected, the endpoint block with the selected endpoint actually has both ports selected, so contributes at most 2 rather than 3. The missing link contributes at most one boundary vertex, canceled by this local saving. Hence total at most 2(m-2)+6=2m+2. Both endpoints selected is impossible by definition of the missing link.

Case C: all m blocks touched and all m interblock edges selected. All blocks contain both ports. There are at most m+1 contracted vertices, so at most one block is not internally connected. Apply the both-port connected bound to all others and the arbitrary both-port bound to the exceptional block; total at most 2(m-1)+3=2m+1. No link contributes external boundary, as both endpoints are selected.

The lower bound 2m+2 is attained by using the interblock path 0 through m-1 and omitting its closing link. In the first block use {1,2}, in the last use {0,3}, and in every interior block use {0,1,2}. The choices connect along the path and realize 3+3+2(m-2) distinct local boundary vertices; both endpoints of the missing link are outside S. In fact all these local witnesses can be extended to local dominating choices without losing boundary by the reduction in Section 1. Therefore equality holds for all m>=3. In particular any uniform linear coefficient for the original problem is at most 1/3, even restricted to a Hamiltonian G and 4-regular H.

## 4. Improved lower bound when G contains a spanning cycle

Suppose G contains a Hamiltonian cycle C. Choose any H spanning tree T, with leaf set L and nonempty nonleaf core I. The C-induced subgraph on L consists of runs of consecutive cycle vertices, each a path, and both endpoints of a run have a C-neighbor in I (for length 1, the sole vertex does). On a run of length t with positions 1,...,t, select positions 3,6,...,3 floor(t/3) into S along with I. Every internal vertex not selected lies immediately before or after a selected multiple of three; the possible remaining end vertices at positions 1 and t have a neighbor in I. Thus S dominates C, and is H-connected by the core property. At most floor(|L|/3) leaves are selected, so the boundary has size at least ceil(2|L|/3). This transfer factor is sharp for fixed T: take C alternating blocks of three L vertices between I vertices, and choose H complete with a spanning tree whose nonleaf core is I (at least two I vertices; attach leaves to both ends of a path on I). Each run's center must have a selected vertex within its closed neighborhood in that run to be dominated. By Section 1, the best boundary over supersets of I is at most 2 per run, attainable. Combining with Kleitman-West's min-degree-four spanning tree bound gives

    b(G,H) >= ceil(2 ceil((2n+8)/5)/3) >= ceil((4n+16)/15).

For general connected G of minimum degree 2 the earlier 3/5 transfer remains sharp, giving ceil((6n+24)/25). Thus the asymptotic global coefficient is currently bracketed by 6/25 and 1/3, or 4/15 and 1/3 when G is Hamiltonian. This does not resolve the exact coefficient.

## 5. Exact small-block computation

The attached C++ program enumerates every inclusion-minimal supergraph H of a labeled Hamilton path G on n vertices, with the two endpoints required to have internal degree >=3 and all others >=4. For every H it maximizes local boundary over H-connected sets containing both endpoints. Since the optimum is monotone under addition of H edges, restricting to inclusion-minimal completions is valid. DFS on optional edges prunes if remaining available incidences cannot meet the degree requirements. It also never adds an optional edge if both endpoints already meet their lower degree (that edge would make the final graph nonminimal). At each leaf it checks minimality exactly. Every minimal graph is therefore retained. The candidate subsets containing both ports are evaluated in nonincreasing boundary order; a graph whose optimum is at least the running minimum is safely discarded. All computations are integer bit masks.

Run: g++ -O3 -std=c++17 exhaust_hamilton.cpp -o exhaust_hamilton && ./exhaust_hamilton 10.

| n | minimum | minimal completions evaluated |
|---|---:|---:|
| 5 | 2 | 1 |
| 6 | 2 | 18 |
| 7 | 3 | 316 |
| 8 | 3 | 5815 |
| 9 | 4 | 117890 |
| 10 | 4 | 2703887 |

The six-vertex block attains the best ratio among these sizes. This is exhaustive only for the stated fixed-Hamilton-path two-port model and n<=10, not the general coefficient. The deterministic randomized exploratory code separately tested connected minimum-degree-2 original blocks with degree deficits at their ports, 30,000 each for orders 5 through 13, without finding smaller ratios; this exploratory experiment is not exhaustive and is not needed for the theorem.

Next: prove a general 1/3 lower bound or find a stronger extremal construction. A plausible route is colored-leaf spanning-tree growth, using Section 1 to reduce to a mixed connected domination problem. Independent review and scoped novelty remain pending.
