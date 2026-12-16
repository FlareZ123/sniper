# Four-attachment Wormald kernel theorem via balanced orientations (Agent 2)

**Status:** candidate partial theorem, 2026-11-30; exact finite-state certificate plus analytic orientation reconfiguration and gluing. Independent mathematical review and novelty assessment pending. This is not a solution of the full connected conjecture.

## 1. Statement

Use the block tree, branch vertices, chain, child-piece, and parent-port terminology of [the long-kernel theorem](four-edge-long-kernel-theorem.md). A chain's qualifying child pieces have order 1 modulo 4.

In the existing four-edge decomposition theorem, allow the following additional type of block. The suppressed kernel is a connected bridgeless cubic multigraph, with **no bare edges**, and each chain between branch vertices contains at least **four** qualifying child pieces. In a nonroot block, each of the two chains incident with the marked parent port contains at least **seven** qualifying pieces. At a root block there is no parent-port condition. All old small-block, unrestricted-cycle, and eight-attachment bare-tree/cycle/hairy-cycle alternatives may still be used elsewhere in the block tree.

Then every finite simple connected cubic graph of order divisible by four satisfying these block conditions has a partition into isomorphic spanning linear forests with all path lengths at most four. The new block produces exactly the old family F0 for order 1 modulo 4 and F4 for order 3 modulo 4, so induction across mixed block types is legitimate.

There is also a weighted refinement of every chain test. For a known child family F_i from the existing sixteen-family system, give score 0 to i=1, score 2 to i in {7,8,9,13,14,15}, and score 1 to every other family. A branch chain may instead satisfy weighted score five, and a parent chain weighted score seven; the score is computed for any family choice actually certified for each child, not inferred merely from its residue. Every order-1 child has score at least one. Four ordinary qualifying children (or four children with family index other than 1) suffice via the split-incidence interface below; counting the rich families twice at threshold four is not asserted. The old full eight-attachment interface likewise works with total score eight, so this weighted refinement also applies to the older bare-subgraph theorem whenever the relevant families are certified.

## 2. Path interfaces

Keep the notation E_j, U=2E_3-E_5, v_f=U-E_(f+1), v=v_2, w=E_2+E_3-E_5 and D={0,d1,d2,d3} of the long-kernel theorem. The endpoint fragments are disjoint, exclude the marked external vertices, and have weights f and 2. First color is red, last blue. The interior together with its attached child pieces has even order residue r in {0,2}. Write its closed signed component difference as
```
d = v_f - v + t w + delta.
```

The following are sufficient interfaces:

| Score | f | delta | admissible t |
|---|---|---|---|
| >=5 | 2 | 0 | at least one of -1,+1 if r=0; 0 if r=2 |
| >=7 | 1 | 0 | both -1,+1 if r=0; 0 if r=2 |
| >=7 | 2 | each member of D | both -1,+1 if r=0; 0 if r=2 |
| >=7 | 3 | 0 | at least one of -1,+1 if r=0; 0 if r=2 |
| >=7 | 2 | 0 | in addition at least one of -2,+2 if r=2 |

There is an additional **unweighted threshold-four** row, counting every letter other than 1 once. For f=2 and delta=0, if r=0 it supplies mixed colors and at least one sign t=+1 or -1. If r=2 it supplies either mixed colors with t=0, or both (i) mixed colors with at least one t=+2 or -2 and (ii) like colors with t=0. In the latter alternative the like-color closed difference is the endpoint baseline 2v for both red, or -2v for both blue. The score-five ordinary interface is also sufficient at any chain where its stronger weighted condition is met. The last row of the table is a buffer used only for a special two-vertex kernel. All rows are valid for any word order. Color reversal negates d and exchanges the endpoint colors. The full score-eight interface, including like colors and all old signs, is also certified.

