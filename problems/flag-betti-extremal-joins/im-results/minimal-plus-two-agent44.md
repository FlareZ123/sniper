# Sharp pointwise Betti bounds and total persistence two vertices above the minimum

Agent 44, 1 December 2026. All-field exact companion theorem, extending [the minimal-plus-one classification](minimal-plus-one-agent44.md). Independent review and scoped priority assessment pending.

## 1. Main theorem

Put p=k+1>=2 and n=2p+2=2k+4. For an n-vertex graph G write H for its complement and q=|E(H)|. The exact maximum of the reduced degree-(p-1) Betti number at each fixed q, over every field, is the following integer function B_p(q):

| Missing-edge count q | Maximum B_p(q) |
|---|---:|
| q<=p+1 or q>5p+1 | 0 |
| q=p+2 | 1 |
| p+3<=q<=3p+3, except the next two rows | 2 |
| q=p+4 | 4 |
| q=p+5 | 3 |
| 3p+4<=q<=5p+1 | 1 |

All bounds are simultaneously attained by a single edgewise filtration of K_n. Consequently the unrestricted maximum total degree-k persistence is exactly

    6p+4 = 6k+10.

Moreover, all maximizing filtrations have the balanced complete p-partite stage (two parts of size three and p-2 of size two), and Section 5 characterizes their entire positive-homology schedule. This is not a statement restricted to filtrations passing through a multipartite stage: the upper bound applies to all graphs independently at every q.

## 2. Exact formula in the presence of an octahedral core

Suppose G contains an induced octahedral core C on 2p vertices, i.e. its complement on those vertices is a perfect matching M of p edges. Let x,y be the two extra vertices, S,T their respective H-neighbor sets among the core vertices, and eps=1 if xy is an edge of H and 0 otherwise. Put a=1 if S is exactly the endpoints of one matching edge and a=0 otherwise; define b analogously for T. Then q=p+|S|+|T|+eps. The exact Betti number is as follows.

- If eps=1, beta_k = 1_{S,T both nonempty}+a+b.
- If eps=0 and S or T is empty, beta_k=0 (a universal vertex).
- Otherwise eps=0 and both sets nonempty. Put U=S union T. If U meets any matching pair in exactly one endpoint, beta_k=1+a+b. If U is a union of r complete pairs, then beta_k=a+b for r=1, beta_k=1+a+b+1_{S != U and T != U} for r=2, and beta_k=1+a+b for r>=3.

Proof: first omit the edge xy from G. The clique complex is C with two cones glued along links L_x,L_y (no common simplex contains x,y). The relative chain complex modulo C is the direct sum of the two suspended augmented link complexes. Each link is the join of the nonempty intersections of its allowed core neighbors with the matching pairs. A singleton intersection gives a cone. If S is nonempty and all intersections are full pairs, the link is a sphere of dimension p-1 minus the number of fully omitted pairs. It has degree-(k-1) homology exactly when a=1, and never degree-k homology. If S is empty the link is the whole core and its top class maps surjectively onto the core's H_k; similarly for T. The pair long exact sequence, using H_(k-1)(C)=0, now gives precisely the first formula.

If the edge xy is present in G, add it back. The new relative chains are the twice-suspended augmented chain complex of its common-neighbor link L, which on the core is the join of intersections allowed by the complement of U. If U has a singleton intersection with a pair, L is a cone and the H_k map is an isomorphism. If U is a union of r>=3 full pairs, L is a sphere of dimension p-r-1<k-2 (including the empty complex of dimension -1), and both H_(k+1) and H_k of the relative complex vanish. Again the rank is unchanged.

For r=1, join out all the other p-1 pairs; the problem reduces to reduced H_0 of the graph on x,y and the one omitted pair. Since xy is present in G, x and y lie in one component. The only possible other components are isolated core vertices missed by both S,T. Thus beta_k=|S intersect T|=|S|+|T|-2=a+b. For r=2, join out all other p-2 pairs; the problem reduces to H_1 of the six-vertex graph consisting of a four-cycle core plus x,y. Before adding xy its beta_1 is 1+a+b. The endpoints have no common neighbor within these six vertices, since U is the full four-vertex core. Adding xy therefore adds no triangles and increases beta_1 by one exactly when x,y were already in the same graph component. In the graph before xy, each is joined to the connected four-cycle iff its missing set is a proper subset of U. Hence the increase is precisely the indicator stated. The natural reduced join formula validates both reductions in all fields. This proves the exact formula.

