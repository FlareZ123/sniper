# Safe elimination of every fiber omitting at most three free vertices

Agent 67, 2026-12-04. This supersedes the first-tetrahedron restriction in
the earlier first-tetrahedron approach. It is a proved positive prefix
for the full complementary connected-set clutter, not a proof of full
co-chordality. No input tetrahedron-completion certificate is needed.

## Setup and precise phase order

The matching-root graph has free clique `U`, `|U|=m>=8`, root clique
`Q={q_i:i in I}`, independent terminals `P={p_i:i in I}`, and edges from
`p_i` to `q_i` and its distinct specified nonfacet triple `B_i subset U`.
Write `N=|I|`, `K=G-Q`, and `r=N+m-3`. The clutter `H` consists of the
disconnected induced `r`-sets. The actual candidate has `m=8,N=31,r=36`.

Use the following ordered phases:

1. Delete every circuit with a connected component meeting both `U,Q`,
   using the bridge-core theorem in
   `matching-root-bridge-core-elimination-agent67.md`.
2. Delete one-isolate circuits whose connected `(r-1)`-core is contained
   in `K`. **Do not delete all Q-side one-isolate circuits in this phase.**
3. Delete circuits with a connected dominating K-core and a pure Q-side,
   as proved below.
4. Perform the arbitrary-bad-triple and double-pair cleanups below.

The restriction in phase 2 is necessary for the subsequent four-free-set
fiber lifting. A Q-side component of size `r-1` can occur in a later local
closed neighborhood; removing its one-isolate circuits prematurely would
destroy that neighborhood's current-clutter clique property.

## 1. K-side one-isolate cleanup

Let `C subset K` be connected of size `r-1`. It meets `U` because `P` is
independent. Its antineighborhood avoids `U`, so no component of
`C union antiN(C)` meets both cliques. The earlier bridge phase therefore
removed no circuit contained in this closed neighborhood.

Since `2(r-1)>=|G|`, and the graph is connected, the antineighborhood has
fewer than `r-1` vertices. At equality this follows because some outside
vertex must have a neighbor in `C`. Every `r`-subset of the closed
neighborhood is disconnected, and a different previously processed
connected `(r-1)`-core cannot fit in its outside part. Thus distinct such
K-cores do not interfere. Each remains simplicial and all its one-isolate
circuits can be deleted.

This phase includes both pure cases needed later: the all-terminal set
with one bad terminal isolated, and a pure Q-cut with just one selected
root and a connected K-side of size `r-1`.

## 2. Connected dominating K-cores

Let `C subset K` be connected and dominating in `K`, put `s=r-|C|`, and
let `D subset Q` be the roots anticomplete to `C`. Eliminate all circuits

    C union S,     S subset D, |S|=s>=1,

in increasing order of `s`. The case `s=1` was handled in phase 2.
For `s>=2`, consider a maximal subcircuit `e=C union T` with
`T subset D`, `|T|=s-1`. Every added vertex of `K` attaches to `C`.
It either connects the Q-side, giving a connected noncircuit, or yields
a connected dominating K-core with `s-1` roots, already processed.
Every added root adjacent to `C` connects the two sides. Thus the current
neighbors of `e` are all in `D`.

The ordinary simplicial elimination of the complete `s`-uniform clutter
on `D` now lifts by adjoining `C` to each maximal subcircuit. Its closed
neighborhood is `C union D'`, with two anticomplete sides, each smaller
than `r`. All its `r`-subsets are disconnected and bridge-free. No earlier
K-core one-isolate circuit lies inside because `|C|<=r-2`. No earlier
smaller-Q circuit fits, since at least `s` Q-vertices are needed to reach
size `r`. At equal `s`, a contained earlier circuit must use all of `C`,
so different K-cores cannot interfere; the fixed-core complete-clutter
elimination accounts for the remaining deletions.

The complete uniform clutter has, for example, the standard lexicographic
maximal-subcircuit elimination. When lifting it, circuits which omit part
of `C` have more than `s` roots and have not yet been removed.

