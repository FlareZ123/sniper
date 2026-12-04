# Unicyclic exteriors: leaf exclusions and a finite masked kernel

Agent 67, 2026-12-04. New author-level analytic results. These exclude two
universal unicyclic subclasses and reduce the remaining common-good base
to a bounded kernel; they do not prove the whole unicyclic case. They use the
elementary leaf-triple lemma proved in `tree-exterior-dimension-five-agent67.md` and the
same audited clique-root gluing dependencies as that theorem.

## 1. Statement

Let K be a connected unicyclic graph on r+3 vertices, with r>=3. Let
R_1,...,R_t be nonempty vertex sets, where t<=3. Larger sets impose no
condition and can be omitted. Define M to be the pure complex with facets

    F subset V(K), |F|=3, K-F connected, and R_i not subset F for every i.

If K has at least six leaves, M is nonempty and shellable. No CM hypothesis
is needed for this statement.

Consequently, a dimension-five CM nonshellable graph with a triangle Q
cannot have a connected unicyclic exterior K=G-Q with at least six leaves.
As in the tree theorem, roots with empty exterior neighborhood are handled
by simplicial-vertex lifting from the accepted dimension-four theorem.
For all remaining roots the common-good base is exactly M, and its
shelling lifts by Agent45's b=3 residual-cone theorem.

## 2. Classification of complementary triples

Write C for the unique cycle. For c in C let T_c consist of c and all
vertices in trees attached to c, and put w(c)=|T_c|. A pendant vertex has
the usual descendant order directed away from C.

If F misses C, connectedness of K-F says exactly that F is an upper ideal
in the pendant descendant forest. If F meets but does not contain C, the
deleted cycle vertices must form one consecutive interval I of C, every
T_c for c in I must be deleted, and the rest of F must be an upper ideal
in the other pendant trees. These conditions are also sufficient. The
total deletion size is three, so the total weight of I is at most three.

The remaining possibility is C subset F. It requires a triangle cycle,
F=C, and K-C connected. All pendant vertices then lie in a single tree
branch at one cycle vertex a. Because there are at least six leaves, the
attached branch has more than three vertices. Thus a belongs to no other
complementary triple. The other two cycle vertices b,c are bare and
adjacent; F is a private ear with prospective attaching edge {b,c}.

Several other triples are private ears. A pendant vertex whose descendant
subtree has size three occurs only in that subtree triple. A cycle vertex
with w(c)=3 occurs only in T_c. In both cases the root of the triple is
private, and its other two vertices are either two leaves or a pendant
parent/leaf pair. Vertices with larger descendant subtrees, and cycle
vertices of weight greater than three, are ghosts after the special
whole-cycle ear has been removed. We postpone all private ears.

The remaining potentially active vertices have precisely three types:

* pendant leaves;
* parents p with a unique mandatory leaf a, where p is either a pendant
  vertex with descendant subtree {p,a}, or a cycle vertex with T_p={p,a};
* bare cycle vertices, with w(c)=1.

The complete list of remaining facets is therefore:

1. Three leaves.
2. A parent p, its leaf a, and another leaf b.
3. One bare cycle vertex v and two leaves.
4. One bare cycle vertex v and a parent/leaf pair {p,a}; if p lies on C,
   v must be its cycle neighbor.
5. Two adjacent bare cycle vertices and one leaf.
6. Three consecutive bare cycle vertices.

The classification is exhaustive directly from the interval/upper-ideal
criterion. No bound on cycle length or on pendant path lengths is used.

## 3. Handling the forbidden sets

First postpone private ears and remove the resulting ghosts. A forbidden
set containing a ghost imposes no condition on the remaining facets. If
a forbidden set contains a parent p, add its mandatory leaf a. This does
not change which remaining facets contain the set. Sets now of size more
than three impose no condition.

Remove all leaves forbidden as singletons, together with parents that
force them. If s distinct leaves are removed, the number m of remaining
leaves is at least 6-s, and at most t'=3-s effective conditions remain.
In particular,

    m >= t'+3.

Singleton conditions on other vertices can simply remove those vertices.
They only decrease the number of effective conditions. In what follows a
pair or triple is called allowed when it contains none of the remaining
forbidden sets. An allowed pair extends to a triple by any of m (or m-1,
or m-2) candidate leaves except at most t' of them: a condition not already
contained in the pair can exclude at most one candidate.

The postponed ears are assessed against the original forbidden sets. An
allowed ear has an allowed attaching pair. This will suffice to attach it
at the end; no ignored condition can invalidate that inference.

