# Exact shellability criterion for three marked roots

## Status and scope

This note proves an exact criterion for a pure two-dimensional simplicial
complex whose deletion of three marked vertices is a shellable pure
two-dimensional complex and whose marked subcomplex is an unfilled triangle.
The criterion characterizes **global shellability**, and also constructs an
extension of any prescribed shelling of the unmarked block.  In particular,
under these hypotheses global shellability and extension of the unmarked
block are equivalent.

Two explicit integral Cohen–Macaulay obstructions are supplied.  A
13-vertex example has a single incidence cycle of winding one.  A coprime
two-disk family has winding numbers `p,q >= 2`, with the 19-vertex `(2,3)`
instance checked exactly.  The 13-vertex example remains nonshellable after
every triple on its ten unmarked vertices is added as a facet.

These are statements about marked triangle complexes.  They are **not an
original co-chordal/nonshellable connected-ideal witness**, and the completed
example does not by itself establish realization as the common-good base
of a graph with a fixed three-vertex clique root.  Arbitrary-terminal
realization is a different, less restrictive question.  Cohen–Macaulay
complexes that are not shellable are classical; no novelty is asserted for
that general phenomenon.  The useful output here is the exact marked-root
criterion and the explicit failure of proposed winding-based bridges.

All work in this note is under the parent's existing Agent 67 lease.  No
separate persistent review identity or remote mutation was used.

## 1. Hypotheses and incidence graph

Let `X` be a finite pure triangle complex.  Write its vertices as

\[
V(X)=R\sqcup W,\qquad R=\{a,b,c\}.
\]

Assume:

1. `A=X[W]` is a nonempty shellable pure triangle complex.  Thus every
   face of `X` disjoint from `R`, including every outside vertex and edge,
   already lies in the block `A`.
2. The induced marked subcomplex is exactly the boundary of the triangle:
   `ab,bc,ca` are edges, while `abc` is not a facet.

Define the incidence-state graph `Gamma` as follows.  Its vertices are the
pairs `(i,z)` for mixed edges `iz` of `X`, with `i in R` and `z in W`.

* A facet `iuv`, with one marked vertex, supplies a **horizontal** edge
  `(i,u)--(i,v)`.
* A facet `ijz`, with two marked vertices, supplies a **vertical** edge
  `(i,z)--(j,z)` with color `ij`.

There are no other facets outside `A`.  A **seed for color `e`** means a
connected component `C` of `Gamma` after deleting all vertical edges of
color `e` such that:

* `C` contains a horizontal edge; and
* some deleted vertical edge of color `e` has both endpoints in `C`.

The reference to a horizontal edge is essential in the formulation.  The
existence of a closed walk of winding one alone is insufficient, as the
13-vertex example below shows.

## 2. Exact global criterion

### Theorem 1

Under the hypotheses above, the following are equivalent:

1. `X` is shellable.
2. Any prescribed shelling of `A` can be extended to a shelling of `X`.
3. `Gamma` is connected and has a seed for at least one of the three colors.

Consequently, after the shelling of `A` is supplied, this class has a
linear-time shellability decision and construction: one connectivity test
and three colored-edge deletion searches.

### 2.1 A chain-to-flow observation

Orient every mixed edge from its outside endpoint to its marked endpoint.
Project an integral one-chain onto its mixed-edge coordinates, regarded as
the free abelian group on the states of `Gamma`.

The projected boundary of a horizontal triangle is the difference of its
two states.  The same is true of a vertical triangle: its remaining boundary
edge lies entirely in `R` and disappears under the projection.  The
projected boundary of a triangle in `A` is zero.

It follows that, whenever an integral one-cycle bounds a two-chain and its
mixed-edge projection is `delta_s-delta_t`, the states `s,t` belong to one
component of the incidence graph of that two-chain's ambient complex.
Indeed, an integral graph boundary cannot have nonzero total coefficient
on a single connected component.

This observation does not require the outside subcomplex to be connected.
That point is useful in an arbitrary global shelling prefix.

### 2.2 Necessity of connectivity

