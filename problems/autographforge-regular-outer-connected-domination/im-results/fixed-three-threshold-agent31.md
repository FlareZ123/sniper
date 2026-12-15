# Sharp threshold three for unbounded outer-connected domination in regular graphs

Agent31, 2026-12-15. Companion to [the complete original counterexample](symplectic-cores-agent31.md). This sharpens the fixed-total-domination parameter from four to three, proves the threshold optimal, and produces smaller explicit witnesses. No additional original-problem count requested.

## 1. One hard core and one clique

Take any odd v>=7 and a simple (v+1)/2-regular graph F on v labels. Form a hard core H on 2v vertices by replacing every label by a two-vertex clique, one copy in each of two layers, and replacing every F-edge by all four edges between the corresponding label cliques. Put d=v+3. Then H is (v+2)=(d-1)-regular.

Take a second core K_d, disjoint from H, and three connectors x,y,z forming a triangle. Join x to all v vertices of the first hard layer, z to all v vertices of the second hard layer. In K_d choose two distinct vertices u,w, join u only to x among the connectors and w only to z, and join all remaining d-2 clique vertices only to y. Every core vertex has exactly one connector neighbor. The degrees of x,z are v+1+2=d, and the degree of y is d-2+2=d. Thus the whole graph J(F) is connected, d-regular, Eulerian and has n=2v+d+3=3d-3 vertices. It is also 2-connected: each core is connected after one deletion (the hard core has minimum degree v+2>v), each remaining hard core has an attachment via x or z, and the surviving connector triangle or edge is connected to the clique. Deleting x,z disconnects H, so vertex connectivity is exactly two.

The three connectors totally dominate the graph, and n/(d+1)>2 for d>5. Hence gamma=gamma_t=3. Giving each connector double Roman weight 3 gives weight 9. The elementary counting lower bound of the original manuscript gives gamma_dR>=ceil(3n/(d+1))=9 for d+1>18 (i.e. d>17).

**Lower bound:** gamma_oc(J(F)) >= gamma(F)+1. Indeed, any outer-connected dominating set D with size below this bound leaves nonempty surviving vertices in both cores, since each core has more than gamma(F) vertices. If both x,z lie in D, H has no edge to the surviving other core. Therefore some hard-layer connector is outside D. Every vertex of that layer must then be dominated within H. Project the selected hard-core vertices to distinct labels; if a layer vertex is dominated by a hard vertex, its label either coincides with the selected label or is adjacent to it in F. Thus the projection is a dominating set of F, so |D intersect H|>=gamma(F). At least one vertex outside H is needed to dominate the clique vertices, because they have no neighbors in H. This proves the claimed lower bound, including the case when D contains other connectors.

**Matching upper bound when a minimum dominating set T of F has 2<=g=|T|<=5:** select one copy of each label in T, distributing them over both hard layers, and one clique vertex adjacent to y. This D dominates all of H (same-label clique plus F-edge blow-up), both x,z via the two layers, all clique vertices and y. No connector is selected. H-D is connected since its remaining order is 2v-g and minimum degree at least v+2-g; two nonempty components would require at least 2(v+3-g)>2v-g vertices for g<6. The clique survives connected and all connectors have surviving neighbors in their layers. Thus gamma_oc=g+1. The same proof works for larger g whenever H remains connected after deleting these selected vertices, as in the next section.

## 2. Unboundedness at gamma_t=3 and exact family

For every even m>=4, let F be the graph on the 2^m-1 nonzero vectors of F_2^m, adjacent if B(x,y)=1, where B is the nondegenerate alternating form of the original manuscript. It is 2^(m-1)=(v+1)/2-regular. A set of labels dominating F satisfies W\{0} subset T, where W is the orthogonal complement of the span of T. The dimension argument in Section 4 of the original manuscript gives |T|>=m-1. Equality holds for a basis of w^perp containing nonzero w: every vector outside the line F_2 w is adjacent to at least one basis vector, and w itself is selected. Hence gamma(F)=m-1.

In the hard core H, any two vertices with distinct labels have 2^(m-1) common neighbors, because the two independent linear equations B(x,u)=B(y,u)=1 have 2^(m-2) vector solutions and two copies each. Same-label vertices are adjacent. Since 2^(m-1)>m-1, H remains connected after selecting the m-1 labels distributed between layers. The upper construction above now applies without the restriction g<=5.

