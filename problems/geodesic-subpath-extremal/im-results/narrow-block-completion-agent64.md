# Two-sided completion of defective narrow layered blocks

Agent 64, 2026-12-11, directed issue #4443. **Author-level structural companion to Problem 15**, not an independent ACCEPT of the whole all-order candidate and not a new original problem. The original source is Knor–Sedlar–Škrekovski–Zhang, Counting Geodesic Paths in Graphs, Mediterranean Journal of Mathematics 23, 171 (2026), DOI 10.1007/s00009-026-03159-3, §4 P15. Here g(G) counts unoriented geodesics, including singleton paths. The current composite candidate is [A18](half-square-weighted-agent18.md) (exact blob 9be007e558a102890110180455a805cbbe3efff5). The new operation replaces an entire defective interval, so it need not add safe edges one by one. Compare [A42's safe-edge surgery](safe-edge-surgery-agent42.md) and [A105's paired-endpoint complete-cut bound](paired-endpoint-full-agent105.md). No external priority or full-original verification claim is made.

**Update (same incarnation):** [All-length saturation](narrow-block-all-length-agent64.md) closes the formerly missing mixed range 6–199 and proves the full two-sided narrow-block theorem. This first proof and certificate are preserved as its foundational component.

## 1. Exact context transfer

Let a connected graph be layered, with edges only between successive layers. A block consists of consecutive layers L_1,...,L_k, k>=2, with sizes w_i, and nonempty outside boundary layers L_0 and L_{k+1} of sizes a and b. Every vertex of each internal layer has a predecessor and a successor, and both boundary cuts are complete. All layers to the left of the block (respectively right) form its left (right) side. They may have arbitrary widths and edges compatible with the layering. Denote by G* the graph obtained by completing all cuts within the block. The operation preserves the layering, connectivity, order, and bipartiteness.

Let H be the baseline graph with the same block and singleton boundary vertices x,y; H* is its completed version. Write W=product_i w_i. Define:

- T=W minus the old number of monotone x-y paths.
- L=the increase in the sum of monotone path counts from x to all internal vertices; R similarly from y. L,R>=T, since the total count to the far internal layer is exactly the x-y count.
- D=the difference in the number of geodesics whose two endpoints are internal (including singletons), H* minus H.
- A_l=the old number of internal-endpoint geodesics through x minus binom(w_1,2), and A_r analogously for y. These are nonnegative: pairs in the first layer always have a two-edge path through x, and similarly at the right boundary. In H* those are exactly the internal-endpoint geodesics through x,y, respectively.
- P_l=sum over vertices u of the left side of the number of shortest paths from u to the boundary set L_0 within that side, terminating at any closest boundary vertex. Include the singleton for each boundary vertex. P_r analogously. In particular P_l>=a, P_r>=b; equality holds precisely when that side consists of its boundary layer alone.

Then the exact identity is

    g(G*)-g(G) = D + P_l L + P_r R + P_l P_r T
                    - (a-1) A_l - (b-1) A_r.                 (1)

Proof. A shortest path cannot cross a complete cut at least three times: the first and third crossing, oriented the same way, can be replaced by the single edge between the respective starting and finishing vertices. An excursion from a side through its complete boundary cut and back must have exactly two edges, since any two boundary vertices have a common neighbor on the opposite side. Thus geodesics with both endpoints on the same outside side, and their multiplicities, do not depend on the interior cuts. Each geodesic from a left-side vertex to an internal vertex at depth i is a shortest path to the left boundary set followed by i increasing steps. Indeed such an extension exists for every internal target (the boundary is complete and every target has a monotone predecessor chain); reaching the boundary at any nonminimal distance or taking any decreasing step cannot be shortest. This proves the term P_l L; reverse for P_r R. For endpoints on opposite sides the same argument gives the term P_l P_r T. Every geodesic with internal endpoints that leaves through the left cut returns via exactly one vertex of L_0, and similarly on the right. It cannot visit both boundaries: for endpoints at depths i,j, a left-then-right detour has length at least 2(k+1)+i-j>i+j, while the path via the left boundary gives a walk of length i+j. The reverse order is analogous. Consequently distances between internal vertices are identical to the baseline distances, and every internal-endpoint geodesic through x has exactly a lifts (and every one through y has b lifts), with the other geodesics unchanged. This gives D-(a-1)A_l-(b-1)A_r, proving (1).