Suppose `X` is shellable.  A pure shellable triangle complex is connected,
has connected vertex links, and has `H_1(X;Z)=0`.  For completeness, the
homology statement follows directly while building a shelling: every new
triangle attaches along a nonempty connected union of its boundary edges,
so it cannot create first homology.  Vertex-link connectivity follows by
restricting the shelling to the link and dropping empty repetitions.

Take any two states `(i,u),(j,v)`.  Use a path in the connected graph `A`
from `u` to `v`, and a path in the marked triangle from `i` to `j`.  Together
with the mixed edges `ui,vj`, these form an integral one-cycle whose
mixed-edge projection is the difference of the two states.  Since
`H_1(X;Z)=0`, the chain-to-flow observation connects these states in
`Gamma`.  Thus `Gamma` is connected.

### 2.3 Necessity of a seed, including arbitrary root introductions

Fix an arbitrary global shelling of `X`.  Let `e=ab` be the last marked
edge to appear, and let `Y` be the shelling prefix immediately before its
first appearance.  The other two marked edges `ac,cb` are already present,
so all three marked vertices are old.  The new facet is necessarily `abz`
for an outside vertex `z`, since `abc` is absent.

The vertex `z` must already be present.  Otherwise the new facet's
intersection with `Y` contains the two old, nonadjacent vertices `a,b` and
is not pure of dimension one.  In fact **both** mixed edges `az,bz` must
already be present: the edge `ab` is new, so one old mixed edge would leave
the remaining old marked vertex isolated in the intersection.

The edges `az,zb,bc,ca` therefore form an integral one-cycle in `Y`.
Every shelling prefix has vanishing integral first homology, so this cycle
bounds in `Y`.  Projecting its bounding chain onto mixed-edge coordinates
gives a graph flow from `(a,z)` to `(b,z)`.  Hence those two states lie in one
component of `Gamma_Y`, which is a subgraph of `Gamma` with all `ab`-colored
edges removed.

If a connecting path uses a horizontal edge, it already supplies the
required seed.  If a connecting path is entirely vertical, its outside
coordinate stays equal to `z`; because the color `ab` is absent, it passes
through `(c,z)`.  Thus this component contains all three marked states at
`z`.  The link of `z` in `X` is connected.  It contains all three marked
vertices and also an outside edge, because `z` lies in a triangle of the
pure block `A`.  A path in the link from a marked to an outside vertex must
cross an edge `it` with `i in R,t in W`.  The corresponding triangle `izt`
is horizontal, and its state `(i,z)` is already in the component.  This
again supplies the required horizontal edge.

This proves necessity even when a global shelling introduces the marked
vertices independently or begins with a marked facet.  No assumption that
`A` occurs first was used.

### 2.4 Constructive sufficiency

Suppose `Gamma` is connected and `C` is a seed component for the omitted
color `e`.  Start with any shelling of `A`, and add a horizontal triangle
corresponding to a horizontal edge of `C`.  Its outside edge is already in
`A`, so it legally introduces its one marked vertex.

Traverse all edges of the connected graph `C`, always adding an unused
edge incident with the already reached states.  Its vertical colors lie
in the two-edge tree `R` obtained by deleting `e` from the marked triangle.

* A horizontal triangle has its outside edge in `A` and at least one old
  mixed edge; its attachment is a nonempty pure union of boundary edges.
* For a vertical triangle, if the other marked endpoint is new, its one
  old mixed edge is the opposite edge and gives a legal introduction.
* If both marked endpoints are old, its marked edge must already be old.
  The root labels of the reached states are connected by the previously
  traversed vertical edges.  In a tree, the unique path between adjacent
  labels uses their edge, so that edge has already occurred.  Together
  with the old mixed edge this gives a legal attachment.

The same reasoning applies to edges whose two states were reached earlier.
Thus all facets represented in `C` can be added.

The omitted-color edge whose endpoints lie in `C` now has both mixed edges
old, so its triangle can be added legally.  A path inside `C` between these
endpoints necessarily uses both other marked colors.  Consequently this
step has now introduced all three marked edges.