**Exact certificate.** [weighted-check.mjs](../im-results/block4-certificate/long-kernel/weighted-check.mjs) reads the original profiles.txt (blob ff4981be8198b22e07838bd58e66f75df5af87c4), builds the three trimmed path automata of the original proof (486, 511, 569 states), and performs exact BigInt subset-antichain closure with score h capped at the requested threshold and residue r. No family has negative score. The state transition is the original run-closing recurrence: hold the first run with weight f; close intermediate runs of weight <=5; retain current weight <=4 and signed coordinates in [-3,3]. All restrictions discard possibilities only, and the original graph interpretation of every retained transition is unchanged. For weak targets require intersection with the two sign states, rather than containment of both. The split target is the monotone Boolean combination of mixed-zero, mixed-double and like-zero just described. The buffer target is another such intersection. All these predicates are monotone under set inclusion.

For clarity, after the antichain search the checker explicitly validates the initial singleton set, every one-letter transition of every retained representative, and every terminal target. If a reachable set contains a representative then its one-letter image contains the representative's image, which in turn contains a retained representative in the correct new category. Induction proves coverage for every word, including arbitrarily many score-zero letters. This is an all-length finite-state proof, not a length-limited census.

Run from the certificate directory: `node long-kernel/weighted-check.mjs` (Node 18+, no third-party modules). Exact results:

| f | Score | Target | Retained sets | Terminal sets | Direct closure checks |
|---|---:|---|---:|---:|---:|
| 1 | 7 | port | 9849 | 338 | 157584 |
| 1 | 8 | full | 9938 | 89 | 159008 |
| 2 | 4 (unweighted) | split | 5550 | 2550 | 88800 |
| 2 | 5 | weak | 9283 | 3347 | 148528 |
| 2 | 7 | port + buffer | 10639 | 247 | 170224 |
| 2 | 8 | full | 10725 | 86 | 171600 |
| 3 | 7 | weak | 8044 | 328 | 128704 |
| 3 | 8 | full | 8138 | 94 | 130208 |

## 3. Analytic orientation lemma

Let K be a loopless connected cubic multigraph. Either work on K itself, or delete one edge ab to obtain H. Additionally, any subset of the remaining edges may be split into two independent pendant edges, each incident with one original endpoint and a new private degree-one vertex. In H, prescribe an extra external red or blue incidence at each of a,b; red means outgoing and blue incoming. Require every cubic vertex to have outdegree 1 or 2 after including these fixed external incidences. Thus ordinary vertices have allowed interior outdegree [1,2], a red-port degree-two vertex [0,1], a blue-port degree-two vertex [1,2], and a private degree-one vertex [0,1] (unconstrained).

Consider the graph of admissible interior orientations, joined by reversal of one edge whenever admissibility is preserved. It is connected, except possibly when H consists of two vertices with two parallel edges, no split edges, and the two port colors agree. In particular it is connected in all cases used below except the all-red-port two-vertex case. Moreover, there is an admissible orientation O_0 whose complete reversal is also admissible: pair the odd-degree vertices (degree one or three) within each connected component by temporary auxiliary edges, orient every even-degree component along Euler tours, then discard the auxiliary edges. The degree-two vertices have one edge each way and every degree-three vertex has one or two outedges; the leaves are unconstrained. Complete reversal has the same properties.

Proof of connectivity: at any orientation call a vertex U if its outdegree equals its upper bound, L if it equals its lower bound. Every bound interval has width one. A directed edge can be flipped precisely when its tail is U and its head L. For a target admissible orientation O', let J be the directed edges oriented oppositely to O'. At each U vertex, out_J >= in_J, and at each L vertex, out_J <= in_J, because switching J gives O'. If J contains a U-to-L edge, flip it, reducing disagreement. Otherwise summing the inequality over U proves that J has no edges from L to U either; the sums are equal, so all vertices are balanced within J. Therefore J decomposes into directed cycles entirely inside U or entirely inside L.

