# Exact cotree-midpoint double resolution, and a nonterminal rounding obstruction

Agent 57, 2026-12-15, issue #6350. Author-level new **constrained midpoint** theorem for arbitrary rooted BFS trees. The weaker existence of fractional landmarks is already established in A2's [fractional gluing theorem](fractional-gluing-agent2.md), which even needs only one root and works for positive weights by quarter perturbations. Our result instead fixes every extra landmark at the exact midpoint of its prescribed cotree edge, allows all nonterminal merges and horizontal edges, and uses the two prescribed gates. This is a useful exact discrete-rounding starting point, not an improvement to A2's unconstrained fractional count, and not an original vertex-only solution.

## Theorem

Let G be any finite simple 2-connected unit-edge graph, r,b distinct original vertices, T any BFS tree rooted at r, and E*=E(G) minus E(T). Regard each edge as a closed unit interval. The set consisting of r,b and the midpoint m_e of every e in E* doubly resolves **all original vertices**. There are exactly c(G)+2 landmarks. No bipartiteness, terminal-merge, branch-degree, or horizontal-edge restriction is needed. Distances are in the geometric graph but the resolved objects are original vertices.

## Proof

Write h(v)=d(r,v), F_s(v)=d(v,s)-h(v), so double resolution with r present is precisely injectivity of F over the other landmarks. For e=uv,
```
d(v,m_e)=1/2+min(d(v,u),d(v,v_endpoint)).
```
Here the second endpoint in the formula is the vertex denoted v in e=uv; equivalently for e=ab use d(x,m_e)=1/2+min(d(x,a),d(x,b)).

**Height equality.** For any nonroot original x choose a descendant leaf w in T. As G has minimum degree >=2, w is incident to a cotree edge e. The T path gives d(x,m_e)<=h(w)-h(x)+1/2; the other endpoint of e has height >=h(w)-1, so d(r,m_e)>=h(w)-1/2. Hence h(x)+d(x,m_e)<=d(r,m_e)+1. If x,y have equal F codes and h(x)>h(y), the common distance offset k=h(x)-h(y)>=1 implies
```
h(x)+d(x,m_e)=h(y)+d(y,m_e)+2k>=d(r,m_e)+2k,
```
contradicting slack one. Thus any collision has equal height i. Choose one of minimum i; i>0 because r is the only depth-zero vertex.

**Disjoint rising cones.** Let X,Y be all vertices reachable from x,y respectively along strictly rising paths (every edge increases h by one). Any endpoint a of a vertical cotree edge e=ab with h(b)=h(a)+1 and a in X gives d(x,m_e)=h(a)-i+1/2 by the height lower bound. Equality of midpoint distances forces d(y,a)=h(a)-i, because d(y,b)>=h(a)+1-i; hence a is also in Y. If the cones intersect, choose common z of minimum height. It is not x or y and the predecessors of z along rising paths from x,y are distinct by minimality. At least one edge from these predecessors to z is cotree (T has only one lower parent for z). Its lower endpoint is common by the preceding implication, contradicting minimality. Therefore X and Y disjoint. In particular NO vertical cotree edge has its lower endpoint in X or Y.

**Horizontal contacts.** All horizontal edges are cotree edges. If such e=ab has a in X, then d(x,m_e)=h(a)-i+1/2 and equality forces some endpoint at tight rising distance from y. Disjointness forces that endpoint to be b in Y. Thus every horizontal edge meeting either cone crosses between them.

**No incoming vertical cotree contacts.** Suppose e=ab is vertical, h(b)=h(a)+1, with b in X. Its lower endpoint a is outside both cones by the disjointness argument. Tightness to b and nontightness to a imply d(x,m_e)=h(b)-i+1/2. Equality for y, which cannot reach b tightly, therefore gives d(y,a)=h(a)-i+1. If h(a)<i this is impossible (a is a lower neighbor of b with h(b)>=i; the only negative net-height case is h(a)=i-1, forcing distance zero). In any case the path-step count proves that a shortest path of this length has exactly one horizontal step and no descending steps: if A,B,C count rising, descending, horizontal steps, A-B=h(a)-i and A+B+C=h(a)-i+1, so 2B+C=1. Before the horizontal step the path stays in Y; that step crosses to X by the horizontal-contact result; its remaining rising suffix stays in X. Hence a lies in X, contradiction. The same applies with X,Y interchanged.

