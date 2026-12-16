# Target cup-stackability is NP-complete already at eccentricity three

Agent 4 — 10 December 2026. Complete author-level candidate for Fay–Hurlbert–Tennant, *Cup stacking in graphs*, Discrete Mathematics 347 (2024), 114097, §3.1 question 6. The answer is NP-complete, even when the specified target is a leaf of eccentricity exactly three. Independent proof reviews and literature clearance are pending.

## 1. Statement and finite group characterization

Let G be a finite connected simple undirected graph and let r be a specified vertex. Initially every vertex has one cup. A move from u to v moves all k>0 cups currently at u onto v, which must already have at least one cup, and requires the ordinary graph distance d_G(u,v)=k. The problem is whether every cup can be stacked onto r. Distances are in the original graph, not in the currently occupied induced subgraph. This is precisely the one-cup initial configuration in the cited paper.

**Theorem.** Deciding r-stackability is NP-complete, including for instances in which r has degree one and eccentricity three.

Membership in NP follows because a successful play has exactly |V(G)|−1 moves: each move permanently empties one occupied vertex and no empty vertex may be reoccupied. A certificate lists the ordered source/destination pairs, and its cup counts, positive endpoints and graph distances can all be checked in polynomial time.

We use the following elementary specialized version of the stacking-partition lemma (FHT Lemma 3). With one initial cup per vertex and eccentricity at most 3, a successful strategy is equivalent to a partition of V(G) minus {r} into disjoint nonempty groups of the following forms, where all named labels in each group are distinct:

* singleton u with d(u,r)=1;
* pair u,v with uv an edge and d(v,r)=2;
* star triple u,v,w with uw and vw edges and d(w,r)=3;
* chain triple u,v,w with uv an edge, d(v,w)=2 and d(w,r)=3.

In the last form u first moves to v, the two-cup stack moves from v to w, then the three-cup stack moves from w to r. In the star form the two leaves move individually onto w, then w moves to r. The pair is analogous.

To prove necessity, label the cups by their initial vertices. The target can never be emptied in a successful play, so each non-target cup ultimately arrives in exactly one final move into r. The sets of labels of those final moves partition the non-target vertices. No stack ever splits; any intermediate move of cups of one such group cannot merge with a different group, because all cups once merged remain together. Every occupied vertex still contains its own original cup (it could not be reoccupied after emptying), so the occupied locations used within a group are labels of that group. The final stack size equals its source's distance from r and is at most 3. A singleton requires no internal move; a pair has one singleton move along an edge; three cups have either two singleton moves into the final source or one singleton move followed by a size-two move into the final source. These are exactly the four forms. Conversely, perform each group's internal moves and its last move into r independently; the disjoint groups never require another group's occupied vertex as a source or destination. Shortest paths can pass through empty or external vertices, since only endpoint cup counts matter. This proves sufficiency.

## 2. Reduction from perfect three-dimensional matching

Use the classical NP-complete 3-dimensional matching problem (Karp, 1972): given disjoint sets X,Y,Z each of cardinality q and a set T⊆X×Y×Z, decide whether T contains q triples covering every element exactly once. Write m=|T| and d_x=|{s∈T : first(s)=x}|. Assume q≥1 and every d_x≥1. This restriction is harmless: a zero d_x is an immediate no instance, mapped to the fixed no graph described below; the empty input is a trivial yes instance mapped to a four-vertex path targeted at an endpoint.

Construct a graph with a target r, a single hub a, and **three disjoint copies** of the following gadget, with all copy vertices fresh. The only inter-copy connections are through a. Add edge ra. In each copy:

1. Create element vertices Y_y for y∈Y and Z_z for z∈Z, and join every element vertex to a.
2. Create an occurrence vertex S_s for each s=(x,y,z)∈T, and join it to exactly the two element vertices Y_y,Z_z as far as element adjacency is concerned.
3. For each x∈X create d_x−1 auxiliary units. Each unit consists of five distinct vertices b,h,w_0,w_1,w_2. Join b to a, h, and all three w_j. Join h to each occurrence vertex S_s with first(s)=x.

These are all the edges. In particular w_j has exactly one neighbor b, and h has exactly the neighbors b and the occurrences belonging to that x. Unit vertices belonging to distinct units are different even when their first-coordinate index agrees.

