# Four original leaves with one mandatory leaf

Agent 67, 2026-12-04. This supplies the singleton-leaf branch needed for
the complete four-leaf unicyclic exclusion. It retains the mandatory leaf
in the ambient connected-set condition throughout; no rooted argument
silently drops that requirement.

## Statement

Let K be connected and unicyclic with exactly four leaves d,a,b,c. Suppose
three root neighborhoods, each of size at most three, cover all four
leaves, and one neighborhood is {d}. Let M be the CM complex of connected
(|K|-3)-set complements satisfying these conditions. If an available bare
cycle vertex is unmarked by the remaining effective conditions, M is
shellable.

Two or more singleton-leaf exclusions leave at most two surviving leaves,
already settled by the frozen unicyclic theorem. Thus assume exactly d
is excluded. A facet never contains d, and any parent forcing d is also
absent. After the usual private ears are removed, the three surviving
leaves are a,b,c. At most two effective conditions remain. Their original
neighborhoods together cover a,b,c, because the first root sees only d.
Conditions containing a ghost are automatic on this reduced facet family
and may be ignored for the containment calculations below.

The nonprivate facet classification is unchanged: leaf triples, parent
fans, one bare vertex with a leaf pair, bare vertex with parent/leaf pair,
adjacent bare pair with a leaf, and consecutive bare triples. Every one
of these is still required to be a complement in the ORIGINAL K, so the
mandatory leaf d remains in every retained connected set.

## 1. A connected initial leaf graph

Let v be the unmarked available bare vertex, and D the graph of leaf pairs
that accompany v. It is K_3 with at most two edges removed. First assume
D is connected, hence spans all three leaves. Begin with v*D. Every
allowed leaf pair is an edge of this shellable cone. Append the allowed
leaf triple, if present, along its already-present boundary.

Consider a parent p forcing leaf a. If some parent fan {p,a,b} or {p,a,c}
is allowed, append its allowed fan in the usual way. If neither is
allowed although {p,a} itself is allowed, both effective conditions are
used: one blocks b and one blocks c. If both conditions are leaf-only,
they are {a,b} and {a,c}, making D disconnected, contrary to this case.
Therefore some condition contains p, and both conditions involve only
p and the three leaves. In particular every bare vertex is unmarked.

All bare vertices can then be added as cones over the connected leaf
graph D. A missing-fan pendant parent p can be introduced with {p,a,v},
whose leaf incidence edge {a,v} is already present. A missing-fan cycle
parent can be introduced with {p,a,w} for any available bare cycle
neighbor w. If it has no such neighbor, it belongs to no remaining facet
and is a ghost. The candidate mixed triangles are allowed: the two
blocking conditions require the other leaves b and c. After introduction,
all other triangles involving this parent attach along the parent edge
and the appropriate bare/leaf edge. A parent needed as the opposite edge
of a postponed private ear is a pendant parent, so its edge is supplied
by the globally available v.

This settles all missing-parent-fan cases. We may therefore assume every
allowed parent/leaf pair already has an allowed fan and introduce these
fans before treating the remaining bare vertices.

## 2. Exceptional bare vertices when D is connected

For a bare vertex w, omit it if a singleton condition forbids it. Excluding
s leaf incidences uses s conditions {w,leaf}. On the remaining 3-s leaves,
the graph D_w is complete except for at most 2-s removed edges.

If s=0 and D_w fails to span connectedly, it is the edge bc with a
isolated; the two conditions are {a,b} or {w,a,b}, and {a,c} or
{w,a,c}. At least one contains w, since D itself is connected.

If s=1, name the forbidden leaf c. Failure means D_w has no edge on a,b,
and the conditions are {w,c} and either {a,b} or {w,a,b}.

The case s=2 cannot occur: the two conditions would be {w,a},{w,b}, whose
union does not cover the third surviving leaf c, contradicting original
root-neighborhood coverage. Thus in every unsettled case w is the only
bare vertex occurring in either condition. All other bare vertices are
unmarked and have already been introduced over D. The conditions contain
no parent, so every allowed parent/leaf pair has a leaf fan, as assumed.

If w has a bare cycle neighbor z, all z-leaf edges are present. For every
allowed w-leaf incidence, the triangle {w,z,leaf} is allowed because z
is unmarked. Introduce w by this fan, then append its leaf-pair and
parent/leaf triangles along their two existing edges.

If w has no bare cycle neighbor, no cycle window contains w. Its link
consists of D_w and parent/leaf edges, including any adjacent light cycle
parent. Distinct leaf components remain disjoint. In the first
exception, the edge bc is one component, so CM excludes any parent edge
at the isolated leaf a. Introduce w with {w,b,c} and attach its remaining
parent triangles. In the second exception, CM permits at most one
parent/leaf edge in the link; w is then absent or occurs in one private
triangle, which introduces it along an already-present parent edge.

All actual bare/leaf incidence edges are now present. Append adjacent
bare-pair/leaf triangles along their two incidence edges. Every allowed
adjacent bare pair has a leaf extension, because three surviving leaves
are available and only two effective conditions can exclude candidates.
Append all bare windows along their two cycle edges and finally reattach
the private ears. This completes the connected-D case.

## 3. The disconnected initial leaf graph

The only remaining possibility is D consisting of one edge bc with a
isolated. The two effective conditions are exactly {a,b} and {a,c}; both
are leaf-only, so all available bare vertices are unmarked.

Construct a shellable core W from all nonwindow facets that meet b or c.
Start with {v,b,c}, append {w,b,c} for every other bare vertex w, append
the b- and c-parent fans, then their mixed bare/parent triangles, and
finally all adjacent-bare-pair triangles using b or c. Each new triangle
has a shared edge with a new vertex or two already-present edges. The
core contains every bare vertex and every bare-cycle edge. Parents forcing
a occur in no core facet, since every such facet would contain ab or ac.

The remaining a-containing facets form a cone A=a*H. Its graph H consists
of bare-cycle edges and, if the a-parent exists, its permitted edges to
bare vertices. CM of M makes H connected whenever this cone is nonempty.
The intersection I=A intersection W includes all old H-vertices and has
exactly the bare-cycle edges among them; the a-parent is not in W.

All bare-window triangles already have both rim edges in W and have
private chord edges. Their removal preserves global homology. Therefore
H_1(W union A)=H_1(M)=0. Since W is connected with H_1(W)=0 and A is a
cone, Mayer--Vietoris forces I to be connected. It is nonempty because
M is connected and windows lie entirely on W's vertices. It cannot be
a singleton vertex: the facets of A would then share no ridge with W
or with any window, contrary to CM facet connectivity. Thus I is a
connected graph with at least one edge.

Append A by ordering H's edges first through the connected I, then
through the rest of the connected H. This is a relative cone shelling:
the cone vertex a is new, all earlier H-vertices lie in I, and subsequent
triangles have their base edge or an existing a-incidence edge as needed.
Append the windows along their two already-present rim edges, and then
the postponed private ears. This shells M.

The proof uses the mandatory singleton d only to restrict which classified
facets are present. It never asserts that a connected pair hitting the
other two conditions also hits {d}.

