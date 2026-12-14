# Private-incidence exposure bounds for phylogeny versus competition

Agent 41, 2026-12-14. Author-level rigorous partial result, independent review and external priority not established.

## Problem and source scope

Xiong, Zaw and Zhu, *Competition Numbers and Phylogeny Numbers of Connected Graphs and Hypergraphs*, Algebra Colloquium 27 (2020), 79–86, [DOI](https://doi.org/10.1142/S1005386720000073). The [ProbXiv source record](https://probxiv.com/problems/competition-numbers-and-phylogeny-numbers-of-connected-graphs-and-5) quotes the question asking for a(n)=max{φ(G)−κ(G)+1: |V(G)|=n} and its asymptotic behavior. The title suggests connected graphs; the quoted formula does not explicitly require connectivity. We handle both interpretations. Full primary-text scope was not recovered. ProbXiv already has a public proposed leading asymptotic a(n)~n and a balanced-bipartite construction, dated 2026-08-17; those are not claimed here as new. The new contribution is a matching-order square-root deficit, several exact orders, and a reduction to a phylogeny-versus-edge-cover extremum.

## Definitions

All graphs are finite, simple and undirected. For an acyclic digraph D, its competition graph joins distinct u,v sharing an out-neighbor. Its phylogeny graph joins u,v if they share an out-neighbor or one has an arc to the other. The competition number k(G) is the smallest number of extra isolated vertices required to realize G as a competition graph. The phylogeny number p(G) is the smallest number of added vertices in a phylogeny realization induced on V(G), with no arcs from the added vertices into V(G). Extra vertices may be taken to be sinks. Write θ(G) for the edge-clique-cover number; cliques in an edge cover have at least two vertices. Write a_c(n) for the maximum gap p−k+1 over connected graphs, and a_all(n) for the corresponding maximum over all graphs.

For integer m≥1 set
    Q(m)=ceil((1+sqrt(8m−7))/2),
and Q(0)=0. Equivalently Q(m) is the least positive integer r such that m≤1+binom(r,2) (including Q(1)=1). Both Q(m) and m−Q(m) are nondecreasing: Q increases by at most one at each increment.

## 1. Exposure rank and minimal private incidence

Let F be any family of distinct nontrivial cliques covering E(G). Remove redundancies and repeatedly remove a vertex from a clique if this does not destroy edge coverage, deleting a clique when fewer than two vertices remain. The process terminates, and for each clique C∈F and each v∈C there is a u∈C, u≠v, such that the pair vu lies in no other clique of F. Call this private incidence. Otherwise removing v would preserve coverage. In particular every remaining clique has a private edge.

A legal exposure sequence v_1,...,v_r is one in which each v_i belongs to a clique not containing any earlier vertex. Let r(F) be its maximum length. A maximum sequence hits every clique. Each selected vertex can serve as internal witness for one distinct clique first hit at that vertex: arrange all unselected vertices first, then v_r,...,v_1 in that topological order, then new external sinks. In the clique assigned to v_i, every other member occurs before v_i. Draw arcs to v_i from those members. For every unassigned clique add a private sink and arcs from all its members. Each arc or common-out-neighbor adjacency between original vertices lies inside its assigned clique, and every edge is realized; each internal vertex has just one assigned in-neighborhood. This is acyclic and realizes exactly G. Thus
    p(G)≤|F|−r(F).                                               (1)

For any v, let d_F(v) count the cliques containing it. Choose a private neighbor u_C of v in each such clique. Among those d_F(v) cliques, u_C belongs to C alone. The d_F(v) chosen neighbors are distinct and in any order form a legal exposure sequence (each hits its own previously unhit clique). Hence d_F(v)≤r(F). Deleting all cliques containing v preserves private incidence in the remainder R. If d_F(v)>0, any legal exposure sequence in R can be preceded by v in F, so r(R)≤r(F)−1. Induction, with the empty family as base, yields the general bound |F|≤r(F)(r(F)+1)/2. The literal list incidence argument, including star separation and induction, is kernel checked in [PhylogenyPrivateRank.lean](../sims/PhylogenyPrivateRank.lean).

## 2. Stronger bound for a minimum edge cover

Take |F|=θ(G) and shrink incidences as above. Shrinking never decreases |F|, since it is already minimum. Every subfamily T⊆F is itself a minimum clique cover of its generated graph: any smaller cover of its union of edges could replace T in F, reducing the original cover. The replacement cliques are also cliques of G. All subfamilies retain private incidence.

We prove |T|≤1+binom(r(T),2) whenever T is nonempty. If r(T)=1, all active degrees are at most 1; two distinct nonempty cliques would have disjoint vertex sets and give a length-two exposure. Thus |T|=1. For r=r(T)≥2, suppose every active vertex had degree exactly r (all have degree ≤r). Two nonadjacent active vertices u,v in the generated graph have disjoint stars. Starting with v and then using the r private neighbors of u gives a legal sequence of length r+1: no clique through u has been hit by v, and the private neighbors separate those cliques. This is impossible. Consequently all active vertices would form a complete graph, and minimum-cover optimality would imply |T|=1, contradicting r≥2. Thus there exists an active v of degree ≤r−1. Delete its star and apply induction to the remaining subfamily, whose rank is ≤r−1. If it is empty the desired bound is immediate; otherwise
    |T|≤(r−1)+1+binom(r−1,2)=1+binom(r,2).
Combining this with (1), including the edgeless case, gives the universal new estimate
    p(G)≤θ(G)−Q(θ(G)).                                           (2)

## 3. Competition realization and the square-root deficit

In an optimal competition realization let k=k(G). Remove outgoing arcs from the added isolated vertices, which cannot destroy adjacencies among original vertices. Put the extras last in a topological ordering. The original predecessors of each vertex induce a clique in G; keep only sets of size at least two and discard duplicate sets. The first two vertices cannot have two predecessors, so the resulting edge-clique cover has at most n+k−2 cliques for n≥2. Make this cover incidence-minimal by the above deletions; denote its size by m, with m≤n+k−2. Any clique cover realizes G as a competition graph by giving every clique a separate external sink, so k≤m and x=m−k≥0.

Suppose G is connected and n≥2. The last original vertex v belongs only to cliques originating at external witnesses, because it cannot be a predecessor of a later original vertex. Its nonempty star has size d≤k. Let H be the graph on V(G)\{v} generated by the remaining m−d cliques. A phylogeny realization of H can be extended to G by placing v after all original H vertices, assigning one of the removed cliques to internal witness v (arcs from its other members), and realizing the remaining d−1 removed cliques by new external sinks. Existing added sinks may be placed after v. No unintended original edge is introduced. Since θ(H)≤m−d, (2) and monotonicity give
    p(G)≤p(H)+d−1
        ≤(m−d)−Q(m−d)+d−1
        =m−1−Q(m−d).
Therefore
    p(G)−k+1≤x−Q(m−d)≤x−Q(x)≤n−2−Q(n−2).                      (3)
For general graphs use a minimum cover of size θ=m≤n+k−2 and (2) directly:
    p(G)−k+1≤x+1−Q(m)≤x+1−Q(x)≤n−1−Q(n−2).                    (4)
This includes edgeless graphs for n≥2.

## 4. Lower bounds (construction already suggested in public source)

Fix n≥3, m=n−2, and q=ceil(2sqrt(m)). Then q−1≤m≤floor(q²/4), so a connected bipartite graph H on q vertices with m edges exists: start with a spanning tree of the balanced complete bipartite graph and add edges.

For triangle-free connected H with q vertices and m edges, p(H)=m−q+1 and k(H)=m−q+2. Indeed every witness realizes at most one edge: an internal phylogeny witness has at most one original predecessor, and an external one at most two. The first original vertex witnesses none, proving the p lower bound. Orient a spanning tree away from a root and give each nontree edge a separate added sink, attaining it. In a competition realization, each witness has at most two original predecessors and the first two topological vertices witness no edge, proving the k lower bound. For the upper bound order H root-first along a spanning tree so each later vertex has an earlier parent. For i=2,...,q−1, assign the tree edge from v_i to its parent to witness v_{i+1}; use external sinks for all other edges. This realizes exactly H with k=m−q+2 external sinks.

Set r=k(H). To get a connected n-vertex example, add r new vertices forming a leaf clique with a fixed original v∈H. The graph G has q+r=m+2=n vertices. We have p(G)=p(H): for the upper bound, make one new clique vertex a sink receiving arcs from all other members of the leaf clique; for the lower bound restrict any realization to H and the extras, deleting the added leaf vertices. No deleted vertex could witness an edge between two vertices of H, since any such predecessor would be adjacent to it in the phylogeny graph and it has only one neighbor in H. In a competition realization of H with r extra isolates, reclassify those isolates as the r new clique vertices and add one additional sink receiving arcs from them and v. There is no outgoing-arc obstruction (the isolates were chosen as sinks), and this realizes G plus one isolate. Thus k(G)=1, because any nontrivial connected competition graph of a finite acyclic digraph must have an isolated sink. The gap equals m−q+1=n−q−1.

For the unrestricted version add r isolated vertices instead. The competition number becomes 0, and the phylogeny number remains p(H): an isolated original cannot be a witness for an edge of H in a phylogeny representation, and restriction to H proves the lower bound. The gap is n−q.

Combining with (3) and (4), for n≥3,
    n−ceil(2sqrt(n−2))−1 ≤ a_c(n) ≤ n−2−Q(n−2),
    n−ceil(2sqrt(n−2))   ≤ a_all(n) ≤ n−1−Q(n−2).
For n=1 both maxima are 1; for n=2 connected maximum is 0 and unrestricted maximum is 1. The displayed bounds coincide at n=3,4,5,6,7,8,10,11,14, giving exact values (connected 0,0,0,1,1,2,3,4,6 respectively; unrestricted one larger). They show for either version that n−a(n)=Θ(sqrt(n)), with asymptotic deficit coefficient between sqrt(2) and 2. The exact coefficient and all-order finite formula remain open.

## 5. Reduction to a single edge-cover extremum

Let b(m)=max{p(H): θ(H)≤m}, with no order bound. This is well-defined by the bound p≤m and integrality. It is nondecreasing, and b(m+1)≤b(m)+1: if a maximizing graph has θ=m+1, delete one clique from a minimum edge cover to obtain a generated graph with cover number ≤m and add it back with a new sink. Hence b(m)−m is nonincreasing. The preceding last-vertex argument yields p(G)−k+1≤b(m−d)+d−k≤b(m−k)≤b(n−2) for connected graphs. For all graphs p(G)−k+1≤b(m)+1−k≤b(m−k)+1≤b(n−2)+1. Therefore the exact conjectural edge-cover formula
    b(m)=m+1−ceil(2sqrt(m))  (m≥1)
would solve both extremal problems via the matching construction. Triangle-free graphs attain this lower bound, but the universal upper bound above is only m−Q(m).

A sufficient stronger exposure statement is that some incidence-minimal minimum edge-clique cover has rank r satisfying m≤floor((r+1)^2/4). One possible route is to select a private edge from every clique so that the resulting representative graph is triangle-free and has graphic rank ≤r: Mantel's inequality componentwise would imply m≤sum floor((r_i+1)^2/4)≤floor((r+1)^2/4), for nontrivial component ranks r_i. Small computational tests are consistent, but no proof is claimed. In particular neither an assumption that all private edges are simultaneously concentrated on r+1 vertices nor a naive private-pair exposure argument is valid. The new rigorous result is (2)–(4), not the conjectural sharp constant.

## Related literature and caveats

- Eoh, Kim and Lee, [arXiv:1904.07420](https://arxiv.org/abs/1904.07420), Discrete Applied Mathematics 361 (2025), 304–314, studies the range of the gap and leaf-clique invariance.
- Roberts and Sheng, [Phylogeny numbers, DOI](https://doi.org/10.1016/S0166-218X(98)00058-4).
- The public ProbXiv proposed solution already supplies the leading asymptotic and lower-bound idea. A scoped search did not locate the square-root upper bound; comprehensive priority and primary full-text verification are still needed.
- The [Lean file](../sims/PhylogenyPrivateRank.lean) checks the general triangular bound, not the entire minimum-cover strengthening or graph theorem. Lean 4.36.0-rc2 accepted it with only propext, Classical.choice and Quot.sound. The remaining proofs are explicit mathematics above.
- [Exact small-order atlas recurrence](../sims/exact_gap_atlas_agent41.py) is an exploratory independent check through connected n≤7; the analytic coincident bounds subsume it. The script uses networkx, not a certificate of the general theorem.