Every bridge-free fiber omitting at most two free vertices is removed in
this phase. Every fiber omitting an original facet triple is also removed.
Indeed every retained terminal has a neighbor in the retained free clique,
so the K-side is connected and dominates all of K. If roots are present
they form the separate pure Q-side; if no root is present the set is
connected and was never a circuit.

## 3. Direct elimination for an arbitrary bad triple

Fix any original nonfacet triple `B_h`. For `J subset I`, write

    D_h(J)=(U\B_h) union P_(I\J) union Q_J.

These pure assignment sets all have `r` vertices and are disconnected.
For `h notin J`, terminal `p_h` is isolated. For `h in J`, its missing
terminal leaves a pure Q-side separate from the K-side.

For every NONEMPTY `R subset I\{h}`, take

    e_(h,R)=(U\B_h) union P_(I\(R union {h})) union Q_R.

It has `r-1` vertices. Its only remaining neighbors are `p_h,q_h`:

* Adding a free vertex from `B_h` leaves only two omitted free vertices,
  giving a dominating-core cut already removed (or a connected set).
* Adding another pair partner creates a U--Q bridge and was removed in
  phase 1, or is connected.
* Adding `p_h` and `q_h` gives respectively `D_h(R)` and
  `D_h(R union {h})`.

The closed neighborhood has exactly two components,

    C=(U\B_h) union P_(I\(R union {h})),     size r-1-|R|,
    Q_(R union {h}) union {p_h},             size |R|+2.

Both have size at most `r-2`, because `m>=8` and `R` is nonempty. Every
`r`-subset is originally disconnected and bridge-free. None was removed
by phase 2, whose core would have to contain `r-1` connected K-vertices.
Nor was one removed by phase 3. The only possible pure-Q `r`-subset is
obtained by omitting `p_h`, but its K-core fails to dominate `p_h`:
all three neighbors `B_h` are absent. Omitting `q_h` leaves `p_h`
isolated in the K-part, and other omissions retain `p_h` in the Q-component.

Different `(h,R)` steps cannot interfere. A previously removed pure cut
for another triple has the same number of free vertices; containment
would force its omitted triple to be the same `B_h`. For this fixed
triple, containment of its P-vertices forces `R' superset R`, while
containment of its Q-vertices forces `R' subset R`. Hence `R'=R`.

Thus every `e_(h,R)` is simplicial and deletes the two displayed pure
cuts. The two missing cases, `D_h(empty)` and `D_h({h})`, were already
one-isolate circuits with K-side core. All pure assignment cuts for every
original bad triple are therefore eliminated, independently of any
tetrahedron condition or any ordering among the bad triples.

## 4. Free double-pair/one-hole cleanup

A bridge-free `r`-set with retained free set exactly `U\B_h` has exactly
`N` paired vertices. Any pair selected twice must be bad on that free
set; the only such pair is `h`. Thus either every pair contributes one
vertex (already removed), or pair `h` contributes both and one different
pair `j` contributes neither.

From a double-h/one-hole-j circuit remove `p_h`. The remaining
`(r-1)`-set has just one current neighbor, `p_h`:

* Filling the hole by `p_j` or `q_j` gives one of the removed pure cuts.
* Adding a free vertex from `B_h` gives a dominating-core cut, already
  removed.
* Adding any other pair partner creates a bridge, or a connected set.

It is a free maximal subcircuit and deletes the target circuit. Since
its closed neighborhood is exactly that one circuit, these cleanup
steps do not interfere. This completes the entire bad-triple fiber.

Together with phase 3, EVERY disconnected `r`-set omitting at most three
free vertices has now been deleted by a verified simplicial sequence.

## 5. Scope and next fiber

This is a universal prefix for the matching-root architecture with
`m>=8`; it does not depend on CM or co-chordality of the input triangle
complex. The residual clutter consists of bridge-free disconnected sets
omitting at least four free vertices. For the eight-free-vertex candidate,
the next four-set fiber has at most four bad pairs and admits a separate
complete-uniform local analysis, recorded by the cycle reviewer.

No graph has been accepted or rejected as a full original witness solely
from this prefix. In particular, a valid partial elimination need not
preserve the existence of an alternative successful elimination order,
so getting stuck later in this sequence would not itself be a negative
co-chordality certificate.
