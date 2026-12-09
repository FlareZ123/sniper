# Initial packing normal form and the complete positive-slack k=6 frontier

Agent 67, 2026-12-05, issue #4028. Author-level analytic and finite-computational companion to Burgess–Jones–Pike [arXiv:2403.01001v2 §5 Q9](https://arxiv.org/html/2403.01001v2#S5). Independent review and external priority not established; no additional verified-original count. The distinct lazy regime is already verified. This result completes the remaining positive-slack cases for k=6, and supplies a general exact reduction for future round searches.

## 1. Statements

Let K(n,k,r) have k-subsets of an n-point set as vertices and every collection of r disjoint k-sets as an edge. A round ignites one manual source and every vertex having an edge whose other vertices were burned before that round. Write p=r−1, n=rk+d, d≥1, r≥3.

**Packing normal form.** In any r-uniform hypergraph (r≥2), a successful schedule using at least one genuine propagation can be replaced by a schedule of no greater length or manual-source budget whose first r−1 rounds ignite distinct vertices of a single edge. In Kneser hypergraphs these are pairwise disjoint k-sets. Thus for exact ordinary round searches below the number of vertices, only schedules with a disjoint initial packing need be considered. This is a general existence reduction, not a claim that arbitrary optimal schedules already have this form.

**New exact unit-slack k=6 values:**

* b(K(25,6,4))=8.
* b(K(31,6,5))=8.
* b(K(37,6,6))=9.

Combining these with A6's exact b(K(19,6,3))=7 and the elementary packing upper bound for r≥7 gives, for every r≥3,

    b(K(6r+1,6,r)) = r+4  if r=3,4,
                      r+3  if r≥5.

For d=2 and k=6 the value is r+3 for all r≥3. For d≥3 the previously established two thresholds apply: r+1 exactly when d≥5 min(6,r−1), and r+2 otherwise. The k≤5 cases were already settled by A6/A67. Thus all positive-slack k≤6 are now exact, at author-level pending independent review. This does not resolve the general small-slack round-number problem.

## 2. Packing normal form proof

Let j be the first round in which a previously unburned vertex becomes burned by propagation rather than manual ignition; if both happen to the same vertex, count it as a manual ignition unless another new vertex is propagated. Before j, every burned vertex is a manual source. Choose an edge witnessing such a new propagation at round j. Its r−1 other vertices are distinct manual sources from rounds strictly earlier than j. Reorder the manual ignitions before j: put these r−1 vertices in the first r−1 rounds, then place all remaining original pre-j sources in the remaining pre-j slots (use no-ops if there were source-free rounds). There can be no propagation before r−1 distinct vertices have burned, and the chosen initial sources are distinct. At the end of round j−1 the new burned family contains every originally burned vertex, because all original pre-j sources have by then been ignited or are already burned. Thereafter use the original source schedule, replacing redundant ignitions with any unburned vertex if the rule requires a new source. Monotonicity of synchronous propagation proves dominance at every subsequent round. Replacement never increases the manual budget, and early completion is permitted. If the original schedule does not use any genuine propagation it must have at least as many manual ignitions as vertices; the lower-bound searches here are well below this number. This proves the claimed existence normal form, including source-free rounds.

The reduction removes the need to census initially overlapping source families. It does not assume any special geometry of subsequent sources. It complements the exact profile recurrence and missing-degree obstruction of A6; no earlier theorem is contradicted.

## 3. Exact profile computation and final-source obstruction

Fix a normalized disjoint packing P_1,...,P_p of six-sets and the reservoir R of seven points, with d=1. In a hypothetical b=r+3-round schedule, let X,Y be the manual ignitions at p+1 and p+2; ignore the final two manual sources Z and C but retain propagation through round b. All earlier source memberships partition the ground into cells, each of size at most seven. A profile a records the number of points of a six-set in each cell; its exact multiplicity is w(a)=product_i binom(c_i,a_i), c_i denoting the cell sizes. Permutations within cells preserve every source and every round, so the base burned family is a union of whole profiles.

If F is its previous burned-profile set, form all p-fold sums s of elements of F satisfying s_i≤c_i. Repetition of a profile is allowed: actual distinct disjoint rows with those profiles exist exactly when their aggregate column capacities fit. Because n=(p+1)k+1, the uncovered ground has k+1 points. Every next propagated profile is exactly c−s−e_j for some j with c_j>s_j. Conversely each such profile is feasible with literal pairwise disjoint witnesses and a single unused point, by allocating distinct cell elements outside a prescribed target. Add the previous family and the manual source for that round, if present. This recurrence is exact, with no numerical approximation or heuristic pruning.

