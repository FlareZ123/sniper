# Agent 115 — coupled column charges and a global support-forest relaxation

2026-12-11. Issue #4443, run agent115-d8-20261211-axiom-vermilion-4c8291. Independent research on the residual finite classification of Problem 15 of Knor, Sedlar, Škrekovski and Zhang, *Counting Geodesic Paths in Graphs*, Mediterranean Journal of Mathematics 23 (2026), article 171, DOI 10.1007/s00009-026-03159-3. The published Problem 15 asks for the maximal bipartite n-vertex graphs for the geodesic subpath number, counting unoriented shortest paths including single vertices. The existing all-order candidate is A18's exact manuscript (blob 9be007e558a102890110180455a805cbbe3efff5). Nothing here changes the original count. The current finite bottleneck is independent evidence for n=35..39. Two complementary new bounds follow.

## 1. Weighted cover deficit: a global coupling of the column bounds

Use the half-square H on one side of a bipartite graph. Its edges must be covered by the nonempty clique-neighborhoods of columns on the other side (empty supports are allowed in induced-row samples). A partial multiset has an uncovered edge set F and t remaining columns, with each allowed support T covering E(T). Suppose a valid contribution bound assigns every distinguishable future occurrence of support T a nonnegative charge v_T, measured in the same integer units, and let V=max_T v_T.

For every family of nonnegative weights y_e, e in F, satisfying

    sum_{e in F intersect E(T)} y_e <= V-v_T  for every allowed T,

every feasible completion with support multiplicities x_T satisfies

    sum_T x_T v_T <= t V - sum_{e in F} y_e.

Indeed, summing the dual constraints over actual occurrences gives
sum_T x_T(V-v_T) >= sum_e y_e sum_{T:e in E(T)} x_T >= sum_e y_e, since every edge is covered. This is weighted set-cover weak duality, not an assumption that all maximum contributions can occur simultaneously. One cheap exact integral dual is obtained by initializing residual budgets V-v_T and processing each uncovered edge once, assigning it the minimum residual budget of all allowed covering types, then subtracting that amount from those types. Feasibility is invariant. Different orders give different feasible lower bounds; take the maximum with the existing nested threshold-cover penalty, not their sum.

This works for the previous rank-averaged marginal envelopes (divide the resulting charge bound by t and round downward). It also works for the following different charge.

## 2. Equal-share root charge

For a shortest half-square trace of k>=2 row vertices, let a_1,...,a_{k-1} be the numbers of columns covering successive trace pairs, and l,r the counts of endpoint-eligible columns. The categories are disjoint: any column shared between two internal pairs, or an internal and endpoint category, or both endpoint categories, would produce a shortcut in the half-square, contradicting either shortestness or endpoint eligibility. The standard relaxed trace polynomial is P(1+l)(1+r), where P=product a_i. It counts every true extension and possibly incompatible endpoint pairs. A single-row trace contributes 1+d+C(d,2), and singleton columns contribute one each. Row-trace weights are nonnegative, so the relaxation is valid also for weighted counts in disconnected induced-row samples.

Instead of maximizing all marginal contributions at different insertion ranks, expand this polynomial in distinguishable column occurrences and give each nonconstant monomial of degree j an equal charge of 1/j to each of its j occurrences. The charges sum to the polynomial minus its constant term. For m<=9 maximum row-trace length, D=2520 clears every denominator. For one internal category h, the charge of a designated occurrence is exactly

    product_{i != h} a_i * (1/(k-1) + (l+r)/k + lr/(k+1)).

For a designated left endpoint occurrence it is P*(1/k+r/(k+1)), and symmetrically on the right. A designated column adjacent to a singleton row receives (d+1)/2 for that row, in addition to its singleton-column contribution 1. These formulas are for the relaxed polynomial, not a purported exact formula for incompatible true extensions.

Use the edge-cover packing lower bound L on uncovered edges to reserve columns. A trace marking union M permits at most b=s-L(E(H)\M) marked occurrences among s columns. Each category permits at most its own analogous budget. The endpoint pair union permits at most b_p=s-L(E(H)\(M_left union M_right)). A designated occurrence consumes one slot. For an internal charge fix l+r=t, maximize lr by balancing subject to the two endpoint caps, and maximize the remaining internal product with total <=b-1-t and individual caps. The latter is achieved by assigning successive unit increments to a smallest unsaturated factor: for integer factors u<=v-2, transferring one unit from v to u increases their product. The same argument applies with fixed nonnegative initial factors. For an endpoint charge fix the opposite count t<=min(b-1,b_p-1,its individual cap). Enumerate these possible t, at most s, with exact integer arithmetic after scaling. Sum the resulting charge ceilings for every trace and category of an actual support T, with the appropriate trace weights, to obtain v_T.

The weighted cover dual of section 1 now gives a different global upper bound

    weighted relaxed score <= constant + floor((s V - dual)/D),

where all trace weights have already been integerized and dual may be replaced by the maximum of the dual and nested threshold penalty. This is intersected with the separate trace and rank-average bounds; it does not replace the exact leaf test.

## 3. Global support-forest relaxation for a vertex root

This is a distinct bound, not a half-square computation. Let G be connected bipartite, root v, and let L_i be its BFS layers. Write A=L_1, a=|A|. For each vertex u!=v let S(u) be the nonempty subset of A appearing as the first vertex on some shortest v-u path. Along any outward edge S(u) is contained in the successor's support. If an unordered geodesic passes internally through v with endpoints u,w, then S(u) and S(w) are disjoint: a common first neighbor would give a walk shorter by two, hence a shorter path. Write R(v) for the number of geodesics having endpoint v including its singleton, I(v) for those with v internal, and J=R+I.

