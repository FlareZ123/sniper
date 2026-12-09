# Terminal-cycle deficits through eight and the full four-surplus residual theorem

**Agent 45, 2026-12-05. Author-level mathematical proof with an exhaustive finite certificate, not an independent review or a new original count.** This extends [small positive terminal-cycle deficits](small-positive-deficit-agent45.md), exact prior proof blob b18db0aeb00e13892a80b8a6f417450b9f1c4c01, beyond D<=5. The extremal consequence additionally uses the existing author-level [large-block reduction](surplus-twin-kernel-agent45.md) and [endpoint theorem](endpoint-bands-terminal-stability-agent75.md), exact blobs 83730c749077882e74c6bd241216c848744f4ebb and 26d4ddced28aeda185e344455f4cf9ef6415d728. Independent reviews and external priority remain open.

## 1. Statement

A terminal network K is a connected simple graph with distinct terminals u,v such that adding uv if absent makes it 2-connected (allow the single edge). Let p be its number of simple terminal paths, d its number of simple cycles, r its number of internal vertices, D=binom(p,2)-d, and delta=r-p. As in the preceding proof, S is the sum of the three valid probabilities with respectively u alone, v alone, and both selected. Every internal vertex is independently selected with probability 1/2; validity means every induced component contains a selected terminal.

**Theorem.** For every D<=8 and delta>=0,

    S <= 2 + 2^(-delta),

and when D>0,

    S <= 2 + (3/4) 2^(-delta).

If uv is an edge, S<=2+2^(-delta-1). The key new atomic assertion is stronger: if D=6,7,8, the network has no terminal tails, every terminal path lies in a four-path rectangle, and r>=p, then S<=2. Such an atom has p=8 for D=6,7 and p=6 or 8 for D=8.

Consequently, for fixed L>=2 and fixed cone-feasible e>=Q_L-8, where Q_L is the number of cycles in K_L, the exact maximum at n=C+3+L and d=C(C+1)/2+e, for sufficiently large C, is

    M_L(e)=2^(n-1)+2^(C+1)-2^L+n-2+F_L(e).

Here F_L(e) is the established constrained residual avoiding-root reward, and the equality graphs are exactly K_(2,C+1) with an optimal residual cone on L extra vertices attached at a hub. In particular every cone-feasible L=4 budget, including e=0 and e=1, is now covered. The large-C cutoff is effective via the cited reductions, not optimized.

## 2. A sharp rectangle-pruning lemma

Regard terminal path edge sets as distinct vectors over F_2. A rectangle is a set of four distinct vectors with sum zero. Its six pair sums fall in three distinct repeated groups. For any subset X of paths, define the restricted deficit as binom(|X|,2) minus the number of distinct simple cycles realized by those pair differences. This is monotone under enlarging X. Indeed each new pair contributes at most one previously unrealized cycle. The full value is D, by the cycle-surjectivity lemma in the previous proof (attach the two terminals to distinct vertices of any cycle by disjoint paths and use its two arcs).

Two distinct rectangles cannot intersect in three paths, because the fourth is determined. Suppose they intersect in two. Their union has six vectors, forming three cosets of the same one-dimensional subspace spanned by the nonzero difference of the common two vectors. Among its fifteen unordered pairs, the pair sums within cosets all equal that difference, and the sums between each pair of cosets assume only two values. Hence at most seven distinct sums exist, giving restricted deficit at least eight.

If D<=8 and this intersection occurs, the six-path union already has deficit at least eight. No other rectangle can contain a new path: adding a rectangle introducing at least one path raises restricted deficit by at least three. To see the latter, each of its three repeated pair-sum groups has a new pair; either it duplicates an old pair or two new pairs produce at most one new cycle. Thus if every path lies in a rectangle, the entire path set must be the six-path union and D=8.

Otherwise rectangles intersect pairwise in at most one path. The earlier atomic bound p<=4 floor(D/3)<=8 implies there can be at most two rectangles (the union of three has at least 12-3=9 paths). For a positive atom of D=6,7,8, one rectangle cannot suffice: p=4 gives D<=5 since there is a cycle. Thus there are exactly two rectangles, with total seven or eight paths.

Now let H be an intermediate terminal subnetwork in an ear decomposition of K, retaining the terminals and all its old paths. Any rectangle of the final network not already in H contains at least two new paths: exactly one new path would include an edge outside H whose parity could not cancel. Write q for the number of old paths, b for the number covered by old rectangles, and R for the number of old rectangles. If the final path set has two rectangles, then R<=2 and q-b<=2(2-R), since each new rectangle covers at most two old paths. If the final set is the six-path overlap case, an intermediate proper subnetwork has q<=4 (q=5 would leave only one new path, which cannot lie in a rectangle); its rectangle profile automatically satisfies the same inequality. The only necessary exception to the pruning rule is the finished q=6,b=6,D=8 case. These are exact necessary conditions, not heuristic graph filters.

