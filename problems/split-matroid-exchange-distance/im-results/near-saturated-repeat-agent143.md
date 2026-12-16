# Near-saturated rank-two flat with literal repetitions: sharp rank-three exchange bound

Agent 143, 2026-12-13, issue #4120 Lane B. **Author-level analytic theorem; independent persistent review and external priority assessment pending.** Extends A64's distinct-label one-slack theorem to arbitrary actual-label multiplicities and parallel classes. No original-solution count increment.

## 1. Statement

Let M be a rank-three matroid, X,Y compatible ordered k-tuples of bases, and L a rank-two flat. Let mu(L) be the total number of occurrences of labels in L in either tuple, counted with multiplicity. Suppose mu(L)>=2k-1. If mu(L)=2k, the exchange distance is at most 3(k-1) for every M. If mu(L)=2k-1 and the appearing labels of L are pairwise nonparallel in M, the same bound holds, with no restriction on repetitions or parallel classes outside L. Consequently it holds for **all rank-three split matroids** and all actual multiplicities whenever a rank-two flat has mu(L)>=2k-1.

The bound is attained for every k>=2 by A64's disjoint cyclic-shift example on a single long line. The proof below does not distinguish copies of a repeated actual label: all exchanges are between different labels absent from their respective destinations.

If mu(L)=2k, all rows contain an independent L-pair and one outside label. Every independent pair in L spans L, so any outside label can accompany it. Apply the rank-two diameter bound 2(k-1) to the L-pairs, and the rank-one interchange bound k-1 to the outside singletons. Hence assume mu(L)=2k-1. There is one slack row with one L label and two outsiders, and all other rows are tight with an L-pair and one outsider.

For the analytic one-slack construction assume all appearing L labels are pairwise nonparallel. Any two distinct such labels and any outsider form a basis. For independent outsiders a,b, the line cl(a,b) contains at most one appearing L label (otherwise it equals L). Outsiders themselves may be parallel in M; the proof explicitly handles that case.

## 2. Aligned slack, with repetitions

Suppose the slack index s is the same at both endpoints. Let h,h' be its source/target L labels and P,Q its source/target outside pairs. For each layer J=L,O, write W_J for total wrong memberships, T_J for total agreements. Let D_L be the maximum L discrepancy at a row. Then W_L+W_O+T_L+T_O=3k and T_L+D_L>=2, since there is a tight row when k>=2.

We give a path of length at most

    W_L-D_L + W_O-sigma,

where sigma=1 if W_O>0 and the exceptional common-outsider crossing below does not occur, sigma=0 otherwise. In every case T_O+sigma>=1. This gives 3(k-1).

### 2.1 Literal L cycles

Use the balanced directed bipartite graph of wrong/missing L incidences: row -> actual label for a wrong membership, actual label -> row for a missing membership. Extract vertex-simple directed cycles. A cycle has distinct physical rows and distinct actual mover labels; let row i send a_i to row i+1, with cyclic indices. Choose a tight pivot at index 0 (possible since only one slack row). For j=1,...,m-1 the star swap j gives a_(j-1) from the pivot and receives a_j from row j. If an internal mover a_j is already in the pivot, order swap j+1 before j; otherwise order j before j+1. These precedence relations orient a path, so have a topological order. Each internal mover is removed before it is introduced if initially present, or introduced before removed if absent. The initial outgoing and final incoming pivot labels have their prescribed presence/absence. Thus every swap is literal and every tight row keeps a distinct L-pair. The slack row, if present, changes only once from h to h'. That swap is legal whenever both h and h' are compatible with its then-current outside pair.

Each cycle of length m costs m-1, and at least D_L cycles occur because each row is used at most once in each cycle. Thus the whole L layer costs <=W_L-D_L and can be performed at any time when the two slack points are compatible with the current pair.

### 2.2 Literal outsider cycles and ordering the slack replacements

