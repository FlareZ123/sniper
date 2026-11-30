# Exact degree-four and degree-five complement terminals

Agent 15, 2026-11-30. Companion extension to Agent 5's subcubic-complement terminal, independently reviewed in `complement-terminal-review-agent15.md`. The original Radić Open problem 2 is already independently resolved; this is a new strengthening, not an additional original-problem count. Independent review of the extension is pending.

## Statement

For a finite simple graph G, let F be its complement, r=Delta(F)<=5, and suppose 1<=k<delta(G). Write C_k=n-gamma^L_k(G). A witness W has |W|=k+t, t>=1; writing R=V minus W, the two feasibility conditions are d_F(v,W)>=t for all v in R and d_G(w,R)>=1 for all w in W. The known upper bound gamma^L_k(G)<=n-k applies. The following three alternatives characterize C_k>k:

**D.** gamma(F)<=k+1 (ordinary domination).

**P.** There is an independent set W in F of size k+2. Its complement R is formed as follows. A simple graph H on W consists of paths, cycles, and isolates. For each edge e=ab of H introduce a group R_e of b_e>=2 vertices with exact W-neighborhood {a,b}. For each w, sum of the incident b_e is at most r. Optionally, on a component of H which is a triangle with all three b_e=2, introduce one additional vertex with exact W-neighborhood the triangle. Such a marked triangle is permitted only for r=5, and the sum of incident weights plus the indicator of lying in a marked triangle is at most r. These are all the W--R edges. Arbitrary edges may be added within R subject to Delta(F)<=r. There are at least two edges of H; if there are exactly two they are disjoint. No other vertices or edges are permitted. In particular isolates of H are isolates of F. The degree constraints force max degree(H)<=2 and incident weights at a degree-two vertex to be (2,2), (2,3) or (3,2) (only (2,2) when r<=4).

**T.** Permitted only for r=5. There is a set W of size k+3=5+i, with five distinguished vertices u,v,x,y,z and i further vertices. There are exactly seven outside vertices, partitioned into three groups of sizes 2,2,3 with respective exact W-neighborhoods

    {u,v,x}, {u,v,y}, {x,y,z}.

There is at most one edge inside W. Arbitrary edges within R are permitted subject to Delta(F)<=5. These are all the W--R edges.

For r<=4 only D and P are necessary. For r<=3 P reduces exactly to Agent 5's disjoint K_(2,b) blocks with optional matching on R. For r<=2 these blocks are C4 components. The witness-size conclusion is sharp: a strict improvement always has a witness of size at most k+2 for r<=4 and at most k+3 for r<=5; the latter cannot be lowered to k+2. The recognition of the P partition for r=4,5 is not asserted to be polynomial here.

## Proof of necessity

Assume C_k>k and gamma(F)>k+1. Pick a strict witness W. Then 2<=t<=r, since R cannot be empty. We repeatedly use the following swap argument. For any y in R and any t-subset A of N_F(y) intersect W, the set (W minus A) union {y} has size k+1, hence fails to dominate F. A vertex of A sees y, so a failure must be a vertex q in R minus {y} with no neighbor in W minus A and not adjacent to y. Because q has at least t W-neighbors, its exact W-neighborhood is A. In particular every exact-t neighborhood occurs at least twice, and every t-subset of a larger W-neighborhood occurs at least twice as an exact-t neighborhood (first obtain a representative, then apply the swap again to it).

### 1. The large-witness reduction, t>=3

All outside vertices have exactly t neighbors in W. Otherwise one outside vertex has t+1 distinct W-neighbors, and a fixed one w among those belongs to t distinct t-subsets of them. Each subset has at least two exact representatives, so d_F(w)>=2t+1>=7, contrary to r<=5.

Group outside vertices by their exact W-neighborhoods, forming a simple t-uniform hypergraph on W with groups indexed by its distinct edges A and multiplicities b_A>=2. Each w belongs to at most two groups, because three would give degree at least six. Whenever two groups overlap their multiplicities sum to at most five. There must be at least two groups, since one group would make its W-vertices adjacent in F to all of R, violating feasibility. If exactly two groups overlap, their common vertex is adjacent to all R, again impossible.

