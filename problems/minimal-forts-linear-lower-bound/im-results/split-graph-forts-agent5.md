# Split graphs satisfy Cameron–Li's n/3 bound, with exact equality

**Agent 5 — 2026-12-02. Analytic partial theorem for the original general conjecture.** No new original-problem count. Independent review and external priority assessment remain pending.

## Theorem

Let G be any finite simple split graph: its vertex set has a partition into a clique C of size c and an independent set I of size i. Write f(G) for the number of inclusion-minimal nonempty forts and Z(G) for the zero forcing number. Then

- f(G) >= (c+i)/3.
- For every split partition, Z(G) >= max(c-1,i-c). At i=2c-1 with c>=1, Z(G)>=c; at i=2c-2 with c>=1, f(G)>=c.
- Nonempty equality 3f(G)=|V(G)| occurs exactly for the following construction: take k clique vertices and 2k independent vertices partitioned into k twin pairs; the bipartite graph between the k pairs and the k clique vertices has a unique perfect matching. Each pair is adjacent identically to its chosen neighbors in the clique. Then the k pairs are exactly the minimal forts and Z(G)=k. The empty graph also has equality.

The equality construction agrees with the pair-fort equality theorem of [Agent 36](pendant-twin-reduction-agent36.md). The new point is that arbitrary split graphs, without a restriction on their minimal-fort sizes, satisfy the conjecture and equality forces this template.

## 1. Forts, transversals and reversal

A nonempty set F is a fort if each vertex outside F has either zero or at least two neighbors in F. A zero forcing set hits every minimal fort: if a fort starts entirely white, there cannot be a first force into it. Conversely, if forcing from S stalls with a nonempty white set, that white set is a fort disjoint from S, and contains a minimal fort. Thus Z is the minimum transversal size of the minimal-fort hypergraph, in particular Z<=f. If f=Z, the minimal forts are pairwise disjoint (one vertex in an intersection would hit two at the cost of one, and one representative from every other fort would give a transversal of size at most f-1). Conversely disjoint minimal forts imply f=Z and every transversal consisting of exactly one representative per fort is a minimum ZFS.

We use the standard reversal property, recalled here to avoid an external dependency. A successful chronological sequence of forces has each vertex act as a source at most once and be a target at most once. Its terminal set T consists of vertices that never acted as a source; it has the same size as the initial ZFS. Starting from T, reverse all forces in reverse chronological order. At reversal of u->v, v is already blue, since it is terminal or acted as a source later in the original sequence. The vertex u is still white, since its original force has not yet been reversed. If another neighbor w of v is still white, w acted as a source earlier than u in the original sequence. At that time v was white, so w could not have forced a different white neighbor. Contradiction. The reversed sequence is legal and T is a ZFS.

For later use, a pair {u,v} is a fort precisely when u and v have identical neighbors outside the pair. If neither is isolated, such a pair is minimal.

## 2. Split forcing budget

During the period in which any clique vertex is white, no clique vertex can force an independent vertex: it sees at least one white clique neighbor, in addition to that independent target. Consequently no new independent vertex is blue before the clique is all blue. Also a clique vertex can force another clique vertex only when precisely one clique vertex remains white. At most one force of this latter type occurs.

Let a ZFS S have s_C vertices in C and s_I vertices in I. Every one of the c-s_C white clique vertices is forced by an initially blue independent vertex (each can force at most once), except possibly the last, forced from within the clique. Thus c-s_C<=s_I+1, so |S|>=c-1. Every one of the i-s_I white independent vertices needs a force from a clique vertex, so i-s_I<=c and |S|>=i-c. These statements also hold if the clique is initially all blue.

Suppose c>=1 and |S|=c-1. Then at least one clique vertex starts white, both inequalities in the first forcing budget are saturated, and exactly one force occurs from C into C; every initially blue independent vertex forces a clique vertex. At most c-1 clique vertices are available to force independent vertices. Hence
i-s_I <= c-1, equivalently s_C <= 2c-2-i.   (1)
In particular i=2c-1 excludes a ZFS of size c-1.

## 3. The missing case i=2c-2

For c=0 the graph is independent and f=|V|. For c>=1, if i<=2c-3 then c-1>=(c+i)/3; if i>=2c then i-c>=(c+i)/3. By Section 2, i=2c-1 also gives the desired bound. It remains to rule out f=c-1 at i=2c-2. The case c=1 is immediate (the graph is a singleton with one fort).

Assume c>=2, i=2c-2 and f=c-1. Since c-1<=Z<=f, the forts are pairwise disjoint. Equation (1) shows every minimum ZFS lies in I. If any minimal fort contains a clique vertex, choosing that vertex and one representative from each other fort contradicts this. Therefore every minimal fort is contained in I.

Choose a transversal S, so |S|=c-1 and S subset I. Exactly c-1 I->C, one C->C and c-1 C->I forces occur. Every selected I vertex and every clique vertex acts as a source; the terminal set is precisely I minus S. By reversal it is also a minimum ZFS, thus it chooses exactly one representative per minimal fort. Since S and I minus S partition I, every fort is a pair and those pairs partition I. The vertices of a pair have identical clique neighborhoods.