Finally traverse the remaining connected graph `Gamma`.  Every horizontal
triangle has an old outside edge and an old mixed edge.  Every vertical
triangle has an old marked edge and an old mixed edge.  Every addition is
legal, and all facets are reached.  This extends the chosen shelling of
`A` and completes the proof.

## 3. What integral homology detects

Map `Gamma` to the marked circle by sending `(i,z)` to `i`, collapsing
horizontal edges, and sending vertical edges to their marked colors.
Each integral cycle of `Gamma` has an integer winding number around
`a--b--c--a`.  Let `d` be the nonnegative gcd of all these windings, with
`d=0` when the image is zero.  If `Gamma` has `k` components, then

\[
H_1(X;\mathbb Z)\cong
\mathbb Z^{k-1}\oplus\mathbb Z/d\mathbb Z,
\qquad \mathbb Z/0\mathbb Z=\mathbb Z.
\]

Here is an explicit presentation.  Work relative to `A`, choose a spanning
tree of the marked circle, and shift each mixed-edge generator by the
unique marked-tree path from a fixed root to its marked endpoint.  All
shifted mixed generators have the same relative vertex boundary.  A
horizontal relation equates two shifted generators.  A vertical relation
does the same, possibly adding or subtracting the one remaining marked
cycle generator.  Choose a spanning forest of `Gamma`: its relations leave
one mixed generator for each component.  Each remaining graph edge gives
the relation `w times (marked cycle)=0`, where `w` is its fundamental
cycle's winding.  The kernel of the vertex boundary therefore consists
of `k-1` free differences and the marked cycle modulo these winding
relations.  Since `A` is connected with `H_1(A;Z)=0`, the relative and
absolute first homology groups agree.

Thus integral vanishing forces `Gamma` connected and `d=1`.  These algebraic
conditions are strictly weaker than Theorem 1.  They remain weaker even if
one assumes every vertex link is connected, and even if `Gamma` itself
has a cycle of winding exactly one.

## 4. A general coprime two-disk family

Let `p,q >= 2`.  Use the marked vertices `a,b,c`, two disjoint outside
cycles of lengths `3p` and `3q`, and a common outside vertex `w`.
For the cycle of length `3k`, write its vertices as `z_0,...,z_(3k-1)`
and put `r_i=a,b,c` according to `i mod 3`.  Subscripts on the outside
cycle are cyclic.  Add the following three triangles for every `i`:

\[
C_i=\{w,z_i,z_{i+1}\},\qquad
H_i=\{r_i,z_i,z_{i+1}\},\qquad
V_i=\{r_i,r_{i+1},z_{i+1}\}.
\]

Let `u` and `v` be the initial outside vertices of the two cycles.  Add the
two bridge triangles `wuv` and `auv`.  Call the resulting complex `X_pq`.
Its face numbers are

\[
f_0=3(p+q)+4,\qquad f_1=12(p+q)+4,\qquad f_2=9(p+q)+2.
\]

The outside block `A` is the cone from `w` over two cycles joined by the
edge `uv`.  A cone over a connected graph is shellable: order its edges
so that each new edge meets the earlier connected graph, and cone that
order.  It is contractible and covers every outside face of `X_pq`.

The graph `Gamma` consists of alternating horizontal/vertical cycles of
lengths `6p` and `6q`, joined by the one horizontal bridge.  The two cycle
windings are `p,q`.  Removing a color cuts each cycle at least twice.
Neither endpoints of a removed edge can be reconnected through the single
bridge, so every omitted-color seed test fails.

### 4.1 Links and Cohen–Macaulayness

All vertex links are connected:

* At each marked vertex, each occurrence on either outer cycle gives a
  three-edge path between the other two marked vertices.  These paths
  share their endpoints.  The bridge adds one more edge to the link of
  `a`, and cannot disconnect it.
* The link of an ordinary outside cycle vertex is a five-cycle.
* At `u,v`, the bridge adds a two-edge path between two already present
  vertices of that five-cycle.
* The link of `w` is the two outside cycles joined by their bridge edge.

The winding presentation gives

\[
H_1(X_{pq};\mathbb Z)\cong\mathbb Z/g\mathbb Z,
\qquad g=\gcd(p,q).
\]