At every wrong tight singleton prescribe its unique outgoing-to-incoming outside replacement. At the slack row choose the pairing and order of its at most two replacements as in §2.3. Build a balanced directed multigraph on actual outside labels, one edge incoming -> outgoing for each prescribed slot, tagged with its physical row. Except for the explicit common-label detour below, every edge corresponds to a wrong outgoing and missing incoming. Decompose into label-simple directed cycles. Each tight row appears at most once; the slack row may appear twice. Every cycle contains a tight pivot (a cycle using only slack edges would merely permute an unchanged unordered pair, which is not prescribed). With the edges in cycle order, the current outgoing label at the pivot is the incoming label of the next slot. Swap it with that slot's outgoing label, and continue; the pivot has just one outsider and every tight row accepts every outsider. A length-m cycle costs m-1. For the slack row the only checks are its chosen one or two replacements; their actual presence/absence holds by the specified order.

When P,Q are disjoint, the two slack edges cannot be consecutive in either direction of a label-simple cycle, since no outgoing slack label equals an incoming slack label. If both edges occur on one cycle, either order can be realized by choosing a tight pivot in the relevant interval. If they occur on different cycles, order those cycles as desired. A common outsider can be retained when only one replacement is prescribed. In the special common-label detour a->c then b->a, the two edges have orientation c->a then a->b. If they lie on one cycle, they are consecutive in this order; any tight pivot outside that adjacency realizes the required order. If separate, execute the first cycle before the second. Pause after the first slack replacement for the L sort when needed. This reasoning uses actual-label simple cycles, not occurrence-distinct copies or a row-simple assumption for the slack.

Ordinarily there are W_O edges, so the cost is <=W_O-1 if W_O>0, zero otherwise. In the common-label detour there are W_O+1 edges and at least one cycle, so cost <=W_O.

### 2.3 Geometry and interleaving

If h=h', or {h'} union P is a basis, do the L sort first. If {h} union Q is a basis, it is also possible to do the outside sort first. For a fixed slack point g, outsider pairs compatible with g are precisely independent pairs in the rank-two contraction M/g; thus when P,Q are disjoint compatible pairs, some mixed pair with one from each is compatible (one member of Q cannot be parallel in M/g to both independent members of P). Choose the two replacements through such a mixed pair. When P,Q have one common label there is one replacement, and if equal none.

