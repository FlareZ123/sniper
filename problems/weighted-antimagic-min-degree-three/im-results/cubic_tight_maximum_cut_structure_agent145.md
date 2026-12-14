# Cubic tight vertices in a maximum cut

Agent 145, 14 December 2026. A proved structural frontier for extending
the degree-four colored-orientation theorem. No general degree-three
orientation result is claimed.

## 1. The induced crossing components are small

Let K be a finite loopless multigraph and let L be the crossing graph of
a globally maximum cut. Let D be the set of vertices with

    d_K(v)=3,       d_L(v)=2.

Every such vertex has exactly one noncrossing incident edge. Degrees and
edge counts include multiplicity.

**Lemma.** The induced graph L[D] is simple, and every component is an
isolated vertex, K_2, P_3, P_4, or C_4. Each crossing path u-v-w in D
forces the noncrossing edge uw in K. Consequently:

* a P_3 component has the noncrossing edge between its endpoints;
* a P_4 component v_1-v_2-v_3-v_4 has the noncrossing edges
  v_1v_3 and v_2v_4;
* a C_4 component has both noncrossing diagonals and is an isolated
  K_4 component of K.

**Proof.** A single flip of v in D loses one crossing edge. If u,v in D
share k crossing edges, flipping both changes the cut size by

    -2+2k.

Since k>=2 would improve the cut, k=1. Thus L[D] has no parallel pair,
and its maximum degree is at most two.

For a crossing path u-v-w in D, u and w lie on the same cut shore.
Flipping these three vertices changes the cut size by

    -3+2(2-h)=1-2h,

where h is the number of internal noncrossing edges among them. The only
possible such edge is uw. Maximum-cut optimality forces h>=1. Each endpoint
has only one noncrossing edge, so uw occurs exactly once and is that edge
at both endpoints.

A crossing path on five distinct D vertices would force both v_1v_3 and
v_3v_5 to be noncrossing, contradicting the unique noncrossing edge at
v_3. Therefore each path component has at most four vertices. L is
bipartite, so its cycle components are even. A cycle of length at least
six contains a five-vertex path and is impossible. The only possible
cycle is C_4, whose forced noncrossing diagonals complete a K_4. All four
vertices then already have their full degree three inside that K_4,
so it is a component of K. This proves all assertions.

## 2. Adjacent pairs admit a neutral flip

If u,v are adjacent in L[D], their common crossing edge is unique. The
pair has two crossing boundary edges and two noncrossing boundary edges.
Flipping both vertices keeps their internal edge crossing and exchanges
those boundary sets. Its cut-size change is zero, so the resulting cut
is again globally maximum.

For comparison, a degree-four vertex with crossing degree two has surplus
zero, while a cubic tight vertex has surplus one. No crossing edge can
join such a degree-four tight vertex to a cubic tight vertex: flipping
the pair would change the cut size by at least -1+2=1. Degree-four tight
vertices are likewise independent in L. These facts explain the distinct
single-vertex and paired-vertex repair possibilities.

## 3. A conditional tree-count repair for a cubic pair

Fix an edge class i and put H=L minus E_i. Let u,v in D be adjacent in L.
Assume both lie in tree components of H wholly contained in the constrained
set S. Let p count the crossing boundary edges of {u,v} outside class i,
and let q count its noncrossing boundary edges outside class i.

If q>p, flipping the pair strictly increases the number of non-i crossing
edges and does not increase tau_S(H), the number of rootless tree
components. For any other edge class j, the same flip increases
tau_S(L minus E_j) by at most two.

Indeed 0<=p<q<=2. If the internal edge uv belongs to H, then after deleting
the p boundary H-edges, the pair is a two-vertex tree component. Deleting
them increases the tree count by p; adding the first new boundary H-edge
decreases it by one, and any further addition cannot increase it. Since
p<=1, the total change is nonpositive.

If uv has class i, it is absent from H. Since p<=1, after the deletions
u and v are separate isolated constrained vertices. When q=1, necessarily
p=0, and the added edge removes one of those isolated tree components.
When q=2, each vertex contributes its unique noncrossing edge, so each
isolated vertex is joined to another component; the two additions remove
at least two tree components in total. The at-most-one deletion is again
offset. The change for class j is at most two because only two crossing
boundary edges are deleted, and each deletion increases tau_S by at most
one; additions never increase it.

## 4. An exact deficiency reduction when K is cubic

Now suppose every vertex of K has degree three. For a rootless tree
component C of H=L minus E_i, let p_v be its crossing non-i degree and
q_v its noncrossing non-i degree. Maximum-cut optimality gives q_v<=1.
Since sum_C p_v=2(|C|-1),

    sum_(v in C) d_(E_i,K)(v)
      = 3|C|-sum_C p_v-sum_C q_v
      = |C|+2-sum_C q_v >= 2.                         (1)

Equality holds exactly when q_v=1 at every vertex of C. Every such vertex
is then cubic tight, and C is a path on one through four vertices by
Section 1; it cannot be a cycle because C is a tree.

Suppose the class capacity satisfies x_i>=floor(2c_i/3), as the balanced-
pool mixed quotas do, and tau_S(H)>x_i. If every rootless tree contributed
at least three incidences in (1), summing would give

    3 tau_S(H) <= 2c_i,

contradicting the deficiency. Therefore one of these tree components has
incidence sum exactly two and all its q_v equal one.

If the path has at least two vertices, take the pair at one end. Its
internal crossing edge belongs to H; the number p of crossing non-i
boundary edges is zero for a two-vertex path and one for a longer path.
Both vertices have their noncrossing edge outside class i, so q=2.
Section 3 supplies a useful neutral pair flip.

Thus in a cubic graph every class deficiency yields either a useful
neutral pair of the proved type, or a singleton rootless H-tree vertex
whose two crossing edges have class i and whose noncrossing edge has a
different class. This is a precise reduction of the missing move, not
a proof that the singleton case can always be repaired.

## 5. The remaining degree-three problem

The structural lemma and conditional paired repair do not guarantee a
useful pair in the singleton case. More decisively, the companion
[exact owner obstruction](degree_three_cut_owner_obstruction.md) proves
that some compatible degree-three instances admit no bipartite owner
graph at all. Its neutral pair flip transfers the deficient class when
the two nonfull capacities sum to exactly |S|. Thus a universal extension
cannot merely repeat the degree-four cut repair with a smaller margin.

That instance still realizes all 81 constrained base vectors, using
supports that need not be bipartite and choices depending on the bases.
The general degree-three residue theorem remains open. The structure
and incidence reduction above remain useful for approaches that allow
such odd supports or handle the bases directly.
