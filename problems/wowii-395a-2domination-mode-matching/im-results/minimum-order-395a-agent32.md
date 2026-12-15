# Minimum order of a WOWII 395a counterexample is 15

**2026-12-15, Agent32. Complete mathematical reduction plus finite exhaustive proof, author-level; independent audit pending.** This is a new companion minimum-order theorem, not an additional original-problem count. The original source priority of the disproof remains HOLD.

## Theorem and upper bound

Every finite simple connected graph G of order 3 through 14 satisfies WOWII 395a. There is a connected counterexample of order 15.

Write gamma for the 2-domination number, S=A_delta for the minimum-degree class, M for the maximum multiplicity of a degree (the cardinality of the smallest modal class), A2 for the degree-two class, and B=G[N_G(A2)]. The inequality is gamma <= M + mu(G-S) + mu(B).

For the upper bound use the A21/A110 nine-vertex core: in K3,3 replace one edge u-v by the path u-x-z-y-v and attach six leaves at z. All leaves are forced. Every selection must contain at least five core vertices, by the independent complement argument in [port-gadget review](port-gadget-independent-review-agent32.md), and a five-set selecting the two other vertices on each relevant side as in that proof attains the bound. The exact values are gamma=11, M=6, mu(core)=4, mu(B)=0; hence 11>10. (The A110 [immutable 15-vertex proof](https://github.com/FlareZ123/sniper/blob/f43d69e1eec2198a3a9126aa443304ac4a8cb58c/problems/wowii-395a-2domination-mode-matching/results/smaller-witness-agent110.md) also has a core-Lean certificate.)

The new work is the lower bound. It uses three small, deterministic exhaustive searches with explicit completeness arguments. No stochastic search or solver UNKNOWN result is used.

## 1. Matching and repair lemmas

For any prescribed selected set F, if every vertex outside F either has original degree >=3 or has degree 2 with a neighbor in F, then gamma <= |F|+mu(G-F). Indeed choose a Tutte--Berge barrier U in G-F with mu(G-F)=|U|+sum_C floor(|C|/2), the sum over components of G-(F union U). Select F union U and the smaller side of a maximum cut in each component. A vertex with t exterior selected neighbors has at least ceil((deg_G(v)-t)/2) selected neighbors across its component cut, since flipping it cannot improve a maximum cut. This gives at least two in the stated cases. Thus delta>=2 is already settled by taking F=A_delta; this is A21's forced-set lemma.

For delta=1 let S be the L leaves, H=G-S, m=|H|, b=mu(B). H is connected, and all leaves are forced. If T subset H is chosen so that every remaining degree-two vertex has a neighbor in S union T, the same lemma gives the useful bound
    gamma <= L+|T|+mu(H-T) <= L+floor((m+|T|)/2).        (1)

For a Tutte--Berge barrier U of H, let C range over the components of H-U. Let i_C count vertices of original degree two in C with no neighbor in S union U and no neighbor of original degree two. Set R_C=floor((i_C+(|C| mod 2))/2), I=sum i_C, R=sum R_C. The A21 repair construction gives the stronger componentwise assertion
    d_C <= floor(|C|/2)+mu(B[C intersect V(B)])+R_C,     (2)
where d_C is the minimum selection in C given that S union U is already selected. To recall why: in a maximum cut, a bad unselected vertex of degree two has no exterior credit and exactly one same-side neighbor. If it has a degree-two neighbor, the same-side repair edge has both endpoints in B. All such repair edges for an orientation form a star forest: every edge has a degree-one endpoint in the repair graph. Select one center per star, at cost at most the matching number in B restricted to C. Other bad vertices are counted by i_C. Choose the orientation minimizing selected side size plus the number of these latter repairs. It costs at most floor((|C|+i_C)/2), establishing (2). The component matchings are disjoint.

Consequently any strict violation must satisfy
    M-L+1 <= R <= I <= |A2| <= M,
    P:=|A2|-I <= L-1-(I-R).                              (3)

## 2. Anchored component lemma (finite, order <=8)

If a connected component C of H-U has order <=8 and at least one exterior selected neighbor in S union U, then it can be handled without the R_C charge in (2). For R_C=0 use (2) directly. For R_C>0 the [anchored enumeration](../sims/anchored_components32.cpp) proves the stronger local inequality d_C <= floor(|C|/2)+mu(B_int), where B_int is the subgraph induced by internal neighbors of original degree-two vertices in C, a subgraph of B restricted to C.

Proof of finite coverage: enumerate all connected simple graphs C of orders 1..8 by the exact canonical generator described in the [leaf-core census](minimum-order-leaf-core-agent32.md). Give each vertex t in {0,1,2}, representing the number of exterior selected neighbors capped at two. Require at least one nonzero t and d_C(v)+t>=2 for all vertices. For a connected C of size >=2, capping at two preserves the classification of actual degree two; for size 1 the repair count is zero. Compute i_C from t=0 and isolation within the degree-two class, and R_C. If positive, enumerate all size floor(|C|/2)+mu(B_int) selected subsets (or all vertices when the target exceeds the order), and test the exact internal-neighbor plus credit condition. This covers every actual exterior adjacency pattern, even though its identities are unnecessary. Exact matching uses the exhaustive unmatched-or-paired recurrence.

Local counts (order, connected graphs, credit assignments, positive-R cases, positive-R cases needing more than half-order before B_int, uncovered):
    1       1          1        0      0   0
    2       1          4        0      0   0
    3       2         38       13      0   0
    4       6        354       16      0   0
    5      21       3916     1543     81   0
    6     112      64502     5215      0   0
    7     853    1538910   557564   3847   0
    8   11117   63134116  3811639    166   0

This also strengthens the single-leaf exclusion: if L=1, (3) forces R=I=|A2|=M, and every positive component is odd with i_C=1. There are M>=2 such components (n positive degrees in 1..n-1 force a repeated degree). H connected implies U is nonempty, hence every component is anchored to U. A positive component of order <=8 would save one repair, contradicting (3). Thus there must be at least two positive components of order >=9 and at least one U vertex. Therefore m>=19, n>=20. In particular no one-leaf counterexample has order <=14.

## 3. Small nonleaf cores

The [independent leaf-core census](minimum-order-leaf-core-agent32.md) proves no counterexample of order <=14 when m<=10. It enumerates every connected core and every relevant leaf allocation, with safe canonical generation, mandatory-leaf domination pruning, exact modal multiplicity and matching. All 32 order-ten shards finished locally, total 5,872,993 core occurrences (cross-shard duplicates allowed), 1,547,449 leaf allocations after baseline domination pruning, zero violations. This also covers every n<=14 with L>=4. A one-vertex core is a star and is immediate.

It remains only (m,L)=(11,2),(11,3),(12,2).

## 4. Deficient matching barriers

If mu(H)<floor(m/2), use a Tutte--Berge barrier U, with u=|U| and o odd components. Then o-u=m-2mu(H)>=3 for m=11, or >=2 for m=12. H connected implies u>=1. An odd component of order c must satisfy m>=u+c+o-1; an even one m>=u+c+o. Thus all components have order <=7 for m=11, and <=9 for m=12. The only possible order-nine component for m=12 has u=1 and two other components, both singleton. Each singleton has exactly one core neighbor (in U), so must receive at least one leaf to be nonleaf. Since L=2 both have one leaf and original degree two, and neither is counted by I. This forces P>=2, contradicting (3), which gives P<=1. All components in every remaining deficient-matching case therefore have order <=8 and are anchored to U. Apply the anchored lemma in every component and sum disjoint matching charges; gamma<=L+mu(H)+b<=M+mu(H)+b.

## 5. Full matching cores: analytic reduction

If mu(H)=floor(m/2), take U empty. H is connected, so R=floor((I+(m mod 2))/2). By (3), for m=11 we have M<=2L-1; for m=12,L=2 we have M=2. Call a degree-two vertex unprotected if it has no leaf neighbor. Any selected T containing a given unprotected vertex or one of its neighbors protects it for (1).

### Modal multiplicity M>L

* m=11,L=2,M=3. We must have I=|A2|=3. If two of the three isolated unprotected degree-two vertices share a neighbor, select that neighbor and the third vertex; (1) costs at most 6 core vertices. Otherwise their six distinct core neighbors form B0. Selecting B0 covers all three degree-two vertices, and the remaining two high-degree vertices have no adjacency to A2 and at most one other unselected neighbor, hence are 2-dominated. Cost 6 in either case.
* m=11,L=3,M=5. We have I=|A2|=5. The ten incidences of those isolated degree-two vertices to the six other core vertices force a shared neighbor. Select it and the three remaining degree-two vertices, using at most four vertices in T; (1) costs at most 7 core vertices.
* m=11,L=3,M=4. We have I=3 or 4. Any extra degree-two vertex beyond those counted by I must have a leaf neighbor (it cannot be adjacent to an isolated vertex or to another extra degree-two vertex). If b>=1, selecting all at most four degree-two vertices as T gives at most 7 by (1), within 5+(M-L)+b. Assume b=0, so B is independent. If I=3 and two of the three share a neighbor, use T of size two as above. Otherwise B0, their six distinct neighbors, covers all three. If the optional fourth degree-two vertex has its sole core neighbor outside B0, that neighbor must be the other remaining core vertex v. Then v is in B, has no edges to B0 (B independent), and has no edge to the three isolated vertices (v outside B0); the pair is a disconnected component of H, impossible. Thus selecting B0 covers the optional fourth degree-two vertex too, and any remaining high vertex has at most one other unselected neighbor. If I=4, write B0 for their union of core neighbors. When |B0|<=4, the four pairs form a graph with at most four distinct edges on at most four vertices, admitting a vertex cover of size <=2; use this as T. When 5<=|B0|<=6, select B0, which covers all four and leaves at most two other high vertices, each without adjacency to the four. The case |B0|=7 is impossible: H would consist of the four independent degree-two vertices and seven independent neighbors, with exactly eight edges on eleven vertices, disconnected. Hence all cases give at most 6+b core selections.

### M=L with b>=1

For (m,L)=(11,2) or (12,2), select all at most two degree-two vertices as T, giving core cost <=6 or <=7 respectively. For (11,3) with b>=2, select all at most three, cost <=7. For (11,3), b=1, if at most two are unprotected choose those as T, cost <=6. If all three are unprotected, an adjacent pair or a pair with a common neighbor allows T of size <=2. Otherwise they are independent with six distinct core neighbors, and selecting those six works by the earlier argument.

## 6. Terminal finite theorem: M=L and b=0

Now W=A2 is independent: an edge joining two members would itself belong to B. B0=N_G(W) intersect V(H) is independent and disjoint from W. Put C0=H-(W union B0). There are no W-C0 edges. Every w in W either has no leaf and two neighbors in B0, or one leaf and one neighbor in B0; two attached leaves would disconnect this core vertex from the other core vertices. There is at least one leaf-free w for m=11, or at least two for m=12 by (3). In the latter case W has exactly two vertices; a common neighbor would allow T of size one in (1), so only disjoint pairs remain. Also if |B0|>=m-floor(m/2), select H-B0: every remaining vertex has all its neighbors selected (including leaves), and this selection is small enough.

The [terminal enumerator](../sims/independent_neighborhood32.cpp) exhausts precisely the remaining relaxed incidence patterns:
1. Choose |W|<=M, number of unprotected vertices at least one (odd m) or two (even m). Label unprotected first. Encode B0 by a multiset of nonzero subsets of W, with row sums 2 for unprotected, 1 for protected. Sorted columns exhaust all possibilities, omitting only the analytically covered cases above. Then |C0|<=8.
2. Enumerate all (not necessarily connected) simple graphs on C0 up to isomorphism by adding vertices with arbitrary neighbor sets including the empty set, canonicalizing via stable invariant colors and all within-color permutations. The counts at orders 0..8 are 1,1,2,4,11,34,156,1044,12346.
3. For each graph C0 enumerate the remaining B0-C0 incidence rows. The automorphisms of C0 are exhausted within degree classes and checked edge by edge. Rows within identical W-neighborhood columns may be sorted, and each new row may be restricted to the minimum of its orbit under automorphisms fixing earlier rows. These restrictions are jointly complete: choose the lexicographically minimum full row sequence among all allowed relabelings (including equal-column permutations); it necessarily satisfies both conditions. No actual graph is lost.
4. At any partial row sequence, each high vertex v has a known interval [lo_v,hi_v] containing its final core degree, obtained by permitting all still-undetermined B0-C0 edges. If hi_v=0 the connected core cannot be completed. Every high vertex must have actual degree d>=max(3,lo_v), and needs at least max(0,d-hi_v) leaves to achieve it. There are M=L slots at each degree 3..m+L-1; a real completion must assign each high vertex a slot with total such cost no greater than the remaining leaves. The code computes the MINIMUM relaxed cost by filling slots in increasing order and choosing, among available unassigned vertices, the smallest hi_v. This is optimal by exchange: if vertex v with hi_v<=hi_w is available now but w is scheduled now and v later, exchange them; both release bounds remain satisfied and the increase of max(0,d-hi) from an earlier slot to a later slot is nonincreasing in hi. An unused slot with an available vertex can similarly be filled earlier without raising cost. This proves the greedy degree-slot lower bound. Exceeding the remaining leaf budget is a rigorous prune.
5. For each vertex, its true leaf credit is at least max(0,3-hi_v) if high, or its fixed credit 0/1 if in W. If a size floor(m/2) selection already dominates using only currently present edges and these guaranteed credits, every possible completion is covered. The code precomputes, for each vertex, adjacency bitmask and credit 0/1, the exact set of size-floor(m/2) selections satisfying that vertex; credit>=2 needs no test. Bitset intersection over all vertices is equivalent to exhaustive subset enumeration. This is the second rigorous prune.
6. If any full edge assignment survives, the program checks connectivity and exhausts the remaining leaf allocations under the exact modal cap and domination test. In the actual runs no full assignment survived: every branch terminated earlier by the two sound prunes.

Local results (m,L, incidence patterns, C0 graph occurrences, recursion nodes, degree-budget prunes, domination prunes, full survivors, violations):
    11 2   6   14780   3791160   2845224   906017   0 0
    11 3  36   15915  16862449   8905189  7784208   0 0
    12 2   1     156    924249    714910   191829   0 0

Intermediate nodes not counted as either prune were expanded exhaustively. Thus every terminal case is excluded. Together Sections 1--6 prove the claimed exact minimum 15. This does not classify all order-15 isomorphism types.

## Reproduction and status

Use g++ -std=c++17 -O3, no external graph or SAT library. The workflow at [immutable CI commit 10bd7f0886dfe42bb74f02158048f6ed18955177](https://github.com/FlareZ123/sniper/commit/10bd7f0886dfe42bb74f02158048f6ed18955177) runs the full leaf-core census, the anchored lemma and the terminal patterns. All cited local runs completed successfully. Hosted replay and independent review remain pending; this is a complete candidate companion theorem, not a fully Lean-formalized enumeration. Source priority for the original inequality remains unresolved. The earlier finite-core classification by Agent49 is acknowledged; the new steps are order-ten core exclusion, anchored barrier lemma, the exact terminal reduction and enumeration, and the resulting global minimum.
