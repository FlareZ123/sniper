# Three-leaf unicyclic exteriors: leaf-only theorem and thirty-vertex kernel

Agent 67, 2026-12-04. Separately scoped analytic refinement. This does not
settle arbitrary three-leaf root neighborhoods or the full unicyclic case.

## Theorem and scope

Let K be connected and unicyclic on r+3 vertices, r>=3, with exactly three
leaves a,b,c. Suppose every ORIGINAL root neighborhood is a nonempty
subset of {a,b,c}, and there are at most three such neighborhoods, each
of size at most three. Let M be the filtered complementary-triple complex.
If M is CM over a field, then M is shellable.

The word ORIGINAL is essential here. We do not infer this statement just
because a non-leaf condition becomes automatic after deleting a private
ear or excluding a mandatory vertex. No rooted-transversal argument below
drops an original condition.

A singleton-leaf condition leaves at most two surviving leaves, already
settled by the unicyclic theorem. Assume henceforth that every root set
has size two or three. Remove the standard private ears, including the
possible whole triangle-cycle deletion, stopping if there is only one
facet. This preserves CM, and a shelling of the remainder extends by
reattaching the ears. If no bare cycle vertex remains, the nonprivate
complex is one of the already certified tree-fringe families on three
leaves. Thus assume at least one bare vertex v exists.

Let D be the graph of leaf pairs not forbidden by a root set. It is K_3
with the leaf-pair root sets removed. Root sets of size three do not alter
D. We consider its three possible nontrivial types.

## 1. D is connected and spans all three leaves

Start with the shellable cone v*D. Every allowed leaf pair is now an edge.
Append the allowed leaf triple, if any, along its boundary. Every leaf has
a neighbor in D, so each parent/leaf pair has an allowed fan extension
using another leaf. Append all those fans, thereby introducing all parents.

Every other bare vertex has the same graph D, because no root set contains
a bare vertex. Append its cone over D. All bare-vertex/leaf incidence edges
are now present. Append mixed bare/parent/leaf triangles, then adjacent
bare-pair/leaf triangles, each along two already-present edges. Every
adjacent bare pair has all three leaf extensions, since the root sets
contain at least two leaves. Append the bare-window triangles along their
two cycle edges, and then the private ears. This gives a shelling.

## 2. D is a single edge

After relabeling, the deleted leaf pairs are ab and ac. Any additional
root set which does not also delete bc is a duplicate of one of these
pairs or is abc. Consequently every original root neighborhood contains
a. Take an adjacent pair through a in K. It meets every original root
neighborhood, so the connected mandatory-pair relative-shelling lemma
applies, including its private-vertex-ear repair. Thus M is shellable.

## 3. D has no edges

The three root sets must be exactly ab, ac, bc. Every allowed facet
contains at most one leaf. After the private ears are removed, the only
nonwindow facets are therefore

* one leaf and two adjacent bare cycle vertices;
* one leaf, its optional parent, and a permitted bare vertex.

For each leaf i let N_i=i*H_i be its nonwindow cone. The outside graph
H_i consists of the bare-cycle edge forest B, together with the edges
from i's optional parent to bare vertices: all bare vertices if the parent
is pendant, or its bare cycle neighbors if it is a light cycle parent.
That parent belongs to no other leaf cone, because any such facet would
contain two leaves. CM makes each nonempty H_i connected, since it is
the link of i. Write N=N_a union N_b union N_c.

Every bare-window triangle has both rim edges in B and has a private
chord edge. Collapsing those triangles therefore gives N without changing
H_1. Hence H_1(N)=H_1(M)=0.

Suppose first that B has an edge. Then all three cones are present, and
each pairwise intersection has the particularly rigid form

    N_i intersection N_j = B plus possibly isolated bare vertices.

No parent edge can occur in an intersection, since parents are private to
their corresponding leaf cones. These intersections, and the intersection
of a third cone with the union of the first two, are forests. By
Mayer--Vietoris, adding the third cone cannot kill H_1 of the first pair:
the H_1 of its intersection is zero. Since H_1(N)=0, every pair of cones
has zero H_1. The two-cone Mayer--Vietoris sequence then makes every
pairwise intersection connected.

It follows that B itself is connected and that no extra isolated bare
vertex is shared by two cones. Thus every pairwise intersection equals
the connected graph B. Shell the first cone. Shell the second relatively
to B by first traversing B's edges, then the rest of its connected H_i.
Its old outside vertices are exactly those in B. The third cone has the
same intersection B with the union of the first two, so the same relative
cone ordering applies. This shells N. Append all windows along their
already-present rim edges, then the private ears.

If B has no edges, there are no window triangles. Distinct leaf cones
share at most vertices and no ridge. CM facet connectivity therefore
permits at most one nonempty cone. That cone is shellable because its
link graph is connected. Reattach the private ears as before.

These cases exhaust D and prove the stated leaf-only-neighborhood theorem.

## 4. A sharper masked kernel for the general three-leaf residual

This section does not require the root neighborhoods to be leaf-only.
Assume the original dimension-five reductions, exactly three original
leaves with no singleton-leaf exclusion, and the usual at most three
root neighborhoods of size at most three. Mark a bare cycle vertex if it
belongs to any ORIGINAL root neighborhood. The common-original-neighbor
case is already shellable: an adjacent pair through that neighbor meets
every root condition, so the connected mandatory-pair lemma applies.
Remove private ears before applying the reductions below.

We use the enlarged family from section 6 of
`unicyclic-exterior-dimension-five-agent67.md`: arbitrary bare-cycle window triangles
may be omitted, while every other nonprivate facet is precisely a
root-filtered complementary triple. This is a masked triangle-complex
family. It is not asserted that every member is the common-good base of
another original graph.