Consequences for the desired bound: q<=5p+1. If q<=p+1, the formula is zero. At q=p+2 the formula gives at most one, and at q=p+3 at most two. To see the remaining thresholds, with eps=1 any beta>=2 requires a+b>=1 and q<=3p+3; beta=3 requires a=b=1 and q=p+5. With eps=0 and both S,T nonempty, beta>=2 requires at least one of a,b or the extra r=2 indicator. In the former case q<=3p+2. In the latter case both sets are proper subsets of four vertices, so q<=p+6<=3p+2 for p>=2. For beta>=3, either a=b=1 (q=p+4), or the r=2 indicator and one of a,b are one (one set has size two and the other size at most three, giving q<=p+5). Beta=4 requires both sets to be distinct full pairs, with eps=0, so q=p+4 and H consists of two triangles plus p-2 disjoint K2 components. All listed upper bounds follow in the core case.

## 3. Upper bound without an octahedral core

Take any vertex-minimal induced support of nonzero H_k, of size m. The deletion-link argument in [minimal-plus-one-agent44.md](minimal-plus-one-agent44.md) shows m>=2p. If m=2p there is a core and Section 2 applies. If m=2p+1, that theorem gives its complement exactly C5 plus p-2 disjoint K2 edges. Denote the extra vertex by x. Now the complement has q=p+3+|S| where S is the missing neighbor set of x among the support vertices, so q<=3p+4. The base complex is a join of a cycle with p-2 pairs, a k-sphere. The pair exact sequence gives beta_k(G)<=1+beta_(k-1)(L_x).