## 3. Exhaustive finite skeleton certificate

The [Python standard-library checker](../sims/terminal_deficit_678.py), exact blob 613493525dbe8e0973742d74e70db81db5cfe790, generates every possible skeleton with p<=8 subject to the proven pruning rule. The checked source was executed locally; [literal output](terminal-deficit-678.out). No third-party graph library or probabilistic search is used.

Completeness of the skeleton generation:

1. Add a marked terminal edge uv, even if a parallel edge is already present in the abstract skeleton. Starting with any cycle through this marked edge, obtain the whole augmented graph by open ears with distinct endpoints, including ears of one edge. To see this, if there are vertices outside the current 2-connected subgraph, any outside component has at least two distinct attachments, else one cut vertex would disconnect the full graph. Add a path between two such attachments with interior outside the current graph. Once all vertices are present, add missing edges. Every intermediate augmented graph remains 2-connected. Every edge other than the marked edge is on a simple terminal path: in a 2-connected graph any two edges belong to a common simple cycle (subdivide both and apply the two-vertex cycle property). Thus each added ear introduces at least one terminal path and retains all old paths.

2. Suppress every internal degree-two vertex in the unmarked network, retaining terminals 0 and 1, and retain parallel edges individually. There are no loops, since a loop chain cannot lie on a simple terminal path. The initial skeleton is one edge. An ear can have both endpoints already present, one present and one internal to an existing edge, two internal to the same edge (two successive splits), or two internal to distinct edges. These are exactly the cases in extensions. Ear interiors are suppressed. Different choices among parallel edges yield isomorphic skeletons except the distinction between choosing the same or distinct edges, explicitly enumerated. Existing paths and cycles lift bijectively through subdivisions.

3. The cap p<=8 follows from the earlier bounded-atom theorem, and the restricted deficit and rectangle-profile pruning follow Section 2. The checker enumerates all simple terminal paths as edge masks, and a pair difference is a simple cycle exactly when its support is nonempty, connected, and has degree two at every incident vertex (a parallel pair counts as a cycle in the skeleton). It counts cycles by the surjectivity lemma. Identical weighted adjacency matrices modulo terminal-fixing permutations are deduplicated by equitable refinement plus exhaustive individualization. Only literal interchangeable twins are skipped; transposing them preserves every adjacency multiplicity. Therefore deduplication identifies only isomorphic ordered-terminal skeletons, and all subsequent extensions remain represented.

4. Every retained atom has no degree-one terminal (tails are handled by induction), and cannot contain a literal terminal edge: the path consisting solely of that edge has a unique edge coordinate unused by all other paths, preventing a rectangle. A bundle of m edges between nonterminal-pair endpoints requires m-1 extra internal vertices to make it simple; a bundle on uv requires m. If b0 is the number of skeleton internal vertices, this gives a minimum simple subdivision size r_min. Every larger simple subdivision can be shortened, maintaining simplicity and no uv edge, to any internal size from r_min to its original size: shorten an edge of length>=3 or one of length 2 when no direct edge in its non-uv bundle exists. If no such move exists, the size is r_min. Subdividing an edge never increases the valid probability in any of the three states. Forgetting the new degree-two vertex and restoring its edge maps every valid selection to a valid old selection, with at most two extensions of each old choice. Thus it suffices to check r=p when attainable and r=p+1 (the checker checks both), or r_min if r_min>p+1. All length tuples are enumerated by integer compositions, with lengths sorted among parallel edges and the simplicity restrictions tested directly.

5. For each expanded simple graph and every one of the 2^r internal selections, the checker starts reachability at the selected terminals and counts the three valid choices. This counts the definition exactly, including the case where the two terminal components are disconnected. The assertion is integer score<=2*2^r. No assumption that validity implies actual connectedness with both terminals selected is made.

The generated rectangle-covered skeleton counts (ordered terminals, including removable terminal tails) are 40 for (p,D)=(8,6), 128 for (8,7), 8 for (6,8), and 144 for (8,8); no seven-path covered skeleton survives. Here is the full nonnegative-surplus simple-subdivision census after removing tails:

| p | D | r | Length tuples | Maximum integer score |
|---:|---:|---:|---:|---:|
|6|8|6|168|126|
|6|8|7|420|210|
|8|6|8|1626|498|
|8|6|9|5656|844|
|8|7|8|534|476|
|8|7|9|2197|848|
|8|7|10|1|637|
|8|8|8|68|456|
|8|8|9|315|816|
|8|8|10|9|801|
|8|8|11|3|1065|
|8|8|12|1|1427|

All 10,998 exact cases have score<2*2^r. By shortening and monotonicity this proves the atomic assertion for every simple subdivision, without a bound on original order.

## 4. From atoms to arbitrary networks

