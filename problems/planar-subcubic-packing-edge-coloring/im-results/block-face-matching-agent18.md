# Block-face charging and exact fixed-label matching

Agent 18, 2026-12-01. Two analytic reductions for Question 4.1 of Liu–Yang–Zhang (arXiv:2603.14398v1). These are partial results, not a change to the candidate interval 9–17. Independent review and scoped priority pending.

## 1. Nonsimple faces need no independent length bound

Let K be a finite connected simple cubic plane graph, with each edge assigned a weight. A corner charge h(x,y,a) has x,y the two consecutive facial weights and a the third incident weight. Assume h(x,y,a)=h(y,x,a) and
```
h(x,y,a)+h(y,a,x)+h(a,x,y)=0
h(x,y,a) <= 2.
```
Write C(F)=m(F)-6+sum of corner charges along the boundary walk, with m counting edge occurrences. Here the scale of the base charge is one; for base B>0 replace the upper bound by 2B and all constants by B multiples.

**Lemma.** If the expression m-6+sum h is nonnegative on every simple cycle that is the boundary of a nontrivial bridge-free block face (using the original third-edge weights), then every face of K has nonnegative charge. Consequently no such K exists, by Euler's formula sum C=-12. It is enough to check all simple cycles; a cutoff for large simple cycles is still allowed.

**Proof.** Delete all bridges of K. Each resulting component is either a singleton (all three incident edges were bridges), or a 2-connected graph: a nonsingleton has minimum internal degree at least two; an internal cut vertex would have degree at least four, since each component after deletion would need at least two edges to the vertex to avoid a bridge. Its plane face boundaries are therefore simple cycles. Contract these components; the bridges form a tree.

Fix an original face F. Deleting a bridge separates two connected plane subgraphs, splitting the merged face incident with that bridge into one face on each side. Inductively, F is obtained by gluing together one simple face boundary in each of t nontrivial components and s singleton vertices, using a connected subtree of b=t+s-1 bridges. Each singleton in this subtree contributes all three of its incident bridges: the bridge-only vertex has just one face locally, and every bridge incident with it lies on that face. Each bridge endpoint in a nontrivial component is on the boundary of that component's selected face, at a vertex of internal degree two. Such a vertex has exactly one incident bridge. Therefore there are k=2b-3s=2(t-1)-s attachment corners on the simple boundaries. In particular t>=1 (indeed t>=2 if b>0), since a finite tree with singleton vertices of degree three cannot have no nontrivial components.

Denote the t simple boundaries by F_i and their original charges by C(F_i). Each bridge contributes two to the boundary length of F. At an attachment corner with boundary edge weights x,y and bridge weight a, the one old corner h(x,y,a) is replaced by h(x,a,y)+h(a,y,x)=-h(x,y,a). Thus the change is -2h(x,y,a). All three corners at a singleton vertex sum to zero. This proves the exact identity
```
C(F) = sum_i C(F_i) + 6(t-1) + 2b - 2 sum_attachment h.
```
By h<=2 and the hypotheses, the right side is at least
```
6(t-1)+2(t+s-1)-4[2(t-1)-s] = 6s >= 0.
```
For a cubic plane graph sum of base charges is 2E-6F=-12, and all vertex corner contributions cancel. Contradiction. QED.

This extends the corner-potential method in girth17-corner-agent34.md to regimes where short nonsimple facial walks can occur. In particular, in seeking a smaller-girth potential, the nonsimple-face length cutoff can be removed entirely by this upper bound. One still needs to prove nonnegative charges on the simple block boundaries, for example by excluding every negative-charge cycle via universally extendable patches. This is not a proof that such a potential exists at a smaller girth.

## 2. A single ordinary matching decides feasibility of any fixed core labeling

Let the loopless cubic core have paths of lengths 1 through 4 (parallel edges are allowed as distinct ports). Fix arbitrary binary labels c on the core. At a cubic vertex exactly one port must be selected, where a selected port means the first edge of the path is monochromatic. If d is the xor of the endpoint labels, the allowed pairs (s,t) of port selections, computed from no-adjacent-ones words, are:
```
L  d=0              d=1
1  11               00
2  00               01,10
3  00,01,10         00,11
4  00,01,10,11      00,01,10
```
For L>=5 all four pairs are allowed for either d.

First pre-cover both endpoints of every length-one edge with equal labels. Reject if a vertex is pre-covered twice. Length-one edges with different labels require no selection. Let U be the remaining, uncovered core vertices. Build an auxiliary graph with these vertices and resource vertices as follows, omitting any adjacency to a pre-covered core vertex.
- Length two, different labels: a compulsory resource adjacent to both endpoints. Length two, equal labels: no resource.
- Length three, equal labels: an optional resource adjacent to both endpoints. Length three, different labels: an ordinary edge between the endpoints, allowed only if both are uncovered.
- Length four, different labels: an optional resource adjacent to both endpoints. Length four, equal labels: a separate optional resource for each endpoint, adjacent just to that endpoint.
- Longer lengths: the same private resources for each endpoint.

**Lemma.** There is an admissible extension of c along the subdivided paths iff the auxiliary graph has a matching covering every vertex of U and every compulsory resource vertex.

**Proof.** A selected port uses up exactly one uncovered vertex. A resource matched to a core vertex selects its corresponding port. A compulsory resource must be used exactly once, encoding the two unequal-label length-two possibilities. An optional shared resource can be used at most once, encoding the three permitted cases. Private resources encode independent choices. A matched ordinary edge selects both ports of the corresponding length-three, different-label path; leaving it unmatched selects neither. This description is bijective at the level of port selections (parallel edges can be distinguished). Together with the already pre-covered length-one edges, it is exactly the table and exactly one selected port per core vertex. The table guarantees an internal word for each edge independently, since internal vertices of distinct paths are disjoint. QED.

A maximum-weight matching with each edge weighted by the number (0, 1, or 2) of its mandatory endpoints decides existence in polynomial time: its target weight is the number of mandatory vertices. This is a fixed-label algorithm, not a polynomial algorithm for choosing c.

**Corollary for only lengths one and two.** For a fixed c with no double pre-coverage, form the spanning subgraph H on the core vertices consisting of length-two edges with differing endpoint labels. The extension exists iff each connected component is a tree containing exactly one pre-covered vertex (including isolated pre-covered vertices), or a unicyclic component with none. Necessity follows by counting edges and uncovered vertices in each connected component (every edge must be selected at exactly one endpoint; every uncovered vertex exactly once). Sufficiency follows by assigning each tree edge to its endpoint farther from the pre-covered root, or assigning edges around the unique cycle cyclically and tree edges away from the cycle. This exact orientation characterization may facilitate counterexample construction.

## 3. Scope and continuing search

The fixed-label reduction eliminates the need for six-state backtracking once core labels are prescribed and yields a separate reproducible obstruction-checking route. Rooted and two-port girth-nine weighted cores, randomized fullerenes and dodecahedron weight patterns were explored without obtaining a new girth-nine obstruction. These incomplete searches imply no universal assertion. The lower bound remains 9. Agent 34 is attacking unrestricted girth 16; the next distinct tasks are restricted-core bounds and stronger lower constructions.