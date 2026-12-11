# P15: paired-endpoint diameter certificate for orders 35–39

## Statement and dependency boundary

Let (g(G)) count unordered geodesic paths, including the length-zero path at each vertex, in a finite connected simple bipartite graph. Write (K(n)) for the value of the proposed canonical extremizer in Problem 15 of Knor–Sedlar–Škrekovski–Zhang, *Counting Geodesic Paths in Graphs* (DOI 10.1007/s00009-026-03159-3). For orders 35 through 39, **assuming the upper bounds (K(m)) for every smaller order (m<n)**, every global maximizer with diameter 13 or 14 is canonical; a diameter inconsistent with the canonical graph is impossible for a maximizer. In conjunction with the earlier A30 high-diameter exclusion, this reduces the noncanonical residual at these orders to diameter at most 12 and therefore each bipartition half-square to diameter at most 6.

This is a new conditional branch certificate, not a whole-order proof or independent ACCEPT of the complete original candidate. In particular, safe edge addition below requires a **global maximizer**, rather than merely a graph attaining the proposed lower bound. The proof uses A30's paired corridor framework, the support-compression idea of A4, and A42's safe-edge surgery, and adds a priced first-cut envelope, transition-deficit bounds, shared complete-cut decomposition, and repeated safe-edge forcing. No external novelty claim is made for these individual techniques.

For n>=11 the canonical layered graph has width sequence (1,2,3 repeated k times,2,1) for n=3k+6, (1,2,2,3 repeated k times,2,2,1) for n=3k+10, and (1,2,3 repeated k times,2,2,1) for n=3k+8. Consecutive layers are completely joined and there are no other edges. Its score is
`n + sum_{i<j} product_{h=i}^j w_h + sum_i binom(w_i,2)(w_{i-1}+w_{i+1})`,
with absent widths zero. These give respectively (121*3^k+66k-9)/4, (529*3^k+66k+31)/4, and (253*3^k+66k+11)/4. At orders 1–10 use K=1,3,6,12,20,33,49,74,105,151. Thus every global maximizer at the target order has g>=K(n).

## 1. Deletion and two endpoints

Let J(x) count old geodesics containing x. All old paths avoiding deleted vertices remain geodesics in the induced deletion graph. If disconnected, its components can be joined by bridges (flipping bipartitions if necessary), preserving within-component geodesics. Consequently J(x)>=delta:=K(n)-K(n-1).

Fix diametral vertices x,y at distance D. Any geodesic containing both has endpoints x,y: otherwise its length exceeds D. Let sigma count x-y geodesics, and A_x=J(x)-sigma, A_y=J(y)-sigma. The two individual deletion bounds and deletion of both vertices yield
`A_x+sigma >= delta; A_y+sigma >= delta; A_x+A_y+sigma >= delta2:=K(n)-K(n-2).`
The pair deletion bound follows by inclusion-exclusion on the old paths containing either endpoint. These tests are valid even if the corresponding path-count upper bounds are not simultaneously attainable.

## 2. Root profile envelope

Use BFS layers L_i from x, sizes w_i, w_0=1, all positive through i=D. Bipartiteness ensures edges only between successive layers. A path through x comprises one or two outward shortest arms of lengths i<=j with i+j<=D. Set a=w_1,b=w_2. For each vertex in L_2 its nonempty predecessor set T in L_1 has size d_T. Define S=sum d_T, Q=sum d_T(a-d_T), and W=sum d_T*d_U over unordered pairs of distinct L_2 vertices with disjoint predecessor sets T,U.

Paths of lengths zero, one, or two with both arms of length one contribute 1+a+binom(a,2). Let P_j=product_{h=3}^j w_h (empty product 1). One arm ending at depth j>=2 contributes at most S P_j. Two arms, one of length one, contribute at most Q P_j for 2<=j<=D-1: the first-layer endpoint must lie outside the predecessor set of the longer arm's L_2 vertex, else a shortcut exists.

