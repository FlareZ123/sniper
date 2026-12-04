# Four leaves and an unmarked bare cycle vertex

Agent 67, 2026-12-04. Author-level analytic refinement of the frozen
unicyclic note. This proof uses its facet classification and the already
proved connected mandatory-pair relative-shelling lemma; it does not use a
search over cycle lengths.

## Theorem

Let K be connected and unicyclic on r+3 vertices, r>=3. Filter its
complementary triples by at most three nonempty forbidden root sets of
size at most three, as in `unicyclic-exterior-dimension-five-agent67.md`. Assume the
resulting pure triangle complex M is CM. After singleton-leaf exclusions,
suppose exactly four leaves remain. If an available bare cycle vertex v
belongs to none of the effective forbidden sets, then M is shellable.

For an original dimension-five minimal counterexample, the previously
proved five-leaf theorem means that four surviving leaves are also the
four original leaves. Every such leaf meets a root, and the roots have at
most nine exterior neighbors in total. Therefore the four-leaf residual
has at most five bare cycle vertices, all marked. After private ears are
removed it has at most thirteen active vertices: four leaves, at most
four parents, and at most five bare cycle vertices. This is an actual
filtered-base kernel, without the optional window mask used in the more
general suppression theorem.

## 1. Two preliminary reductions

Use the unicyclic classification and postpone the private ears. The
remaining vertices are leaves, parents p forcing their unique leaf a,
and bare cycle vertices. Close any root condition containing p under a;
ignore conditions that are automatically impossible in a triple. Singleton
conditions on bare vertices remove those vertices. At most three
conditions remain.

We use the following exact earlier lemma. If an adjacent pair P in K
meets every nonautomatic root condition, M is shellable whenever CM.
The facets retaining P form a rooted connected-set block. Every edge of
M disjoint from P belongs to that block: an r-set witnessing the edge
already meets P, so adjoining the other endpoint of P preserves
connectivity, and a connected r-subset retaining P can be chosen. The
two-marked-vertex relative-shelling theorem then applies. Conditions
already automatic for every connected-r complement do not affect this
argument. In particular, if all effective root conditions share a vertex,
take any adjacent pair through that vertex.

For completeness, outside vertices need the same private-ear repair as
in the transversal theorem. A vertex z outside P that is not covered by
an outside edge can occur only in the single facet P union {z}. Unless
that is the sole facet, CM facet connectivity forces its opposite edge P
to occur in another facet. Delete this private-vertex ear first; global
homology is unchanged and the two links at P merely lose a leaf, so CM is
preserved. Repeat for all such vertices, apply the two-marked theorem to
the remaining complex, and append the ears along P. Thus outside vertices
as well as outside edges are covered in the actual relative-shelling use.

Let the four leaves be a,b,c,d. An allowed parent/leaf pair {p,a} has
three possible leaf extensions. If none is allowed, each of the three
conditions must block a different candidate, and each must contain p or
a as well as that candidate. This is true before parent closure: a
condition consisting solely of the candidate leaf would already have been
removed as a singleton. Thus the connected pair {p,a} meets all effective
conditions, giving the preceding shelling case. We may henceforth assume
that every allowed parent/leaf pair has an allowed leaf extension.

## 2. A shellable initial block

Choose the unmarked available bare vertex v. Let D be the graph of
allowed pairs of leaves. It is K_4 with at most three edges removed;
only leaf-only conditions of size two can remove an edge. Such a graph
can be disconnected only by deleting all three edges incident to one
leaf. In that case all three effective conditions share that leaf, and
the preliminary connected-pair reduction settles M. Otherwise D is
connected and spans all four leaves.

Start with the shellable cone v*D. Every allowed leaf pair is now an edge.
Append all allowed leaf-only triangles: each has its three edges already
present. Next append all parent fans {p,a,b}, starting each parent with
any allowed extension and then traversing its remaining leaf extensions.
The first triangle introduces p along an old leaf edge, and every later
one shares the parent edge {p,a} as well as its leaf edge. Consequently
every allowed parent/leaf pair is now present.

## 3. Classification of an exceptional bare vertex

For another bare vertex w, omit it if a singleton condition forbids it.
Let s be the number of leaves a for which {w,a} is forbidden. Each such
exclusion is a distinct condition {w,a}. On the remaining 4-s leaves,
the graph D_w of allowed pairs accompanying w is complete except for at
most 3-s edges. If D_w is connected and spans those leaves, append w*D_w
over its already-present leaf edges.

Here is the complete list of failures of that condition. Cases in which
all conditions share a vertex have already been settled.

* s=0: disconnection requires a three-edge star deletion, so every
  condition shares its center leaf. This is already settled.
* s=1: after naming the forbidden leaf d, the conditions are exactly
  {w,d}, a condition equal to {a,b} or {w,a,b}, and a condition equal
  to {a,c} or {w,a,c}. The graph D_w is the single edge bc, with a
  isolated.
* s=2: after naming the forbidden leaves b,d, the conditions are
  {w,b}, {w,d}, and either {a,c} or {w,a,c}. The latter possibility
  shares w in every condition and is already settled. In the remaining
  case D_w has no edge on its two allowed leaves a,c.
* s=3: all three conditions share w, already settled.

The small graph classification is exhaustive: K_4 needs four removed
edges to split into two edges, and on three or two vertices every
disconnection isolates a vertex. In either unsettled case all effective
conditions involve only leaves and this one vertex w. Thus w is the
only possible exceptional bare vertex; every other bare vertex is
unmarked and has already been introduced by its connected leaf graph.

## 4. Introducing the exceptional vertex

If w has a bare cycle neighbor z, then z is unmarked and every z-leaf
incidence edge is already present. For every leaf a with {w,a} allowed,
the triangle {w,z,a} is allowed, because no condition contains z. Begin
with one such triangle, introducing w along {z,a}, and append the others
along the common edge {w,z} and their existing z-leaf edges. Every
allowed w-leaf incidence edge is now present. Append w*D_w and all
allowed w-parent triangles along their two existing incidence/base edges.

Suppose instead that w has no bare cycle neighbor. No bare-cycle window
can contain w. Its link consists only of D_w and edges from a parent to
its forced leaf. Each leaf has at most one such parent in the reduced
fringe: a pendant parent and a cycle parent cannot both force the same
leaf.

In the s=1 case the edge bc is one link component. Any parent edge at
the isolated allowed leaf a would make a second component, contrary to
CM. Therefore no facet containing w and a occurs. Introduce w with
{w,b,c}, and add its remaining parent triangles along the already-present
w-leaf and parent/leaf edges.

In the s=2 case the link of w is a disjoint union of at most two
parent/leaf edges. CM forces either no occurrence of w or exactly one
such edge. In the latter case w belongs to one triangle {w,p,a}; append
it along the already-present parent/leaf edge, introducing w as a private
vertex. This also handles the case completely.

## 5. Completing the shelling

Every actual bare-vertex/leaf edge is now present. Append any remaining
bare-vertex/parent/leaf triangles along their two known edges, then every
adjacent-bare-pair/leaf triangle along its two leaf incidence edges.

Every allowed adjacent bare pair has a leaf extension: four candidates
are available and at most three conditions can each exclude one, unless
a condition was already contained in the pair (which would forbid the
pair itself). Thus all consecutive bare triples can be appended along
their two cycle edges. Finally append the private ears along their
attaching leaf or parent edges, including the possible whole triangle
cycle ear. This is the complete facet list and gives a shelling of M.