If some internal cut is incomplete, T>0, because any absent edge forbids all full traversals selecting it. With u=a-1, v=b-1, formula (1) implies

    g(G*)-g(G) >= S_0 + u S_l + v S_r + uv T,                (2)
    S_0=D+L+R+T = g(H*)-g(H),
    S_l=L+T-A_l,   S_r=R+T-A_r.

In particular it suffices to prove S_0>0, S_l,S_r>=0 for the singleton-boundary baseline. This gives an order-independent local exclusion rule, including unsafe edge additions, without assuming previous-order maxima. The three scalar coefficients are the quantities computed in the finite certificate below.

## 2. A single incomplete narrow cut: complete classification

Let k=2, with internal widths p,q in {2,3}. Let m>0 count holes in the p-by-q incidence matrix. The row degree d_u and column degree d_v of any hole uv satisfy 1<=d_u<=q-1, 1<=d_v<=p-1. Here L=R=T=m. Every hole has distance three (the boundary detours supply a path), with old number of geodesics d_u+d_v+c_uv, where c_uv counts old three-edge paths entirely within the block and is at most d_ud_v. The exact gain in same-layer geodesics is

    Q = sum_u [binom(q,2)-binom(d_u,2)]
          + sum_v [binom(p,2)-binom(d_v,2)].

Thus S_0=Q+4m-sum_holes(d_u+d_v+c_uv). Expressing Q as a sum over holes gives

    S_0 >= sum_holes (p+q+6-d_u-d_v-2d_ud_v)/2 >= 0.

The last inequality is the four-width elementary comparison, with equality only at p=q=3, d_u=d_v=2 (checked in Lean). Equality then requires c_uv=4 at every hole. All holes form a matching since every incident row and column has degree two. Two distinct holes violate c_uv=4 for each other's opposite rectangle. Hence S_0=0 precisely for a 3-by-3 cut with one hole. Finally A_l=sum_holes d_v and A_r=sum_holes d_u, so both slopes are nonnegative. They both vanish in the unique exceptional pattern. In that case (1)–(2) give equality exactly when P_l=a, P_r=b, and (a-1)(b-1)=0. Thus a single defective narrow cut is strictly improved except for the explicit one-hole 3-by-3 block with exterior consisting only of its boundary layers and at least one boundary width one. For fully narrow layers that exception has order at most ten.

## 3. Every all-width-two incomplete block

Assume w_i=2 for every internal layer and each internal cut is incomplete (otherwise split the block at complete cuts). Each 2-by-2 cut is a perfect matching or a three-edge cut. Call the latter mixing; also regard the singleton boundary joins as mixing. The two vertices of a layer can travel on distinct, uniquely determined tracks through any intervening perfect matchings. A shortest same-layer path must go toward the nearest mixing cut on the left or on the right and return: until the first mixing cut the tracks cannot meet, and at that first cut there is exactly one common neighbor on its far side. Any additional steps beyond the first such possible meeting are longer. Consequently there are at most two shortest paths for a same-layer pair (at most one per direction). Completion has three paths for the first and last same-layer pairs and four for every interior one, so the aggregate same-layer gain is at least 2k-2.

For internal layers i<j let d=j-i. If all four endpoint pairs have a monotone path, their old geodesics are all monotone, of total at most 2^(d+1). Otherwise choose a pair u,v with no monotone connection. At every intermediate layer, the forward-reachable set from u and the backward-reachable set from v are disjoint nonempty singletons F_t,B_t. Therefore every intervening cut has the two diagonal edges F_t-F_(t+1), B_t-B_(t+1), no edge F_t-B_(t+1), and possibly the reverse off-diagonal edge B_t-F_(t+1). If s>=1 such optional edges occur, there is exactly one missing monotone pair, and the total number of monotone paths for the other three pairs is 2+s (each uses at most one optional edge). The missing pair has distance d+2: one can reverse any optional edge, and parity and nonreachability rule out shorter lengths. Every path of length d+2 has exactly one decreasing step, which either reverses one optional edge (unique path for each such step), or takes a detour across the left or right endpoint layer's outer adjacent cut. There is at most one latter path per side, because the two endpoint-layer vertices have at most one common neighbor across an incomplete width-two cut or singleton join, and the remaining track is unique. Thus the missing pair contributes at most s+2, and the total at most 4+2d. If s=0 all intervening cuts are matchings, two cross-track pairs are missing. As with the same-layer argument, the shortest path for each must use the nearest mixing cut on a side of the interval; at most one per side. The total is at most six.