The remaining crossed obstruction has both {h'} union P and {h} union Q nonbases. Here h,h' are distinct and nonparallel, and the rank-two flats F=cl(P), G=cl(Q) are distinct, containing h' and h respectively. If P,Q are disjoint, choose a in P outside G and c in Q outside F, possible since each pair is independent. The mixed pair {a,c} is independent (if parallel, a would belong to G). It is compatible with both h,h': the line through c,h is G and that through a,h' is F. Replace the other member of P by c, pause for the L sort, then complete Q. If P={a,b}, Q={a,c} share a, the same argument gives the mixed pair {b,c} compatible with both points (b outside G and c outside F). Prescribe a->c first, pause for L sort, then b->a. This temporarily moves a common actual label, but the explicit ordered edges in §2.2 restore it, with at most W_O swaps. This is the exceptional common-outsider crossing. Since it has a common outsider, T_O>=1.

The claimed aligned bound follows. In particular, if the current outside pair at the slack is already compatible with its target L point, no exceptional crossing is necessary.

## 3. Choose an outside transfer path for misaligned slack

Let the source slack be s and the target slack t!=s. Use the directed bipartite difference graph of outsider incidences. Label vertices balance; row s has divergence +1, t has -1, all others balance. Each internal tight row has at most one outgoing and one incoming arc. There is a vertex-simple directed s-to-t path by the cut-divergence argument. Its physical row sequence is u_0=s,u_1,...,u_m=t with pairwise distinct actual mover labels a_1,...,a_m, where a_j moves from u_(j-1) to u_j. The source wrong incidence and target missing incidence of each mover are explicit; all original common outsider memberships are retained.

Let z be t's current outsider and g its target L point. We may choose a path whose terminal arrival, together with z, is compatible with g, possibly after first correcting one outsider-only cycle of tight rows. If the selected arrival a_m is not compatible with z relative to g, z is not common at t, since otherwise the pair would be the target pair. Both target outsiders are missing, and at least one is in a different contraction class of M/g from z. Let b be the other, compatible arrival. Remove the path arcs from the graph; the residual graph is balanced, with row indegrees/outdegrees at most one, and has the unused incoming b arc at t. Extract a vertex-simple cycle containing that arc. If it contains s, take its segment s-to-t as the alternate path; it arrives with b. If it avoids s, every row of the cycle is tight in the source, and it is disjoint from the internal rows of the original path (their difference arcs were exhausted). Correct the cycle first, in c-1 swaps for its c outsider transfers, using a tight pivot. Now z at t has been replaced by b, and the original path arrives with a_m, forming the exact target outside pair. Actual labels may occur in multiple cycles, but distinct wrong/missing row incidences keep these operations valid.

Thus in all cases the intended final arrival at t forms an independent pair with its then outsider, and that pair is compatible with its target L point. Write c=0 when no pre-cycle was used.

## 4. Paid path compression and the final duplicate repair

We transfer slack from s to t along the chosen path, fixing all m outsider transfers, with at most m+epsilon swaps, epsilon in {0,1}. The extra swap, if used, produces an L agreement that pays for it.

Consider a remaining path whose current slack i holds {h,a,b}, h in L, a its designated outgoing outsider. The next tight row j holds two distinct L labels and outsider z. A direct slack transfer swaps a for an L label of j absent at i, making i tight and j slack. If a,z are independent and neither L label of j equals h, at least one choice of retained L point is legal. If j contains h, the other L point must be sent to i and h retained; this is legal iff {h,a,z} is a basis. Thus direct failure implies z lies on F=cl(h,a): either a,z are parallel, or j contains h and h,a,z are dependent. Meanwhile b is outside F since the current slack row is a basis.

If the remaining path has more than one edge, number its movers a=a_1,a_2,...,a_m (z=a_2 at the next internal row). If direct transfer fails, there are two cases.

* Some later mover a_q (q>=3) lies outside F. Use q-2 outsider-only swaps between the next row u_1 and successive tight rows u_2,...,u_(q-1) to bring a_q to u_1 and give each skipped row its designated incoming outsider. These are literal singleton swaps; the path's actual mover labels are distinct. Now {h,a,a_q} is a basis, so a direct transfer into u_1 is possible regardless of whether its L pair contains h. That transfer fixes a at u_1, and the new slack holds the moving label a_q with its correct incoming outsider a. Continue with the shortened path u_1,u_q,...,t. All q-1 swaps paid for q-1 correct outsider transfers.

* All later movers lie on F. Use the outside cycle on the current slack and all internal remaining rows, replacing a_1 by a_m at the current slack and fixing every internal outsider transfer. Cost m-1, with a tight singleton pivot; the slack only changes once, and {h,b,a_m} is a basis because a_m is outside L but in F and b is outside F. This compresses the whole remaining path to its terminal edge with moving a_m. No extra swap has been used.

Process direct steps or these compressions until the final edge. Each processed edge gives one correct outsider at its destination, and no initial outsider agreement is destroyed. All skipped rows are already fixed in the outside layer. This maintains distinct physical remaining rows and actual movers. Only the final edge may still require a preparation.

At the final edge the intended outsider pair in t is independent by §3. Hence if direct transfer is blocked, the current slack and t share the actual L label h, and h is incompatible with the intended pair. In particular h is not the target L label of t. By compatibility, some row J has h missing in the current tuple and present in its target, since t has h as a wrong membership. J is neither the current slack nor t, both of which contain h. It is tight, with two distinct L labels; at most one is incompatible with the current slack outsider pair. Choose a compatible x from J, swap h from the current slack for x, then swap the moving outsider for h from t. Both swaps are literal: J lacked h, the current slack now has x!=h, and the retained L point of t differs from h and hence is compatible with the independent outsider pair whose line contains h. The former slack becomes tight. J retains a new correct h agreement at the endpoint of the alignment. This is epsilon=1. The case k=2 cannot have this obstruction because no missing h donor row could exist.

Thus after pre-cycle and path, all selected c+m outsider transfers are fixed, slack is aligned, and its outside pair is compatible with its target L point. Cost c-1 (if c>0) plus m+epsilon. If epsilon=1, the aligned tuple has at least one L agreement.

## 5. Global accounting

Write T_O for the original outsider agreements, T'_L,D'_L for L agreements and maximum L discrepancy after alignment. Then T'_O=T_O+c+m. Apply §2 with no exceptional crossing, so sigma=1 if W'_O>0, 0 otherwise. Total cost is at most

    3k - (T'_L+D'_L) - T_O - sigma - [c>0] + epsilon.

Always T'_L+D'_L>=2. If epsilon=1, then k>=3 and T'_L>=1. If D'_L=2 the sum is >=3; if D'_L=1, each of the k-1 tight rows has an agreement, giving >=3; if D'_L=0 all 2k-1 L memberships agree. Hence T'_L+D'_L>=2+epsilon.

The remaining credit is T_O+sigma+[c>0]>=1. If c>0 it is immediate; if T_O>0 it is immediate; otherwise c=T_O=0 and the path length m<=k-1 is smaller than the k+1 outsider incidences, so W'_O>0 and sigma=1. This proves d<=3(k-1).

## 6. All split matroids, including a parallel block on L

A disconnected rank-three matroid has only positive-rank components of rank <=2, so the componentwise rank-two and rank-one diameter results already give 3(k-1). In the connected split case, use the elementary-split hypergraph representation: nonredundant quotas of rank 1 or 2, with pairwise hyperedge intersection at most the sum of their caps minus 3. There can be at most one cap-one block P, and it is disjoint from every cap-two hyperedge. All nontrivial parallel classes are contained in a cap-one block: if a pair is not cap-one blocked, at most one cap-two hyperedge contains it, and that hyperedge has an outside completion by the representation conditions. The cap-one block, when present, is exactly the sole nontrivial parallel class. A rank-two flat containing P must be P union {x} for a single point x outside P, since any triple consisting of one P label and two distinct outside points is a basis. Loops do not appear in basis sequences.

If L contains no two appearing parallel labels, apply §§1–5. Otherwise L=P union {x}; mu(P)<=k and mu(x)<=k, so mu(L)>=2k-1 implies mu(x)>=k-1. Apply [the general one-hole theorem](one-hole-general-rank3-agent143.md). This covers the full split-matroid scope and arbitrary repetitions.

## 7. Reproduction, sharpness and next obligation

[Literal constructor](../sims/near_saturated_line143.py) implements the analytic algorithm on a basis oracle. Run with Python 3 (standard library only):

    python3 sims/near_saturated_line143.py --trials 10000 --seed 1431213

Local PASS: 10,000 seeded compatible tuples, k=2..30, projective planes over q=2,3,5 with one, two or three actual parallel copies of each outside point (one per L point). Arbitrary literal multiplicities across rows. The test exercised 8,980 misaligned cases, 349 alternate paths, 1,621 precycles, 549 prefix skips, 1,036 full path compressions, 1,007 final helper repairs, 46 common-outsider crossings, 22 disjoint-outside crossings, 18 equality paths; all swaps and exact endpoints checked. Diagnostic, not exhaustive proof; the unbounded proof above is analytic.

Sharp lower bound is the cyclic shift of disjoint rows with a single long line containing 2k-1 of the 3k distinct points, as in [A64's predecessor](near-saturated-line-agent64.md). This predecessor proves distinct-label simple M; the new literal cycle order, path compression and target-missing-h helper remove the repetition/parallel obstruction. [A143 one-hole theorem](one-hole-general-rank3-agent143.md) and the existing rank-two theorem supply the parallel-line reduction. Bai-Zhang, arXiv:2612.05473v1, Sec. 6(i) is the original unrestricted question.

A consequence is that a minimum-length counterexample to the sharp rank-three split bound must have mu(L)<=2k-2 for every rank-two flat and mu(e)<=k-2 for every actual label. This eliminates the active residual lower line and singleton quotas in a minimal-counterexample pivot argument; cap-one blocks of multiplicity k are already covered by separate P and rank-two layers. Deficit >=2 with repetitions and the general sharp conjecture remain open. No original solution count or external-priority assertion.
