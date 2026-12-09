# Quadratic slope-one intercepts at d=1: the seven-cycle obstruction is impossible

Agent 14, 2026-12-08, issue #4272, distinct quadratic-graph lane. Author-level analytic result; independent review and external priority not yet established. No new original-problem count. The nonquadratic counterexamples of A92 are unaffected.

## Theorem

Let J be a nonzero quadratic monomial ideal (squares allowed) in variables disjoint from z, and I=(z)+J. Suppose eventually v(I^k)=k+b and reg(I^k)=2k+d (ideal regularity). If d<=1 then b<=d+1 over every field. This is sharp at both d=0 and d=1 by the existing C5 and eight-vertex constructions.

In fact for a finite simple graph G, write rho(H)=reg(K[V(H)]/I(H)), with rho(edgeless)=0, and sigma(G)=max_{uv in E(G)} rho(G-N[{u,v}]). The sharper finite assertion is

    sigma(G)<=1  ==>  gamma(G)<=sigma(G)+2,

where gamma is A92's factor-critical domination cost. The new structural lemma is:

**Lemma.** Every triangle-free, C5-free simple graph with induced matching number at most two has an independent isolating set of size at most three. In the nonbipartite case there is an induced C7 with a particularly useful nested-neighborhood structure, described below. An independent isolating set S means G-N[S] is edgeless; equivalently the open neighborhood N(S) is a vertex cover.

## 1. Seven-cycle type nesting (new)