## 4. Explicit shelling of the six types

### Leaf triples and parent fans

The allowed leaf triples form a nonempty shellable triangle complex A by
the elementary leaf-triple lemma: at most t' forbidden pairs or triples
are imposed on m>=t'+3 leaves. Every allowed leaf pair extends to a facet
of A, since m-2>t'.

For each parent/leaf pair {p,a} that occurs in an allowed facet, append
all allowed triangles {p,a,b}, b a different leaf. At least one such b
exists because m-1>t'. The first triangle introduces p and has its edge
{a,b} in A. Subsequent triangles have their leaf edge in A and share the
parent edge {p,a}. This is a shelling extension, exactly as in the tree
proof. It makes every allowed parent/leaf pair an existing edge.

### A bare cycle vertex with two leaves

Fix a bare cycle vertex v not forbidden as a singleton. Let D_v be the
graph of leaf pairs {a,b} for which {v,a,b} is allowed. At most s_v<=t'
conditions remove individual leaves from this graph, namely conditions
already contained in {v,a}. Each remaining condition removes at most one
edge. Thus D_v is a complete graph on at least m-s_v vertices with at most
t'-s_v edges removed. Since

    m-s_v >= (t'-s_v)+3,

D_v is connected and nonempty. Every edge of D_v already belongs to A.
Append the cone v*D_v by a connected ordering of D_v's edges. The first
triangle shares its leaf edge and introduces v; every later triangle also
shares a v-incidence edge. Repeat for every bare cycle vertex.

This step also ensures that every allowed pair {v,a}, with v bare and a
a leaf, is an existing edge: after the forbidden leaf vertices have been
removed, each remaining leaf has degree at least two in D_v.

### Mixed parent triangles and adjacent-cycle pairs

Append every allowed triangle {v,p,a} of type 4. Its two edges {p,a} and
{v,a} already exist by the preceding steps. Their union covers all three
vertices, so the intersection with the current pure complex is a nonempty
pure one-dimensional complex. Hence each addition is a valid shelling step.

Next append every allowed triangle {v,w,a} of type 5. Its two edges {v,a}
and {w,a} already exist. The same two-edge argument applies. Every allowed
adjacent bare-cycle pair {v,w} is now an existing edge, because at least
m-t'>0 leaves extend it to an allowed type-5 triangle.

### Three cycle vertices and private ears

Each allowed type-6 triangle has its two consecutive cycle edges already
present. Append these triangles in any order; again their existing edges
cover all their vertices.

Finally append all allowed postponed private ears. If the attaching pair
is two leaves, it extends to A. If it is a parent/leaf pair, it appears in
a parent fan. In the possible whole-cycle ear it is an adjacent bare-cycle
pair and appears in type 5. The private root of the ear has appeared in no
other facet, so its intersection with the previous complex is exactly its
attaching edge. Every ear is a valid final shelling step.

This lists every facet of M and proves the theorem.

### A strengthening to five leaves

For CM bases the original six-leaf threshold improves to five. More
precisely, after forbidden singleton leaves and their forced parents are
removed, let m be the number of surviving leaves and t<=3 the number of
remaining effective conditions. If m>=t+2, a CM filtered unicyclic base is
shellable.

Only m=t+2 is new. Every allowed parent/leaf pair still has a leaf
extension, since m-1>t. For a bare vertex v, the leaf graph D_v used above
is still connected and spans every leaf a for which {v,a} is allowed:
after s_v forbidden leaf vertices are removed, it is a complete graph on
at least t-s_v+2 vertices with at most t-s_v edges removed. Thus no
remaining leaf is isolated. The only possible failure of the previous
construction is a leaf pair having no leaf-triple extension.

If every allowed leaf pair extends, begin with the allowed leaf triples
and repeat the construction above. That leaf block is shellable whenever
nonempty. For m<=4 this is immediate; for m=5 it is also one of the exact
p=0 cases in the already executed tree-kernel certificate. The L=5,p=0
row enumerates 697 distinct filtered families, of which one is void and
all 696 others have separately verified literal shellings. This uses the
same source/output certificates as the tree theorem, without a new
numerical assumption.

If an allowed leaf pair {a,b} has no leaf extension, there are m-2=t
candidate third leaves. Every one must be excluded, and each condition
can exclude at most one. Hence all t effective conditions are leaf-only.
Choose an available bare cycle vertex v, if one exists. On the m+1=t+3
vertices consisting of v and the leaves, the facets are exactly all
allowed triples: a single bare cycle vertex can accompany any pair of
leaves. The elementary leaf-triple lemma shells this enlarged initial
block. Moreover every allowed leaf pair now extends using v. All v-leaf
incidence edges occur because D_v is connected and has no isolated
allowed leaf. The remainder of the construction proceeds unchanged,
omitting v from the later cone additions.

If no available bare cycle vertex exists, after the private ears have
been removed the complete facet list consists only of leaf triples and
parent/leaf fans. This is exactly the already certified tree-fringe
family on m leaves and at most m optional parents. Here m=t+2<=5, so the
bounded certificate applies directly; CM excludes its exact non-CM
rejections and every remaining family has a verified shelling. The ears
then reattach.

In particular, an original exterior with at least five leaves satisfies
m>=5-s and t<=3-s after s singleton leaves are removed, so m>=t+2.
This proves the five-leaf CM exclusion. The six-leaf argument above is
entirely analytic and does not need CM; only this boundary strengthening
uses the finite tree certificate.

## 5. One-leaf exteriors: every CM subfamily shells

There is a stronger result at the opposite leaf boundary: if K is
unicyclic with exactly one leaf, every pure CM subfamily of its
complementary triples is shellable. There is no bound on the number or
form of the restrictions defining the subfamily.

A connected unicyclic graph with one leaf consists of a cycle with a
single pendant path. Write a for its cycle attachment, v_1,...,v_p for
the other cycle vertices in path order, and z_1,z_2,... for the pendant
vertices starting at the leaf. The private ears identified above may be
removed from a CM family: unless the ear is the sole facet, CM facet
connectivity forces its opposite edge to occur in another facet. Removing
the ear and its private vertex preserves CM (global homology is unchanged,
and the two other vertex links merely lose a leaf). Its later addition
extends any shelling.

For a pendant path of length at least two, the remaining possible facets
are exactly

    C_i = {z_1,z_2,v_i},
    B_i = {z_1,v_i,v_(i+1)},
    A_i = {v_i,v_(i+1),v_(i+2)}.

The pure pendant triple, the weight-three attachment triple when the
pendant path has length two, and the possible whole triangle-cycle facet
are the postponed private ears. For a pendant path of length one, the
remaining facets are the cone z_1 over the cycle edges, together with the
same bare-path triangles A_i. Because r>=3, this case has cycle length at
least five.

We prove a common relative statement covering both cases. Let X be any
pure CM subfamily of one of these two ambient families. If X has no cone
facets containing z_1, only A_i remain. Facet connectivity then requires
one consecutive run of A_i, which has its evident path shelling. Otherwise
write B=z_1*H for its cone facets. CM of X makes H=link_X(z_1) a connected
graph, so B is shellable.

Each present A_i has a private chord edge {v_i,v_(i+2)}: this edge belongs
to no cone facet and to no other A_j. Collapse each A_i along that edge.
The result is B union R, where R is a disjoint union of subpaths of the
rim path v_1,...,v_p. These collapses preserve homology. Since B is
contractible and X is connected with H_1(X)=0, every component of R meets
B in a nonempty connected subpath. One direct proof is the reduced
Mayer--Vietoris sequence for B union R: both B and R have zero H_1, so a
component of R meeting B in k components contributes k-1 independent
one-cycles. Connectivity rules out k=0, and H_1=0 forces k=1.

CM facet connectivity also says that every run of present A_i has a
facet path to B, using a rim edge. Start from B and add A_i by such facet
paths. In each component of R, the rim edges already present always form
a connected interval: initially this is the just-proved interval R
intersection B, and each new A_i shares a rim edge and extends the interval
by at most one edge. If its third vertex is new, its shared rim edge is a
valid shelling intersection. If that vertex was already present, the
interval property puts both rim edges in the earlier complex, so these
two shared edges cover all its vertices. No other old vertices can create
an isolated intersection. Thus every step is a shelling step. Reattach the
private ears to obtain the asserted shelling of X.

The same proof applies when there is exactly one surviving leaf after
singleton-leaf exclusions, even if K originally had several leaves.
Every nonprivate facet other than a bare-cycle window then contains that
one leaf. The bare vertices occur on disjoint cycle paths, so the private
chord collapse and the connected-interval argument apply componentwise.

### Two surviving leaves

The exclusion also holds with two surviving leaves. We give the additional
argument in full, including a vertex-only intersection case that cannot be
discarded merely from H_1 vanishing.

Remove the private ears as above, and denote the two leaves by a,b. Every
remaining facet either meets {a,b} or is a bare-cycle window A_i. Let N
be the complex generated by the former facets, and R the rim-path forest
obtained by collapsing all present A_i along their private chords. Thus
M collapses to N union R. The links of a and b in N equal their links in
M and are connected whenever present. Also H_1(N)=0: the intersection
N intersection R is a subgraph of a forest, so Mayer--Vietoris injects
H_1(N) into H_1(N union R)=H_1(M)=0.

We first identify precisely when N itself shells. If only one of a,b
occurs, N is a cone over a connected graph. If both occur and ab is an
edge, take A=star_N(a), a cone over its connected link. Write the remaining
facets as b*H_i, where H_i are the connected components of the graph of
outside edges xy with bxy a facet and a absent. Put Z={z:abz is a facet}.
Connectivity of link_N(b) makes every H_i meet Z. Each intersection

    I_i = A intersection (b*H_i)
        = (outside graph of link_N(a) intersection H_i) union b*(Z cap H_i)

includes all common vertices, and includes an edge bz. Different b*H_i
meet only at b, already in A. The equality H_1(N)=0 forces every I_i to
be connected: contracting the contractible cones in Mayer--Vietoris gives
one independent one-cycle for each extra component of such an intersection.

Shell A. Within H_i, the vertices in Z cap H_i already have their
b-incidence edges. Traverse the old outside intersection edges starting
from these vertices; connectivity of I_i ensures this reaches every old
outside vertex. The corresponding b-triangles have their old base edge
and at least one old b-incidence edge. Then traverse the rest of the
connected H_i to introduce its new vertices. Each triangle has a pure
nonempty edge intersection. This shells N.

If ab is absent, write N=a*G union b*H, with G,H connected. Their
intersection I=G intersection H includes all common vertices. When N is
connected, H_1(N)=0 forces I connected. If I contains an edge, first shell
a*G, then cone over a connected edge ordering of I to introduce b and
reach every old H-vertex, and finally traverse the rest of H. This is
again a shelling. The only cases not covered are therefore:

* I empty: N is two disjoint cones;
* I={x}: N is two cones meeting at a single vertex.

In particular, we have not inferred CM of N solely from its H_1 and its
two leaf links; the singleton intersection really requires the window
argument below.

**Reusable corollary (facet cover of size two).** Every pure triangle
complex that is CM over a field and whose every facet meets a fixed set
of at most two vertices is shellable. Apply the preceding argument with
no window facets. The disjoint-cone and singleton-intersection exceptions
are impossible because CM gives connected facet adjacency, whereas the
facets in the two cones would share no ridge. All other cases have the
explicit shellings already constructed. This corollary is independent of
the graph-connected-set setting.

**Reusable corollary (facet cover of size two).** Every pure triangle complex that is CM over a field and whose every facet meets a fixed set of at most two vertices is shellable. Apply the preceding argument with no window facets. The disjoint-cone and singleton-intersection exceptions are impossible because CM gives connected facet adjacency, whereas the facets in the two cones would share no ridge. All other cases have the explicit shellings already constructed. This corollary is independent of the graph-connected-set setting.

If N is shellable and connected, the proof for one leaf applies with N
in place of its cone. Indeed H_1(N)=0 and H_1(M)=0 force each component
of R to meet N in one connected interval. Facet connectivity anchors each
window run along an existing rim edge. Grow the windows from these
intervals; a new triangle either introduces its third vertex or has both
rim edges already present. Hence M shells.

It remains to handle the two exceptional cone configurations. Call the
cones N_a and N_b. If they are disjoint, form a bipartite incidence graph
whose vertices are N_a,N_b and the components R_j of R, and whose edges
are the connected components of R_j intersection N_a and R_j intersection
N_b. Every piece is contractible. Mayer--Vietoris, together with global
connectivity and H_1(M)=0, says exactly that this incidence graph is a
tree. It follows that every nonempty intersection with a given cone is
one connected rim interval, precisely one component R_* meets both
cones, and all other R_j meet only one cone.

If the cones meet only at x, N is connected with H_1(N)=0. Thus each
R_j intersection N is a connected interval. Any R_j meeting both cones
must contain x, because the two cone supports have no other common
vertex. Therefore at most one R_j can meet both. In that component its
intersections with the individual cones are connected intervals meeting
at x: a path cannot leave one cone, enter the other, and return without
passing through x twice. All other R_j meet only one cone.

In both cases CM facet connectivity supplies the required bridge, and
supplies it by EDGES. The facets within each cone have connected facet
adjacency. Two distinct window runs share at most a vertex, since a run
is a maximal consecutive sequence of present A_i. The cones likewise
share at most a vertex in these exceptional cases. Consequently a facet
path from one cone to the other must pass through a single window run
having a rim edge in each cone. That run lies in R_*. In the singleton
case it necessarily passes through x. Thus the relevant cone intervals
in R_* contain edges, not merely attachment vertices.

Shell N_a first. Grow the bridge run from its rim edge in N_a toward
N_b, stopping when its first full rim edge in N_b has appeared. Throughout
this growth, the previously covered rim vertices form an interval; all
vertices of N_b met beyond the possible common x are new. Hence every
step is a legal shelling step. At the stopping point the intersection
of the current complex with N_b is a connected nonempty rim interval J,
and J contains every already-present vertex of N_b. Private chord edges
cannot add other faces to this intersection, since they belong to no
nonwindow facet.

The cone N_b=b*H now shells relative to J. First order the edges of the
connected graph J by connected growth, then extend that ordering through
the connected H. The cone vertex b is new, all earlier H-vertices lie in
J or have been reached by this traversal, and every new cone triangle
has a pure edge intersection. Once N_b is included, the covered part of
R_* is a single connected interval joining its two cone intervals. Every
other component of R meets the current complex in its one cone interval.
Finish all remaining windows by the same interval-growth rule.

Finally reattach the postponed private ears, including the possible
whole triangle-cycle deletion. This proves CM implies shellability for
the two-surviving-leaf case.

## 6. Suppression of an unmarked bare cycle vertex

The remaining unicyclic family admits a finite kernel. Here a cycle
vertex is **bare** if it has no pendant attachment, and is **unmarked**
if it belongs to none of the forbidden sets. Assume that five consecutive
cycle vertices

    x, u, v, w, y

are bare and unmarked. For this reduction we enlarge the family of
complexes by permitting an arbitrary set of bare-cycle window triangles
{c_i,c_(i+1),c_(i+2)} to be omitted. All other facets are exactly the
root-filtered complementary triples. The original common-good base is
included, with no additional omissions.

Suppress v, replacing the path u-v-w by the edge u-w, and leave the
forbidden sets unchanged. On the shorter unicyclic graph (whose r parameter
decreases by one), retain the old window omissions away from v and OMIT
both new local window triangles {x,u,w}, {u,w,y}. Call this explicit
masked triangle complex M'. The extra omissions are essential: we do not
claim that removing them from an arbitrary shelling preserves shellability.

Assume at least one leaf a is not forbidden as a singleton. Then

    M is CM over a field  iff  M' is CM over that field,
    and  M' shellable implies M shellable.

This is a local statement; all pendant trees and all other cycle segments
remain arbitrary. We give its full verification because it is the step
that bounds previously unlimited bare cycle intervals.

### Removing the local window triangles

In M remove each PRESENT triangle among {x,u,v}, {u,v,w}, {v,w,y},
together with its private chord edge. The two corresponding new local
windows are already omitted from M' by definition. The old cycle has
length at least six (some cycle vertex has a pendant attachment), so all
old chord edges really are private; the shorter cycle has length at least
five.

All five vertices are unmarked, so these triangles and all triangles
consisting of a consecutive local cycle pair and a are allowed. Removing
a local triangle preserves global homology. At its middle vertex, its
link loses an edge whose endpoints remain connected by the length-two
path through a. At its other two vertices the link only loses a leaf.
All surviving edges remain in triangles. Thus removing these local
windows preserves CM in both directions. Conversely each removed window
can be appended to a shelling along its two cycle edges.

Call the complex left from M by these removals N. The only facets of M'
containing {u,w} are {u,w,b}, for leaves b not forbidden as singletons. Stellar
subdivide that edge using v. This replaces each {u,w,b} by {u,v,b} and
{v,w,b}. Call the subdivided complex S.

### The difference between N and the subdivision

The facets of N not yet in S are precisely

* {v,b,c}, for allowed pairs of leaves {b,c};
* {v,p,b}, for allowed pendant parent/leaf pairs {p,b}.

There are no cycle-parent facets involving v: both its neighbors are
bare. The same is true of u and w, whose other neighbors x and y are
bare. Consequently, whenever one of these extra triangles is allowed,
the corresponding triangle {u,b,c} or {u,p,b} already belongs to S.

Adding {v,b,c} does not alter H_1: its oriented boundary is already the
boundary of the three-triangle disk consisting of {u,b,c}, {u,v,b}, and
{u,v,c}. In the link of b, the new edge {v,c} joins vertices already
connected by v-u-c; similarly for c. The link of v already contains the
connected complete bipartite graph on {u,w} and the surviving leaves.
Thus this addition cannot repair a disconnected link and cannot disconnect
one. Adding {v,p,b} is an elementary expansion with its new edge {v,p}.
In link v or link p it adds a leaf; in link b its new edge {v,p} has the
existing path v-u-p. Again link connectivity and H_1 are unchanged.

Stellar subdivision preserves these same CM tests directly here. Global
homology is unchanged. The link of each surviving leaf subdivides the
edge u-w; links of u and w merely rename the other endpoint as v; the
new link of v is the connected complete bipartite graph just described.
All other links are unchanged. Purity is preserved throughout. Reisner's
criterion for pure two-dimensional complexes therefore gives

    M is CM iff N is CM iff S is CM iff M' is CM,

over every field, proving the first assertion.

### Lifting a shelling

A shelling of M' lifts across the edge subdivision. Replace each facet
{u,w,b} by its two subdivided facets. If b was already present, begin with
the side whose b-incidence edge was already present; the original
shelling criterion guarantees such a side. If b is new, either side can
go first. A previously introduced subdivision edge handles the other
intersections, and the second facet shares the new edge {v,b}. This is
the usual elementary proof of shellability under stellar subdivision.

Append the extra triangles {v,b,c}: their two v-incidence edges already
exist. Append {v,p,b} along the two existing edges {v,b} and {p,b}. Then
restore precisely the originally present local window triangles along
their two cycle edges.
All these are valid shelling steps, proving the lifting assertion.

The output lies in the same enlarged family: only bare-cycle window
triangles have acquired extra omissions. Thus suppression can be iterated,
and a CM nonshellable input would give a CM nonshellable output at every
step. This conclusion uses the direct shelling lift above, without any
claim of shellability being preserved under deletion of window facets.

## 7. Exact remaining scope

The tree-exterior theorem already excludes acyclic exteriors. The present
theorems exclude connected unicyclic exteriors with five or more leaves.
An exterior that is itself a cycle is excluded by the induced-cycle CM
obstruction, since its cycle has length r+3. Section 5 excludes one or two surviving leaves,
so an unresolved unicyclic exterior has three or four original leaves,
with at least three leaves surviving the singleton-leaf exclusions.

The suppression lemma applies to the enlarged family with arbitrary
omitted bare-cycle window triangles. Its CM equivalence and direct shelling
lift are exact. Repeated suppression leaves at
most four consecutive unmarked bare cycle vertices. There are at most
L nonbare cycle vertices, one for each nonempty attached tree (each such
tree supplies a distinct leaf), and at most nine marked bare vertices,
because there are at most three forbidden sets of size at most three.
Consequently the shortened cycle has at most 5(L+9)<=65 vertices.

After the private ears are removed, the only potentially active pendant
vertices are at most L leaves and L parents. Thus the active kernel has
at most 65+8=73 vertices. Forbidden singleton leaves that remove every
leaf give an immediate shelling case instead: no pendant vertex can occur
in a facet, leaving only bare-cycle window triangles on disjoint paths
and at most the isolated whole triangle-cycle ear. CM facet connectivity
then forces a single path-shellable block.

This is an exact bounded reduction, not a completed enumeration of the
kernel. The kernel family includes the stated optional window mask; it is
not asserted to be precisely a common-good base of a smaller original graph.
A full proof for this enlarged seventy-three-vertex family would settle the
unicyclic-exterior case. No finite search of that family has been run or is
claimed.

For an original dimension-five minimal counterexample satisfying the
reviewed degree bound deg_G<=5 and having no cut vertex, there is a
sharper count. Every leaf of K has a neighbor in Q, or its only incident
edge would make its neighbor a cut vertex of G. The three roots have at
most nine exterior neighbors in total, so there are at most 9-L marked
bare cycle vertices. There are at most L nonbare cycle vertices. Thus
there are at most nine exceptional cycle vertices altogether, the
shortened cycle has at most 45 vertices, and the active masked kernel has
at most 45+2L<=53 vertices. This sharper bound explicitly uses those
original-graph reductions; the abstract filtered-base bound is 73.