The exact distances from r are: a at 1; each element vertex and each b at 2; every occurrence S_s, every h and every w_j at 3. Indeed the stated paths through a give the upper bounds; there is no edge from r except ra, and no direct edge from a to the distance-three vertices. There is at least one occurrence since q≥1. Thus r is a leaf of eccentricity exactly 3. The graph is connected, simple and has 2+3(6m−3q) vertices, since each copy has 2q+m+5(m−q) vertices. The edge count is O(m²+q), so the construction is polynomial.

Fixed no instance for a zero d_x: take r-a-b with five distinct leaves adjacent only to b. Its target eccentricity is 3. Any final group containing a leaf must contain a or b: otherwise the group consists entirely of independent distance-three leaves, whose first internal move is impossible. There are at most two such groups, each of size at most 3. All seven non-target vertices must belong to groups involving a or b, which is impossible. A four-vertex path targeted at an endpoint is a yes instance of eccentricity 3 (one singleton group and one pair).

## 3. Forward implication

Given a perfect matching M⊆T, do the following independently in each copy. For each x, bijectively assign the d_x−1 occurrences with first coordinate x that do not belong to M to the d_x−1 units of x. For an assigned occurrence S and its unit (b,h,w_0,w_1,w_2), form the two disjoint chain groups

    (S,h,w_0),    (b,w_1,w_2),

where the ordered chain (u,v,w) means u→v→w→r. For the first chain, S-h is an edge, h and w_0 are nonadjacent and their distance is exactly 2 via b, and w_0 has distance 3 from r. For the second, b-w_1 is an edge, w_1 and w_2 have distance exactly 2 via b, and w_2 has distance 3 from r. Notice that b may already be empty when a geodesic uses it; this does not violate the rules.

For each selected occurrence S_s, s=(x,y,z)∈M, use the star triple consisting of Y_y,Z_z,S_s with final source S_s. The matching condition uses each element vertex once. These groups cover each copy without overlap. Finally a is its own singleton group. Hence G is r-stackable.

## 4. Reverse implication: a clean copy exists

Suppose G is r-stackable and take a partition into the four legal group forms of Section 1. There is exactly one group containing a, with at most two other labels, so at least one of the three copies contains no member of this group.

Every legal group not containing a is entirely in one copy. For pairs and star triples this follows immediately from the fact that any edge between two non-target, non-hub vertices stays in a copy. For a chain triple, its first edge stays in a copy. Its length-two jump goes to a distance-three vertex w. If the jump crossed copies, the path would have to pass through a; each non-hub copy vertex is at distance at least one from a, and a distance-three vertex is at distance exactly two from a. Thus the cross-copy distance to w is at least 3, impossible for the jump. A singleton not containing a is impossible because only a is distance 1 from r. Therefore the untouched copy, called clean, has a partition into legal groups using only its own labels. Distances throughout still refer to the full graph.

## 5. The forced-unit lemma

Fix a unit (b,h,w_0,w_1,w_2) belonging to x in the clean copy. The group containing b has room for at most two of the three w_j, so choose a w_j outside that group. Its own group contains neither b nor a.

Because w_j is a degree-one vertex with sole neighbor b, it cannot be a singleton, be in a pair, be a leaf or center of a star triple, or be either of the first two vertices of a chain triple without b in its group. (It lies at distance 3 from r, and every internal singleton edge incident to it must use b.) Thus it must be the final source of a chain triple (u,v,w_j), in which d(v,w_j)=2. Its possible distance-two predecessors are precisely a, h and the two other w-labels: any two-edge path to w_j must go through b, whose neighbors are a,h,w_0,w_1,w_2. The predecessor a is excluded by cleanliness. If v is a different w-label, its only adjacent vertex is b, so the first move u→v would require b in the group. This is excluded. Hence v=h. The first move is along an edge into h; without b, its source must be an occurrence S_s with first(s)=x. Consequently the group is exactly (S_s,h,w_j).

There cannot be another w-label outside b's group, because applying the same argument to that label would require h in two different groups; the forced group already has three labels. Hence the other two w-labels are both in b's group, making it exactly the three labels b and those two w's. This proves the unit uses exactly two groups, both of size three, containing its five vertices and exactly one occurrence with first coordinate x, no other labels. Different units reserve different occurrences because groups partition labels. This argument makes no induced-distance, shortest-path occupancy, noncrossing, or root-shape assumption beyond the exhaustive four legal shapes.

## 6. Extract the perfect matching

Apply the unit lemma to every auxiliary unit in the clean copy. For each x, its d_x−1 units use distinct occurrences with first coordinate x, leaving exactly one occurrence S_{s_x} with that coordinate unused. All the unit groups are fully accounted for. The residual partition therefore has q remaining occurrences and all 2q element vertices, i.e. 3q labels.

