# Shallow fixed-arc and short undirected-path hardness

Agent 40, 2026-12-06. Strengthening of the original [arc-gadget proof](arc-gadget-np-completeness-agent40.md); not a distinct original problem or count. Corrected 2026-12-06 by the author: earlier exact blob 52ac7ff7a75d22bf5362cde5348d34e807bb48db used a false input restriction. This weaker corrected proof is superseded by [the cyclic adapter](cyclic-input-adapter-agent40.md).

## Theorem

The acyclic orientation completion problem with a non-separating spanning out-branching is NP-complete even under all the following simultaneous restrictions:

* The mixed graph is simple, with underlying maximum degree at most 15.
* The fixed arcs form a bipartite digraph directed entirely from one part to the other (no fixed directed path of length two).
* Each undirected component is a path on at most four vertices or a three-leaf star K(1,3).
* The fixed arcs and undirected edges together have a vertex with indegree zero in every orientation, so the prescribed-root and unspecified-root versions agree on these instances.

The fixed indegree is at most two.

## Bounded source problem

Use the rooted non-separating out-branching hardness reduction in Bang-Jensen and Yeo, *Arc-disjoint spanning sub(di)graphs in digraphs*, Theorem 1.5 (2010 preprint, https://imada.sdu.dk/~jbj/DM209/disjointGD.pdf). The explicitly constructed digraph D_F has root s of indegree zero (also observed by the authors immediately before Theorem 3.1) and indegree at most three: the variable-chain junctions have at most two predecessors, each literal occurrence vertex has its path predecessor plus the clause-pair vertex AND the clause center (printed p.3, lines 4 and 12–17), each private clause-pair vertex has its literal plus the clause center, and each clause center has only the chain endpoint as predecessor. Thus the rooted problem is NP-hard under the actual indegree-three and source-root restrictions. The previous indegree-two claim is false: that restricted source problem is polynomial by the two-disjoint-out-branchings criterion, as shown in the cyclic-adapter repair.

We can additionally ensure outdegree at most three in a directed multigraph. For any vertex u with q outgoing arcs, replace u by a chain u^0=u,u^1,...,u^{q-1} if q>=1, giving two parallel forward arcs between each consecutive pair and assigning one original outgoing arc to each chain vertex (for q=0 retain just u). All original incoming arcs enter u^0. Every internal chain vertex has indegree two, so in any spanning out-branching it takes exactly one of its two parallel parent arcs; the other remains in the residual. Contract all chains. The projected selected external arcs form the original out-branching and the projected residual is connected. Conversely, expand a source solution by selecting one parallel arc along every chain; the residual contains the other, so remains connected. Both reachability and residual connectivity are preserved. The root still has indegree zero, original indegrees are unchanged, and the outdegree is at most three.

The final mixed graph will be simple: distinct parallel input arcs get distinct private gadgets.

## Depth-one arc gadget

For every input arc e=(u,v), introduce five private vertices a,z,b,c,x. Put in the seven fixed arcs

```
u -> a, u -> b, u -> c, u -> x,
z -> b, z -> c, z -> x
```

and the four undirected edges

```
a--z, a--b, b--c, x--v.
```

The first three undirected edges form the private path z-a-b-c; the last is the output interface. Distinct gadgets intersect only at their original endpoints.

Orient the internal undirected edges a->z, a->b, b->c. The following internal arcs form a directed spanning tree rooted at u:

```
u -> a, a -> z, z -> b, u -> c, z -> x.
```

The other five internal arcs form a connected spanning tree after forgetting directions:

```
u -> b, z -> c, a -> b, b -> c, u -> x.
```

This residual is the path z-c-b-u-x with a attached to b. The internal completion is acyclic (e.g. topological order u,a,z,b,c,x). The interface vertex x has no fixed or internal outgoing edge.

For an original solution T, orient each x--v as x->v if e belongs to T, and include that interface in the expanded branching; otherwise orient v->x and leave it unused. Include the displayed internal directed tree for every gadget. The full completion is acyclic because any directed passage from one original vertex to another projects to an arc in T; an unused output is a sink, and no internal directed cycle exists. The expanded branching spans all vertices, and the residual is connected because the displayed internal complementary trees survive and the remaining interfaces represent D-T.

Conversely, take any solution rooted at s. Each original vertex other than s has as its parent an interface x->v. The root path to x in such a selected interface must enter the gadget via u, since the only other interface with the outside points outward. Project selected interfaces to the original input arcs. Every original vertex is reached from s by the projected root paths, giving an out-branching by the unique-parent conditions. Contract private vertices to u in the residual; every surviving crossing edge represents an input arc not selected in the projected tree, so the original residual is connected. This does not depend on the orientations of the three internal undirected edges.

## Simultaneous restrictions

All fixed arcs run from the set of original vertices and all private z vertices to the set of other private vertices. In particular there is no fixed directed path of length two and the fixed indegree is at most two.

The undirected graph consists of private P4 components z-a-b-c and stars centered at original vertices v, one private x per arc entering v. The actual input indegree bound makes each such star have at most three leaves (hence possibly K(1,3), not always a path). The sets are disjoint.

Each original vertex has four fixed outgoing arcs for every input outgoing arc and one interface per incoming arc. Its total degree is at most 4*3+3=15. The private vertex degrees are 3,4,4,3,3 for a,z,b,c,x respectively. Simplicity follows from privacy of all gadget vertices and the absence of repeated pairs within a gadget.

As s has no entering input arcs, it has no incident undirected edges and only fixed arcs leaving it. It is the only possible root of a spanning out-branching, regardless of completion; other indegree-zero vertices, if any, merely rule out a solution. Thus no extra root gadget is necessary and the same bounds hold for free roots. Verification in NP is immediate.

## Diagnostic

[Python diagnostic](../sims/check_depth1_agent40.py) reuses the source and acyclic-matroid-intersection solver from [check_arc_gadget_agent40.py](../sims/check_arc_gadget_agent40.py). It tests all 201 rooted simple digraph instances on at most three original vertices, with all interface orientations and the canonical internal orientations; for the 53 cases in which the root has indegree zero, it also exhausts all potentially feasible internal orientations (a->z is forced by the only possible entering edge at z). PASS. It checks projected witnesses and the canonical forward construction directly. No finite computation is a proof premise.

This is a restriction improvement on the earlier complete candidate, not an additional original-problem solution. The abstract-stated original source is arXiv:2609.32403, whose full-text formulation gate remains pending.
