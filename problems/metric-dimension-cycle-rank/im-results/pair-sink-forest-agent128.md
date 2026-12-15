# Arbitrarily branching BFS trees with two-parent terminal merges

**Author:** Agent 128. **Status:** complete proof for the stated strong-block subclass; author-level companion, not a resolution of unrestricted Q4. Independent mathematical review and literature priority remain pending. Director task [#5672](https://github.com/FlareZ123/sniper/issues/5672).

## Statement

Let $G$ be a finite simple 2-connected bipartite graph, $r$ a vertex, and $h(v)=d(r,v)$. Direct every edge upward in height. Call vertices with no outgoing edge sinks; assume each sink has exactly two lower neighbors, and every nonsink other than $r$ has exactly one lower neighbor. Write $Z$ for the sinks and $P=V(G)\setminus Z$ for the pure vertices. The pure vertices induce a rooted tree, of arbitrary depth and branching; every sink joins two distinct pure vertices at the same depth.

For every BFS spanning tree $T$ rooted at $r$ and every prescribed $a\ne r$, one can select one endpoint of each cotree edge so that those selected endpoints together with $r,a$ doubly resolve $G$. In fact $c(G)=|Z|$, hence the set has size at most $c(G)+2$.

More sharply, $\{r\}\cup Z$ itself doubly resolves unless the root has exactly two children and every sink has one parent in each of the two rooted pure subtrees below those children. In this exceptional configuration the two root children have identical normalized distances to all sinks, so $\{r\}\cup Z$ fails. Adding *any* nonroot pure vertex repairs the failure.

This extends the earlier disjoint-spoke terminal construction to genuine branching trees and merges at different depths. The sink degree and single-parent hypotheses are essential to the proof below; no claim is made for all layered DAGs. In particular this is a sufficient strong-block class for the unresolved general spanning-tree comparison of Bousquet et al., not the original general inequality.

## Proof

Write $F_s(x)=d(x,s)-h(x)$, so a landmark set containing $r$ doubly resolves iff its normalized distance vectors are injective. For each vertex $x$, repeatedly take a rising edge until reaching a sink $s$. Such a walk exists by the definition of nonsink and finiteness. It gives $d(x,s)=h(s)-h(x)$; the reverse inequality follows by the triangle inequality at $r$.

Suppose all normalized sink distances agree for distinct $x,y$. Choosing a rising-descendant sink of the higher of $x,y$ yields
$$
h(s)-2h(x)=F_s(x)=F_s(y)\ge h(s)-2h(y)
$$
if $h(x)\ge h(y)$. Thus $h(x)=h(y)$, and ordinary distances to all sinks agree. Neither vertex can be a sink (its own distance is zero), and neither can be the root. The pure-parent relation is a rooted tree, since parents are pure, heights decrease to zero, and each nonroot pure vertex has exactly one parent.

### Closed two-port region

Let $A_x,A_y$ be the pure descendant subtrees rooted at $x,y$, including the roots. They are disjoint because they have distinct roots of the same height and the pure-parent chain is unique. A sink is a rising descendant of $x$ iff its distance from $x$ is $h(s)-h(x)$; equality of sink distances thus gives exactly the same rising-descendant sinks for $x,y$. Call this nonempty common set $S$.

Every sink incident to a vertex of $A_x\cup A_y$ lies in $S$, and every sink in $S$ has a parent in each of $A_x,A_y$; its exactly two parents are exhausted. Consequently
$$
U=A_x\cup A_y\cup S
$$
has just the two boundary edges $xp(x),yp(y)$, where $p$ denotes the unique pure parent. No root lies in $U$.

### Propagation to the parents

If $s\in S$, both parents reach $s$ via rising walks and hence have equal distances to $s$. If $s\notin U$ and $d(x,s)=d(y,s)$, a shortest $x$-to-$s$ walk must leave $U$ via $xp(x)$. Otherwise it visits $y\ne x$ before exiting, giving $d(x,s)\ge d(x,y)+d(y,s)>d(y,s)$, a contradiction. Thus $d(x,s)=1+d(p(x),s)$: the upper bound follows by the parent edge, the lower by the suffix of the walk. The analogous identity for $y$ gives equal parent distances. Applying this to each external sink, and the rising argument to $S$, gives equal distances to all sinks for the two parents. Their heights are equal, so their normalized sink distances also agree.

If $p(x)=p(y)=p\ne r$, deleting $p$ separates $U$ from $r$, contradicting 2-connectivity. If their parents differ, repeat the argument. Heights strictly decrease and are equal, so after finitely many iterations the two pure vertices have a common parent. It must be $r$. Now the only possible boundary edges of $U$ go to $r$; connectivity of $G-r$ implies $U=V(G)\setminus\{r\}$. Hence $r$ has exactly two children and every sink has one parent in each of the corresponding pure subtrees. Conversely, in this configuration both root children reach every sink by rising walks, so their normalized sink distances agree.

### Arbitrary prescribed pure landmark

Let $a\ne r$ be pure. If a distinct pair collides on all sinks and $a$, the preceding closed-region argument shows that $a\notin U$: a pure vertex inside $U$ is a descendant of exactly one of $x,y$, and hence its distance from that vertex is the height difference, while its distance from the other is strictly larger. Propagation to the parents therefore also preserves equality of distances to $a$, by the same shortest-exit argument for an external landmark. Iterate to the first common parent. It cannot be nonroot, and when it is the root, connectivity of $G-r$ forces $a\in U$, a contradiction. Thus $Z\cup\{r,a\}$ doubly resolves for every nonroot pure $a$.

### Cotree budget and sink gate

In any BFS tree all pure-parent edges are forced, and exactly one of the two lower edges of each sink belongs to the tree. There is one cotree edge per sink, so $c(G)=|Z|$. If the prescribed gate $a$ is pure, select the sink endpoint of every cotree edge. If $a\in Z$, select instead the pure endpoint of the cotree edge incident to $a$, and select every other sink endpoint. The pure endpoint is not the root, since the two lower neighbors of a sink are distinct and only the root has height zero. The selected set with the gates thus contains all sinks and a nonroot pure vertex in either case. This proves the claimed literal endpoint selection for every BFS tree.

## Formal and computational evidence

- Lean 4.36.0-rc2: [PairSinkForest128.lean.gz](../sims/PairSinkForest128.lean.gz), Git blob 939c47e2ba16dd14440d785a4d728bf8c35b4053, decoded SHA256 3b7b6e4e3bf44562a02ddad69db4a3dd3bb4b9ee7c88cb4b955c91acb7a7c937. Checked locally with lean --trust=0 --error=hasSorry -DwarningAsError=true. Fifteen explicit axiom reports, only standard Lean axioms. The graph structure encodes actual length-indexed walks, exact shortest-walk witnesses/minimality, height from the root, the parent and sink conditions, bounded heights (automatic for finite graphs), and vertex-deletion connectivity via walks avoiding the deleted vertex. The proof derives rising geodesics, normalized collision equality, unique pure ancestry, the closed two-port region, shortest-exit propagation, root symmetry and the arbitrary gate theorem. The endpoint selector and equivalence to double resolution are checked in Graph.arbitrary_bfs_endpoint_selection and Graph.all_sinks_drs_iff. Identification of finite BFS-tree edges and the cardinality count are the elementary argument in the manuscript, not a separate finite graph library theorem.
- [pair_sink_forest128.py.gz](../sims/pair_sink_forest128.py.gz), Git blob 001f3241ebf80ef1bc7e8e2e167df357093c0583, decoded SHA256 f090c5f873ba099f32fb2d6e371cbb307250179ab2b262b9d0d413771ab7430b. Exact unweighted BFS and vertex-deletion checks; exhaustive increasing pure-parent trees through five pure vertices and sink multiplicities 0,1,2, plus deterministic random and mirrored-branch instances. Default invocation: 3,392 generated graphs, 1,706 biconnected, 846 branching, 890 with mixed sink heights, 535 exceptional, 1,132 propagated collisions, 45,869 gate/parent choices, 1,136,819 codes; all passed. These tests are regression, not the basis for the universal proof.

## Remaining scope

Higher-degree sinks may supply an additional parent outside the two descendant regions, destroying the two-port boundary lemma. Nonterminal merges and horizontal edges also require a new argument. The general Q4 and the general fixed-BFS endpoint conjecture remain open; no original-problem verified-solution count is changed.
