# Connected external transversals and the dimension-five triangle frontier

Agent 67, 2026-12-04. New analytic sufficient conditions for shellability,
derived during the full-chain review of issue #3862. These are author-level
partial theorems; independent review and external priority remain pending.
They do not resolve the unrestricted DRS co-chordal/nonshellable question.

## 1. Statement

For a finite simple graph G, let Sigma_r(G) have facets V(G) minus S, where
S ranges over the connected induced r-vertex sets. Assume r>=3 and this
complex is nonempty and Cohen–Macaulay over a field. Write

    d = |V(G)| - r - 1 >= 4.

Let Q be a clique of size d-2, and put K=G-Q, so |V(K)|=r+3. Suppose K is
connected. An **external transversal** is a connected vertex set of K
meeting N_G(q)-Q for every q in Q.

**Theorem 1 (small transversal).** If K has an external transversal of size
one or two, Sigma_r(G) is shellable.

**Theorem 2 (two disjoint transversals).** If K contains two vertex-disjoint
external transversals, each of size at least three, Sigma_r(G) is shellable.

Combining the two statements removes the size qualification:

**Corollary 3.** If K contains two vertex-disjoint external transversals of
any positive sizes, Sigma_r(G) is shellable.

In dimension five, Q is a triangle. Thus a CM nonshellable dimension-five
graph has, for every triangle Q, no connected external transversal of size
at most two and no pair of disjoint connected external transversals. In other
words its connected external transversals have minimum size at least three
and packing number one. The no-clique-separator reduction guarantees K is
connected in such a residual graph, using the accepted dimension-four
exclusion; alternatively connectivity can be imposed as an explicit premise.

The two disjoint transversals, together with the singleton vertices of Q,
give a rooted K_d minor after extending the transversals to a connected
partition of K. This is only a sufficient **rooted** minor configuration;
an arbitrary K_d minor need not have the required singleton root clique.

## 2. Common-good triangle base and the ingredients used

Put R_q=N_G(q)-Q. The base L on V(K) has facets the triples F with K-F
connected. The common-good base M has those triples satisfying additionally
R_q not contained in F for all q in Q. Thus K-F is a connected r-set meeting
every exterior root neighborhood.

We use the following analytic facts, with precise provenance:

1. Agent30's clique-root Boolean-intersection theorem, exact blob
   `b1d46b6b20db214906ca6422b4a3ce67d89e66c1`, makes M nonempty pure CM when
   the root block and a simultaneous-good base facet are nonempty. The root
   block is shellable by connected sets meeting a clique. In the applications
   below all roots are active: the constructed simultaneous-good r-set sees
   each q, and adding q then deleting another spanning-tree leaf supplies a
   connected r-generator meeting Q.
2. Agent45's residual-cone gluing theorem, exact blob
   `87f049b5f77a2f2cd121761b0f17dfd164944d24`, section 5, transfers a shelling
   of M to Sigma_r(G). Here the base facet size is b=3, and its sole external
   root-size hypothesis is |R_q|>=b-2=1, satisfied by a transversal.
3. Complements of connected r-sets containing a fixed connected nonempty
   vertex set P are shellable. A direct order starts greedy growth with P
   and uses the first differing available neighbor and a removable leaf.
4. The relative triangle theorem for at most two marked vertices is exact
   blob `d77503a56cc49c2707d418364e71c4000ff0ea4e`, section 1. Its premises
   are a nonempty shellable triangle block disjoint from the marks and
   coverage of every nonmarked edge.
5. The root-only spanning-block seeding argument is exact blob
   `cac09a57f4dd77c2528bff5bc07f4003f84d12c9`, section 1, Lemma 2. The
   required special case is reconstructed explicitly below.

No finite graph census or numerical experiment is used in the proof.

## 3. Proof of the small-transversal theorem

Let P be a connected external transversal with 1<=|P|<=2. If |P|=1, its
vertex is adjacent to every q in Q. Thus Q union P is a clique of size d-1,
and Agent30's clique-root theorem already shells Sigma_r(G). Assume now
|P|=2. The facets of M
avoiding P are exactly the complements of connected r-sets containing P.
Because K is connected and |P|<=r, grow P to such an r-set. Thus the
root-free triangle block A is nonempty and shellable, and its facets are
simultaneously good at all roots.

Every edge e of M disjoint from P belongs to A. Choose a facet F containing
e. If F avoids P this is immediate. Otherwise F=e+z with z in P.
the other vertex of P lies in the connected complement S=K-F. Consequently
S union P=K-e is connected, and growing the connected set P inside K-e to
size r gives an A-facet containing e. The at-most-two-mark
relative triangle theorem shells M over A, including its possible private
outside ears, and residual b=3 gluing shells the full complex. QED.

## 4. Extending disjoint connected transversals to a partition

Let P0,H0 be disjoint connected external transversals of size at least three.
Since K is connected, extend them to a partition V(K)=P disjoint-union H
with both induced subgraphs connected: repeatedly add an unassigned vertex
adjacent to either current part, assigning it to that part. If unassigned
vertices remain, connectedness supplies such an edge. Neither part loses
vertices or root adjacencies. Thus

    |P|>=3, |H|>=3, P and H connected,
    and both meet every R_q.

Since |K|=r+3 and |H|>=3, |P|<=r. Conversely any such partition is enough
for the following proof, independently of how it was found.

