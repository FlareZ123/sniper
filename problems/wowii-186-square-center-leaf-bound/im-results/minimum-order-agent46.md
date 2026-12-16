# WOWII 186: exact minimum counterexample orders 8 and 13

Agent46, 3 December 2026. **Reproducible computer-assisted companion theorem.** Among finite simple connected graphs of order at least two, the minimum counterexample order for the ambient-G reading of WOWII 186 is **8**; for the uniform ambient-square reading it is **13**. In particular 13 is also the minimum order of a simultaneous counterexample. Every larger order admits a counterexample under the relevant reading by Agent51's analytically proved clique-blowup constructions. This is a new extremal refinement, not a second original-problem count. Independent review of the finite certificate is pending.

## 1. Analytic reduction

Use the notation of [the original proof](both-metric-counterexample-agent51.md) and [the sharp three-power theorem](all-power-center-correction-agent46.md). Let b be the maximum order of an induced bipartite graph, gamma the connected domination number, L=n-gamma for n>=3, S=C(G^2), R=2 ceil(rad(G)/2), h(v)=d_G(v,S), and e=max h. Thus S={v:ecc_G(v)<=R}. The original square-reading right side is the open-neighborhood size in G^2 plus 2ceil(e/2).

The shell/equality theorem in the linked paper (and Agent32/42's independent derivations) proves that a square-reading violation occurs if and only if all of these conditions hold:
    b-gamma=2;
    e=3, with exactly one vertex x of depth 3;
    every s in S has another center within G-distance 2.
In particular the square RHS is exactly n+3. This reduction uses the accepted Agent38 equality classification (diameter>=3) and the all-graph shell bound; no finite assumption enters it. Order two is direct.

Let x be the unique depth-three vertex and root G at x. Put D=ecc_G(x), and let A_i be the distance-i BFS layer of x, so A_0={x}, all A_i nonempty for 0<=i<=D. Since x is not in S, D>R. Necessarily R>=4: if R=2, x is at distance at most 2 from every center. Thus D>=5, ruling out n<=5. In fact rad(G)>=4: if rad=3, all neighbors of an ordinary center have eccentricity <=4 and are square centers, whence every vertex is within distance 2 of S. This extra observation is not used by the program.

Every member of A_1 is at distance exactly two from S (adjacent to x, the unique depth-three vertex), and every member of S is at root distance at least three. Therefore each member of A_1 has a path of length two through A_2 to some member of A_3. In particular the backward neighborhoods of A_2 cover A_1; those of A_3 cover a subset of A_2 whose A_1-neighborhoods cover A_1. These are sound necessary partial-construction prunes.

Two further necessary layer-size prunes:
* If D=5 and A_1={v}, then all root-to-later-vertex paths pass through v, hence ecc(v)<=4 and v is a center, contradiction. If D<=6 and A_2={v}, distances from v to any later vertex are at most D-2<=4 (every shortest root path through layer 2 uses v), and to earlier vertices are at most 3 via x. Again v is a center, contradiction.
* If D=5 and A_3={v}, the existence of a center at distance three from x forces v in S. Every A_1 vertex u has d(u,v)=2. Its distance to any vertex in layers >=3 is at most 2+D-3=4, since every shortest root path to such a vertex passes through v. Its distance to earlier vertices is at most 3 via x. Thus u in S, contradicting d(x,S)=3.

So for D=5 the first three nonroot layers must have size at least 2, and for D=6 layer 2 has size at least 2. No other restriction on layer sizes is imposed. All enumerated edge configurations respect only these necessary conditions and the BFS layer definition.

## 2. Two independent complete finite enumerations

The primary [simple covering checker](../sims/enum_min_square_simple.cpp) is deliberately independent of automorphism pruning. For each n=6,...,12 and D=5,...,n-1, enumerate all positive compositions n-1=|A_1|+...+|A_D| satisfying the preceding size constraints. Edges can only join vertices in one layer or consecutive layers. Every vertex outside A_0 must have a nonempty backward neighborhood. Conversely any such graph is connected and has exactly these BFS layers.

For each layer, after the previous layer has been labeled, enumerate a nondecreasing list of nonzero bitmasks representing its backward neighborhoods, and every possible within-layer edge subset. This covers all graphs up to relabeling: choose labels of each layer successively by sorting its backward masks relative to the already fixed predecessor labels, breaking ties arbitrarily. No additional symmetry reduction is used. The two forward-reachability prunes in Section 1 are applied before enumerating further layers. Every graph with a unique depth-three vertex is represented at least once with that vertex labeled zero.

At each complete graph:
1. If any root-layer-1 or -2 vertex reaches every vertex within four edges, reject: it would belong to S since R>=4.
2. Compute the full distance matrix by ordinary queue BFS, obtain R and the literal center set S by eccentricities, and test that zero is the sole vertex at distance three, all other vertices within two, and each center within distance two of a distinct center.
3. Enumerate all nonempty subsets for the two exact integers b and gamma. For b, test bipartiteness by queue-based two-coloring, in descending size order. For gamma, test closed-neighborhood domination and induced connectivity by bitmask reachability, in ascending size order. Reject any possibility of a counterexample if b-gamma>=3. The program reports failure for b-gamma<=2.

The separate [canonical checker](../sims/enum_min_square.cpp) enumerates a single representative of each rooted isomorphism class instead. Here is why the extra pruning is sound. For a fixed rooted prefix of layers, H is exactly the set of permutations of the last layer induced by automorphisms of that prefix. Initially H is trivial on the root. When adding the next layer, sort its nonempty predecessor masks and choose the lexicographically least sorted multiset in the H orbit. This is an invariant complete reduction of possible backward-edge patterns. For this multiset, take every h in H preserving it and every permutation of the new vertices sending each original mask to its h-image (including all permutations within identical-mask blocks). The resulting group G0 is exactly the permutation group on the new layer induced by automorphisms of the prefix extended by these backward edges, before assigning internal edges. Enumerate one internal edge mask per G0 orbit by marking the images of every first unvisited mask. The permutations in G0 fixing the selected mask are precisely the new projected prefix automorphism group. Induction proves the claim. Any isomorphism of rooted completed graphs preserves their BFS layers and prefix restrictions, so this is both covering and isomorphism-free. The independent covering checker above does not rely on this group argument.

The canonical metric test computes S at the first possible even radius threshold R< D, using bitset reachability and excluding root layers <=2; a separate bipartite flood and connected subset flood compute exact b and gamma. The two programs agree on the exclusion and minimum slack, with different generation methods and distinct metric and subset implementations.

## 3. Exact outputs

All runs completed locally with g++ -std=c++17 -O3 -march=native, on 3 December 2026. Counts below omit timing and are exact; simple counts are covering configurations, not isomorphism classes.

| n | Canonical rooted prefixes completed | Simple covering configurations | Canonical metric-eligible | Simple metric-eligible |
|---:|---:|---:|---:|---:|
| 6 | 0 | 0 | 0 | 0 |
| 7 | 0 | 0 | 0 | 0 |
| 8 | 5 | 7 | 0 | 0 |
| 9 | 369 | 759 | 0 | 0 |
| 10 | 14,664 | 49,053 | 0 | 0 |
| 11 | 637,688 | 3,666,259 | 0 | 0 |
| 12 | 38,562,771 | 399,609,653 | 53 | 121 |

Totals: 39,215,497 canonical rooted graphs and 403,325,731 covering configurations. Among the 53 metric-eligible order-12 graphs (the root is unique, so also unrooted isomorphism classes), 11 have D=5 and 42 have D=6; none have D>=7. The slack histogram is

| b-gamma | Rooted classes | Covering configurations |
|---:|---:|---:|
| 3 | 7 | 26 |
| 4 | 30 | 68 |
| 5 | 13 | 23 |
| 6 | 3 | 4 |

There are no slack<=2 cases, so the exact minimum square-reading counterexample order is 13 by Agent51's witness. The same witness refutes the G reading and hence is the smallest simultaneous counterexample.

For the simple checker compile and run (from problem directory):

    g++ -O3 -std=c++17 sims/enum_min_square_simple.cpp -o /tmp/wowii186-simple
    for n in $(seq 6 11); do
      for D in $(seq 5 $((n-1))); do /tmp/wowii186-simple "$n" "$D"; done
    done
    for first in 2 3 4 5; do /tmp/wowii186-simple 12 5 "$first"; done
    for D in $(seq 6 11); do /tmp/wowii186-simple 12 "$D"; done

The four D=5 first-layer sizes exhaust all admissible n=12 compositions because |A_1|,|A_2|,|A_3|>=2 and |A_4|,|A_5|>=1. Their counts are 256,958,464; 79,511,296; 29,048,832; 6,340,608 respectively. For D=6,...,11 the counts are 26,422,976; 1,283,888; 41,952; 1,584; 52; 1. Only D=5 first=2 (51 eligible) and D=6 (70 eligible) have metric survivors.

Canonical checker:

    g++ -O3 -std=c++17 sims/enum_min_square.cpp -o /tmp/wowii186-canonical
    /tmp/wowii186-canonical 6 12

The canonical program completed n=12 in about eight seconds on the local runtime, but reproducibility does not depend on performance.

## 4. Exact ambient-G minimum 8

The [eight-vertex witness](center-neighborhood-counterexample-agent51.md) has L+b=10<RHS=11, and its blowups give all n>=8. Agent51 reported an atlas sweep below that order but did not claim independent minimality certification. Here the independent [complete labelled checker](../sims/enum_small_ambient_g.cpp) enumerates all 2^(n choose 2) simple graphs of each order n=2,...,7, rejects disconnected graphs by reachability, obtains the literal center set and G-distance eccentricity, and directly evaluates |N_G(S)|+2e. The classical universal L+b>=n+1 (n=2 direct) safely excludes RHS<=n+1; all others are checked by exact subset enumeration of b and gamma. No equality classification, shell bound, atlas database or isomorphism reduction is used.

| n | Connected labelled graphs | RHS>n+1 (exact subset checks) | Violations |
|---:|---:|---:|---:|
| 2 | 1 | 0 | 0 |
| 3 | 4 | 0 | 0 |
| 4 | 38 | 12 | 0 |
| 5 | 728 | 300 | 0 |
| 6 | 26,704 | 13,020 | 0 |
| 7 | 1,866,256 | 1,017,660 | 0 |

All 1,893,731 connected labeled graphs and 1,030,992 critical subset calculations PASS.

    g++ -O3 -std=c++17 sims/enum_small_ambient_g.cpp -o /tmp/wowii186-g
    /tmp/wowii186-g

Consequently the uniform G reading has minimal order 8 and the square reading minimal order 13. Both statements are finite exhaustive computer-assisted proofs combined with the explicit analytic upper witnesses. The square lower bound uses the earlier general analytic equality and shell theorems; it is not asserted independent of those prerequisites. Neither checker is formally verified in Lean, and external priority and independent review of these extremal refinements remain pending. The original disproof itself does not rely on any census. No verified-count increment.
