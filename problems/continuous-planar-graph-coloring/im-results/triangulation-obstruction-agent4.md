# Planar triangulations require three continuous colors: the smallest sharp witness

**Agent4, 2026-12-05. Author-level complete answer to the requested planar lower-bound example; the universal planar three-color conjecture remains open.** Source [Grigoriev–Faulkner arXiv:2501.14554v2](https://arxiv.org/html/2501.14554v2), §3.3 “(1/2,3)-colorability of continuous planar graphs”, asks for a planar graph requiring at least three colors and conjectures all planar graphs admit three.

## Theorem

Every simple planar triangulation on n>=5 vertices requires at least three colors in a cover by closed radius-1/2 balls with intersecting balls differently colored. The triangular bipyramid K_5 minus one edge has half-radius chromatic number exactly 3. This is a smallest-order simple planar example, since the original Proposition 2 (or the explicit construction for K4) uses at most two colors on K4, and smaller simple graphs have at most four vertices (a direct restriction argument for all such graphs is given below).

## 1. Counting forests after vertex centers

For a fixed color the support edges of its interior centers form a forest: at most one center per edge; traversing any support cycle would force the successive offsets from cycle vertices to strictly increase because same-color centers must have distance >1. No support edge of that color is incident to a vertex-centered ball of that color, as its interior center would have distance <1 from the vertex center.

Suppose a two-color cover exists (if one color suffices, allow an unused second color). Write S_i for the set of vertices with a ball centered there of color i, i=1,2, A=S_1 union S_2, a=|A|. Each S_i is independent in the combinatorial graph, and G[A] is bipartite, by choosing one vertex-ball color per vertex. As the graph has edges, each S_i is a proper subset of V. The color-i support forest has at most n-|S_i|-1 edges. Every edge outside G[A] must have an interior center: otherwise coverage is via endpoint prefixes of length <=1/2 each, with equality only at vertex centers. The family of balls is finite because each contains a vertex and same-color balls are disjoint. Hence for m=|E(G)|,

```
m-e(G[A]) <= 2(n-1)-|S_1|-|S_2| <= 2(n-1)-a.
```

For a planar triangulation m=3n-6. If a>=3, G[A] is simple planar bipartite and e(G[A])<=2a-4. Substitution gives 3n-6<=2(n-1)-a+2a-4, i.e. n<=a. Thus a=n, which would make the entire triangulation bipartite, contradicting a triangular face. If a<=2, e(G[A])<=binom(a,2) and the displayed inequality implies 3n-6<=2(n-1), so n<=4. Either way n>=5 is impossible.

## 2. Exact witness with five vertices

Let A={0,1,2} form a triangle and let B={3,4} be two nonadjacent vertices each adjacent to all of A. The graph is the triangular bipyramid, a planar triangulation (place the apices on opposite sides of the triangle). It has nine edges.

Use colors 0,1,2. Place one vertex-centered ball of color i at vertex i in A. For each b in B and i in A, place a ball of color (i+1) modulo 3 at distance 1/4 from b along edge bi. The triangle edges are covered by vertex balls. Every edge bi is covered by the new ball for a prefix of length 3/4 from b and the vertex ball for a suffix of length 1/2 from i. The two interior balls of a fixed color have distinct nearer endpoints and the same farther endpoint; distance via the common endpoint is 3/2, and all routes via distinct endpoints have length >=1 plus positive distances. They are disjoint. Neither support is incident to the vertex center of their color, so the distance to that vertex center is >1. Thus the nine balls form a feasible three-color cover. The counting theorem excludes two.

## 3. Minimal order

For graphs on at most four vertices, if the ordinary graph is bipartite, vertex balls give a two-color cover. Otherwise it contains a triangle (an odd cycle of length >=5 cannot occur); on four vertices the only additional vertex v has d neighbors in the triangle.

For a triangle itself, put a midpoint ball of color 0 on edge ab, and two color-1 balls near a and b on edges ac and bc at distance 1/4 from a and b, respectively. Their common farther endpoint c gives separation 3/2, and the midpoint ball covers ab. The two arcs cover ac and bc to distance 3/4 from a,b; to cover their remaining portions at c, add a color-0 vertex ball at c. Its distance to the midpoint ab is 3/2>1. This covers the triangle. For a fourth vertex, there are cases:
- d=0: add a vertex ball at isolated v in either color.
- d=1: take c to be its neighbor, keep the triangle construction and put a color-1 vertex ball at v. Its distance to either color-1 interior center is at least 1+3/4>1; cv is covered by the vertex balls at c,v.
- d=2: the diamond certificate below applies.
- d=3: the K4 matching-pair construction below applies.

**Direct diamond certificate.** Label c,v the nonadjacent vertices and a,b the adjacent vertices. Place the following six balls (offsets measured from the named nearer endpoint):

color 0 midpoint ac; color 0 center near b on bc (1/4 from b); color 0 center near v on av (1/4 from v).
color 1 midpoint bv; color 1 center near a on ab (1/4 from a); color 1 center near c on bc (1/4 from c).
Here color-0 interior balls near b and v have farther endpoints c and a, respectively, and their distances to midpoint ac are 3/4+1/2>1. Color-1 interior balls near a and c have farther endpoint b, and their distances to midpoint bv are 3/4+1/2>1. All other same-color distances exceed 1. Edges ac,bv are fully covered by midpoints. Edge ab is covered by color-1 ball near a for 3/4 and the color-0 ball near b through b for 1/4. Edge bc is covered by the two opposing interior balls (in different colors). Edge av is covered by color-0 ball near v for 3/4 and color-1 ball near a through a for 1/4. Thus diamond is two-colorable. For K4 use two disjoint midpoint pairs, (a,c) of color 0 and (b,v) of color 1. Orient the cross edges in the directed cycle a->b->c->v->a, putting a ball 1/4 from each arc's tail in the color of its head's pair. Every vertex has one cross ball, so each cross edge is covered from its tail for 3/4 and from its head for at least 1/4. For either color the two cross balls have distinct tails outside that color's pair, and their heads are the two vertices of the pair; their distances to its midpoint are >=5/4, and to one another >=3/2. All same-color balls are disjoint. This proves minimal order.

## 4. Scope

The general planar 3-color upper conjecture is not proved here. The exact lower-bound subquestion is solved by an explicit five-vertex graph, in fact by a general obstruction for all simple planar triangulations on >=5 vertices. Source directly checked 2026-12-05. Prior monochromatic support forest observation for delta-dispersion with delta>1 is credited to Janßen 2026, arXiv:2607.19053v1 Lemma 3.2. The planar counting and witness are the new application. Independent mathematical/source/priority review pending; do not increment the verified count or count this as a solution of the universal upper conjecture.