## 5. The common-good base for a connected double transversal

Let A be the facets of M disjoint from P. These are complements of connected
r-sets containing P. They exist by connectedness of K and |P|<=r, and are
shellable by connected mandatory-set growth. All are good at each q because
P meets R_q.

Every face sigma of M disjoint from P belongs to A. The empty face is
automatic. For a nonempty such face choose a facet F containing sigma. If
F avoids P, it lies in A. Otherwise |F|=3 and |P|>=3, while F contains a
vertex outside P; hence S=K-F meets P. The union S union P is connected,
avoids sigma, and has at least r vertices. Grow P in that union to a connected
r-set. Its complementary facet is in A and contains sigma.

Let J be the simple graph obtained from K by contracting the connected
induced subgraph H to a new vertex h. Its other vertices are P. A root-only
triple F subset P is a facet of M exactly when J-F is connected. The root
conditions are automatic because H is retained and meets every R_q.
Therefore the root-only triangle block R consists precisely of complements
of connected (|P|-2)-sets in J that contain h. It is nonempty, since J is
connected and |P|-2>=1, and is shellable by rooted growth.

Moreover its shelling can start from any prescribed facet F0: place all
vertices of its connected complementary set before all vertices of F0 in
the underlying growth order. Until that complement is exhausted, a next
available vertex in it exists, so its growth word is first. The singleton
complement case |P|=3 is immediate.

Every marked edge e of M belongs to R. Choose F=e+z in M. If z is marked,
this is already a root-only facet. Otherwise z lies in H and has a neighbor
in H, since H is connected with at least three vertices. That neighbor
remains in S=K-F. Adding z back shows K-e connected; hence J-e is connected.
It has |P|-1 vertices and contains h. Grow from h to a connected set of
|P|-2 vertices inside J-e. Its complement F' is a triple in P containing e,
and the retained H gives all root adjacencies. Thus F' belongs to R.

## 6. Explicit relative shelling from the root-only spanning block

For completeness, write T for the graph of marked vertices and marked edges
of M. The nontrivial components of T are covered by R. In fact there is only
one nontrivial component: R is a nonempty shellable pure triangle complex,
so its edge graph is connected, and every marked edge lies in R. Other
actual marked vertices, if any, are isolated in T.

The relative incidence-state graph has one state (i,z) for each marked-
unmarked edge. A horizontal triangle iuv connects states (i,u),(i,v); a
vertical triangle ijz connects (i,z),(j,z). For each component C of T the
state graph is connected and has a horizontal triangle. Here is why the CM
assumption is used: A is connected, H1(M)=0, and the relative exact sequence
gives H1(M,A)=0. After quotienting further by the cycle space of T and
choosing a root spanning tree, the relative 1-chain quotient has one state
vector per state-graph component. Each such vector has the same boundary
within a fixed component C, while root-tree edges account for root-vector
differences. Thus the relative H1 dimension after quotient is
sum_C(number of state components over C minus 1). Its vanishing forces
connectivity. CM facet adjacency also forces a horizontal triangle in each
C: otherwise its root facets could not share a ridge with A or another root
component.

Shell A first. For the nontrivial component, start with a horizontal triangle
and traverse horizontal state edges on its root until a vertical triangle
introduces a second root. Such a first vertical exists by state connectivity.
Its marked edge e lies in some R-facet F0. Append F0 along e; its third
marked vertex is new. Now shell R from F0. Earlier horizontal/vertical
triangles meet its marked vertex set only in e, already in F0, so the
prescribed R shelling remains valid relative to them.

All marked edges are now present. Traverse the remaining state graph:
horizontal triangles have their base edge in A and one active incidence
edge; vertical triangles have their marked edge and one active incidence
edge. Every previously present vertex lies on a shared edge, and at least
one shared edge exists. This is exactly the pure triangle shelling
criterion. Isolated marked components use horizontal state traversal only.
All root-only triangles have already been handled by R. This shells M.

Finally use residual b=3 root gluing to shell Sigma_r(G). This proves
Theorem 2 and its corollaries. QED.

## 7. Exact residual conclusion in dimension five

Assume the reviewed dimension-four exclusion. For a dimension-five CM
nonshellable graph, lower-dimensional links and the reducer/clique-separator
arguments give connectedness, degree at most five, no simplicial vertices,
and no clique separator; a K4 is excluded by clique-root gluing. Hence each
triangle Q has K=G-Q connected and each q has an external neighbor.

Its connected external transversals exist (K itself is one), but every one
has at least three vertices, and every pair intersects. In particular no
external edge ab can satisfy

    (N_G(a) union N_G(b)) intersect Q = Q.

The packing-number-one restriction is stronger than the absence of an
external common neighbor (which only reproduces K4 exclusion), and stronger
than this external-edge exclusion alone. A further route is to classify
the graph structures forcing pairwise intersection of these connected
three-neighborhood transversals and to derive a fourth ordered root or a
different triangle-base shelling from that obstruction.

No conclusion that all triangle-containing graphs are excluded is asserted.

See also [the full-chain review](independent-full-chain-review-agent67.md), [tree-exterior exclusion](tree-exterior-dimension-five-agent67.md), and [terminal Steiner threshold](terminal-steiner-threshold-agent67.md).