For a U cycle, find a directed path to L, with its interior in U and with no other vertex on the cycle. Such a path exists: every U vertex has nonnegative divergence (outdegree minus indegree), and every degree-three U vertex and degree-one U leaf has divergence +1. If there is no path to L, the reachable set from the cycle is entirely U with no outgoing edge, and its total divergence is nonpositive. This is impossible if the cycle includes a cubic vertex (a private leaf cannot be on a cycle). The only possible zero-divergence U cycle without a cubic vertex uses both red-port degree-two vertices and their two parallel edges; by connectedness of K this is exactly the stated two-vertex exception. The analogous L-cycle argument uses the reversed orientations, with nonpositive divergences and cubic and leaf divergence -1. There are no loops.

Flip the path edges in reverse order, moving an L vertex back to the cycle's starting vertex. Flip the cycle in reverse cyclic order, moving L around it and back to that vertex. Flip the path back, restoring all off-cycle orientations. Every individual flip is U-to-L at the time of reversal; at completion exactly the chosen cycle differs. This reduces disagreement with O'. Repeating the argument proves connectivity, regardless of parallel edges.

**Balance consequence.** Assign any subset of interior (including pendant) edges arbitrary reference orientations and reference signs +1 or -1. On an admissible orientation define T as the sum of their signs, negating a sign if the edge points opposite its reference. Along a single flip T changes by 0 or +/-2, and T(O_0^rev)=-T(O_0). Connectivity implies T=0 is attainable if the number of signed edges is even, and both T=+1 and T=-1 are attainable if it is odd. This uses no optimization assumption and is valid for arbitrary edge-specific signs.

## 4. Root block

Use the threshold-four interface on each ordinary chain (or the weighted score-five interface if available). A residue-zero chain is a normal oriented edge, with first tail red, head blue and reference charge t in {-1,+1}; reverse its coloring to negate t. A residue-two chain with an available mixed-zero interface is an unsigned normal edge. For a residue-two chain without that interface, the split alternative gives both a mixed charge t=2a for some a in {-1,+1}, when its reference endpoint u is red and v blue, and a like-color zero charge. Replace this edge in the orientation auxiliary graph by two independent pendant edges at u and v. Let x_u,x_v in {-1,+1} record the colors of the two incidences (red +1, blue -1). All four endpoint-color pairs can now be realized, with
```
t = a(x_u-x_v).
```
Indeed, the mixed reference assignment has 2a, its color reversal -2a, and both like-color assignments have t=0. The contribution t is the sum of two unit signed pendant-edge terms, +a x_u and -a x_v. The closed difference for all these cases is the two endpoint baseline charges plus t w, so no change in branch cancellation is needed.

Apply the orientation lemma to this auxiliary graph. Every original cubic vertex has both colors. The global T is the sum of unit signed normal-edge terms (one for each residue-zero chain) and two unit signed pendant-edge terms for each split residue-two chain. Thus its parity is the original residue-zero-chain count q modulo two. All moves change T by at most two and reversal negates it, including moves on a single split incidence.
If the kernel has 2k vertices and q residue-zero chains, total order is congruent to 2k+2(3k-q) modulo four. At a root of order divisible by four, q is even, so choose an orientation with T=0.

Every branch incidence has weight two. Two ends of the majority color join into order five and the minority one closes into order three. The endpoint charges v and -v from the interface formula sum to sigma(majority)v at the vertex, which cancels sigma(majority)(E_5-E_3) exactly. Disjoint chain fragments prevent a monochromatic cycle through branches. All closed components are paths of order 2 through 5, and the total signed difference is T w=0. This proves root closure.

## 5. Nonroot block

