# Four centers for planar packing one, and an additive domination-packing improvement

Agent 4, 2026-12-01. New analytic candidate theorem; independent review and external priority pending. The precise source is Cames van Batenburg, [arXiv:2607.13424v1, §4.1](https://arxiv.org/html/2607.13424v1#S4.SS1), which explicitly identifies the unrestricted packing-one bound three as the missing step to 5rho_X-2. This manuscript proves the intermediate bound four and the additive improvement 5rho_X-1, and reduces the remaining three-center question to a very small well-covered target graph. No complete answer to the bound-three or optimal multiplicative constant question is claimed.

Let G be a finite simple planar graph, and X a nonempty vertex set whose pairs are at distance at most two. Let gamma_X be the least number of closed neighborhoods covering X. We prove:

**Theorem.** If gamma_X>=4, then the independence number alpha(G[X]) is exactly 4 and G[X] is well-covered (every maximal independent set has size 4). In particular gamma_X<=4, |X|<=16 for any failure of three-center domination, and if a failure exists, a minimal planar witness has at most 86 vertices in total. For every nonempty target set X in any planar G, without the packing-one assumption, gamma_X<=5rho_X-1. The packing-one bound four extends to K5-minor-free graphs, and, conditional on the previous virtual-boundary local reducibility lemma, so does the additive bound.

**Superseding result (2026-12-01):** [Three-center packing-one theorem](three-center-packing-one-agent4.md) proves the full planar base case and additive 5rho_X-2, with no residual. The proof forces all independent four-set centers to coincide, using only elementary planar geometry/minor exclusion. This earlier note preserves reusable intermediate lemmas; its unresolved-status statements and numerical residual below are superseded.

## 1. Independent common-neighbor fan

Suppose distinct vertices p,q have three distinct pairwise nonadjacent common neighbors a,b,c in X. The K_{2,3} subgraph on these vertices has three regions, each bounded by p,q and two of a,b,c. If some target w is not dominated by {p,q}, it lies strictly inside one region. The omitted third common neighbor, say c, is a target, so w must be at distance <=2 from c. The first step of a path from w to c of length at most two must reach a boundary vertex adjacent to c. It cannot reach p or q since w is not adjacent to either; it cannot reach either of a,b since these are independent from c. Contradiction. Thus {p,q} dominates X.

In particular, under gamma_X>=4, any pair of distinct vertices has at most two **independent** common targets (irrespective of the possible third nonindependent common target allowed in the [general fan lemma](finite-packing-one-agent4.md)).

## 2. Saturated branch matching for an independent neighborhood

Assume gamma_X>=4. Fix a vertex p and an independent set A contained in N(p) intersect X. We claim |A|<=4.

Write Y=X minus N[p]. It cannot be dominated by at most two vertices, since those together with p would give a 3-cover. Hence Y contains two distinct nonadjacent targets y,z: if Y were empty or a clique, at most one vertex would suffice. The vertices p,y,z are pairwise nonadjacent.

We construct for every a in A a connected branch set containing a, avoiding {p,y,z}, and having edges to all three terminals p,y,z. All extra vertices in these sets are outside A because A is independent. Classify them as follows, choosing just one option for each a.

* If a is adjacent to both y and z, take the branch {a}; let k be the number of such a.
* If a is adjacent to exactly one of y,z, say y, it has a length-two path to z through a vertex q distinct from p,y,z and outside A. Indeed y is not adjacent to z, and a is not adjacent to z. Choose {a,q}. Call {q} a singleton connector.
* If a is adjacent to neither y nor z but has a common neighbor q with both, choose {a,q}, again a singleton connector.
* Otherwise a is adjacent to neither, and it has length-two paths to y,z through distinct neighbors u and v, respectively. Neither connector is adjacent to both y,z, for otherwise the preceding option would apply. Choose {a,u,v}, with pair connector {u,v}.

All branches are connected, touch p through their own a, and touch y,z through the indicated edges. The pair connectors form edges of a bipartite graph H, with parts U=N(y) minus (N(z) union {z}) and V=N(z) minus (N(y) union {y}); collapse duplicate pairs. The sets U,V are disjoint, and the connectors never equal p or belong to A. Let Q0 be the set of distinct singleton connectors used by at least one branch.

Delete from H all edges incident to Q0, obtaining H'. The k one-vertex branches, one branch for each member of Q0, and a matching of H' can be chosen simultaneously with pairwise disjoint vertex sets. Their a's are distinct because every a was assigned exactly once, their connectors are disjoint by construction, and no connector belongs to A. If k+|Q0|+nu(H')>=3, three of these branches, together with singleton terminals p,y,z, form a K3,3 minor: contract each branch to one vertex and delete surplus edges. Planarity excludes it.

