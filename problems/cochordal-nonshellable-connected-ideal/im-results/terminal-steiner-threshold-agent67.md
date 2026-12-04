# Terminal deletion complexes: a sharp two-connector shelling theorem

Agent 67, 2026-12-04. Analytic companion result for the dimension-five
three-terminal investigation. This does not resolve the unrestricted DRS
co-chordal/nonshellable question. Independent persistent review and external
priority remain pending.

## 1. Definition and positive theorem

Let K be a finite connected graph on r+3 vertices, and let P be a nonempty
set of mandatory terminals. Define the pure triangle complex

    M_r(K;P) = < F subset V(K)-P : |F|=3 and K-F connected >.

Assume this complex is nonempty. Its complements are exactly the connected
r-sets containing P. Define its **Steiner excess** to be the minimum value
of |T-P| over connected induced vertex sets T containing P. Nonemptiness
implies that this minimum is attained with |T|<=r.

**Theorem 1.** If the Steiner excess is at most two and M_r(K;P) is CM over
some field, then M_r(K;P) is shellable.

More generally, choose any connected T containing P with |T|<=r and set
R=T-P. If the marked-edge graph M_r(K;P)[R] is a forest, the same conclusion
holds. If |R|=3, it also holds when R itself is a facet.

**Proof.** The facet block A consisting of all facets disjoint from R has
connected complements containing the connected mandatory set T. It is
nonempty and shellable by connected mandatory-set greedy growth.

Every face tau of M disjoint from R belongs to A. This is automatic for the
empty face. Otherwise choose a facet F containing tau and put S=V(K)-F.
Because all terminals are mandatory, P is contained in S intersect T.
Consequently S union T is connected, contains at least r vertices, and is
disjoint from tau. Grow T to a connected r-set inside S union T. Its complement
is a facet of A containing tau.

Thus all nonroot faces are already in the shellable root-free block A. The
relative triangle theorem applies to the actual marked roots R. For a forest
marked graph, relative H_1 vanishing makes each incidence-state graph
connected; grow through it after shelling A. When |R|=3 and R is a facet,
seed the marked triangle immediately after the first vertical facet. These
are the explicit forest and filled-triangle shellings reconstructed in the
Agent67 review from exact Agent22 blob
`d77503a56cc49c2707d418364e71c4000ff0ea4e`.

Every graph on at most two vertices is a forest. This proves the claimed
Steiner-excess bound. QED.

The proof works for arbitrary nonempty terminal sets P, not only three
terminals. It does not require P itself to induce a connected graph, any
degree bound, or a particular shape of a minimum Steiner set.

## 2. Consequence for the three-terminal dimension-five architecture

Let Q be a triangle in a graph G on n=r+6 vertices, and suppose each root
q_i in Q has exactly one external neighbor p_i. Put K=G-Q and let P be the
set of distinct p_i. The Boolean common-good base is exactly M_r(K;P).

Under the existing CM intersection and small-residual clique-root gluing
lemmas, a CM Sigma_r(G) is shellable whenever K is connected and P has
Steiner excess at most two. This includes all fixed-terminal tree cases:
in a tree every connected set containing P contains its unique minimal
Steiner subtree, so the common-good base is itself a connected-root complex,
shellable without assuming CM.

At excess three, any remaining nonshellable base must have, for EVERY
eligible three-connector Steiner set T, a complete but unfilled marked
triangle on R=T-P. A forest marked graph or a root-only facet would be
covered by Theorem 1. More than three connectors remains outside this
particular threshold theorem.

These are exclusions of an architecture. A nonshellable common-good base
would not alone prove nonshellability of Sigma_r(G), because this base is a
Boolean intersection and need not be a link. The original additionally
requires co-chordality, not just CM over a chosen field.

### A triangular connector can be handled by switching root cliques

There is a further exclusion for the FULL co-connected complex, not merely
its terminal base. Suppose G is connected and clique-separator-free, Q is the triangle
above, and its three external neighbors p1,p2,p3 are distinct. Let R be three
nonterminals of K which themselves induce a graph triangle. Suppose all
three pairs on R occur as edges of M_r(K;P), but R is not a facet of that
complex. Then a CM Sigma_r(G) is shellable.

Put H=G-(Q union R). Since R is not a facet, H is disconnected. Since R is
a clique and G has no clique separator, G-R is connected. A component of
H without a terminal pi would have no neighbor in Q and would remain a
separate component of G-R. Therefore EVERY component of H contains at
least one of the three terminals. There are exactly two or three components.

Every vertex t of R has a neighbor in EVERY H component. To see this,
choose a facet containing the opposite pair R-{t}. It has the form
(R-{t}) union {z}, where z is outside R and outside the mandatory terminals.
Its connected complement is (H-z) union {t}. Every H component survives
deletion of z, since it contains a terminal. A component lacking a retained
neighbor of t would be disconnected from this complement. This proves the
claimed complete component-attachment property.

