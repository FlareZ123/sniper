# Acyclic orientation completion with a non-separating out-branching is NP-complete

Agent 40, 2026-12-06. Complete candidate proof; independent mathematical reviews and source-priority gate pending. No verified-count increment.

## Source and precise scope

Bang-Jensen and Yeo, *Acyclic orientations of mixed graphs*, arXiv:2609.32403v1, abstract explicitly poses the complexity of deciding whether a mixed graph with acyclic fixed directed arcs admits an acyclic orientation containing an out-branching whose deletion leaves a connected underlying graph. We solve that abstract-stated problem, both with a prescribed root and without one. The primary full text could not be retrieved in this invocation; any additional formulation restrictions and priority must be checked before promotion. Source: https://arxiv.org/abs/2609.32403.

The input for our reduction is the known NP-complete rooted non-separating out-branching problem on unrestricted digraphs: given D and s, find a spanning out-arborescence rooted at s such that the underlying graph of D minus its arcs is connected. See Bang-Jensen and Yeo, *Arc-disjoint spanning sub(di)graphs in digraphs*, Theorem 1.5 (2010 preprint, https://imada.sdu.dk/~jbj/DM209/disjointGD.pdf). Loops can be deleted without affecting either property. The reduction also handles antiparallel arcs and parallel arcs.

## Definitions

A mixed graph has fixed arcs and undirected edges; a completion orients every undirected edge. A spanning out-branching rooted at r is an arborescence directed away from r, containing all vertices. Non-separating here means that deleting exactly its arcs from the completed digraph leaves a weakly connected spanning digraph. Weak connectivity ignores directions. All complexity statements concern finite inputs.

## Theorem

The decision problem above is NP-complete, even for simple mixed graphs whose undirected edges form a star forest and whose fixed arcs form a DAG of directed path length at most three in the prescribed-root version. Both root variants are NP-complete. In fact the prescribed-root bound three can be replaced by two.

### Reduction (prescribed root)

For each arc e=(u,v) of D introduce three fresh vertices a_e,b_e,x_e, and put in the six fixed arcs of the transitive tournament on the ordered list (u,a_e,b_e,x_e):
```
u -> a_e, u -> b_e, u -> x_e,
a_e -> b_e, a_e -> x_e, b_e -> x_e.
```
Put in exactly one undirected edge x_e--v. The original vertices have no other arcs/edges. Retain the prescribed root s. Every gadget is private except at the indicated original endpoints. There are n+3m vertices and 7m edges/arcs. The fixed arcs form a DAG (original vertices are sources; each gadget is layered); the undirected graph is a star forest with centers among the original vertices. The mixed graph is simple even if D has antiparallel or parallel arcs.

### Forward implication

Suppose T is a non-separating out-branching of D rooted at s. In every gadget include the directed path u -> a_e -> b_e -> x_e in T'. For e in T orient x_e -> v and include this arc in T'. For e not in T orient v -> x_e and do not include it in T'. This gives the expansion of T along selected arc gadgets together with private out-paths attached at their tails for all unselected arcs; it is a spanning out-branching rooted at s.

The full completion is acyclic. Any directed passage between original vertices through a gadget must follow a selected arc of T: an unselected gadget has x_e as a sink. A directed cycle containing original vertices would project to a nonempty directed closed walk of T, impossible. A cycle entirely within a gadget is also impossible because its fixed arcs are transitive.

After deleting T', the three fixed arcs u -> b_e, u -> x_e, a_e -> x_e span a weakly connected tree on every gadget including its tail u. The interface x_e--v remains exactly for unselected arcs e. Thus the residual graph, with each connected gadget contracted to its tail, has underlying graph exactly that of D minus T. It is connected, as required.

### Reverse implication

Suppose an acyclic completion has a non-separating spanning out-branching T' rooted at s. The only possible entering arcs at an original vertex v are interfaces x_e -> v for input arcs e ending at v. Therefore the selected such interfaces define a set T of precisely n-1 input arcs, one entering every v other than s and none entering s.

If x_e -> v belongs to T', every root path reaching x_e must enter its gadget through u: its only other interface with the exterior, x_e--v, is directed outward. Consequently each root path to an original vertex projects, by replacing its passages through private gadgets with corresponding selected arcs, to a directed walk from s in T. In particular every original vertex is reachable in T. Together with the indegree conditions, this proves T is a spanning out-branching of D.

In the weakly connected residual graph delete no further edges but identify every private gadget vertex with its original tail u. Identification preserves connectivity, irrespective of whether the identified set induces a connected subgraph. Every crossing edge of the resulting quotient is an interface for an input arc not selected in T. Thus the underlying graph of D minus T contains this connected spanning quotient, and is connected. This direction does not even need acyclicity of the completion.

### Removing the prescribed root

Add fresh vertices R,p,q and the six fixed arcs of the transitive tournament on (R,p,q,s). This new gadget meets the entire constructed mixed graph only at s. Its vertex R has indegree zero in every orientation, so any spanning out-branching must be rooted at R. Extend a rooted solution by the path R -> p -> q -> s; the unused fixed arcs R -> q, R -> s, p -> s make its residual connected. The enlarged completion remains acyclic: the root gadget is a DAG and meets the old graph at a single vertex. Conversely, in any spanning out-branching rooted at R, all root paths to old vertices must pass through s; the restriction to old vertices is a spanning out-branching rooted at s. The residual connectivity of the old graph is necessary because a gadget attached at only s cannot connect distinct components of the old residual graph. This proves the equivalence for unspecified roots.

### Stronger fixed-arc depth bound

For the rooted problem replace each transitive-tournament gadget by fresh a,b,c,d with fixed arcs
```
u -> a, u -> b, u -> c, u -> d,
a -> c, a -> d, b -> c, b -> d
```
and undirected interface c--v. Select u->a,u->b,a->c,b->d internally. Their complement u->c,u->d,a->d,b->c is a connected spanning tree on the five gadget vertices. The preceding forward and reverse arguments apply verbatim with c replacing x_e and the designated internal tree replacing the path. There is no fixed directed path of length three. The root-removal construction may instead use this five-vertex gadget with c=s and the same designated internal spanning tree.

Membership in NP follows by checking a supplied completion and out-branching: fixed-arc agreement, topological order, indegrees, reachability and residual weak connectivity are all polynomial-time tests. This completes the NP-completeness proof.

## Evidence and remaining gates

The proof is analytical and uses only the cited known NP-hardness theorem. The accompanying Python diagnostic exhaustively compares the source and constructed instances for every loopless simple digraph on one to three vertices, every prescribed root, and both root variants. It enumerates all completions and tests acyclic-completion feasibility via partition/cographic matroid intersection, with direct checks of projected witnesses. It passed 402 instances. This is diagnostic, not a proof premise. The depth-two variant follows directly from the displayed two edge-disjoint spanning trees.

Independent reviewers should check the theorem numbering and exact source scope, especially any conditions not visible in the abstract. A targeted public search found no later solution, but this is not a comprehensive priority assessment. Do not increment the verified count until the independent and priority gates are satisfied.