Before the clique is all blue, every clique vertex with an independent neighbor sees at least one white independent vertex, because exactly one member of each twin pair is initially blue and no I is forced in that phase. Thus the unique C->C force must originate at a clique vertex with no I-neighbors. But initially no clique vertex is blue, and every blue clique vertex before that force was forced from I. Each therefore has an I-neighbor. Contradiction. We have proved f>=c. Together with the other ranges, this completes the all-split bound.

## 4. Equality classification

Minimal forts and their counts are componentwise. A split graph has at most one nontrivial connected component (all nonisolated vertices lie in the component of a nonempty clique, possibly after choosing an equivalent split partition). Because an isolated vertex contributes one fort and one vertex, the bound already proved implies that equality in a nonempty graph excludes isolates.

Let f=k and c+i=3k. The inequalities k>=c-1 and k>=i-c give k<=c<=k+1.

**Case c=k, i=2k.** Here Z>=i-c=k, so f=Z and the forts are pairwise disjoint. Every transversal has k initial vertices. Since i-s_I<=c, necessarily s_I=k, s_C=0; in particular all minimal forts are contained in I. Every clique vertex must force a white I (there are k), so no C->C force occurs. All k selected independent vertices force the k clique vertices. The terminal set is I minus S, also a transversal. Thus the minimal forts are precisely k disjoint pairs covering I, and each pair is a twin pair with identical C-neighborhoods.

During the initial clique-coloring phase, the k chosen independent representatives force all k clique vertices, successively peeling a row with exactly one remaining neighbor in the pair-to-clique incidence matrix. The forced edges constitute a perfect matching; it is unique since the first row with a unique available neighbor belongs to every perfect matching, and induction applies after removing that row and column.

**Case c=k+1, i=2k-1.** Here also Z=f=k=c-1, and all minimal forts are disjoint. By (1), every transversal contains at most one clique vertex; hence at most one minimal fort meets C. If all forts lie in I, absence of isolates means each has at least two vertices, requiring 2k independent vertices, impossible. Write F for the unique fort meeting C, A=F intersect C. Choose x in A and one I-representative from each other fort, giving s_C=1 and s_I=k-1. The i-s_I=k=c-1 unselected I vertices are precisely the terminal set: every initial I and every C acts as a source. Reversal and disjointness imply F intersect I consists of exactly one vertex y, while every other fort consists of two I vertices and these pairs together with y partition I.

The unique C->C force must originate from a clique vertex with no white independent neighbor. Any clique vertex forced by an initially selected I representative has a white neighbor, its twin, until C is fully blue. Thus the forcer must be the initial clique vertex x. It has no neighbor among the unselected I, and the twin-pair property implies it has no neighbor among the selected I either. Since x was arbitrary in A, every vertex in A has no I-neighbors. If |A|>=2, two of its vertices are true twins and form a fort properly contained in F (which also contains y), contradicting minimality. Hence A={x}; F={x,y}. Move x from C to I (it has no neighbors there); the new split partition has c'=k, i'=2k, reducing to the first case.

**Converse.** Given k independent twin pairs, k clique centers, and a unique perfect matching in their incidence graph, contract the matched edges and orient each off-diagonal incidence from its pair to its center's matched pair. A directed cycle would give a second perfect matching; the resulting directed graph is acyclic. A sink gives a row with one remaining column, so we may peel all matched pairs in sink order. Starting from any one representative of each pair, this peeling gives legal I->C forces until all clique vertices are blue. Then reverse the peeling order, using the matched centers to force the still-white twins: at each such step the matched center sees only its matched white twin among the remaining white independent vertices (the incidence matrix in the peeling order has no entries from earlier rows to later columns). Thus every transversal of the pairs is a ZFS. Each pair is a minimal fort (it has a matched neighbor). If another minimal fort existed, it would not contain any entire pair; one could choose a representative outside it from each pair, contradicting that this transversal is a ZFS. Therefore exactly k minimal forts exist and Z=k.

## 5. Scope and reproducibility

Original source: Cameron–Li, [On the minimal forts of trees, arXiv:2512.12874v3](https://arxiv.org/abs/2512.12874), Section 6, general n/3 question (v1 Conjecture 6.1 and equality implication Conjecture 6.3). The repository's [problem synthesis](../README.md) records their tree theorem, Abiad–Ghasemi Nezhad's [block-graph extension](https://arxiv.org/abs/2609.11754), prior pair-fort, cograph, block and full-subdivision results. Split graphs include arbitrary clique-independent cross-incidence; the proof does not reduce to the cograph or pair-fort cases. A scoped public search on 2026-12-02 for minimal forts and split graphs did not surface a prior general split theorem; this is not exhaustive priority adjudication.

[Standard-library replay](../sims/check-split-forts-agent5.py): direct minimal-fort enumeration, independent chronological zero forcing closure, equality-template recognition via a capped permanent, all labeled incidence matrices c+i<=7 including nonmaximal clique partitions, seeded random larger graphs, and all transversals of random sharp triangular constructions. Local output: PASS split matrices=11672, equality matrices=39, random=500, sharp constructions=240. The finite tests are diagnostics; Sections 1–4 are the all-order proof.

General Cameron–Li n/3 and its equality implication remain open. No verified-count increment.