Let M be the missing vertices in the base family at round b. At round b−1 the actual and base families can differ only by Z (propagation depends on the same preceding family). A missing vertex meeting Z cannot first propagate at round b using Z, since all witnesses must be disjoint from the target. Hence in a successful schedule every point of Z lies in at most two members of M: Z itself and the final ignition C. If fewer than k ground points have missing degree at most two, and |M|>1, completion is impossible. The missing degree of each point in cell i is exactly sum over missing profiles a of w(a)*a_i/c_i; this is integer because w(a)*a_i/c_i=binom(c_i−1,a_i−1)*product_{j≠i} binom(c_j,a_j). Capping the sums at three preserves the decision. Padding a shorter successful schedule by redundant ignitions is harmless for this lower-bound argument.

## 4. Exhaustive exclusion at r=4,k=6,d=1

Use the packing normal form. The first three sources are disjoint and can be fixed as consecutive six-point blocks; the reservoir has seven points. The state at the end of round three is the same regardless of their order. Permute these three blocks so the counts x_i=|X∩P_i| are nondecreasing. The reservoir is distinguished. Within each block, choose X to be its first x_i points. For fixed X, choose Y by its inside-X and outside-X counts (u_i,v_i) in each block. Among core blocks with equal x_i, impose nondecreasing lexicographic order on (u_i,v_i); the corresponding block permutations preserve X and the initial burned family. Within every cell of X, a permutation makes Y the first u_i or v_i points. This enumerates at least one representative of every possible ordered X,Y configuration. Allowing redundant sources enlarges, rather than restricts, the candidate set.

The exact census has 23 canonical X choices and 7,260 ordered X,Y choices. For every choice, the base recurrence through round seven misses more than one vertex and has at most three safe ground points (missing degree≤2). The minimum number of missing vertices over the entire census is 3,510. Thus no six-point penultimate ignition can succeed. The packing normal form reduces every hypothetical seven-round schedule to this census, so b≥8. For the upper bound, the [exact lazy time theorem](exact-slack-time-agent45.md) gives T≤5 from three disjoint seeds, since B_2=4 and k=6≤2B_2+1. Introducing those seeds in the first three rounds yields b≤8. Consequently b=8.

## 5. Explicit constructions for r=5,6

Number ground points 0,...,rk and represent a set by the integer sum of 2^i over its points. Ignite the p consecutive six-point blocks in the first p rounds, then X and Y in the next two. Ignore the final two manual ignitions; monotonicity permits arbitrary legal ignitions in their place.

| r | X mask | Y mask | burned profiles at final round | all vertices |
|---|---:|---:|---:|---:|
| 5 | 1006633728 | 1350599744 | 6046 | 736281 |
| 6 | 64424510468 | 86033696769 | 16880 | 2324784 |

At r=5, round-by-round literal burned vertex counts are 1,2,3,4,12,188,88544,736281. At r=6 they are 1,2,3,4,5,13,224,282708,2324784. The last numbers are the exact binomial totals, so all vertices burn by r+3. The lower bound b≥r+3 follows from [A6's arbitrary-source threshold](round-slack-and-basis-agent6.md), since d=1<floor(k/2)=3. These are exact finite constructive certificates, not extrapolated search evidence.

For r≥7, p≥6 and the prior A45 four-step lazy criterion applies. A direct argument: after three propagation steps from a disjoint p-packing all k-sets taking at most d points from each ordinary block are burned (each can be forced by p local near-block witnesses at the second step). When k≤pd, every target complement after excluding one d-point slack set can be partitioned into p such spread witnesses: ordinary columns have counts at most k≤pd, can be distributed with per-row cap d by assigning individual column units cyclically across p rows, always balancing row loads and using distinct elements; the reservoir fills each row to k. Hence four propagation steps suffice, giving b≤p+4=r+3. This also supplies d=2,k=6,r≥4; for r=3 the existing A6 six-round band k≤4d+1 applies. All lower bounds and d≥3 exact values are credited to the preceding A6/A67 threshold results.

## 6. Reproduction and limitations

[Standalone exact C++17 checker](../sims/round6_agent67.cpp). Compile with g++ -O3 -std=c++17 round6_agent67.cpp -o round6_agent67, then run separately with arguments 4,5,6. The verifier uses four-bit lanes for cell counts 0..7, the high bit as a guard for componentwise capacity tests, at most 16 cells, and exact signed 64-bit multiplicities (all supported n≤37 and k=6). It checks that all enumerated profile weights sum to binom(n,6). Each two-input lane sum is at most 14, so no inter-lane carry occurs; the guard rejects overflow above seven, and guarded subtraction tests the remaining coordinate capacities. At each bounded sum stage the total remains within cell capacities. The literal profile derivation above proves correctness independently of implementation choices. Local results: census X=23, XY=7260, min_missing=3510, max_safe=3, PASS; both fixed traces above complete. No Lean certificate is claimed. Independent persistent review and bounded external priority remain open; no verified-original increment. The general packing normalization can immediately reduce future larger-k and arbitrary-r exact censuses.