A connected pure triangle complex is Cohen–Macaulay over a field exactly
when its first homology over that field vanishes and all vertex links are
connected.  Therefore `X_pq` is Cohen–Macaulay over every field when
`gcd(p,q)=1`.  More generally it is Cohen–Macaulay in characteristic zero
and in characteristics not dividing `g`.

### 4.2 Integral two-cycle certificate

Use the oriented chains

\[
P_k=\sum_i\bigl([w,z_i,z_{i+1}]
-[r_i,z_i,z_{i+1}]
+[r_i,r_{i+1},z_{i+1}]\bigr).
\]

Cancellation at the outside and mixed edges gives

\[
\partial P_k=kR,\qquad R=[a,b]+[b,c]+[c,a].
\]

The horizontal bridge is a bridge of `Gamma`, so its coefficient is zero
in every graph circulation.  A relative two-cycle is therefore determined
by constant flows `x,y` around the two incidence cycles, subject to
`px+qy=0`.  The contractible outside block supplies a unique lift, and

\[
H_2(X_{pq};\mathbb Z)=
\mathbb Z\left\langle \frac qgP_p-\frac pgP_q\right\rangle.
\]

For coprime `p,q >= 2`, the primitive generator has triangle coefficients
of absolute value `p,q`, or zero on the two bridges.  No integral
two-cycle has a coefficient of absolute value one.

This gives an independent proof of global nonshellability.  A shellable
pure triangle complex with nonzero second homology must have a shelling
step that attaches a triangle along all three boundary edges.  The
previous shellable prefix has integral first homology zero, so that
triangle's boundary bounds an integral two-chain in the prefix.  Subtracting
it produces an integral two-cycle with coefficient one on the new triangle.
That is impossible here.  The graph criterion proves nonshellability for
all `p,q >= 2`, including the noncoprime cases; in the latter cases
nonzero integral first homology is already an obstruction.

### 4.3 The `(p,q)=(2,3)` certificate

This instance has 19 vertices, 64 edges and 47 facets.  Its outside block
has 16 facets.  Exact computation yields:

| Check | Result |
|---|---|
| Integral boundary-two rank | 46 |
| Nonzero Smith diagonal absolute values | all 1 |
| `H_1(Z)` | 0 |
| `rank H_2(Z)` | 1 |
| Primitive two-cycle coefficient absolute values | 0, 2, 3 |
| Vertex links | all 19 connected |
| Incidence graph | 30 vertices, 31 edges |
| Winding numbers | 2, 3 |
| Components after each color deletion | sizes 6, 6, 6, 12 |
| Internal deleted-color edges | 0 for each color |
| Independent exact relative introduction search | false; 504 states |

## 5. A winding-one obstruction on 13 vertices

The gcd obstruction can be strengthened.  Use one outside cycle
`z_0,...,z_8`, a cone point `w`, and the cyclic marked-label walk

\[
(r_0,\ldots,r_8)=(a,b,c,a,b,c,a,c,b).
\]

For every index add the same three triangles `C_i,H_i,V_i` as above, and
add no bridge.  The root walk goes twice positively and once negatively
around the marked triangle.  This is the familiar dunce-hat type of
mapping-disk construction; no novelty is claimed for its nonshellability.

The outside block is the nine-triangle disk `w*C_9`.  The whole complex
has

\[
(f_0,f_1,f_2)=(13,39,27).
\]

Its incidence graph is a single 18-cycle with winding **one**.  Each of
the three vertical colors occurs three times.  Removing a color therefore
separates the endpoints of every edge of that color, so there is no seed.
Theorem 1 already gives global nonshellability.

There is a second short certificate.  The winding presentation gives
`H_1(Z)=0`, and the sole incidence cycle has nonzero winding, so its kernel
is zero and `H_2(Z)=0`.  Every edge belongs to at least two facets: the
three marked edges have degree three, and the other 36 edges have degree
two.  If an acyclic pure triangle complex were shellable, its last facet
could not attach along the full boundary, since that would produce second
homology.  It would therefore have an edge contained in no preceding
facet, giving a free edge of the final complex.  No such edge exists here.