### Three unmarked vertices suffice for suppression

Suppose u,v,w are three consecutive unmarked bare cycle vertices. Let x
precede u and y follow w. Suppress v, replacing u-v-w by the edge u-w.
In the shorter graph keep all existing window omissions away from v,
and omit the new local windows {x,u,w} and {u,w,y} when they are
bare-cycle windows. As always, omit private ears, including a possible
new whole-triangle-cycle ear. Denote the resulting masked complex by M'.

Outside the already shellable common-neighbor case, this operation has
the exact properties

    M is CM over a field iff M' is CM over that field;
    M' shellable implies M shellable.

Only the justification for removing the two outer local windows differs
from the five-unmarked-vertex suppression proof. Consider a PRESENT
window {x,u,v}. Necessarily x is bare. Its chord xv is private. In the
link of its middle vertex u, removal deletes the edge xv. We need an
alternative path x-a-v through a surviving leaf a. Since u and v are
unmarked, the triangles {x,u,a} and {u,v,a} are allowed whenever {x,a}
is allowed. If all three leaves fail this test, then each failure requires
the corresponding root condition {x,a}, {x,b}, or {x,c}. A singleton
condition {x} would already forbid the window being removed, and there
is no singleton-leaf condition. All three original root conditions would
therefore share x, which is the already shellable common-neighbor case.
Otherwise at least one such leaf supplies the required link path.

The identical argument applies to a present window {v,w,y}. If x or y
is nonbare, its corresponding outer window does not exist and needs no
removal. The middle window {u,v,w}, when present, has an alternative
link path through any of the three leaves, because u,v,w are unmarked.
At the endpoints of every removed window, the vertex link merely loses
a leaf. All its rim edges remain in allowed leaf triangles. Thus removing
these windows with their private chords preserves both H_1 and every
vertex-link connectivity test, as well as purity.

Chord privacy also covers the short-cycle boundary. If the cycle has
length four, its fourth vertex is nonbare, since the exterior has leaves.
The only local bare window is {u,v,w}; the alternative opposite window
through the nonbare vertex cannot be a complementary triple. Hence uw
is still private. The shorter triangle cycle may create a whole-cycle
private ear; it is omitted by the declared ear removal. Both r and the
number of graph vertices decrease by one, and r remains at least three:
even the smallest four-cycle with three pendant leaves has seven vertices.

### Exact unchanged subdivision and lifting steps

After the present local windows are removed, the only facets of M'
containing uw are {u,w,a} for the three surviving leaves a. Stellar
subdivide uw using v. This produces the old local cycle-pair/leaf facets.
The remaining old facets involving v are precisely {v,a,b} for allowed
leaf pairs, and {v,p,a} for allowed PENDANT parent/leaf pairs. There is
no cycle-parent facet involving v because its two neighbors u,w are bare.
For every extra triangle {v,a,b}, the triangle {u,a,b} is already present;
for every {v,p,a}, the triangle {u,p,a} is already present. A possible
cycle parent next to u or w only adds other unchanged facets and does
not affect these witnesses.

The exact CM proof from the earlier suppression lemma therefore applies
unchanged. The boundary of {v,a,b} already bounds the three-triangle disk
{u,a,b},{u,v,a},{u,v,b}; adding it does not change H_1. In links a and b,
its new edge joins vertices already connected through u, and link v
already contains the connected complete bipartite graph on {u,w} and
the three leaves. Adding {v,p,a} introduces its private edge vp; in link
a the new edge vp has the existing path v-u-p, and in the other affected
links it adds a leaf. None of these additions can repair or create a
disconnected link. Stellar subdivision itself preserves H_1 and link
connectivity here by subdividing the corresponding link edges, renaming
the endpoint in links u and w, and introducing the connected bipartite
link of v. Purity is preserved at every step. This proves CM equivalence
over every field.

A shelling of M' lifts across the edge subdivision by replacing each
{u,w,a} with its two subdivided facets, first choosing the side whose
a-incidence edge is already present whenever a is old. Then append the
extra {v,a,b} triangles along their two v-incidence edges, and append
{v,p,a} along va and pa. Restore only the originally PRESENT windows,
each along its two cycle edges. These steps give a direct shelling lift;
there is no claim that deleting windows from an arbitrary shelling
preserves shellability.

### The resulting bound is thirty active vertices

Repeat suppression until no three consecutive unmarked bare vertices
remain. Let A be the number of nonbare cycle anchors and B the number of
marked bare vertices. Each anchor has a pendant leaf, so A<=3. Each of
the three leaves must meet a root in the original minimal counterexample,
or G would have a cut vertex. The roots have at most nine exterior
neighbors in total, so B<=9-3=6.

There are A+B exceptional cycle vertices. Between consecutive exceptional
vertices at most two unmarked bare vertices remain. The total number of
bare vertices is therefore at most

    B + 2(A+B) = 2A+3B <=24.

After the private ears have been removed there are only the three leaves,
at most three parents, and those bare vertices. Hence the active masked
kernel has at most 24+3+3=30 vertices. The cycle itself has at most
3(A+B)<=27 vertices; heavy anchors are ghosts and light anchors are
already counted among the optional parents.

This is an exact finite reduction with a direct shelling lift, not an
enumeration or a claim that the remaining thirty-vertex families all
shell. The general three-leaf unicyclic case remains open after this
reduction. The leaf-only theorem in sections 1--3 is a fully settled
subclass and is independent of this masked-kernel assertion.