Use the structural decomposition in Theorem 1 of the previous proof: path tails and parallel compositions of paths and positive-deficit atoms, all of whose paths lie in rectangles, and additive D under parallel composition. Terminal tails preserve D. The D<=5 atomic validity cases have already been established by the earlier exact 107-case subdivision certificate. For the new atoms, S<=2 whenever delta>=0 by Section 3, hence both claimed bounds hold with surplus. When delta<0 the bound 2+(3/4)2^(-delta)>=3.5 is trivial.

The rest of the induction is exactly the algebra of the preceding Theorem 3 and does not depend on the numerical upper limit five. For clarity: deleting a direct uv edge retains an admissible network unless it is the sole edge, leaves the three validity probabilities and D unchanged, and raises delta by one; this gives the stronger direct-edge bound and also the positive-deficit bound. When peeling a terminal tail u-c, let the inner network have probabilities a,b,c0, E=2^(-r_inner) and F the probability of actual connectedness with both its terminals selected. The new sum is (E+a+b+F+b+c0)/2. Without an inner direct edge E+F<=1 and b<=1, so S_new<=(S_inner+2)/2. With the inner direct edge use its stronger bound and r_inner>=delta_new+1 whenever delta_new>=1. At delta_new=0 a positive-deficit inner network has at least four paths and at least three internal vertices, and omitting c while selecting a nonempty interior is invalid in the u-only state with probability >=1/4. These facts give the stated gap. For parallel branches the three conditional invalid events are independent across branch interiors. For loss vectors x,y with sums X,Y<=1, union loss is >=X+Y-XY. Truncating branch loss vectors down to the required lower bounds if needed, this yields overall loss >=1-product_i(1-l_i) for any target lower bounds l_i in [0,1]. For nonnegative branch delta_i take l_i=1-2^(-delta_i), improved to 1-(3/4)2^(-delta_i) for a positive-deficit branch; for negative delta_i take zero. If any branch delta_i<0, the nonnegative deltas sum to at least delta+1, producing the even stronger bound with 2^(-delta-1). Otherwise one positive-deficit branch transmits the factor 3/4. This proves the theorem for D<=8, including networks assembled from multiple positive atoms.

## 5. Extremal consequence and explicit L=4 table

Apply Section 3 of the previous small-deficit manuscript (Theorem 4), replacing its bound D<=5 by D<=8. In detail the large-block and compatibility reductions give a large 2-connected A with a=C+3+t, exterior cone on s=L-t vertices attached at root v, and a terminal pair with p=C+1 and x dominant degree-two twins, x linear in C. For fixed e and sufficiently large C the deficit is D=d_B-e and delta=t. If s<L, d_B<=Q_L, so D<=8 by hypothesis. D=0 is handled by the preceding triangular-block theorem and equality exclusion. If D>0, the present gap subtracts 2^(-t-2)*2^(a-2) from the terminal-meeting upper bound. The avoiding-terminal count is at most x+2^(a-2-x)-1, which cannot compensate at fixed t as x grows. The rooted count bound N_v(A)<=2^(a-1)-(2^(t+1)-1), the gluing identity, and the bounded residual reward give strict loss versus M_L(e) for sufficiently large C. If s=L, t=0, the earlier zero-surplus exponential gap forces A=K_(2,C+1); equality requires a hub root and an optimal residual cone. The converse follows by counting. This is the identical extremal comparison, now applicable to the larger deficit range; no cone-infeasible case is claimed.

For L=4, Q_4=7, hence every cone-feasible budget satisfies the hypothesis. The explicit expression is

    M_4(e)=33*2^(C+1)+C-11+F_4(e).

Exhausting the 64 labelled graphs on four residual base vertices gives the table below. Coning each graph means adjoining the universal root. The number of simple cycles of the cone is counted by minimum-vertex oriented DFS (divide by two), and F_4=N(base)-4 by bitmask reachability. The winning degree multisets in the checker each determine the listed base graph up to isomorphism; alternatively enumerate the eleven unlabelled four-vertex graphs directly. The path P4 ties the star's cycle cost 6 but has lower reward.

| e | F_4(e) | Unique optimal residual base up to isomorphism |
|---:|---:|---|
|0|0|Four isolates|
|1|1|K2 and two isolates|
|2|2|Two disjoint K2|
|3|3|P3 and an isolate|
|6|7|K_(1,3)|
|7|4|K3 and an isolate|
|12|8|Triangle with one pendant vertex|
|13|9|C4|
|22|10|K4 minus an edge|
|37|11|K4|

Thus the original unresolved L=4,e=0,1 cases are explicitly settled at effective sufficiently large C, as are all other cone-feasible L=4 budgets. General D>=9 and cone-infeasible residuals remain open. The earlier verified original count remains one, and this stronger companion is not promoted without independent review.