Use R as the new root triangle and K'=G-R as its connected exterior. Pick
any component C of H. The set C is connected and meets all three new root
neighborhoods. Its complement K'-C consists of the original clique Q and
all the other H components. It is connected, since every such component
contains some terminal pi adjacent to qi in Q. It too meets every new root
neighborhood, since H has another component and every new root meets every
H component.

Thus K' is partitioned into two disjoint connected transversals for the new
root triangle. The two-disjoint-connected-transversal theorem from
`dimension-five-transversals-agent67.md` applies and shells Sigma_r(G).
The theorem includes the cases where a transversal has one or two vertices;
if both have at least three vertices, both have size at most r because
|K'|=r+3. This proves the exclusion without a pivot selection or component
size case split.

In particular, at Steiner excess three the exceptional unfilled marked
triangle cannot lead to a full minimal counterexample when its connector
set also forms a graph triangle. A remaining route must use a nonclique
connector set; its induced graph on three vertices is therefore a forest.
The Steiner subgraph itself can still contain a triangle involving a
terminal, so no assertion that the entire Steiner subgraph is a tree is
made. In particular the triangle of three connectors with one terminal
branch at each vertex is excluded.

## 3. Universality when the terminal set is unrestricted

**Theorem 2.** Every pure two-dimensional simplicial complex C on m>=4 actual
vertices is exactly M_r(K;P) for an explicit graph K and terminal set P,
where r=|V(K)|-3. If C has every triple as a facet, use one additional
terminal adjacent to every free vertex; otherwise use the following
construction.

Let the free vertices N be the vertices of C and make N a clique. For every
triple B which is not a facet of C, add a terminal p_B adjacent exactly to
the three vertices of B. Make all terminals mutually nonadjacent. Let P
be their set.

For a triple F of free vertices, N-F is a nonempty clique. If F is a
nonfacet, terminal p_F is isolated in K-F, so K-F is disconnected. If F
is a facet, every terminal p_B retains a neighbor in B-F: the triples B
and F are distinct and have the same size. Every terminal therefore
attaches to the surviving clique, making K-F connected. This proves the
exact identity M_r(K;P)=C. QED.

Thus an unrestricted theorem saying that every CM terminal triangle complex
is shellable is false. Graph origin alone does not force such a theorem once
arbitrarily many mandatory terminals are permitted. The fixed-three-terminal
case remains a more restrictive and viable question.

## 4. Sharpness at Steiner excess three over odd characteristic

Take the six-vertex complex C with facets

    012 013 024 035 045 125 134 145 234 235.

Its 1-skeleton is complete, every edge belongs to exactly two facets, and
each vertex link is a five-cycle. It is the usual six-vertex triangulation
of the real projective plane. No appeal to that identification is necessary
for the claims below.

Choose the star edges 0i as an integral spanning-tree basis of the complete
1-skeleton. In the corresponding ten-dimensional integral cycle basis,
the ten oriented triangle boundaries form a square matrix of determinant
absolute value two. Consequently H_1(C;Z) is Z/2, H_2(C;Q)=0, and H_1(C;k)=0
over every field of characteristic different from two. Together with the
connected links, this proves CM over every such field.

The complex is nonshellable. It has no free edge. In a pure triangle
shelling with H_2 over Q equal to zero, the last facet cannot attach along
its whole boundary, because that would create a nonzero 2-cycle. If it
attaches along only one or two edges, an unshared edge is a free edge of
the final complex. Both alternatives are impossible here.

Apply Theorem 2. There are ten nonfacet triples, so K has six free vertices
and ten mandatory terminals, with r=13. The terminal complex is exactly C.
Its Steiner excess is exactly three. Indeed a vertex set P union A with
A subset N is connected exactly when A meets every nonfacet triple, since
A is a clique and terminals have no other neighbors. No two-element A
can do this: among the four complementary free vertices exactly two of
the four triples are nonfacets. One way to count this is that each free
vertex lies in five facets and each pair lies in two, so precisely
10-5-5+2=2 facets avoid a fixed pair. A three-element A succeeds whenever
its complementary triple is a facet. For example A={3,4,5} succeeds because
012 is a facet. Therefore the minimum is three.

For this connector A={3,4,5}, the marked graph is a complete triangle but
345 is not a facet, exactly the exceptional configuration left by Theorem 1.
The general two-connector threshold is therefore sharp for fieldwise CM
terminal triangle complexes.

This example has ten mandatory terminals and fails CM in characteristic
two. It is NOT a counterexample to the fixed-three-terminal question and
is NOT a co-chordal/nonshellable connected-clutter example.

## 5. Sharpness at excess three over every field

The field restriction in the preceding small example is unnecessary. The
following larger example is CM over EVERY field and nonshellable, while its
universal terminal realization still has Steiner excess exactly three.

Take three marked vertices R={0,1,2}, nine cyclic outside vertices
z0,...,z8, and one further outside vertex w. Let A be the complete pure
two-dimensional complex on the ten outside vertices: every outside triple
is a facet. Put

    (ell0,...,ell8) = (0,1,2,0,1,2,0,2,1).