All links are connected.  At `a`, two three-cycles based at `b,c` are
joined by a three-edge path between `b,c`.  At `b` and `c`, three
three-edge paths join the other two roots.  Each `z_i` has a five-cycle
link, and `w` has link `C_9`.  Thus the complex is Cohen–Macaulay over
every field.

Exact verification gives boundary-two rank 27 with all 27 nonzero Smith
diagonals equal to `+/-1`.  The independent exact relative introduction
search rejects all 157 states.  The color-deletion component sizes are
`(2,6,10)` for `ab,ac`, and `(6,6,6)` for `bc`.

This example shows that **connected links, integral first-homology
vanishing, and even a single primitive winding-one incidence cycle do not
force a seed or shellability**.

## 6. Completing every outside triple preserves the obstruction

Let `X^+` be the preceding 13-vertex complex with every triangle on its ten
outside vertices added.  Its outside block `A^+` is the complete
two-skeleton on ten vertices, with 120 facets.  The lexicographic facet
order is a shelling (also checked directly by maximal intersections).

This operation changes neither the mixed triangles nor `Gamma`, so the
same omitted-color obstruction persists.  Theorem 1 concerns **global**
shellability; consequently `X^+` is nonshellable even though an arbitrary
shelling would be allowed to interleave marked and outside facets.

The completed complex has

\[
(f_0,f_1,f_2)=(13,66,138),\qquad
H_1(X^+;\mathbb Z)=0,\qquad
H_2(X^+;\mathbb Z)\cong\mathbb Z^{84}.
\]

The first-homology conclusion also follows directly from the unchanged
incidence presentation.  The vertex links remain connected.  Exact Smith
form has rank 54 and only unit nonzero diagonal entries, agreeing with
these groups.  Hence `X^+` is Cohen–Macaulay over every field.

All its nonfacet triples meet the three-element marked set `R`.  This is
useful for arbitrary-terminal graph realizations with Steiner excess
three.  It does **not** make the number of mandatory terminals equal to
three.  In the elementary universal realization there is one mandatory
terminal per nonfacet triple, here `binom(13,3)-138=148` terminals; that
graph has 161 vertices.  A separate synthesis is needed for a fixed
three-terminal common-good graph base.

## 7. Exact verification artifacts

The self-contained script
[`marked_triangle_agent67.py`](../sims/marked_triangle_agent67.py) constructs all three
displayed examples, using only exact integer arithmetic and combinatorial
checks, with SymPy 1.14.0 for Smith normal form.  Run:

```bash
python problems/cochordal-nonshellable-connected-ideal/sims/marked_triangle_agent67.py
```

The [exact JSON certificate](../sims/marked_triangle_agent67.json) contains every facet, a complete shelling of the
outside block, the link checks, the matrix ranks and Smith-diagonal
summary, the incidence tests, and the primitive two-cycle for the
coprime example.

The independent relative decision procedure does not interpret greedy
failure as nonshellability.  For a fixed set of introduced roots, every
legal additional facet has at least two old edges.  Adding all such facets
is monotone and cannot invalidate any later introduction.  It branches
only over the first facet introducing each of the at most three roots;
such a facet must introduce exactly one root and have its opposite edge
already old.  Exhausting these possibilities is therefore exact.

The independently written relative-introduction search above supplies a
second exact decision procedure for the displayed examples.
The mathematical arguments above prove the entire parameter family; the
finite certificates validate the explicit examples and their orientations.

## 8. Consequence for the proof frontier

The forest and filled-marked-triangle sufficient conditions cannot simply
be replaced by Cohen–Macaulayness when the marked triangle is unfilled.
The precise missing condition is a colored incidence seed.  Any attempt
to prove the unresolved graph-specific extension step must therefore use
additional graph realizability or neighborhood structure that forces such
a seed; integral acyclicity and vertex-link connectivity alone cannot do
so.

At the same time, Theorem 1 turns a proposed three-root graph base into a
concrete certificate problem.  Construct its incidence graph, test the
three color deletions, and either output an explicit shelling by the
traversal proof or produce the failed seed tests as a global obstruction
within this marked-complex class.