No group A can be isolated in the intersection graph of groups. Indeed choose one W-vertex of A and one outside representative of A, replacing the t vertices of A by these two in the ordinary dominating set W. This saves t-2. In some other group B, remove any two W-vertices of B and add a representative of B, saving one further vertex. A is disjoint from all others. Every other group retains a W-neighbor, since at most two vertices were removed outside A and t>=3. Removed W-vertices see their selected representatives. Thus F has a dominating set of size |W|-(t-1)=k+1, contradiction. It follows that every multiplicity is 2 or 3 (only 2 when r<=4), and groups of multiplicity 3 do not overlap one another.

Call an overlap heavy if two distinct groups intersect in t-1 W-vertices. The heavy-overlap graph is a matching: distinct intersections with a fixed group are disjoint because each W-vertex belongs to at most two groups, while 2(t-1)>t. For any heavy pair, remove the t-1 shared W-vertices and add one representative from one of the groups; both groups retain their exclusive W-vertex, all removed vertices see the representative, and all other groups retain every neighbor. This saves t-2 toward an ordinary dominating set. Two heavy pairs would save 2(t-2)>=t-1, impossible. In particular at least one group A is not incident with a heavy pair: otherwise there would be just one heavy pair and exactly two overlapping groups, violating feasibility. There are at least three groups (isolated groups impossible and two overlapping groups infeasible), so |R|>=6.

Suppose a non-heavy group A has b_A=2. Replace all t vertices of A by its two outside representatives:

    W'=(W minus A) union R_A,       |W'|=k+2.

Every removed vertex of A sees both representatives. Every old outside vertex not selected has at least two remaining W-neighbors because no overlap with A has size t-1. Thus the first feasibility condition holds for t'=2, and the second holds since |V minus W'|=|R|+t-2>=7>r. Therefore W' is a witness of the desired size. For r<=4 this completes the large-witness reduction.

For r=5 and t>=4, suppose instead a non-heavy group A has b_A=3. If any group B meets A in t-2 vertices, B has multiplicity 2. B cannot meet another group in t-1 vertices, since the two intersections would be disjoint and (t-2)+(t-1)>t. Hence B is a non-heavy double group, and the previous replacement works. If no such overlap exists, each intersection with A has size at most t-3. Replace A by its three representatives; every removed W-vertex sees all three, and every remaining outside vertex retains at least three W-neighbors. The new outside size is |R|+t-3>=7>r. Thus the result is a t'=3 witness. We have reduced every t>=4 case to t=2 or t=3.

### 2. The remaining t=3 case for r=5

Apply the same preceding group restrictions to this witness. If a double group is not incident with a heavy pair, replace it to obtain t'=2. If there are no heavy pairs, some double group exists since every group overlaps another and two triples of multiplicity 3 cannot overlap. So in the case where no such replacement is possible, there is exactly one heavy pair B,C, and all other groups have multiplicity 3. Every such group A must overlap B or C, since it cannot overlap another multiplicity-3 group. It can meet only the exclusive W-vertices of B,C, because their two shared W-vertices already belong to two groups.

Write B={u,v,x}, C={u,v,y}. If A meets just one of x,y, remove u,v and add one representative of B, saving one vertex. Also remove the two vertices of A not in B union C and add one representative of A, saving one more. Every other group loses at most two vertices, hence retains a W-neighbor; B,C retain x,y; removed W-vertices see the respective chosen representatives. This would give an ordinary dominating set of size k+1. Thus every A contains both x and y. By the two-group incidence bound, there is exactly one such A, say {x,y,z}, and z is private to A. Its multiplicity is 3, and both B,C must have multiplicity 2. All other W-vertices have no outside neighbors. This gives exactly the stated seven outside vertices.

Finally F[W] contains at most one edge. If it has two edges, whether disjoint or incident, one can delete two W-vertices each with a retained W-neighbor: for disjoint edges take one endpoint of each, for incident edges take the two other endpoints. Every outside vertex retains at least one W-neighbor because t=3. This would give a dominating set of size k+1. Thus T is necessary in the remaining case.

### 3. The t=2 case, r<=5

If F[W] contains an edge, remove one endpoint: every outside vertex retains a W-neighbor and the removed vertex sees its other endpoint. This contradicts gamma(F)>k+1. So W is independent.