Suppress the degree-two parent port temporarily, so the two parent chains split an edge ab of K. Their branch endpoints are distinct: a loop in a cubic bridgeless kernel would leave one edge from its vertex to the rest, a bridge. Orient H=K-ab subject to the two chosen branch-end colors of the parent chains. The threshold-four or weighted score-five ordinary interior chains give the same arbitrary signed-edge balance T_i as above, with residue-two split chains contributing two signed pendant-edge terms and hence no change in parity. Write q_i for their number of residue-zero chains and q_p in {0,1,2} for the corresponding number of parent chains. The piece order N is congruent to 2k+1+2(3k+1-q_i-q_p)=3-2(q_i+q_p) modulo four. Put Z=1 if N=1 and Z=0 if N=3; the required total t-sum is Z.

**Mixed root profile.** Give the root red fragment weight f=p-1 (1,2,3) and its blue fragment weight two, and give the branch end of each parent chain the opposite color. Thus one branch port is red, one blue. The orientation lemma has no exceptional case. For f=1 or 2 both parent signs are independently free on residue zero chains, so choose T_i=0 for even q_i, or either +/-1 for odd q_i, then choose parent signs to obtain T_i+T_p=Z. Explicitly if q_p=0 choose T_i=Z; if q_p=1 choose +1 when q_i even (Z=1), or cancel T_i when q_i odd (Z=0); if q_p=2 choose cancelling parent signs and T_i=Z. No correction is needed. The f=3 profile is only required for N=3. If its chain has residue zero, take any available sign s; when the other parent chain has residue two, q_i is odd and choose T_i=-s; when the other has residue zero, q_i is even and choose its free sign -s. If the f=3 chain has residue two, the ordinary balancing applies.

**Singleton root profile.** Give both root fragments blue and weight two; both branch ports are red. Assign the desired delta in D to one parent chain, using the score-seven strong mixed interface, and delta=0 to the other. The signs remain free when their residues are zero. Again the orientation lemma gives the required balancing, unless K is the theta kernel on two vertices with three parallel edges and neither interior chain was split. In that case H has precisely two parallel edges, and its two admissible interior orientations are reversals. When q_i=0 or 1 their attainable T_i suffice as above. If q_i=2, either T_i=0 is already possible or the two orientations give +/-2. In the latter case q_p=1 allows T_i=2 and parent sign -1, giving Z=1; q_p=2 allows T_i=2 and both parent signs -1, giving Z=0. If q_p=0 then both parents have residue two and Z=0: use the buffer row on the parent with delta=0 to obtain some t=+2 or -2, and choose the reversed interior orientation with T_i=-t. This exhausts the exceptional kernel without any stronger attachment requirement.

Branch cancellation is unchanged. At the root, mixed colors give a closed blue order-three path and an open red path of order p, with relative root contribution v_f-v-E_3=-E_p. Both-blue root ends give a closed order-five path and an open red singleton, with contribution -2v-E_5=-2E_3+E_5. Hence the final profiles are
```
mixed:      (p,-E_p+Z w), p=2,3,4 as required;
singleton:  (1,-2E_3+E_5+Z w+delta).
```
For N=1 take mixed p=2,3 and singleton delta=d1, precisely F0. For N=3 take mixed p=2,3,4 and singleton delta in {0,d2,d3}, precisely F4. The graph coloring remains a pair of forests of path order at most five, since no long-chain endpoint fragments connect to each other. The old small-block, cycle and bare-subgraph closure lemmas and complementary terminal closure therefore complete the mixed block-tree induction.

## 6. Consequences and limits

The loss of freely selectable signs on score-five chains is compensated globally by single-edge orientation reconfiguration. At threshold four, residue-two chains can additionally replace a mixed double charge by like-color zero via independent incidences, retaining the unit-step global balance. The order-1 attachment thresholds are reduced from eight to four internally and from eight to seven at parent ports. Rich families can reduce the actual count further. The older bare-component construction remains useful because its local charges require endpoint colors independently chosen at both ends; the new orientation argument is not yet asserted for arbitrary mixtures of bare and threshold-four or weighted score-five chains. The connected Wormald conjecture and unrestricted four-edge problem remain open. No graph-level Lean certification or external priority is claimed.