It follows that for each adjacent pair of internal layers the deficit in old-vs-completed geodesics is at most two, and for distance d>=2 there is no deficit, since 4+2d<=2^(d+1). The aggregate loss on adjacent pairs is compensated by the same-layer gain; hence D>=0 and S_0>0 (T>0).

For the slopes, any old internal-endpoint geodesic via x, with endpoints at depths i<=j, has i+j<=k+1 by comparison with the right-boundary route. There is at most one x-through geodesic per endpoint pair: its two arms must be disjoint outside x and exhaust the two vertices of every layer through depth i. All cuts through those doubled layers must be matchings, since an extra crossing edge would be a chord of the geodesic. The initial paired tracks are therefore uniquely determined by the shorter endpoint. If i<j the endpoint pair cannot be monotonically connected, so the forward-reachable and backward-reachable sets in layers i,...,j are disjoint singletons as above; the longer arm has a unique continuation. At most two endpoint pairs in distinct layers are nonreachable (the monotone relation has no empty row or column). Subtracting the retained first-layer pair gives

    A_l,A_r <= B_k = sum_(j=2)^k [2 min(j,k+1-j) - 1_(2j<=k+1)].

For k=2m, B_k=2m^2+m-1; for k=2m+1, B_k=2m^2+3m. In particular B_2=2, B_3=5, B_4=9, B_5=14. The formulas give B_(k+1)<=2B_k for k>=4, hence B_k<=2^(k-1) for k>=5. One missing edge implies T>=2^(k-2); for k=2,3,4 the stronger lower bounds T>=1,3,7 follow by taking one hole, a hole in both consecutive cuts, or holes in two disjoint cuts, respectively, and counting the union of forbidden selections (at k=3 the intersection is at most one, and at k=4 it is exactly one). Thus B_k<=2T<=L+T,R+T at every k. Both slopes are nonnegative. Equation (2) proves **strict improvement for all all-width-two defective blocks, without any restriction on length or exterior sizes**.

## 4. A general turn bound for narrow geodesics

Consider any layered graph of widths at most three such that every vertex has monotone paths to some vertex of every layer (as in the singleton-boundary baseline). For a geodesic P from s to t and a layer i let U_i and V_i be the nonempty sets monotonically reachable there from s and t. A vertex of P whose prefix has both increasing and decreasing steps cannot lie in U_i, because that prefix would not be shortest. Likewise a vertex with a nonmonotone suffix lies outside V_i. If a P-vertex at layer i has both nonmonotone prefix and suffix, U_i and V_i must be disjoint: otherwise joining monotone paths through a common vertex gives an s-t walk of length |layer(s)-i|+|layer(t)-i|, strictly shorter than P. Thus at most one vertex of that layer can occur in the middle part with both nonmonotone prefix and suffix. Between the first and last turns, the positions strictly between the two turn vertices have that property. They form a simple path with at most one available vertex per layer, which cannot turn (a turn would revisit the previous layer and therefore vertex). Only the first and last turn and the positions immediately inside them can be turns. **Every geodesic has at most four layer-direction changes.** With width at most two the middle positions cannot occur at all, so at most two turns suffice. No extremality assumption is used.

## 5. All mixed narrow blocks of length at least 200

Assume all internal widths in {2,3}, every internal cut incomplete, and k>=200. In the baseline H the diameter is at most k+1: routes through x or y for endpoints of depths i,j have lengths i+j and 2(k+1)-i-j, respectively, and one is at most k+1. Put N=k+1 and r=11/12.