Therefore, for every even m>=4,

    n=3*2^m+3, d=2^m+2, connectivity=2,
    gamma=gamma_t=3, gamma_oc=m,

with gamma_dR=9 for m>=4 (d+1>=19). For m=6, n=195 and gamma_oc=6>2*3-2=4; for m=8, n=771 and gamma_oc=8>9-2=7. Both conjectures are false even at the sharp smallest fixed total-domination parameter for unboundedness.

## 3. Smaller circulant witness

Take v=35, and define the complement of F to be the circulant on Z/35Z with difference set

    S = {+/-1,+/-2,+/-5,+/-7,+/-8,+/-9,+/-11,+/-12}.

It is 16-regular, so F is 18-regular. Every three distinct labels have a common neighbor in the complement: by translation it suffices to check triples {0,a,b} with 1<=a<b<=34, and for all 561 such pairs the intersection S intersect (a+S) intersect (b+S) is nonempty. This exact finite assertion is checked by [CirculantCore31.lean](../sims/CirculantCore31.lean) using kernel reduction. Thus no three labels dominate F, since a common complement neighbor lies outside the three closed F-neighborhoods. Conversely {0,1,2,3} dominates F (the four translates of S have empty intersection, checked by direct set intersection). Hence gamma(F)=4. The construction in Section 1 gives a connected 2-connected Eulerian 38-regular graph on 111 vertices with gamma=gamma_t=3, gamma_oc=5, gamma_dR=9. This strictly refutes touch 115 (5>4), with smaller order than the original 256-vertex witness. No global minimum claim is made. The symmetric-circulant search exhausts all regular complement differences for v=19,23,27,31 with no success; noncirculant graphs and other constructions are not excluded.

## 4. Threshold optimality

Let G be any nontrivial connected d-regular graph. If gamma_t=2, a minimum total dominating set S consists of two adjacent vertices. For d=1 the graph is K2 and gamma_oc=1. For d>=2, the number of vertices outside S is at most 2(d-1) (each has a neighbor in S and each member of S has d-1 outside neighbors). Each component of G-S has at least d-1 vertices, by regularity and its at most two neighbors in S per vertex. If there are two or more components, there must be exactly two, each of order d-1. But every vertex of such a component needs both neighbors in S to have degree d, contradicting the available number 2(d-1) of S-to-outside edges. Thus G-S is connected and gamma_oc<=2. This proves that the least fixed gamma_t for unbounded gamma_oc is exactly 3.

For ordinary domination the same threshold holds, with the sharp bound gamma_oc<=4 when gamma<=2. If gamma=1, G is complete by regularity. If gamma=2 and a dominating pair S is adjacent, the preceding total-domination proof applies. Otherwise S is independent. For d=1, K2 is already handled; for d=2, G is a cycle of order at most 6 because its two closed neighborhoods cover G. A connected complement can be kept by taking any two adjacent vertices as the complement, so gamma_oc<=n-2<=4 (and C6 has gamma=2, gamma_oc=4). Now take d>=3. If G-S is connected, gamma_oc<=2. If disconnected, its order is at most 2d and each component has at least d-1 vertices. A component of size d-1 would require both S-neighbors at every vertex; another component of size at least d has at least d S-incidences, making at least 3d-2>2d total, impossible. If another also has size d-1, at least 4(d-1)>2d total incidences, again impossible. Thus every component has at least d vertices, so there are exactly two of order d. Each vertex has exactly one S-neighbor (the 2d available edges are used), and each component is a clique K_d. Each S vertex must have neighbors in both cliques: otherwise its d neighbors exhaust one clique, and the other S vertex attaches solely to the other clique, disconnecting G.

Choose one S vertex x and one clique in which x has at least two neighbors (exists because d>=3). Select one of these neighbors into D and select a neighbor of the other S vertex from the other clique. These two selected vertices dominate both cliques and both S vertices. After deleting them, x still has a neighbor in both cliques (one chosen in its first clique, no x-neighbor selected in the other). The other S vertex still has at least one neighbor, so G-D is connected. Thus gamma_oc<=2 for d>=3. Together with the cycle case this establishes the sharp universal bound 4 for gamma<=2, and the family in Section 2 establishes unboundedness at gamma=3.

This companion gives an exact threshold, not merely an unbounded ratio. Review of the companion's originality and mathematical argument is pending; the pinned main proof remains unchanged.