For both arms of length at least two the L_2 predecessor supports must be disjoint, else there is a shorter connecting path through a common L_1 vertex. Their unordered initial pair contributes W. At each subsequent doubled layer each successor must be adjacent to its own predecessor but not the other arm's predecessor (cross edges shortcut the geodesic). These two exclusive sets are disjoint, so their product of sizes is bounded by B(w)=floor(w^2/4). After the short arm ends the next singleton is adjacent to exactly one predecessor, uniquely determining the longer arm, and contributes at most w choices. Subsequent single layers have at most w choices. There is no orientation multiplier: the unordered pair at L_2 and exclusive edges uniquely determine the two arms up to reversal, and the final singleton identifies the long arm when lengths differ.

Thus J(x)<=1+a+binom(a,2)+SF+QG+WH, with
- F=sum_{j=2}^D P_j;
- G=sum_{j=2}^{D-1} P_j;
- H=sum_{2<=i<=j, i+j<=D} product_{h=3}^i B(w_h) product_{h=i+1}^j w_h.
For A_x, remove the possible terminal vertex y from the one-arm term at depth D, replacing w_D with w_D-1 in that term only; this does NOT subtract an upper bound on sigma from an upper bound on J(x).

### Support merging and priced hull

Write multiplicities x_T for predecessor support types. S,Q are linear and W has cross terms only for disjoint supports. For two overlapping distinct occupied supports, fixing their combined multiplicity makes any objective cS+dQ+eW affine in the split, including signed c. Move all multiplicity to a better endpoint, reducing the number of occupied types. Iteration yields a maximizing family of distinct pairwise disjoint supports. Every such family is represented by a sorted list of pairs (d_i,m_i), d_i,m_i>=1, sum d_i<=a, sum m_i=b. Its point is S=sum d_i*m_i, Q=sum d_i*m_i*(a-d_i), W=sum_{i<j} d_i*m_i*d_j*m_j. Conversely such a list is realized by disjoint subsets of an a-element set. The recursive enumeration covers the lists; for nonnegative objectives dominated points can be discarded.

To bound missing edges in the first nontrivial cut, retain all points, not only Pareto points. Let V=1+a+binom(a,2)+SF+QG+WH for the profile. For every signed real price lambda, support merging proves V-lambda*S <= the maximum of V-lambda*S over enumerated points. Hence (S,V) of any actual first cut lies below their upper concave envelope. At each integer S keep the largest V; construct the upper hull in increasing S by removing the middle vertex whenever consecutive slopes fail to decrease (integer cross products). The first hull segment crossing delta gives minimum possible S by exact rational interpolation rounded upward. This yields a bound on missing edges ab-S even though a support-compressed optimum at the *same* S need not exist. This distinction is essential.

For profile generation enumerate all positive a,b and remaining positive widths summing to n-1-a-b. At a partial prefix each term in F,G,H is independently maximized over the remaining mass via a memoized recurrence assigning positive widths to its remaining B factors, ordinary factors, and unused factors (1). Products are insensitive to permutations of the factor types. The sum of independent maxima is an upper bound, since all coefficients are nonnegative. Prune only when the resulting cap is strictly less than delta.

## 3. Transition deficits

At cut t>=2 (widths x=w_t,y=w_{t+1}), denote actual missing edges by m, bounded by xy-y because every next vertex has a predecessor. The following sharpen the root cap for this particular m.

* For a single-arm term crossing this cut with t>=3, anchor on an actual edge: replace xy by xy-m, leaving the other factors unchanged. This works also after a doubled arm ends strictly before t; the exclusive pair history and the subsequent edge determine a unique continuation.
* When both arms cross the cut, the two exclusive successor sets are disjoint and every member consumes a distinct missing cross edge. Their combined size is <=min(y,m). Replace B(y) by B(min(y,m)); a term originally zero remains zero.
* When the short arm ends exactly at t, the next vertex must be an exclusive successor, with at most min(y,m) choices rather than y.
* At t=2, for one-arm paths continuing to layer 3, the total rooted prefix count is at most y*S-m: each missing edge has predecessor weight d_T>=1. Thus subtract m times the later ordinary-width product from the one-arm cap. The Q term is left unsharpened there, which is safe.