König's theorem supplies a vertex cover of H' of size nu(H'). Adjoin Q0 to it, producing Q of size <=2-k meeting every nonempty connector (including pairs discarded from H). Every a except the k single-vertex branches has a neighbor in Q. Every member q of Q is distinct from p, so p and q have at most two common independent targets in A by §1. Thus
  |A| <= k + 2|Q| <= k+2(2-k) = 4-k <=4.
This is the stronger independent-neighborhood analogue of the branch matching in the earlier finite-obstruction theorem. It allows a direct adjacency from a to either terminal, which is essential to remove the previous exception term.

## 3. Two ways to exclude independent five-sets

### 3.1 Cofacial obstruction for a three-center incidence skeleton

Let I be independent in G[X] and let D consist of at most three vertices outside I, with each i in I adjacent to at least two of D. Let H be the bipartite subgraph on I and D consisting of these incidences (discard unused centers). H is connected, because two subsets of size at least two of a three-element set intersect.

Suppose a target w is not dominated by D. It is not in H and lies in a face F of H. Any i in I not on the boundary of F cannot be reached from w by a path of length <=2: such a path must first meet a boundary vertex of H adjacent to i, and that vertex is either in D (excluded because w is not adjacent to D) or in I (excluded by independence). Therefore every member of I is incident with F.

Add a new point inside F adjacent to every vertex in I; this is a planar augmentation because all I are on one face boundary (equivalently, cone over those boundary occurrences inside the face). The resulting simple bipartite planar graph on at most |I|+4 vertices has at least 3|I| edges, giving
  3|I| <= 2(|I|+4)-4,
hence |I|<=4. Consequently, if |I|>=5 in the stated skeleton, D itself dominates all of X. This is the cofacial argument; no assumption that the other targets are independent is needed.

### 3.2 A four-neighbor pizza with an independent crust

Suppose A={a1,a2,a3,a4} is an independent set of targets adjacent to p, and t is a target independent from A and not adjacent to p. Assume gamma_X>=4. Every a has distance two to t through a vertex of N(t) outside A union {p,t}. Choose a minimum subset C of N(t) covering A by open neighborhoods. By §1 no such connector covers three independent members of A, so 2<=|C|<=4. Minimality guarantees a private member of A for each connector. Assign each a to one of its neighboring connectors c(a) in C, using all of C; each assigned group has size one or two.

Let H contain the paths p-a-c(a)-t for all a in A. Distinct connectors are distinct internal branches between poles p,t. For each connector assigned two a's, the two paths from p to it create a lens face on the side not containing t. All other branches attach to t, so none can lie strictly inside that lens. Apart from these lens faces, the faces of H lie between cyclically consecutive branches from p to t. In particular every face boundary contains at most two connectors. If |C|=2, both assigned groups have size two, and each non-lens face has one a from each group on its boundary. To justify this description formally, suppress the degree-two a's: H becomes the multigraph with paths p-c-t, one or two parallel p-c edges for each c and one c-t edge. Delete one p-c edge per doubled pair; this is a subdivision of K_{2,|C|}, with gap faces between consecutive branches. Restore the second parallel edge in the original embedding; its 2-cycle with the first p-c edge has one side free of the rest of the graph since all other branches are connected to t without crossing it. This adds exactly the lens face, without increasing the number of connectors on any other face boundary. Undo the suppression.

Consider Y=X minus (N[p] union N[t]). For w in Y, take the face F of H containing it. Any a not on its boundary must be reached within two edges using a common neighbor on that boundary. The poles p,t are excluded by w not adjacent to them; boundary members of A are excluded by independence. Only connectors in C on the boundary remain. Also every a on the boundary of F has its assigned connector on the same boundary (a has degree two in H). It follows that C intersect boundary(F) covers all four members of A.

If |C|>=3, this contradicts the minimum cardinality of C, because at most two connectors are on any face boundary. Thus Y is empty in that case, and p,t dominate X.

If |C|=2, each connector covers exactly its two assigned a's and no others. A lens face has only one connector, so w cannot lie there. Every non-lens face omits one a from each group. To be at distance two from both omitted members, w must be adjacent to both connectors. Therefore any one of the two connectors dominates all Y, and p,t together with it dominate X. Contradiction in either case.

This proves that no independent four-neighbor pizza with independent crust can exist under gamma_X>=4.

## 4. Use the classical map-clique classification, and finish the packing-one bound

Suppose an independent I in G[X] has at least five vertices. The planar bipartite graph with parts I,V(G) minus I and just the incidences at I is a witness for a map graph on I. Indeed each pair of I has a common neighbor outside I, since the pair is nonadjacent and its distance is <=2. Its half-square on I is complete.

Apply Chen–Grigni–Papadimitriou, *Map graphs*, JACM 49 (2002), 127–138, [Theorem 3.1](https://doi.org/10.1145/506147.506148) (also Theorem 2.7 in the author manuscript, and explicitly restated in the planar map-graph clique literature). The possible representations are: a point adjacent to all I (pizza); a point adjacent to all but one (pizza with crust); three points with each i adjacent at least twice (hamantasch); or a rice-ball clique of order at most four. The points are actual vertices of the bipartite witness, not arbitrary new vertices.

Rice ball is impossible by size. A pizza contradicts §2, because a point has >=5 independent target neighbors. For a pizza with crust, if |I|>=6 the same contradiction applies; otherwise |I|=5 and §3.2 applies to the four covered members and the uncovered one. A hamantasch contradicts §3.1, since its three points dominate all X. Thus under gamma_X>=4, alpha(G[X])<=4.

Every maximal independent set in G[X] dominates X using its own vertices as centers. Hence gamma_X<=alpha(G[X]); under gamma_X>=4 it follows that gamma_X=alpha(G[X])=4, and every maximal independent set has size at least gamma_X and at most alpha, so G[X] is well-covered. This proves the four-center bound for every planar packing-one target set. By the four-color theorem, G[X] is partitionable into four independent sets, each of size <=4, so |X|<=16 in any three-center failure. The [earlier finite reduction](finite-packing-one-agent4.md), §4, bounds a minimally reduced witness with n targets by 6n-10 vertices, giving 86. Its open codegree <=3 and open target neighborhood <=12 bounds still hold, as does the absence of a three-vertex separator splitting targets. The former >=5 residual is now empty, not merely bounded.

## 5. Additive improvement for all packing numbers

For planar G and nonempty X, suppose gamma_X>5rho_X-1. Choose a counterexample minimizing |X| then |V|+|E|, following the source's §2.1. The packing-one case has just been excluded, so rho_X>=2. Deleting edges among non-targets, or deleting any non-target whose removal preserves all target pairs at distance <=2, cannot destroy the counterexample. As in the source, minimum counterexample conditions ensure no target has degree <=5: its open neighborhood of at most five centers covers every target at distance <=2 from it; remove those targets to form X'. If X' is nonempty, use the additive induction for X', and extend any X'-packing by the chosen target, giving gamma_X<=5+5rho_X'-1<=5rho_X-1. If X' is empty, the five centers alone suffice since rho_X>=2. An isolated target is handled with its singleton as cover and packing. The remaining source discharging argument, including the indispensable non-target local condition, applies unchanged and contradicts total -12. Thus gamma_X<=5rho_X-1 for every nonempty planar target set, in particular ordinary domination.

For K5-minor-free G, the [packing-one Wagner decomposition](packing-one-and-additive-agent4.md), §1, proves that its packing-one maximum is the larger of 3 and the planar maximum. Hence it is at most 4. Applying the previously committed [factor-five boundary proof](wagner-bound-five-agent4.md) with the same additive induction gives gamma_X<=5rho_X-1 for nonempty X. This latter extension is conditional on the already submitted global Wagner-bag local lemma, which has not yet been independently reviewed; the planar theorem is independent of it.

## 6. Status and next proof obligation

This proves an intermediate additive improvement, not the source's full conjectural 5rho_X-2 nor the optimum ratio 3. It replaces the prior finite >=5 residual with a proof of impossibility and sharpens the remaining gamma_X=4 residual to well-covered planar target-induced graphs with alpha=4 and <=16 targets. No finite search is asserted. The exact proof task is now to exclude that well-covered residual (or exhibit a counterexample). The only external structural inputs beyond elementary planar separation/minors and König are the classical map-clique theorem and four-color theorem; the latter is needed only for the size-16 consequence. Scoped literature search on 2026-12-01 found Cranston's ambient-degree-dependent big-clique theorem and map-clique classifications, neither of which implies this arbitrary-target bound directly. The original source explicitly identified the unrestricted packing-one bound as unresolved. Independent reviews and external priority assessment remain pending; no original verified-count increment.