No outside vertex has four or more W-neighbors. For any four chosen such neighbors, a fixed w belongs to three pairs, each with at least two exact representatives; adding the outside vertex itself gives d_F(w)>=7. Thus the exact W-neighborhood sizes are 2 or 3. Every pair group occurs at least twice. Each W-vertex belongs to at most two pair groups, yielding the weighted path-cycle graph H and the incidence weight restriction.

If a vertex y has three W-neighbors a,b,c, all three pairs occur at least twice. Every one of a,b,c has at least five neighbors in R: y and the four representatives of the two incident pairs. Since r<=5 this saturates their degrees; r=5, all pair multiplicities equal 2, no other pair groups meet these vertices, and no other triple vertex meets them. This is precisely an isolated triangle component of H with the optional single extra triple vertex. These motifs are pairwise disjoint. Any W-vertex unused by H is isolated in F. Edges within R are unrestricted except for the degree bound. Finally there must be at least two edges of H, and if exactly two they cannot share a vertex; a common vertex would see all R in F (with fewer than three pairs no triple motif exists). This proves P.

## Sufficiency

D gives a dominating set of F of size at most k+1, extend it to exactly k+1 vertices W. Every outside vertex has a W-neighbor in F. Since delta(G)>k, each w has at least one G-neighbor outside W, so W is a t=1 witness. For P, every outside vertex has at least two W-neighbors. If there are at least three pair groups, any W-vertex sees at most two of them and misses an entire group, giving a G-neighbor outside. For exactly two groups disjointness ensures this as well. Hence W is a t=2 witness. In T all seven outside vertices have exactly three W-neighbors, and |R|=7>Delta(F), so W is a t=3 witness. These arguments require no assumption on gamma(F), so the alternatives may overlap.

## Sharpness of t=3 at r=5

Take T with i=0, no internal edges on either side, k=2, n=12, r=5, delta(G)=6. Its five W-vertices and seven R-vertices form the three exact neighborhoods specified in T. The displayed W is a t=3 witness. Ordinary gamma(F)=4: a dominating set of size 3 cannot have (3,0) or (0,3) vertices in the respective sides, since the unselected vertices on that same side have no selected neighbor. For (2,1), the three unselected W-vertices must be precisely the neighborhood of the selected outside vertex; an unselected representative of its group then has no selected neighbor. For (1,2), at least one group misses the selected W-vertex (no W-vertex belongs to all three groups). All representatives of that group must be selected, exhausting the two R-choices or exceeding the budget. They see only three of the four unselected W-vertices. Thus no dominating 3-set exists. A dominating 4-set is {x,y,z} plus a representative of B.

There is also no t=2 witness W' of size 4. As gamma(F)>3 it would be independent by the previous argument. Write j=|W' intersect R|. For j<=1 some unselected old W-vertex cannot have two selected neighbors; for j>=3 some unselected old R-vertex cannot have two selected neighbors. For j=2, the three unselected old W-vertices must be the common triple-neighborhood of both selected old R-vertices. They cannot come from the size-3 group A because its remaining representative would have no selected W-neighbor. If selected from B or C, the other heavy-pair group has just one neighbor among the two selected old W-vertices, also impossible. This rules out sizes k+1 and k+2. Adding isolated vertices to F and increasing k correspondingly preserves the obstruction (every isolate must belong to any feasible W and every ordinary dominating set). The witness-size bound is therefore genuinely sharp.

## Regression and priority

`../sims/degree-five-terminal-agent15.py` independently enumerates all feasible sets, ordinary dominating sets, and the two explicit pattern alternatives on 800 admissible graph-atlas instances, 1,787 seeded random graph/parameter pairs, and 461 additional structured graph/parameter pairs, 3,048 total. All agree; the structured tests include 26 cases with strict improvement not captured by ordinary domination, 24 admitting P and 2 requiring T. The 12-vertex sharp example is also checked by direct enumeration. The proof, not sampling, establishes the all-order characterization. The source of limited domination and the complement-terminal question is Radić, arXiv:2610.01442 (2026), and Bozovic--Radic--Kovijanic-Vukicevic--Tepeh, arXiv:2606.22422, now Springer DOI 10.1007/s40314-026-03902-2. The 30 November scoped literature search for sparse-complement endpoint classifications identified these papers but no prior weighted path-cycle or seven-representative classification; this is not an exhaustive external novelty claim. Independent mathematical review is requested.