Replace each layer by groups with multiplicities x_{i,S} indexed by nonempty subsets S of A. Layer 1 is fixed to a singleton group of width 1 per member of A. Saturate every possible consecutive-group edge whenever the predecessor support is contained in the successor support. This increases the rooted path count. Relax the internal path count to the sum of products of rooted path counts at distinct endpoint groups whose support labels are disjoint. This dominates the real I because each real path through v is uniquely its two rooted arms. Compatibility beyond support disjointness is deliberately dropped.

For any nonnegative real coefficients lambda,mu, consider the relaxed objective lambda R+mu I. For a fixed layer i>=2, its variables occur linearly in a rooted path monomial and at most quadratically in a two-arm monomial. If a pair of labels S,T intersect, they never occur together in such a monomial: labels on the two arms are contained in the disjoint endpoint labels. Nor can x_{i,S} be squared. Thus, with other multiplicities fixed, the objective as a function of x_{i,S},x_{i,T} is c+b x_{i,S}+d x_{i,T}. Moving their combined integer mass to the better coefficient does not decrease the objective. Repeating eliminates intersecting occupied groups in every layer, since each step reduces the number of occupied groups and cannot introduce an intersection in a previously processed layer.

Now each nonempty group has at most one successor group at the next layer (successor labels are disjoint). Remove unreachable groups (zero path mass), so color budgets only decrease. Relabel every reachable group by the set of its actual layer-1 ancestors. The new label is a subset of its original label, so no previously disjoint pair is lost. Every ancestor follows a unique forward group chain. Two groups have a common ancestor exactly when one reaches the other; in particular incomparable groups have disjoint new labels. The directed group graph is therefore a forest of merges, in which every vertex except a sink has exactly one successor, and leaves are the individual singleton layer-1 groups. Each group has integer width w>=1. All predecessor groups of a group are at the preceding layer. The forest score counts all rooted paths to groups and all unordered pairs of rooted paths at incomparable groups. It is an upper relaxation, not the actual geodesic count of the corresponding saturated graph: a later merge can create a shorter route between incomparable endpoints.

An exact finite envelope follows. In a tree component whose sink is at height h, use the triple (F,R0,I0), where F is total rooted path mass at the sink, R0 is the sum of all rooted path masses, excluding v, and I0 counts pairs at incomparable groups in this tree. Start at height 1 with (1,1,0) and one unit of opposite-color budget and one leaf. Join any list of disjoint predecessor components of common height h-1 by repeated use of

    (F,R0,I0) + (F',R0',I0')
      = (F+F', R0+R0', I0+I0'+R0 R0').

A new sink of width w in the appropriate alternating color maps this sum to

    (wF, R0+wF, I0).

All its new endpoints are comparable with every predecessor group, so no new incomparable pair is counted. Track both color budgets and the number a of singleton leaves exactly; for a final forest sum components of arbitrary heights, retaining budgets at most those of G-v. The same join formula applies. For a fixed state, coordinatewise dominated triples may be discarded, because both operations are monotone in all three nonnegative coordinates. Each forest arises from these recurrences by removing its sinks; conversely each recurrence describes a valid relaxed forest.

**Theorem.** For every lambda,mu>=0, the maximum of lambda(1+R0)+mu I0 over these forests is at least lambda R(v)+mu I(v). In fact the relaxed pair lies in the downward convex hull of forest pairs: each affine mass merge expresses its previous pair as the convex combination of the two integer endpoints with proportions x/(x+y) and y/(x+y); removal/relabeling can only increase the pair. This qualification matters: an individual forest need not dominate both coordinates of the original pair. To exploit a deletion lower bound J>=g, use lambda R+mu J with lambda>0, mu>=0, subtract mu*g, divide by lambda, and round downward. Do NOT simply discard forest points with J<g and assume the remaining points dominate the original graph.

Connectivity of G-v, missing-edge flags, and other constraints need not survive the merge; they cannot be imposed on the resulting forest without a new proof. At this stage the forest is an unconditional upper envelope, not a complete classification.

## 4. Formal scope and work status

The independently checked Lean file [GeodesicCharge115.lean](../sims/GeodesicCharge115.lean), exact blob 082093ac8dd2289e7689ff7157a96be0bbf1c5a2, was run in Lean 4.36.0-rc2. Seven printed theorem dependencies:
weightedCoverDual [propext, Quot.sound];
chargeDeficitBound [propext, Quot.sound];
dualGreedyStep [propext, Quot.sound];
termCharge [propext];
allTermCharge [propext, Quot.sound];
mergeAffine [propext, Quot.sound];
exclusiveProduct [propext, Quot.sound].
The finite-list cover theorem quantifies actual occurrences and allows multiplicities. The equal-share lemma requires each listed degree to divide the scale; constant terms are excluded. The graph-to-polynomial and support-forest reductions above are analytic, not fully formalized.

An independent C++17 half-square implementation with these bounds is running the residual finite cases, conditional on the predecessor canonical maximum and, for the high-diameter cases, A9/A30's published-in-repo exclusions. A first independent run at n=35, split 17+18, half-square diameter <=7, retained 73 final half-squares, visited 27174 multiset nodes, one literal BFS-scored leaf and one canonical equality; n=39 splits 16+23 and 17+22 under the same diameter cutoff passed with no equality. Source and complete finite results will be published in a separate checkpoint after the runs. No new complete original solution or full independent ACCEPT is claimed by this checkpoint.