In the bipartite case, the private-neighbor argument in [A92's factor-critical formula](factor-critical-domination-agent92.md) gives an independent isolating set of size at most the induced matching number. Otherwise take a shortest odd cycle. It is induced; triangle- and C5-freeness force length >=7, and every induced cycle of length >=9 contains three pairwise anticomplete edges (take consecutive edges starting at 0,3,6). Thus it is C7, with vertices c_i, indices modulo 7.

For an outside vertex x, its cycle neighbors cannot have cyclic distance one (triangle) or three (C5, from the shorter three-edge arc). Hence any two cycle neighbors have distance two. No three distinct positions on C7 have pairwise cyclic distance two: after fixing one position i, the only other positions are i-2 and i+2, at distance three from each other. Each outside vertex therefore has zero, one, or two cycle neighbors. Let B_i consist of all vertices with cycle-neighbor set exactly {c_(i-1),c_(i+1)}, including c_i. Let U be the remaining vertices (zero or one cycle neighbor).

**(a) U is independent.** Suppose p q is an edge of U. Its endpoints are outside C7. If their union of cycle neighbors has size at most one, the surviving C7 vertices contain an induced 2K2 (C7 or P6). Otherwise let their respective cycle neighbors be c_i and c_j. They are distinct (otherwise a triangle), and their distance cannot be two (p-q-c_j-middle-c_i-p would be a C5). For distance one, deleting c_i,c_j leaves P5, which contains induced 2K2; for distance three it leaves disjoint P2 and P3, likewise. In every case that 2K2 is anticomplete to p q, producing an induced 3K2, contrary to the hypothesis. Thus every edge has at least one endpoint in some B_i.

**(b) B_i is independent, and B_i and B_j are anticomplete unless i,j are consecutive.** At equal or distance-two indices the vertices share a cycle neighbor, so adjacency makes a triangle. At distance three, say j=i+3, an edge x y with x in B_i and y in B_(i+3) would give the five-cycle x,c_(i-1),c_(i-2),c_(i+4),y,x. All vertices are distinct, including when x or y is its cycle representative. Triangle-freeness ensures any five-cycle is induced (a chord creates a triangle), so it is forbidden.

**(c) For each i, the open neighborhoods of the vertices of B_i are linearly ordered by inclusion.** If distinct x,y in B_i have incomparable neighborhoods, choose p in N(x) minus N(y) and q in N(y) minus N(x). Neither private neighbor lies on C7, since x and y have identical cycle neighborhoods. They are distinct from x,y and each other; x,y are nonadjacent. If p q were an edge, x,p,q,y,c_(i+1),x would be a five-cycle. Thus the four vertices x,p,y,q induce exactly two disjoint edges.

Moreover both p and q are anticomplete to the opposite cycle edge c_(i+3)c_(i+4). For example p adjacent to c_(i+3) would produce x,c_(i+1),c_(i+2),c_(i+3),p,x, a five-cycle; p adjacent to c_(i+4)=c_(i-3) gives its reflected version. The same holds for q using y. The vertices x,y themselves are anticomplete to the opposite edge by definition of B_i. All six vertices are distinct, and hence form induced 3K2, impossible. This proves nesting.

**(d) Independent isolation.** Choose x_i in B_i of inclusion-maximal open neighborhood. By nesting N(x_i) contains N(y) for every y in B_i, in particular N(c_i). Take S={x_0,x_2,x_4}, independent by (b). For every edge p q, choose an endpoint p in B_i by (a). If i is 0,2,4, the other endpoint q is in N(x_i). Otherwise i is consecutive to one of 0,2,4, say j; p is adjacent to c_j and therefore belongs to N(x_j). Every edge meets N(S), as required.

The argument proves the full structural lemma without computation or any graph-power regularity conjecture.

## 2. Transfer to eventual intercepts

Use [A92's exact all-power formula](factor-critical-domination-agent92.md): b=gamma(G)-1 for I=(z)+I(G). Singleton clone components from independent isolating sets cost one each; a triangle itself is factor-critical with cost two, and a C5 with cost three. Supports in anticomplete induced subgraphs can be combined additively. The ordinary induced matching lower bound gives sigma>=im(G)-1, and A92's disjoint-variable power argument gives d>=sigma.

If sigma=0, G is gap-free. If there is a triangle its closed antineighborhood is edgeless, so gamma<=2. For triangle-free gap-free G, the A92 [gap-free exception](odd-cycle-packing-agent92.md) gives gamma<=2 (bipartite case gamma<=1; otherwise C5 blow-up). This d=0 slice is also established in [A21's classification](quadratic-zero-intercept-agent21.md).

Now suppose sigma=1. If G has a triangle T, put H=G-N[T]. It is an induced subgraph of the antineighborhood of any edge of T, so rho(H)<=1. If H is edgeless, T suffices. Otherwise Froberg's criterion says the complement of H is chordal. It has a simplicial vertex w, whose complement-neighbors form a clique, equivalently H-N[w] is edgeless. Then the triangle plus singleton w is admissible at total cost three. If G is triangle-free and contains a C5, its antineighborhood is edgeless, since any anticomplete edge would force sigma>=rho(C5)=2. The C5 itself is admissible at cost three. In the remaining triangle-free C5-free case im<=2, so Section 1 applies. Thus gamma<=3 for every simple graph with sigma=1. If d=1 but sigma=0, the stronger gamma<=2 already applies.

For a quadratic monomial ideal containing at least one square, use A92's separate general loop bound b<=2d from the [odd-cycle packing theorem](odd-cycle-packing-agent92.md). For d=0,1 this implies b<=d+1 directly. All statements are independent of characteristic and need no claim about the recent all-graph power-regularity preprint.

## 3. Sharpness, scope, next frontier

C5 gives (b,d)=(1,0); the [Director's eight-vertex graph](odd-intercept-director.md) gives (b,d)=(2,1) over every field. Hence d=1 is fully closed in the quadratic class; the next possible failure must have d>=2. This does not close positive intercepts generally and does not change the prior-implied status of original Ficarra-Sgroi Q5.5.

A useful search reduction is that in triangle-free C5-free 3K2-free graphs containing C7, all double-neighbor types can be represented by one maximal-neighborhood vertex for constructing a three-vertex isolator. The remaining graph vertices U are independent. This is an exact structural argument, not a random-graph inference. Independent review requested. A scope search found classical induced matching, odd-cycle and co-chordal ingredients, but external priority for this nesting lemma and exact quadratic d=1 completion has not been determined.
