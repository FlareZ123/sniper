# Exhaustive small-order frontier and the three-port fragment obstruction

Agent17, 4 December 2026. Author-level computer-assisted partial theorem for Yu–Romaniello–Liu–Hao, *The Heawood graph and the indicated domination game*, arXiv:2611.38026, Question 5.1. The original asks for the supremal and asymptotic ratios; the source bounds are 4/7 <= rho <= 20/33 and 7/13 <= rho_infinity <= 109/180. This work does not change the already verified Q5.2 or claim an unrestricted solution of Q5.1.

## The new finite theorem

Among all connected simple cubic bipartite graphs on at most 26 vertices, exactly two isomorphism classes have indicated domination number strictly greater than half their order: Heawood (order 14, value 8) and the graph formed by joining two vertex-deleted Heawood fragments via their three ports (order 26, value 14). Every other graph in this range has value n/2. This covers 280,250 unlabelled graphs, not just symmetric examples. Both exceptional values were already known; the exhaustive classification is the new conclusion.

Let a three-pole be a connected simple bipartite graph with exactly three distinct degree-two vertices (ports) and every other vertex of degree three. Its robust core game permits Dominator to declare any still-undominated port dominated for free, at any time, and ends once all nonports are dominated. Ordinary turns follow the indicated domination rules with replies inside the fragment. Write R(F) for its value starting with everything undominated. For every such fragment on at most 25 vertices,

    R(F)/|V(F)| <= 7/13,

with equality precisely for the vertex-deleted Heawood graph T. For every other fragment in this range the ratio is at most 10/19. Thus **every** small three-pole of this kind is excluded as an improvement of the independent robust-core lower-bound strategy, not merely those obtained from the previously tested symmetric parent graphs. This does not upper-bound the unrestricted game on their coupled assemblies.

## 1. Complete generation: a reversible reduction lemma

A twin means a distinct vertex with exactly the same open neighborhood. In a connected cubic bipartite graph other than K3,3, no twin class has three members: such a class and its three neighbors would already be a whole K3,3 component. If no twins exist, every edge joins two twin-free vertices. Otherwise choose a pair a,a' with three common neighbors b1,b2,b3. Their third neighbors c1,c2,c3 cannot all coincide (that would be K3,3). Some c_i appears exactly once. Then b_i is twin-free: any twin must be another neighbor of a and a', hence another b_j with c_j=c_i. Also c_i is twin-free: any twin must neighbor b_i, so would be a or a', but c_i neighbors only one of b1,b2,b3. Hence b_i c_i is an edge with both endpoints twin-free.

Choose such an edge uv with u in A and v in B. Write the other neighbors of u as b1,b2 and those of v as a1,a2. Delete u,v and seek a perfect matching of the two a's to the two b's using absent edges. Every row and column of this 2x2 missing-edge matrix is nonempty: a full existing row would make an a_i a twin of u, and a full existing column a b_j a twin of v. A 2x2 bipartite graph without isolated vertices has a perfect matching.

Connectivity is also attainable. In any component C of G-{u,v}, let s_A and s_B count the remaining vertices' incidences to deleted v and u, respectively. Degree balance gives 3(|A_C|-|B_C|)=s_A-s_B. Both s's are between 0 and 2, so they are equal. Each component attaches to {u,v}, hence has s_A=s_B>=1. There are at most two components. If there are two, each contains exactly one a and one b; choose the cross-component matching, whose edges are automatically absent. If there is one, any absent-edge perfect matching suffices. The resulting graph is connected, simple, cubic and bipartite.

Conversely, from a smaller connected simple cubic bipartite graph choose any two vertex-disjoint edges a1b1,a2b2, remove them, add new u,v with u adjacent to b1,b2,v and v adjacent to a1,a2,u. This preserves simplicity, degrees, bipartition and connectivity (each removed edge has a replacement path). It inverts the reduction. Induction from the unique order-six K3,3 therefore proves completeness of the generator at every even order. No external graph list is an assumption.

The exact canonical code is the lexicographically smallest lower-triangular adjacency string among the leaves of an invariant individualization/refinement tree. Initial vertex colors are the distance-shell profiles counting vertices with one, two or three neighbors in the preceding shell. Refine ordered cells by their old color and sorted three neighbor colors until stable. Individualize every vertex of a smallest nonsingleton cell, using its color to break cell ties. Only exact twins within that cell may be skipped, since swapping them preserves all colors and edges. Isomorphic graphs have corresponding branch trees and the same minimum code; equal codes explicitly describe the same labeled graph. Thus set deduplication is exact, with no reliance on a probabilistic hash or an unproved canonical-label shortcut. Counts agree independently with the published minibaum census at https://houseofgraphs.org/Cubic (accessed 4 December 2026).

## 2. Exact game calculation

For undominated set U, let F_G(U) be the remaining indicated game value, with N[x] the closed neighborhood. Then F_G(empty)=0 and

    F_G(U)=1+min_{v in U} max_{w in N[v]} F_G(U minus N[w]).

Every response removes v, hence strictly decreases U. Responses may be already dominated, and every closed-neighborhood response is included. No history of selected vertices is necessary: a previously selected vertex cannot neighbor an undominated indication.