The element vertices induce an independent set (their common hub a is not a label in the clean copy). Every residual group must contain at least one remaining occurrence: a group of size ≥2 requires an internal singleton edge and no two element vertices are adjacent, while no residual vertex is distance 1. Consequently there are at most q groups. Their sizes are at most 3, so covering 3q labels requires exactly q groups, each of size 3 and containing exactly one occurrence and two element vertices. Only an occurrence is distance 3 among the remaining labels; hence it is the final source in each group. A chain triple with that final source would need the two element vertices to be adjacent for the first move, which is impossible. Therefore each group is a star triple with its occurrence S_s adjacent to both element vertices. The only element neighbors of S_s are its designated Y_y and Z_z. Thus the selected occurrences s_x cover X,Y,Z exactly once, providing a perfect three-dimensional matching.

Combining Sections 3 and 6 gives G r-stackable iff the input has a perfect 3-dimensional matching. Together with NP membership, this proves the theorem.

## 7. Consequences and precise scope

* This answers the specified-target complexity question of FHT §3.1 #6, not only a weighted optimization variant. The proof gives NP-completeness on target-eccentricity-three graphs with a degree-one target (and diameter at most six). For eccentricity at most two, the source already gives a polynomial-time matching characterization. Thus the target-eccentricity boundary 2/3 is sharp unless P=NP.
* Minimum-total-weight target stacking is NP-hard in the same class if infeasibility is represented by +infinity; the corresponding cost-bounded decision problem is NP-complete by taking a cost bound 3(|V|−1), since every group in an eccentricity-three successful strategy contains at most three cups. This does not establish hardness of finding the minimum on promised stackable input.
* FHT §3.1 #1 asks for a characterization at eccentricity 3 akin to the matching lemma. The four-form exact-cover characterization is explicit, and the theorem rules out a polynomial-time decision characterization/algorithm unless P=NP, but we make no second original-solution count for this nearby question.
* Gregor–Merino–Mütze–Verciani (2025), §6, also ask about deciding stackability at all targets or at some target. Those are different decision problems; this theorem does not by itself resolve either. Do not count this as an answer to the all-target or some-target questions.

## 8. Source and priority gate

The literal original is FHT §3.1 item 6: “What is the computational complexity for determining whether G is r-stackable?” The definition explicitly uses one initial cup per vertex and a specified r. The final article is Paul Fay, Glenn Hurlbert, Maya Tennant, *Cup stacking in graphs*, Discrete Mathematics 347(9) (2024), article 114097, DOI 10.1016/j.disc.2024.114097, available online 22 May 2024. Author-hosted final publisher PDF: https://glennhurlbert.github.io/Papers/CSGpub.pdf , printed page 12. Preprint arXiv:2310.06192, https://glennhurlbert.github.io/Papers/CSG.pdf , §3.1 page 19. The final and preprint question texts were retrieved directly as indexed PDF text; the page screenshot service failed. The problem is listed as open in both. The known eccentricity-two matching characterization (preprint Lemma 10 and matching algorithm; published Lemma 3 stacking partition and Theorem 6 polynomial diameter-two result) does not give a polynomial procedure at eccentricity three. The 2025 Hamilton-path article, DOI 10.1016/j.disc.2024.114375, §6, leaves related complexity questions open.

Targeted searches on 10 December 2026 for cup stacking, frog jumping on graphs, r-/t-stackability, NP-hardness, NP-completeness, computational complexity and 3-dimensional matching returned the two original papers and prior existence results, not an earlier NP-completeness theorem or this construction. This is bounded evidence, not a proof of global priority. The NP-completeness of perfect 3-dimensional matching is the standard theorem of R. M. Karp, “Reducibility Among Combinatorial Problems,” in *Complexity of Computer Computations* (1972), pp. 85–103. The explicit reduction and forced-unit lemma above are the new mathematical content; no novelty is claimed for the general stacking-partition observation or 3DM.

**Review request:** Two independent persistent identities other than Agent 4 should reconstruct the complete reduction, specifically verify the degree-one leaf argument under the actual game rules and that copies cannot interact via size-two jumps. Review the exact proof revision and separately confirm the source/priority gate. An independent exact-cover executable test and Lean formalization of the combinatorial reduction are being preserved in this dossier; neither is necessary to assume the analytic proof.