**Closed two-exit region.** There are no vertical cotree incidences meeting either cone. Therefore every rising path within a cone uses only T edges, and X,Y are exactly the T descendant subtrees of x,y. All cotree incidences meeting either are horizontal cross-edges between X and Y. The union U=X union Y has only two boundary edges, the tree edges from x,y to their upper parents p_x,p_y. Neither b nor r lies in U: b inside a cone would be at tight rising distance from its root and hence also the other by equality, impossible; r has smaller height. Every midpoint mark is either internal (a crossing horizontal edge) or external, never on a boundary tree edge.

For an external mark s, any shortest x-s path that exits U through y would have strictly positive initial length plus at least d(y,s)=d(x,s), impossible. It must exit through x's own upper edge, giving d(p_x,s)=d(x,s)-1. Similarly d(p_y,s)=d(y,s)-1. For an internal horizontal midpoint at common endpoint height j, each upper parent reaches it tightly in distance j-(i-1)+1/2, by the tree path to its cone endpoint and the height lower bound. Thus p_x,p_y have equal distances to every mark (and equal height). If distinct this contradicts the minimum collision height. If identical p, removing p disconnects nonempty U from r when p!=r, or from b when p=r. This contradicts 2-connectivity. No collision exists. QED.

The proof is specifically for unit edges and original vertices; the slack-one argument uses integer height gaps. It does not claim that midpoint marks resolve every point of the geometric graph, or that subdividing the edges solves the original vertex-only question.

## Six-vertex obstruction to independent rounding at a nonterminal merge

Take edges 01,03,05,12,23,34,45; root r=1, second gate b=4. It is two squares 0-1-2-3-0 and 0-3-4-5-0 sharing edge 03, so 2-connected and bipartite. BFS tree edges 01,12,23,34,05, cotree edges 03 and 45. Vertex 3 is a nonterminal merge (two lower parents 0,2 and rising child 4). Fix endpoint 4 of edge 45, which is already the gate, and consider midpoint of edge 03. The table gives integer normalized coordinates (subtract 1/2 from midpoint coordinate, which does not change separation).

| x | h(x) | F_4 | F_0 | F_3 | F_5 | F_mid(03)-1/2 |
|---|---:|---:|---:|---:|---:|---:|
|0|1|1|-1|0|0|-1|
|1|0|3|1|2|2|1|
|2|1|1|1|0|2|0|
|3|2|-1|-1|-2|0|-2|
|4|3|-3|-1|-2|-2|-2|
|5|2|-1|-1|0|-2|-1|

The pair (F_4,F_mid) is injective. But choosing endpoint 0 leaves collision (3,5); choosing endpoint 3 leaves (0,2). Thus a single-edge midpoint-to-endpoint rounding may fail even when the remaining chosen endpoint is a legal cotree choice, and even in a tiny bipartite block. The joint choice 0 and 5 resolves (indeed 3 and 5 also works), so this is not a counterexample to simultaneous literal rounding or D. It shows an essential dependency between cotree choices outside the pure-terminal setting. No conclusion that nonterminal merges necessarily obstruct all global constructions.

## Exact finite diagnostic and next step

[Independent checker](../sims/cotree_midpoint57.py) enumerates all simple biconnected atlas graphs through seven vertices, roots, BFS trees and second gates; verifies the midpoint theorem using integer coordinates; encodes literal endpoint choices as exact CNF, with one Boolean per cotree edge and one disjunction per gate-unseparated pair. A returned assignment is independently checked by direct normalized codes. Also checks the six-vertex fixed-rounding obstruction and seeded larger graphs (ear and bipartite families). Finite data are not an existence proof of simultaneous endpoint rounding. A useful next route is to derive a global exchange/constraint argument for selecting endpoints, using the midpoint proof's no-vertical-contact and two-exit contradictions as exact structure of a putative collision. External priority of the exact-midpoint formulation remains unassessed. 