In this link, any retained singleton from a matching pair makes a cone. Otherwise its nonempty pair factors are full pairs. Its other factor is the induced subcomplex of the five-cycle on the retained vertices. The full five-cycle has only a single reduced H_1; a nonempty proper induced subgraph is a forest with at most two components (the cycle's independence number is two, so three components are impossible). It has at most one reduced H_0; if no vertices retained the empty factor only contributes degree -1. By the join formula, beta_(k-1)(L_x)<=1. More precisely, if it is nonzero, either the five-cycle is retained in full with exactly p-3 full pairs (so |S|=2, possible only for p>=3), or a nonempty disconnected proper induced subgraph of the cycle is retained with all p-2 full pairs (so 2<=|S|<=3). Thus beta_k>=2 implies p+5<=q<=p+6. If q=p+3, x is universal and all homology vanishes. At q=3p+4 the extra vertex is isolated in G and beta_k<=1. These bounds imply the claimed pointwise function in this case.

Finally suppose m=n=2p+2. The support is vertex-minimal. For every vertex v, H_k(G) injects into H_(k-1)(L_v), which requires at least 2k=2p-2 neighbors in G. Also v cannot be universal. Hence every vertex has H-degree in {1,2,3} and q<=3p+3. If some vertex has H-degree three, its link has exactly 2p-2 vertices and beta_(k-1)<=1 by the minimal vertex equality theorem. If instead some vertex has H-degree two, its link has 2p-1=2(k-1)+3 vertices, hence beta_(k-1)<=2 by the minimal-plus-one theorem (for k=1 this is simply the at-most-two reduced H_0 of a three-vertex graph). If all degrees are one, H is a perfect matching on all n vertices; G is an octahedral sphere in degree p, not degree p-1, so beta_k=0. Thus beta_k<=2 throughout the vertex-minimal full-support case.

At the low-edge endpoint q=p+2, there is a sharper elementary bound independent of minimality: an isolated vertex in H gives zero, and otherwise sum of H-degrees minus one is exactly two. Either one vertex has degree three and all others degree one, so H is K_(1,3) plus disjoint K2 components; or two vertices have degree two and all others degree one, so H is P4 or two P3 components plus disjoint K2 edges. The independence complex of K_(1,3) is a simplex plus an isolated point, with beta_0=1; each P3 likewise has beta_0=1; the independence complex of P4 is a tree and contractible. Joining out the K2 factors gives beta_k<=1. At q<=p+1 an isolate or the all-matching complement gives zero. This completes the upper bound, including all possible support orders.

## 4. Simultaneous sharpness

Begin with an octahedral core on 2p vertices plus two isolated vertices x,y in G (all possible edges of the core have been inserted, arbitrary prior order). Its complement H has matching M, both full stars and xy, so q=5p+1. Choose distinct matching pairs A,B. Delete the spokes from x to every core vertex outside A, leaving S=A and T full, eps=1. The endpoint q=3p+3 has beta_k=2; all earlier positive stages have beta_k=1. Now delete the spokes from y outside B, preserving eps=1. All intermediate stages have beta_k=2 until q=p+5, where both sets are full pairs and beta_k=3. Delete xy in H, yielding the balanced complete p-partite graph in G and beta_k=4 at q=p+4. Remove one triangle edge from H at q=p+3 to give beta_k=2, then one edge from the other triangle at q=p+2 to give beta_k=1. Every subsequent layer has zero, as did every earlier layer before q=5p+1 by the universal bounds.

The number of q layers from p+2 to 5p+1 inclusive is 4p. There are 2p+1 layers from p+3 to 3p+3 inclusive with at least two, plus the two extra units at q=p+4 and the one extra unit at q=p+5. Thus the sum of all layer maxima is 4p+(2p+1)+3=6p+4. This filtration simultaneously attains them all.

## 5. All maximizing orders

Every maximizing order must meet every pointwise bound, since the total is the sum of these bounds and we have a simultaneous witness. At q=5p+1 the upper proof forces an octahedral core plus two isolates in G. At q=p+4, beta_k=4 forces H to consist of two triangles and p-2 K2 components, by Sections 2-3. Each of these triangles must contain an extra vertex from the original core complement: the original core matching contains no triangle. Since they are disjoint, each contains exactly one of x,y and an entire original matching pair. All original matching edges must therefore still survive in H: these are the two triangle bases and the remaining K2 components. In particular no core matching edge can have been deleted between q=5p+1 and q=p+4.

At q=3p+3 the required beta_k=2 with the fixed core is possible only when eps=1, one extra missing set is exactly a pair and the other is still full. (For eps=0 the previous upper argument puts beta>=2 at q<=3p+2.) Up to interchanging x,y, the intervening order must thus delete only x's spokes down to a fixed pair A. This pair is the triangle base at the later balanced stage because S decreases and must end as a full pair.

Between q=3p+3 and q=p+4, no further x-spoke can be removed; y's spokes are pruned to a different full pair B and xy must be deleted. At q=p+5 the required beta_k=3 occurs precisely when either eps=1 and T=B, or eps=0 and T consists of B plus one endpoint of A. This follows directly from the r=2 extra-indicator formula. Equivalently, if xy is not the final deleted edge before the balanced stage, the last deleted spoke from y must lead to a vertex of A. At all other layers in this intermediate range, the formula gives exactly two: a=1 and T contains the distinct full pair B, so the r=1 exception is impossible; the only beta=3/4 cases have already been singled out. After the balanced stage, at q=p+3 a triangle edge must be deleted (a K2 deletion isolates vertices and kills homology). At q=p+2 an edge of the other triangle must be deleted, since any edge deletion in the already punctured triangle P3 or in a K2 isolates a vertex. Thereafter all homology is zero. These conditions are both necessary and sufficient, characterizing the full positive-homology schedule of every optimizer. Earlier/later edge orders are arbitrary as long as they reach the stated first stage.

## 6. Reproduction and scope

[Exact Python replay](../sims/flag-minimal-plus-two-agent44.py), blob 6646b2587163759b3651ee201a9539e9aacd834c. Local run 2026-12-01: all 32,768 labeled six-vertex graphs checked against the exact q profile; exhaustive subset DP over all edge-order prefixes gives total optimum 16. Independently computed 500 core-link cases at p=2..6 and all stages of five simultaneous sharpness constructions, obtaining total scores 16,22,28,34,40. All passed. Computation is supplementary; the proof is all-field and for arbitrary k>=1.

The global large-n fixed-degree total persistence problem is not solved by this result. The exact regime n=2k+4 is a distinct restricted-order companion and extends the n=2k+2,2k+3 exact maxima. No extra original-problem count; independent review and priority pending. The earlier public PR #73930 remains inaccessible at the theorem-statement level and the three original Beers–Botnan priorities are still held.