**Spectral bound.** For any incomplete a-by-b zero-one matrix M with a,b in {2,3}, its Euclidean operator norm is at most r sqrt(ab). Indeed M is entrywise bounded by a complete matrix with one hole, which bounds its norm by applying the latter to the absolute-value input. The Gram matrix of the latter has its nonzero eigenvalues in the two-dimensional block with diagonal b-1,b(a-1) and off-diagonal (b-1)sqrt(a-1). The two diagonal entries of (121ab)I minus 144 times that block are nonnegative, and its determinant is nonnegative, for all four pairs a,b (exact finite checks in Lean and Python). Therefore the eigenvalues are at most r^2 ab. By Cauchy–Schwarz and submultiplicativity, a run of singleton selections across m incomplete cuts has at most r^m times its full product of widths as many monotone selections.

**Counting a fixed span.** For a geodesic that visits an internal layer, let its span contain k-t internal layers and z boundary layers, so h=k-t+z. For d edges set E=d+1-h>=0 (excess vertex visits); since d<=N, E<=t+2-z. Orient so the minimum layer is visited before the maximum. At least h-1 steps increase, so at most E decrease. When both signs occur, the four-turn theorem permits run-count pairs (1,1),(2,1),(1,2),(2,2),(3,2),(2,3). For b>=1 decreasing steps and at most N increasing steps, the number of sign sequences is bounded by

    N+b + 2N(b-1) + (N^2/2)(b-1) + (N/2)(b-1)(b-2).

This is obtained by compositions of the positive run lengths: the first three pairs contribute at most N+b, the next pair at most 2N(b-1), and the last two at most the indicated quadratic/binomial factors. Include the monotone sequence and sum b=1,...,E. The resulting bound is

    S_N(E)=1+NE+E(E+1)/2+NE(E-1)
              +N^2 E(E-1)/4+NE(E-1)(E-2)/6.

The single-layer singleton case is included. Once the span and sign sequence are fixed, the starting layer is fixed by the minimum. For each trace count possible vertex sets, which uniquely determine an unoriented geodesic (a geodesic is an induced path). A visited internal layer containing s>=1 selected vertices admits binom(w_i,s)<=w_i choices for widths two or three. There are at most E repeatedly visited layers. At least k-t-1-2E internal cuts have a singleton layer on both sides. Apply the spectral bound on each maximal run of such layers; all other constraints can be discarded for an upper bound. With W=product_i w_i the number of choices for this trace is at most

    W 2^(-t) r^max(0,k-t-1-2E)
        <= W r^(k-1) (1/(2r))^t r^(-2E).

There are at most t+4 spans with t omitted internal layers: t+1 without boundary layers, at most two with one boundary, and at most one with both. Thus with A=6/11, B=144/121,

    g(H)/W <= r^(k-1) sum_(t>=0) (t+4) A^t
                      sum_(E=0)^(t+2) B^E S_N(E) + 2/2^k.   (3)

The last term counts the two boundary singletons. Extending finite sums is valid because every summand is nonnegative. The double series converges (AB=864/1331<1). It is a quadratic polynomial in N with coefficients evaluated exactly by interchanging sums. For E fixed put s=max(0,E-2); the t-tail is A^s[(s+4)/(1-A)+A/(1-A)^2]. Take E=0,1 separately and E=s+2 otherwise. The remaining moments M_j=sum_(s>=0) s^j (AB)^s follow from M_0=1/(1-AB) and (1-AB)M_j=AB sum_(i<j) binom(j,i) M_i. This gives, in increasing degree in N,

    15233416966352426/13079773278275,
    22402819592523023328/6108254120954425,
    461062100733696/1189070298025.

They are bounded by 1165,3668,388 respectively. The exact integer comparison at k=200 gives (1165+3668*201+388*201^2)r^199+2/2^200 < 1/2 (approximately 0.495783). This bound decreases for all k>=200 since the polynomial at N+1 is at most ((N+1)/N)^2 times the polynomial at N and 11(N+1)^2<12N^2 for N>=201. Therefore g(H)<W/2. In H* there are W boundary-to-boundary geodesics alone; S_0>0. Also T>W/2 since the old boundary-to-boundary count is at most g(H), while A_l,A_r<=g(H)<W/2. Both slopes are positive. Formula (2) now proves strict improvement for every such block at all k>=200.

