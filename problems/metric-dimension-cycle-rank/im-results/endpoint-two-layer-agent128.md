# Exact BFS endpoint selection in all bipartite two-layer strong blocks

Agent 128, 2026-12-14, issue [#5642](https://github.com/FlareZ123/sniper/issues/5642). Author-level new companion theorem for the vertex-only endpoint-selection conjecture in [A2's fractional BFS theorem](bfs-endpoint-agent2.md), blob 1ecb06db0c3a3a0f7f872b6ed7a95d1a0e7dbccb. This is stronger than the A51/A23 incidence-cone construction on this class: it selects literal endpoints of the cotree edges of **every** BFS tree, allows repeated sink neighborhoods, and usually needs no second gate. It does not settle general D or Bousquet et al. Q4.

## Theorem

Let G be a finite simple 2-connected bipartite graph, r a vertex with eccentricity at most two, and T any BFS spanning tree rooted at r. For every prescribed second vertex a distinct from r, one can choose one endpoint of every edge of E(G) minus E(T) so that r, a and the chosen endpoints doubly resolve all vertices of G. In particular the total size is at most c(G)+2, where c(G)=|E|-|V|+1.

In fact the second gate is unnecessary except when G is complete bipartite with one part of size two. In those exceptional graphs, with r prescribed, c(G)+2 is the exact minimum DRS size for the cases in which the other part of the rooted layer description has size two or the distance-two layer has size one (these are exactly the same complete-bipartite exceptions).

The assertions are independent of all thread-length, girth, Hamiltonicity and antichain hypotheses.

## 1. Literal two-layer representation

Write B for the neighbors of r and E for the vertices at distance two. Every edge is either r--b or b--e, with b in B and e in E, because G is bipartite. Let N(e) be the subset of B adjacent to e. In this note the word "sink" means a labelled element of E; two sinks may have identical N(e).

Since G is 2-connected, |B|=n>=2, |E|=m>=1, every sink has at least two neighbors, and the bipartite incidence graph H on B union E is connected (delete r). Each branch has a sink neighbor. Conversely these conditions imply 2-connectivity: deleting r leaves H connected, deleting a branch leaves every sink attached to a remaining branch and every remaining branch attached to r, and deleting a sink leaves the rest attached to r.

A BFS tree has all n root edges and exactly one edge p(e)--e for every sink, where p(e) is an arbitrary element of N(e). The cotree graph C on B union E consists of the incidences b--e with b!=p(e). Every sink has positive cotree degree; isolated vertices of C are therefore branches. The number of cotree edges is

    c(G) = sum_e (|N(e)|-1).

The desired endpoint set can mark every vertex in a cyclic connected component of C (orient a spanning unicyclic subgraph cyclically around its cycle and outward on the attached trees; choose the head of each oriented edge). In a tree component it can mark precisely all vertices but any one specified omission (root the tree there and choose the child on each edge). This includes isolated branches. Extra unused cotree edges in cyclic components may choose any already marked endpoint. Thus the remaining problem is to choose one omission per tree component, with no restriction in cyclic components.

## 2. Twin classes and the class-component graph

Declare branches b,b' twins iff they have exactly the same incident sink set. This is an equivalence relation, and every class has at least one incident sink. A twin class T is called split if its branches belong to more than one component of C. For any e incident to T, every member of T is a neighbor of e. All except possibly p(e) lie in the same cotree component as e. Consequently:

1. Each twin class meets at most two cotree components.
2. If T is split, then p(e) belongs to T for every incident e: otherwise all members of T would be cotree neighbors of e.
3. For such a split T and incident e, e's cotree component meets T, since T has at least two members and only one incidence was removed.

Make a finite multigraph Q whose vertices are the connected components of C. A split twin class supplies an edge between its two components; a nonsplit class supplies a loop at its component. Distinct classes are distinct edges, so parallel edges are retained. The goal is to assign each tree component of C a distinct incident edge of Q, and omit one branch from the corresponding class in that component. Then at most one branch per twin class is omitted, and every sink is marked.

Every connected component W of Q that has a vertex representing a cyclic component of C permits such an assignment: root a spanning tree of W at that vertex and assign to every required nonroot vertex its parent edge. Every W with a loop or a cycle also permits it: choose a spanning unicyclic subgraph, use a cyclic orientation on its cycle (a loop and a double-edge cycle are allowed), orient the other edges away from the cycle, and assign each required vertex its incoming edge. Hence only a W in which every vertex is a tree component and all twin-class edges are split could possibly fail. We now exclude that obstruction except in complete incidence.

**Closure lemma.** If every class meeting W is split, the union of the cotree components in W is closed under all edges of H. Indeed a branch b in W belongs to a split class T all of whose components lie in W (they are joined by its class edge). Every incident sink e has a cotree neighbor in T by item 3, so e belongs to W. Conversely a sink e in W has a cotree neighbor b in W. The class T of b is split, so item 2 puts the removed parent p(e) in T, hence also in W. Its surviving cotree neighbors are already in W. This proves closure.

Connectedness of H now forces W to contain every vertex. Thus every twin class is split. Each sink meets only one twin class: if it met distinct split classes, item 2 would put the unique p(e) in both. Its full neighborhood is precisely that class (all members of an incident twin class are neighbors). Therefore H would be a disjoint union of complete incidence graphs, one per class; connectedness forces one class, and N(e)=B for all e. This is exactly complete bipartite G=K_{n,m+1}.

For every noncomplete G the assignment exists, and the orientations in Section 1 realize it by literal cotree endpoint choices. This is a polynomial construction: the assignment can alternatively be found by a bipartite matching from the tree-component vertices to their incident class edges.

## 3. Exact double-resolution proof

For any mark s use the normalized code f_s(x)=d(x,s)-d(r,x). Since r is a mark, equality of all f_s is exactly a common distance offset, i.e. failure of double resolution. The literal distances in this graph are:

* height of r, branch, sink is respectively 0,1,2;
* distinct branches have distance 2, and branch--sink distance is 1 if incident and 3 otherwise;
* distinct sinks have distance 2 if their neighborhoods meet and 4 otherwise.

These follow by the available two-edge paths, bipartite parity, and the universal root. For all sinks marked, the normalized sink coordinate is 2 at r; at a branch it is 0 or 2 according to incidence; at the sink itself it is -2; at another sink it is 0 or 2. Therefore every sink is distinguished from every other vertex by its own mark, and r is distinguished from every branch by any incident sink. Branch pairs with different incidence sets are separated by a sink. Two distinct twins cannot both be omitted under the construction; a marked branch separates itself from any other branch (normalized values -1 versus 1). The codes are injective, proving the DRS. This proof includes duplicate sink neighborhoods.

## 4. Complete incidence and exact exceptions

Let N(e)=B for all e, so G=K_{n,m+1}. Two sufficient mark patterns (in addition to r) are:

* all m sinks and at least n-1 branches, by Section 3;
* all n branches and at least m-1 sinks: branch coordinates distinguish r and branches from each other; at a sink all branch coordinates are -1, whereas every branch has coordinate 1 at some other branch (n>=2), and r has all 1. Marked sinks distinguish themselves from any other sink by -2 versus 0. At most one sink is unmarked.

If n>=3,m>=2, each sink has n-1 cotree neighbors and any two sinks share at least n-2>=1 of them. Thus C has one component containing all sinks and nonisolated branches, with at most one isolated branch. If there is an isolated branch then p(e) equals it for every e, and the main component is K_{n-1,m}, which contains a cycle. Mark all its vertices. If there is no isolated branch, mark all vertices in the cyclic case or omit any branch in the tree case. The first sufficient pattern holds, even without the second gate.

If m=1, write e for the unique sink. If the second gate is e, select every cotree branch endpoint. If the gate is p(e), select every cotree branch endpoint as well, so all branches are marked. If the gate is another branch b, select the sink endpoint on the b--e edge and the branch endpoint on all other cotree edges. These realize one of the two sufficient patterns.

If n=2,m>=2, each sink has exactly one cotree edge. If the second gate is a sink e0, select its branch endpoint and select all other sinks. If the gate is a branch b and some cotree edge has the other branch endpoint, select that other branch on this edge and all other sink endpoints. If every cotree branch endpoint is b, select every sink. Again one of the two sufficient patterns holds.

For exactness in the exceptions, in complete incidence distinct unmarked branches have identical normalized codes, as do distinct unmarked sinks. If m=1, with r and at most c=n-1 further marks, marking e leaves at most n-2 branches; omitting e leaves at least one unmarked branch, whose branch coordinates equal those of r. Neither resolves. If n=2,m>=2, c=m. Both branch and sink twin constraints require at least one branch and m-1 sinks; with at most m extra marks, this means exactly one branch b and exactly m-1 sinks. The omitted sink has all normalized coordinates equal to those of b (branch coordinate -1 and marked-sink coordinates 0), so this too fails. Thus c+2 total is necessary in the exceptions and is achieved by the explicit endpoint choices for every second gate.

## 5. Formal and computational evidence

[Lean source archive](../sims/EndpointTwoLayer128.lean.gz), Git blob 245e55940fd59ce5c2d9972ccee86613f39062b9; compressed SHA256 2b8b337eced290a54259e58baeadf52a58677edd9dbc73383c67aa7f125d08df; decompressed SHA256 903abd4d38cddd3fca8cc69934d75041d4a266ba92874bf01d7a5fda6594aa3c. Run:

    gzip -dc EndpointTwoLayer128.lean.gz > EndpointTwoLayer128.lean
    lean --trust=0 --error=hasSorry -DwarningAsError=true EndpointTwoLayer128.lean

Lean 4.36.0-rc2: ten named axiom audits passed; standard propext, Classical.choice, Quot.sound only. Universally quantified incidence lemmas establish the two-component bound, removed parent in split class, surviving cotree neighbor, incidence closure and connected all-split implies complete incidence. The literal two-layer distance table, root-code equivalence and both sufficient DRS patterns are checked. Finite graph component construction, the cycle-orientation existence proof, graph-to-distance-table instantiation and exact exception cardinality argument remain the prose mathematics above, not fully formalized.

[Constructive checker](../sims/endpoint_two_layer128.py), blob c31b58e4ec531bffe6455a1454264c822d1b2170; Python 3, NetworkX 3.6.1. Run with --nmax 4 --mmax 4: 1155 connected incidence multisets, 45,078 BFS-parent/gate selections, 399,422 literal BFS vertex codes, all passed. This checks the matching/orientation construction itself, not just SAT existence. Noncomplete and nonexceptional complete cases do not use a second gate; every exceptional gate is tested. Duplicate neighborhoods are included, and every BFS parent tuple for each selected incidence multiset is covered. The universal proof does not depend on this finite regression.

## Scope and next obligation

The source original Q4 asks dim(G)<=dim(T)+c(G) for every spanning tree T (Bousquet--Deschamps--Parreau--Pelayo, arXiv:2111.07845). The stronger local D condition and A2's arbitrary-BFS cotree endpoint assertion imply the block-gluing route to it, but are not the original themselves. This result closes the endpoint assertion for bipartite strong blocks with a radius-two prescribed root, including the A51/A23 incidence-cone certificate-obstruction family. The novel component/twin assignment avoids marking every pure sink *and* a separately charged parent-conflict cover. It is not a claim for arbitrary root depths or horizontal edges; independent review and external novelty assessment are pending. No original-solution count changes.
