# Exact multigraph extremum and the sparse simple-graph extremum

Director, 2026-12-03. Analytic companion to [Agent11's triangle-ring theorem](triangle-ring-agent11.md), not a counted original solution. Let H be a finite connected Eulerian undirected multigraph; edge identities are retained, and loops can be discarded since they contribute neither to tree counts nor to balance. Write n=|V(H)|, t(H) for its undirected spanning tree count, tau(D) for the root-independent arborescence count in a balanced orientation D, and R(H)=max_D tau(D)/min_D tau(D).

## 1. Sharp universal inequality, with full equality classification

**Theorem.** For n>=2,
```
R(H) <= 2^(n-1)/n.
```
For n>=3 equality holds if and only if the loopless graph is a cycle on n vertices with each link replaced by the same positive even number of parallel edges. For n=2 all connected Eulerian multigraphs have ratio 1. The bound is strict for every connected simple Eulerian graph on n>=3.

**Proof.** Every Eulerian orientation of a connected graph is strongly connected: a source strong component has no incoming arcs, hence by balance no outgoing arcs either. All directed Laplacian principal cofactors coincide because the out-Laplacian has both row and column sums zero and rank n-1 (directed matrix-tree theorem). Thus tau(D) is root independent.

For fixed D, forget the root and directions of every spanning arborescence over all n roots, keeping edge identity. This is an injection into the spanning trees of H: the orientation of its edges in D is fixed, and a directed in-tree has exactly one vertex with no outgoing tree edge, its root. Therefore
```
n tau(D) <= t(H).
```
Equality holds precisely if every spanning tree of H is directed toward a root in D. If any vertex has outgoing edges to two distinct neighbors, the two edges form a forest and can be extended to a spanning tree of the connected graph. Such a tree has a vertex with at least two outgoing edges, hence is not an arborescence. Conversely if every vertex has only one distinct outneighbor, every oriented spanning tree has outdegree at most one at each vertex; as it has n-1 edges and no cycles, it has exactly one sink and all edges point toward it. Strong connectivity now forces the outneighbor map to be a single directed Hamilton cycle. For n>=3 all underlying edges are parallel copies of its links and balance forces the common positive multiplicity d.

For the other inequality use the reduced out-Laplacian S+K after deleting a root row and column. Its symmetric part S is half the reduced undirected Laplacian, positive definite, and K is real skew symmetric. Therefore
```
tau(D)=det(S) det(I+S^(-1/2) K S^(-1/2))
      >= 2^(-(n-1)) t(H).
```
Each nonzero skew eigenvalue pair contributes 1+t^2>1; equality holds exactly when K=0. The full skew part has row sums zero by balance, so the vanishing reduced skew part also implies vanishing full skew part. Equivalently, on each unordered nonloop pair there are equally many arcs in each direction. Such an orientation exists exactly when every multiplicity is even.

Dividing these two inequalities proves the bound. Equality of the ratio forces equality in both inequalities (all tree counts positive), hence for n>=3 the stated common even-multiplicity cycle. Conversely for a cycle of common multiplicity 2a, orient every edge clockwise to get (2a)^(n-1) trees at any root; split each bundle equally to get n*a^(n-1) trees. Their ratio attains the upper bound. For n=2 every balanced orientation has exactly half the total edges toward either vertex. A simple graph cannot have all nonzero multiplicities even. QED.

## 2. Suppressing degree-two vertices: a sharp simple-graph subclass

**Theorem.** Let H be simple, connected and Eulerian on N>=6 vertices; suppose at most floor(N/2) vertices have degree at least four. Then
```
R(H) <= 2^(floor(N/2)-1)/floor(N/2).
```
This is sharp for every N>=6. At even N=2k equality holds exactly for the triangle ring T_k (k>=3); at odd N=2k+1 equality holds exactly for graphs obtained by subdividing one edge of T_k once.

**Proof.** If H is a cycle its ratio is 1. Otherwise let B be the set of vertices of degree at least four, b=|B|. Each maximal degree-two chain connects retained vertices, possibly the same one; suppress its interior to get a connected Eulerian multigraph K on B, allowing loops. Every balanced orientation directs each chain coherently; each loop contributes one entering and one leaving edge at its vertex. Given a root in B, every internal vertex's unique outgoing arc is forced in an arborescence. Choosing a nonroot retained vertex's outgoing edge in the tree corresponds to choosing a directed suppressed edge; a directed cycle of chosen suppressed edges exists exactly when there is a directed cycle before suppression. A loop is never a chosen edge of a retained vertex, and either orientation of its chain contributes only forced arcs at the internal vertices. Thus tau(D) equals the root tree count of the suppressed orientation after loops are discarded. Conversely every balanced orientation of the loopless suppressed graph lifts, independently choosing a direction for every loop. Consequently R(H)=R(K), with R=1 for b<=2 (including one retained vertex, whose nonloop tree count is 1).

For b>=3 apply section 1. The function f(b)=2^(b-1)/b is strictly increasing for integers b>=2; hence R(H)<=f(floor(N/2)). Equality requires b=k=floor(N/2)>=3, and K without loops a uniform even-multiplicity cycle with multiplicity 2a>=2. Each of the k link bundles must be realized by 2a internally disjoint chains in H; simplicity allows at most one chain of length one per bundle. At least (2a-1)k interior vertices are required. The budget N-k is k or k+1, so a=1. Each bundle must use at least one internal vertex, leaving no surplus for even N, and exactly one surplus for odd N. Any suppressed loop needs at least two internal vertices in a simple graph (a cycle of length at least three). Thus there are no loops. At even N every bundle consists of an edge and a path of length two, giving T_k. At odd N precisely one extra subdivision occurs, which includes the possibility that both chains in a bundle have length two. Conversely these graphs attain the bound by suppression and section 1. QED.

**Consequence.** Any simple Eulerian graph beating the triangle-ring value at its order N>=6 must have more than floor(N/2) vertices of degree at least four. This is a genuine structural restriction on counterexamples to triangle-ring global extremality; it does not prove that extremality, nor settle fixed-degree-six comparisons.

## 3. Evidence and limits

An exact local diagnostic enumerated all connected Eulerian multigraphs on n=3,4 with every unordered-pair multiplicity in {0,1,2}, and all balanced multiplicity splits. Rational elimination of directed cofactors gave 83 graphs, four equality cases, all matching section 1. This is a sanity check; the analytic argument is exhaustive without computation.

The determinant lower bound and root independence are standard; Bandekar et al., [arXiv:2409.17893](https://arxiv.org/abs/2409.17893), already study minimization for even-multiplicity double graphs. We do not claim these ingredients novel. The sharp ratio, equality classification and sparse-simple consequence are derived here; external priority and independent review remain pending. Gilman's [arXiv:2612.00800](https://arxiv.org/abs/2612.00800) Q4.5 source antecedent and restrictions remain unverified: the public indexed question is comparative, not the multigraph extremum stated here. No new original count. The unrestricted simple-graph and regular-six optima remain open.