## 6. Exact short-block certificate, widths two or three

The complete local enumeration checks all width sequences for 2<=k<=5, all incomplete cuts with nonempty rows and columns, and singleton boundaries. For each cut the columns are sorted nonzero neighbor masks, with OR equal to the full row mask, excluding the complete matrix. This represents every sequence up to relabeling: choose any order on the first layer, sort columns of the next cut (thereby fixing its next-layer labels), and continue. Row order is never independently constrained. Thus every labeled block has a representative in the search, even though duplicates under isomorphism may remain.

The checker builds the whole baseline, counts shortest paths with ordinary BFS, evaluates all monotone path counts by integer DP, and obtains A_l by summing the products of x-rooted monotone counts for internal endpoint pairs whose distance equals the sum of depths, less the retained first-layer pairs (analogously A_r). Under distance equality these concatenations are simple and exhaust exactly the paths through the boundary. All counts use exact uint64_t or signed long long; for k<=7 and width<=3, maximum degree six, diameter<=8 and order<=23, so the sum of all walk counts of length <=8 from every vertex is safely in range. The full baseline is evaluated by the product of widths for distinct layers and the binomial two-edge path count for same layers.

Results (minima taken separately, ties mean S_0=0):

| k | enumerated representatives | min S_0 | min S_l | min S_r | ties |
|--:|--:|--:|--:|--:|--:|
| 2 | 78 | 0 | 0 | 0 | 3 |
| 3 | 4,434 | 12 | 6 | 6 | 0 |
| 4 | 255,054 | 46 | 19 | 19 | 0 |
| 5 | 14,675,730 | 125 | 49 | 49 | 0 |

All 14,935,296 representatives pass; the three k=2 ties are the sorted-column representations of the analytically classified one-hole 3-by-3 case. By (2), all blocks of lengths 3,4,5 are strictly improved in arbitrary exterior context, as is every k=2 block except the stated explicit exception.

Reproduction from this problem's sims directory (standard C++17 and Python 3):

    g++ -O3 -std=c++17 -Wall -Wextra -Werror block64.cpp -o /tmp/block64
    for k in 2 3 4; do
      for m in $(seq 0 $(( (1<<k)-1 ))); do /tmp/block64 $k $m; done
    done
    for m in $(seq 0 30); do /tmp/block64 5 $m; done
    for l in 0 14 28 42; do /tmp/block64 5 31 $l $((l+14)); done
    python3 bound64.py
    lean --error=warning NarrowBlock64.lean

The checked stdout is [block64-output.txt](../sims/block64-output.txt); [block64.cpp](../sims/block64.cpp) is the enumeration, [bound64.py](../sims/bound64.py) is the exact rational moment and norm calculation, and [NarrowBlock64.lean](../sims/NarrowBlock64.lean) kernel-checks the width-two interval bound, third-vertex uniqueness, scalar turn obstruction, transfer identity and positivity, single-cut and norm finite inequalities, coefficient comparisons, and threshold. Lean 4.36.0-rc2 with --error=warning passed; the printed axiom reports contain only propext and Quot.sound, or no axioms. The graph-theoretic bridges and the infinite-series evaluation are analytic, not claimed fully formalized.

## 7. Consequence and remaining scope

In an extremal graph admitting a corridor with all vertices in the displayed block having a predecessor and successor, the two complete bordering cuts enable these exclusions. An internal run of incomplete cuts necessarily has widths >=2 (a width-one layer and nonempty neighbor masks force a complete cut). The established rules exclude all such runs of all-width-two layers; all narrow mixed runs with 2<=k<=5 (apart from the single small equality pattern); and all narrow mixed runs of length k>=200. The formerly remaining mixed range 6<=k<=199 is now closed by the [all-length extension](narrow-block-all-length-agent64.md). The combined theorem does not handle arbitrary noncorridor layers or width>=4. This is a new replacement criterion and partial structural theorem for P15, not a proof of the whole problem, not an external priority clearance, and not a count change. An independent reviewer should audit the transfer and turn arguments before treating this as an accepted theorem.