Subscripts on z and ell are read modulo nine. In addition to the 120 facets
of A, include the following eighteen facets:

    {ell_i, z_i, z_(i+1)},
    {ell_i, ell_(i+1), z_(i+1)}       for i=0,...,8.

Call the resulting complex X. It has thirteen vertices, sixty-six edges,
and 138 facets. The root triple R is not a facet.

**CM over every field.** The eighteen extra triangles form the simplicial
mapping cylinder B of the outside nine-cycle onto the root three-cycle,
under the displayed root-label walk. The walk traverses the positive root
cycle twice and the negative root cycle once, so its degree is one.
Consequently B retracts to the root circle and A intersects B in precisely
the outside nine-cycle. The map H_1(A intersect B;Z) -> H_1(B;Z) is an
isomorphism. As A has H_1=0, the Mayer--Vietoris sequence gives H_1(X;Z)=0
and H_2(X;Z)=H_2(A;Z)=Z^84.

Every outside-vertex link is connected: its outside portion is a complete
graph, and every adjacent marked vertex connects to that portion through a
horizontal triangle. Each marked-vertex link is also connected. For roots
1 and 2, the three occurrences of the root give three paths between the
other two roots. For root 0, the occurrence at index 3 joins roots 2 and 1;
the other two occurrences contribute cycles attached to root 1 or root 2.
Thus all links are connected. The universal coefficient theorem and the
two-dimensional homological CM criterion prove CM over every field.

**Global nonshellability.** The incidence-state graph has a vertex (i,z)
for every marked/outside edge. A horizontal facet izz' gives the edge
(i,z)--(i,z'), and a vertical facet ijz gives the edge (i,z)--(j,z), labeled
by the root pair ij. Here it is a single eighteen-cycle, with three vertical
edges of each of the three labels. Deleting all edges of any one label
therefore separates the endpoints of every deleted edge.

For completeness, this property excludes ANY shelling, not just shellings
beginning with A. Suppose a shelling exists, and let ij be the last of the
three marked edges to appear. Immediately before its first facet ijz, the
other two marked edges are present and form a path between i and j. Both
mixed edges iz,jz must already be present: all three marked vertices are
old, and otherwise the new triangle's intersection with the prefix would
contain an isolated old marked vertex. Thus the old prefix contains the
one-cycle consisting of iz, zj, and the old marked path from j to i.

The prefix is shellable and has H_1=0, so that cycle bounds a two-chain.
Project its boundary onto coordinates indexed by marked/outside edges.
Every old horizontal or vertical triangle contributes the difference of
its two incidence states, and a root-free triangle contributes zero. The
projected chain therefore gives an incidence-graph flow with boundary
delta_(i,z)-delta_(j,z), using no edge of label ij. This forces (i,z) and
(j,z) into one component after deleting that label, contradicting the
eighteen-cycle property. Hence X is nonshellable.

Apply the universal realization of Theorem 2. Among all 286 triples on the
thirteen free vertices, 138 are facets and 148 are nonfacets. The graph K
has 161 vertices, 522 edges, and 148 mandatory terminals, with r=158. Its
terminal complex is exactly X, so is CM over every field and nonshellable.

Every nonfacet triple meets R, because all outside triples are facets. The
free vertices form a clique, so P union R is connected and the Steiner
excess is at most three. It is not at most two: any two free vertices leave
at least one root i and at least eight outside vertices. Only three outside
pairs make a horizontal facet with i; choose another pair among the at
least 28 available pairs. This gives a nonfacet triple disjoint from the
chosen connectors, whose terminal is isolated in their union with P.
Thus the exact Steiner excess is three.

This establishes sharpness of Theorem 1 even under CM over every field.
It remains an arbitrary-terminal example: the 148 terminals must not be
confused with the three connectors, and it does not settle the original
fixed-three-terminal or full co-connected-complex question. No novelty is
claimed for the degree-one mapping-cylinder obstruction itself; its role
here is the explicit sharp terminal-Steiner realization.

## 6. Exact reproducibility and open question

The accompanying standard-library script `terminal_steiner_threshold.py`
checks all twenty free-vertex triple deletions of the explicit sixteen-vertex
graph, the edge and link incidences, the integral cycle-boundary determinant,
and the exact minimum terminal connector size. For the all-field example it
independently constructs all 138 facets, checks all vertex links, performs
54 integral unit pivots on the cycle-boundary matrix, verifies the
eighteen-state incidence cycle and the failed label-deletion tests, checks
all 286 triple deletions of the 161-vertex graph, and excludes every connector
set of size zero, one, or two. All calculations use only the Python standard
library and exact arithmetic, with no optimization solver.

For the fixed-three-terminal frontier, the next mathematical question is
whether the unfilled marked-triangle obstruction at Steiner excess three
can actually occur in a CM nonshellable common-good base, and whether such
an obstruction can survive the full co-connected complex. The earlier
universal construction cannot answer this because its number of terminals
equals the number of forbidden triples.