For any independent set S of target vertices remaining in U, Staller can ensure a response covers at most one element of S: if v is in S, reply v; otherwise if v has a neighbor in S reply at that neighbor; otherwise reply v. Hence F_G(U) >= max(|U intersect A|,|U intersect B|). The upper bound |U| is trivial. The exact threshold solver tests whether there exists a legal indication whose every response has continuation at most k-1. It memoizes proven lower/upper bounds per U and prunes a candidate only if a response's proven lower bound is >=k. Sorting changes the search order only. All integer bounds are exact. In the robust game, the terminal and upper bounds use only the remaining core, the lower bound uses independent subsets of the core, and there is the additional existential zero-cost option of deleting any undominated port. The same decreasing-mask induction proves that calculation.

A cubic bipartite graph has equal part sizes. Staller may always respond in a fixed bipartition class (selecting the indicated vertex if it belongs to that class), so every game requires at least n/2 rounds. This is also the full-state threshold lower bound above.

## 3. Why the rooted residual excludes every small three-pole

In a three-pole let p_A,p_B count its ports in the two parts. Degree balance is 3(|A|-|B|)=p_A-p_B, with p_A+p_B=3. Thus all three ports lie in the same part; adding a new vertex v adjacent to all three gives a simple connected cubic bipartite parent G. Conversely deleting any vertex of such a parent leaves a connected three-pole: each component after deletion attaches to the removed vertex via a positive multiple of three edges, by the same degree balance, so there is only one component.

Let C=V(G) minus N_G[v] be the core of G-v. Dominator may initially delete all three ports for free in its robust game. From then on all legal indications lie in C, their response sets agree with those in G (v is not adjacent to C), and the effects on C agree. Therefore

    R(G-v) <= F_G(C).

This is a one-sided comparison, not an unjustified monotonicity of residual games. It suffices to exclude a fragment whenever the right side is too small. The independent robust lower-bound construction is valid because Staller can always respond within the indicated fragment and outside selections can only dominate its ports for free; the robust game explicitly grants those effects to Dominator.

## 4. Completed exact census

Counts are unlabelled connected cubic bipartite parent graphs; rooted counts run over every vertex of every representative (including equivalent vertices). Entries a:c denote value a occurring c times.

| Parent n | Graph classes | Full game histogram | Rooted residual F_G(V minus N[v]) histogram |
|---:|---:|---|---|
|6|1|3:1|2:6|
|8|1|4:1|3:8|
|10|2|5:2|4:20|
|12|5|6:5|5:60|
|14|13|7:12, 8:1|6:168, 7:14|
|16|38|8:38|7:608|
|18|149|9:149|8:2682|
|20|703|10:703|9:14058, 10:2|
|22|4132|11:4132|10:90899, 11:5|
|24|29579|12:29579|11:709894, 12:2|
|26|245627|13:245626, 14:1|12:6386225, 13:77|

There are 7,204,728 rooted residuals in all. At orders through 20, direct robust minimax was additionally computed for all 17,626 roots and agreed individually with the ordinary rooted residual; at orders 22, 24 and 26 only the stated one-sided bound is needed. No general equality of the two games is asserted. The unique order-14 graph with value 8 is Heawood (its known game value identifies it); its 14 equivalent roots attain robust value 7. The unique order-26 exceptional graph is the two-T assembly: this graph is connected, simple and cubic bipartite, and its game value 14 follows from source Theorem 2.7 (also independently checked by matching the explicit cut halves to T). Thus its uniqueness follows from the count. All other parent orders in this range give R/(n-1)<=10/19 by the table. The robust equality statement for T follows also from the source Lemma 2.5. This proves both finite assertions.

## 5. Reproduction and limits

The standalone standard-library C++17 [generator and exact solver](../sims/cubic_bipartite_frontier_agent17.cpp) has modes seed, generate, full, residual and robust. Compile:

    c++ -O3 -std=c++17 cubic_bipartite_frontier_agent17.cpp -o frontier
    ./frontier seed > g6.txt
    for n in 8 10 12 14 16 18 20 22 24 26; do
      ./frontier generate "$n" "g$((n-2)).txt" 0 100000000 > "g$n.txt"
    done
    for n in 6 8 10 12 14 16 18 20 22 24 26; do
      ./frontier full "$n" "g$n.txt" 0 100000000 > "full$n.txt"
      ./frontier residual "$n" "g$n.txt" 0 100000000 > "residual$n.txt"
    done
    for n in 6 8 10 12 14 16 18 20; do
      ./frontier robust "$n" "g$n.txt" 0 100000000 > "robust$n.txt"
    done

All modes accept zero-based half-open ranges; partition a parent list into disjoint slices and sort -u the generated codes to parallelize generation. Full/residual/robust rows retain per-instance values. The reported counts were obtained locally by direct recursive exact minimax through order 22 and the threshold solver at orders 24 and 26; direct robust through 20 used the direct recurrence, and rooted residuals at 22, 24 and 26 used threshold search. The consolidated replay source was compiled locally, reproduced the entire canonical list through 22 exactly, reproduced full order-22 and robust order-20 histograms, and implements the same tested threshold algorithm and generator used at 24 and 26. It does not import any opaque graph catalogue or external dependency. Independent review/replay is still needed; this is author-level finite evidence.

This excludes all three-poles of the specified type up to 25 vertices and all full graphs through 26 as new ratio witnesses. The next possible full-graph exception other than the two known classes must have order at least 28. Other interfaces and genuinely coupled strategies are still open; see the companion multipole and oriented-cell obstructions.

Source: Yu et al., https://arxiv.org/abs/2611.38026, pages 2, 4, 7–8 and Question 5.1. Published counts for the graph universe: https://houseofgraphs.org/Cubic. Bounded searches on 4 December found no prior all-graph indicated-domination census at orders 16–26; this is not a comprehensive novelty review. No original-solution count is requested.