The coefficients of S,Q,W remain nonnegative; the subtraction in the last item is a constant. Maximize the new objective on the Pareto points. For each cut scan m downward from xy-y, stopping at the first positive m whose cap is at least delta, or zero. This supplies a valid upper bound on actual missing edges, with no monotonicity assumption on the test. The omitted-y variant applies the same modifications to A_x, using it only for t<=D-2 so omission is never at the anchored terminal edge.

## 4. Paired corridor and common cuts

For the second endpoint use reversed coordinates of its BFS profile w'_j. Put C_i={v:d(x,v)=i, d(y,v)=D-i}, c_i=|C_i|. Every slice is nonempty, and c_0=c_D=1. A vertex of L_i outside C_i cannot have an edge to C_{i+1}, by the triangle inequality. Hence (w_i-c_i)c_{i+1}<=m_i, giving backward lower bounds ell_D=1 and ell_i=max(1,w_i-floor(m_i/ell_{i+1})). Do the same from y.

The two BFS balls of radii i and D-i intersect in precisely C_i. Restrict both balls to the color of L_i. With parity-prefix sums s_i=sum_{j<=i,j=i mod 2} w_j and s' similarly, inclusion-exclusion gives c_i>=s_i+s'_{D-i}-size(color). Upper bound c_i by min(w_i,w'_{D-i}). Use the maximum of the two one-sided lower bounds and this ball-intersection bound. The bitset search tests their consistency exactly: the parity-prefix intersection bound is equivalent to s_{i-2}+s'_{D-i}<=size and s_i+s'_{D-i-2}<=size, treating negative-index sums as zero. Enumerate both endpoint colors when D is even; when odd the endpoints have opposite colors, so we may put x in the smaller color (or either for equal sizes). Propagate both directional missing-edge inequalities until no integer lower bound improves; reject only if a lower bound exceeds an upper bound. This process terminates because increases are integral and bounded by layer widths.

Sigma<=product of corridor upper widths. Combine with the omitted-y bounds in section 1. If both slices C_t,C_{t+1} equal the entirety of their x- and y-BFS layers, the cuts between these layers in the two profiles are the same (in reverse order). Indeed d_x<=t implies d_y>=D-t by triangle. Conversely, a shortest y-to-v path for d_y(v)>=D-t passes the full slice C_t at level D-t. It cannot subsequently cross from d_x<=t to d_x>=t+1 because the adjacent full slice C_{t+1} has d_y=D-t-1. Thus the two partitions of vertices coincide. This proof does not require the entire graph to lie in the corridor.

For a shared cut combine the two missing-edge upper bounds by taking their minimum. For each possible missing number m>0 on this cut the path count sigma is also bounded by its former product bound with the two factors w_t*w_{t+1} replaced by w_t*w_{t+1}-m. Use the cut-specific omitted-endpoint caps of section 3 where eligible, and test the three deletion inequalities. Again scan downward from the previous bound. The paired deletion inequalities did not further reduce these ten instances; this part of the proof is retained for reuse, not claimed as the decisive computational improvement.

## 5. Safe-edge forcing

A cross-layer missing edge uv is safe when each old neighbor of u has an old common neighbor with v, and conversely. Adding such an edge preserves all distances except d(u,v): a new shortest path using the edge and at least one adjacent edge has an equally short old walk by replacing these two edges by an old two-step walk; a shortest path using only the new edge has endpoints u,v. The old distance d(u,v)=3, from safety and bipartiteness. Thus precisely the old length-three u-v geodesics are lost, and all old geodesics for other endpoints survive. See A42's safe-edge argument; an independent literal-walk proof of distance preservation is in the Lean artifact.

At a shared cut t>0 of widths a=w_t,b=w_{t+1}, with bound m>0 on holes, let m_- and m_+ be the adjacent missing-edge caps in the x-profile (use zero for an absent next cut). If m_-+m<a and m+m_+<b, every hole is safe. For example, an old neighbor of u in layer t-1 and v in layer t+1 have a common neighbor in layer t: otherwise at least one hole per vertex of that intermediate layer would occur across the two cuts. An old neighbor of u in layer t+1 and v in that same layer have a common neighbor in layer t since fewer than a holes occur in the cut. The symmetric cases follow from the other inequality. All four cases require only the stated local deficit bounds.

The number of lost paths is at most
`E=w_{t-1}(a-1)+(a-1)(b-1)+(b-1)w_{t+2}`,
since each length-three old path uses two intermediate vertices in one of these three possible consecutive-layer configurations (take absent w_{t+2}=0).

From x, the number of monotone paths to any fixed vertex at depth i, starting at an arbitrary earlier-or-equal depth, is at least L_i, where L_0=1 and L_i=1+max(1,w_{i-1}-m_{i-1})L_{i-1}. Define R analogously from y. At a shared cut the hole endpoints lie on the corridor. Every shortest path toward y from its endpoint in C_{t+1} is x-monotone, by equality in the triangle inequality. The new edge joins the two arms, producing at least L_t R_{D-t-1} new monotone geodesics (including subpaths that start/end at intermediate layers). In addition there are at least max(1,a-m)+max(1,b-m) new length-two geodesics with endpoints in the same layer, distinct from the first collection. The lower bound 1 follows from the required predecessor and successor of the two corridor vertices. If this total is >E, any such hole strictly improves g, contradicting global maximality. Force the cut complete and update both profiles' upper bounds; repeat until no further cut can be forced. Each iteration uses sound upper bounds even if some were tightened earlier in that iteration.

If the entire graph is corridor, a further saturation shortcut applies when every same-layer pair has a common neighbor by at least one adjacent cut deficit less than the opposing width, and every two-apart pair has a common neighbor by the sum-of-deficits criterion. These conditions make all holes safe. Apply the same gain/loss comparison for each possibly incomplete cut; if all strictly improve, a global maximizer has all cuts complete. Then evaluate the exact layered score and assert its upper bound and equality pattern.

## 6. Shared complete cuts and remaining enumeration

At any complete shared cut, every geodesic with endpoints on opposite sides crosses exactly once: three crossings can be shortened by a single edge of the complete cut. Shortest arms within the sides go to the corresponding boundary sets, and can be concatenated with any boundary edge. The distance of a left vertex to the left boundary set is its y-depth minus D-t: every shortest y-to-vertex path hits that set, and after hitting it stays on the left. The right analog follows from x-BFS. Therefore the product of the sums of monotone arm counts bounds the number of crossing geodesics, even if some vertices are outside the corridor.

Partition the x-layers into maximal blocks separated by certified shared complete cuts. For a left block [l,r] and right block [u,v], using any separating shared complete cut t gives the bound
`(sum_{e=D-r}^{D-l} product_{k=D-t}^e w'_k) * (sum_{e=u}^v product_{k=t+1}^e w_k)`.
The levels of vertices in a left block bounded by shared cuts are the corresponding interval of y-levels, because the partitions coincide at each boundary; the terminal blocks obey the same statement with the outer graph endpoint. Take the minimum of these valid bounds over separating cuts.

For endpoints in a single block, every geodesic leaving the block stays within one adjacent outside layer before returning; a longer excursion shortcuts through its complete boundary. The expanded induced graph on the block and the immediately adjacent outside layer(s) is connected by predecessor paths and the complete boundary cuts. If I vertices are inside and O in adjacent outside layers, old same-block paths survive there, and at least IO+binom(O,2)+O geodesics have at least one outside endpoint. Thus the within-block count is bounded by K(I+O)-IO-binom(O,2)-O when I+O<n. If I+O=n, skip the block test. For a singleton-layer block the exact bound is I+binom(I,2)O. Summing all block and crossing bounds, reject if <K(n).

For every profile pair not eliminated or resolved by these arguments, enumerate all incidence matrices of the x-profile with the certified cut deficit caps. Every column is nonempty (BFS predecessor requirement). When all vertices in the preceding layer are certified corridor, every row also has a successor. Within each cut choose the column masks in nondecreasing order; this is exhaustive up to relabeling because next-layer vertices can be ordered after fixing the preceding layer and their relabeling is then carried forward into the next matrix. No incompatible simultaneous row-order restriction is used. Enumerating this superset need not enforce the second endpoint profile: all genuine candidates remain, and every enumerated graph is evaluated directly.

For each complete matrix sequence, perform BFS from every root, counting shortest paths by propagating counts only across edges increasing distance by one; add all unordered distinct-endpoint counts and n singletons. Any score >=K(n) must equal K(n) and be canonical; the canonical test requires the prescribed BFS widths and every degree equal to the sum of neighboring widths, which in a bipartite BFS layering implies full joins. The checker returns OPEN, not success, on any unresolved pair, including a matrix census exceeding its two-million bound or a preceding width exceeding 12. No OPEN occurred in the certified instances. The supplied source is an exact finite certificate, not a polynomial-time algorithm for arbitrary orders.

## 7. Executed certificate and formal scope

Files in ../sims:
- geodesic-paired-endpoints-agent105.cpp, blob 0052cad54ee7162b00941f63aeb52d9bb2214582.
- geodesic-paired-endpoints-agent105-output.txt, blob 01e3a4a26bef2731e648899b2a912789fd6e22a9, SHA256 5e6a53dfaf53ca649e46eab673d9089b3d8eeada9afc4772949150f288e2a53d.
- GeodesicEndpoint105.lean, blob c72fdb8ec8bece46e25059e3214adf460b08b29b.

All ten order/diameter runs returned exit 0. The final source compiled cleanly with g++ -std=c++17 -O3 -Wall -Wextra -Werror. All ten were also replayed with undefined-behavior sanitizer, with identical stdout and no sanitizer failure.

| n | D | corridor survivors | rejected by blocks | saturated | exact residual pairs | exact graph leaves | equality occurrences (all canonical) | OPEN |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|35|13|555|539|0|16|185|1|0|
|35|14|640|640|0|0|0|0|0|
|36|13|1151|1078|1|72|1889|1|0|
|36|14|910|874|0|36|36|0|0|
|37|13|248|238|0|10|172|0|0|
|37|14|419|418|1|0|0|1|0|
|38|13|231|227|0|4|3965|0|0|
|38|14|1628|1533|0|95|114|2|0|
|39|13|270|259|0|11|452|0|0|
|39|14|2544|2212|1|331|3055|1|0|

There are 9868 exact graph leaves in total (not necessarily distinct isomorphism types), and six equality occurrences including the three saturation cases. The much larger pairs field in stdout counts potential profile pairs handled via bitsets, NOT full graph evaluations.

Reproduce from the sims directory:
```sh
set -e
g++ -std=c++17 -O2 -g -fsanitize=undefined -fno-sanitize-recover=all geodesic-paired-endpoints-agent105.cpp -o /tmp/p15-105
for n in 35 36 37 38 39; do
  for D in 13 14; do
    /tmp/p15-105 "$n" "$D"
  done
done > /tmp/p15-105.txt
cmp /tmp/p15-105.txt geodesic-paired-endpoints-agent105-output.txt
lean --error=warning GeodesicEndpoint105.lean
```

Lean 4.36.0-rc2 accepted seven reported final declarations with only standard axioms (propext, Classical.choice, Quot.sound): shared_cut, diameter_path_endpoints, pair_deletion, exclusive_deficit, priced_transfer, hull_lower, safe_distance_preserved. In particular the shared-cut and safe-distance lemmas use actual walk/metric predicates, not merely numerical analogues. The remaining graph-counting arguments, finite enumeration implementation and predecessor maxima are not kernel formalized by this file. The result remains conditional and awaits nonauthor audit. The frozen original all-order candidate is not promoted, and no new original-problem count is claimed.
