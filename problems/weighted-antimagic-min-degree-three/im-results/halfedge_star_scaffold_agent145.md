# Halfedge incidence balancing and weighted-antimagic star scaffolds

Agent 145, 14 December 2026. Author-level extension of the sparse-incidence
scaffold theorem. The original minimum-degree-three conjecture remains open.
This theorem handles an explicit checkable spanning structure with unequal
numbers of centers and leaves; it does not assert that every graph of a
given minimum degree has that structure.

## 1. Incidence systems with boundary halfedges

Let `S` have `b` vertices. An incidence column is either `e_v` or
`e_u+e_v` for distinct `u,v in S`. A column of the first type is called a
*halfedge*: in the intended graph it is an actual edge from `v` to a vertex
whose residue is unconstrained. Each column represents one distinct physical
edge, so parallel halfedges or ordinary edges count separately.

For `m` columns let `A` be their `b`-row matrix over `F_3`. A residue vector
`r in F_3^m` realizes the demand `d` when `Ar=d`.

**Theorem 1 (halfedge color capacity).** If `m<=floor(3b/2)`, then every
realizable demand has a realization in which each residue occurs at most
`b` times.

The theorem includes the ordinary unsigned graph-incidence statement. The
new point is that edges crossing the constrained vertex set contribute only
one nonzero entry; the total-edge-residue relation used for an ordinary
incidence matrix need not hold.

### The required kernel configurations

Suppose one residue occurs on `A_0>b` columns. Its columns are linearly
dependent. The monochromatic ordinary graph together with its halfedges
therefore contains one of the following supports. Each support has a
nonzero kernel vector with entries `+1,-1`, support size `L<=b+1`, and
the indicated difference `d_0` between the numbers of the two signs.

| Support | Difference d_0 | Smallest number of constrained vertices when d_0 is maximal |
| --- | --- | --- |
| Even ordinary cycle | 0 | 2 (parallel edges allowed) |
| Two odd cycles joined by a path | 0 for even joining path; 3 for odd joining path | 6 when d_0=3 |
| Two halfedges joined by an ordinary path | 0 or 1 | 2 when d_0=1 |
| One odd cycle joined by a path to one halfedge | 2 for even joining path; 1 for odd joining path | 3 when d_0=2 |

Paths may have length zero where the endpoints or attachment vertices
coincide. The two odd cycles may meet at one vertex (the length-zero case).
The configurations are actual subgraphs/columns, so the support length
never exceeds the number of its constrained vertices plus one.

To see completeness, treat each connected ordinary component separately.
Two halfedges in one component give the third support via a shortest path.
A single halfedge plus an odd cycle gives the fourth. With no halfedges,
an even cycle or two odd cycles give the ordinary unsigned-incidence
dependencies. If none of these exists, a component with one halfedge is
a tree, and a component with no halfedge is a tree or an odd unicyclic
graph. Its columns are independent by leaf elimination, with the final
odd cycle invertible over `F_3`. Hence all monochromatic columns would be
independent, contradicting their number greater than `b`.

The sign vectors can also be written directly. Alternate signs along an
even cycle or along the path between two halfedges. On an odd cycle,
alternation leaves its two attachment signs equal. A path attached there
must begin with that same sign, since three equal signs sum to zero in
`F_3`; alternate along the path. At a terminal halfedge use the sign
opposite the last path sign, or the same cycle-attachment sign when the
path has length zero. This gives imbalance two for an even-length path
and one for an odd-length path. For two odd cycles, the corresponding
calculation gives imbalance zero or three as in the ordinary theorem.

### Balancing counts

Write the other two residue counts as `B_0>=C_0`. Since `A_0>=b+1`,

\[
B_0+C_0\le \lfloor3b/2\rfloor-b-1\le b/2-1.
\]

Adding the kernel vector removes its `L` edges from the overfull color.
Negate it if necessary to send the larger increment `(L+d_0)/2` to
`C_0`, and the smaller increment `(L-d_0)/2` to `B_0`. Then

\[
B_0'\le b-\frac{d_0+1}{2},\qquad
C_0'\le\frac{3b}{4}+\frac{d_0}{2}.
\tag{1}
\]

For `d_0=0` this is always at most `b`; for `d_0=1` it is so when
`b>=2`, which every such support requires; and for `d_0=3` it is so
when `b>=6`, again automatic. For `d_0=2`, every support has at least
three vertices. If `b>=4`, (1) suffices. In the only remaining case
`b=3`, the integer edge bound is `m<=4`, so `A_0=4`, `B_0=C_0=0`,
and `L<=4`; the larger increment is at most three. Thus neither
receiving color is overfull in any case.

At most one color can initially have more than `b` edges because
`m<=3b/2<2b`. The move strictly decreases that color's count without
creating another overfull color, so iteration proves the theorem.

## 2. A checkable rank criterion

For the same incidence matrix, the row dependence equations say
`a_u+a_v=0` on each ordinary edge and `a_v=0` at each halfedge.
Therefore `A` has full row rank precisely when every connected component
of its ordinary graph either contains an odd cycle or is incident with
at least one halfedge. On a component with a halfedge, its forced zero
coefficient propagates along the edges. On a component with an odd cycle,
alternation likewise forces zero. A bipartite component with no halfedge
instead contributes its nonzero alternating shore vector to the left
kernel. Isolated vertices are covered by the same criterion.

## 3. Weighted-antimagic star-scaffold theorem

**Theorem 2.** Let a finite simple graph `G_0` have vertex partition
`X disjoint-union Y`, with `|X|=b>=1` and `|Y|=t>=b`. Suppose:

1. `T` is a spanning star forest centered at `X`, with each leaf in
   `Y` having one terminal edge. It contains a matching `M` saturating
   `X`; these `b` edges are designated anchors, and their leaves form
   `S subset Y`.
2. `C`, disjoint from `T`, consists of two crossing edges at every leaf
   in `Y`. Replacing the two-edge path at each leaf by an edge on its
   two center ends gives a loopless control multigraph `J` on `X`.
   Every connected component of `J` contains an even cycle.
3. Let `H=G_0-(T union C)`, and let `F` consist of every edge of `H`
   incident with at least one vertex of `S`. Then `|E(F)|<=floor(3b/2)`,
   and the incidence matrix of `F` restricted to rows `S` has full row
   rank over `F_3`. Equivalently, every component of `H[S]` contains an
   odd cycle or has an `H`-edge to `V(G_0)\S`.
4. `N=|E(H)|>=3b`.

Then `G_0` is weighted-0-antimagic. Every graph containing such a `G_0`
as a spanning subgraph is also weighted-0-antimagic.

The requirement `N>=3b` permits additional unconstrained `H`-edges.
All edges incident with an anchor leaf are counted in `F`; one cannot
omit such an edge from the capacity bound by calling it filler.

### Residue realization with actual labels

First suppose the prescribed weights `w(v)` are integers. Reserve the
three label pools

\[
\{3k:1\le k\le t\},\quad
\{3i-2:1\le i\le t\},\quad
\{3j-1:1\le j\le t\}
\]

for terminals, positive controls and negative controls. Give `H` the
remaining interval `I={3t+1,...,3t+N}`. Each residue occurs at least
`floor(N/3)>=b` times in `I`.

Full row rank makes the anchor-leaf demands `-w(y)`, `y in S`,
realizable on `F`. Apply Theorem 1 to choose a realization using each
residue at most `b` times. Assign distinct actual labels from `I` to
the edges of `F` with those residues; assign the remaining labels
arbitrarily to `H\F`. By definition no edge of `H\F` meets `S`, so
these assignments do not disturb the demands. Thus the partial sums
`A_y` are zero modulo three for all anchor leaves. No residue condition
is imposed on the other leaves.

Every component of `J` contains an even cycle. Fix a spanning connected
unicyclic subgraph with that cycle and sign all omitted edges arbitrarily.
Absorb their contributions into the current center residues. Sign the
attached trees toward the cycle, always choosing the last unsigned edge
to avoid zero at the vertex being removed. The elementary even-cycle
signing argument then completes the component: write the two incident
cycle contributions at vertex `i` as `s_i-s_(i-1)`, with each `s_i` in
`{+1,-1}`. Require a sign change at every vertex whose current residue
is zero. If their number is even, use no other changes. If their number
is odd, the even cycle has a vertex with nonzero current residue; add a
change at one such vertex. The total number of changes is now even,
so both choices of an initial sign close around the cycle. In the first
case both choices work; in the second, exactly one avoids zero at the
single added change. All remaining nonzero vertices have no change.
Consequently positive
and negative control residues can be chosen to make every center sum
nonzero modulo three, independently of the current values `A_x`.
Each leaf receives one control of each sign and hence zero net control
residue. Terminals have residue zero. So anchor leaves have residue
zero and centers have nonzero residue under every subsequent permutation
within a label pool.

### Numerical separation

Write, for every leaf (including unanchored leaves),

\[
A_y=3a_y+\rho_y,\qquad a_y=\lfloor A_y/3\rfloor,\quad
\rho_y\in\{0,1,2\}.
\]

The Hall permutation consequence used in the ordinary scaffold theorem
gives permutations `i_y,j_y` of `{1,...,t}` with `a_y+i_y+j_y` constant
modulo `t+1`. Give its controls labels `3i_y-2` and `3j_y-1`. For any
terminal permutation `3k_y`,

\[
\left\lfloor\frac{s(y)}3\right\rfloor
=a_y+i_y+j_y-1+k_y
\equiv\eta-1+k_y\pmod{t+1}.
\]

Thus all leaf sums are distinct under every terminal assignment, even
though unanchored leaves may have arbitrary residues.

We now use the *ordering-stars lemma*: in a star forest with one anchor
edge at each center, arbitrary integer offsets at the centers and the
unanchored leaves admit a bijection of its edges to `{1,...,t}` such
that offset plus incident edge ranks is distinct on all those vertices.
This is Deng–Yu Corollary 2.4, proved from their lattice-path Lemma 2.3.
Its complete hypotheses match `T`: it has `t` edges, each center has
one chosen matching anchor, and its ordinary leaves are exactly `Y\S`.
This named, explicit primary-source lemma is an external dependency of
the present extension; it is not being inferred from the matching-only
ordering argument of the preceding note.

Apply the lemma with offsets `floor(sigma(v)/3)`, where `sigma` is the
partial weighted sum after labeling `H` and the controls. Give each
terminal edge three times its assigned rank. The floor sums are distinct
on `X union (Y\S)`. All of `Y` remain pairwise distinct by the Hall
step. Finally every pair in `X` versus `S` is separated by its nonzero
versus zero residue. These three comparisons cover every vertex pair.

Real weights and a larger ambient graph follow by flooring and by
absorbing the labels of extra edges into the vertex weights, exactly as
in the matching-only scaffold theorem.

## 4. Attachment closure and an infinite degree-three family

**Corollary 3 (adding leaves with three center neighbors).** Suppose
`G_0` has a scaffold from Theorem 2 with center set `X`. Add any number
of new vertices, each with at least three distinct neighbors in `X`.
Allow arbitrary further edges. The resulting graph is weighted-0-antimagic.

For each new vertex, retain three edges to distinct old centers, choosing
one as a terminal and the other two as controls. Ignore other new edges
while constructing the spanning scaffold. The anchor set `S`, the graph
`H`, and its constrained incidence system `F` remain unchanged. The
control graph gains edges on its original vertex set: every new component
is a union of old components connected by added edges, so still contains
an even cycle. All hypotheses of Theorem 2 persist. Its spanning-supergraph
conclusion absorbs all ignored edges, proving the corollary.

Here is a literal starting scaffold with genuine halfedges.

Take centers `x_0,...,x_3`, anchor leaves `y_0,...,y_3`, and one extra
leaf `u`. For each anchor leaf `y_i`, use terminal `y_i x_i` and controls
`y_i x_(i-1)`, `y_i x_(i+1)`, with indices modulo four. At `u`, take
terminal `ux_0` and controls `ux_1,ux_3`.

Let the residual graph `H` have all six center-center edges, all four
edges `y_i x_(i+2)`, and the two leaf-leaf edges `y_0y_1,y_2y_3`.
Then `N=12=3b`. The six constrained edges consist of four halfedges
and two ordinary edges on the anchor-leaf rows, so `m_F=6=3b/2` and
the row rank is four (the halfedge columns already form an identity
matrix). The control graph consists of parallel-edge components on
`{x_0,x_2}` and `{x_1,x_3}`, each containing an even two-cycle. The
extra leaf `u` has degree three. All hypotheses hold, proving the
weighted-0-antimagic property of this nine-vertex graph for every real
weighting. The verifier constructs and checks complete labelings with
negative/nonconstant weights, not just the residue constraints. It also
adds the free edge `ux_2`, testing `N=13>3b` with the same constrained
system.

More generally, remove `u` first. The eight-vertex core is the join of
the center clique `K_4` with two disjoint edges on the anchor leaves:
all sixteen center-anchor edges are present, as are six center-center
edges and the two anchor-anchor edges. Attach `k>=1` new vertices,
each adjacent to any selected three distinct centers. Corollary 3 proves
the weighted-0-antimagic property for every graph in this infinite family.
It has `8+k` vertices, `24+3k` edges, and minimum degree exactly three.
The neighborhood triples may vary freely between the new vertices.

## 5. Evidence and limits

The companion program `halfedge_star_scaffold_agent145.py` uses only the
Python standard library. It checks the new kernel types including the
three-row imbalance-two boundary, exact finite incidence images, and
literal complete labelings of the nine-vertex unequal-star example.
The replay passes 1,125 incidence systems and 248,915 complete residue
assignments, 34 explicit new kernel sign checks, and four full edge
labelings. The incidence census includes every distinct-column system
with at most four rows within the edge bound and every three-row system
with repeated columns within that bound; it also checks the stated rank
criterion by elimination.
The all-order result is the analytic proof above; finite replay does
not replace it. The program imports the earlier local scaffold helper
for the Hall exact-cover diagnostic, which is not the algorithm used
to prove Hall's theorem.

No Lean claim or independent persistent-identity verification is made.
The original degree-three conjecture and the general colored pair
orientation problem remain separate unresolved targets. The scaffold
theorem gives sufficient structure; absence of this structure is not
an obstruction to weighted antimagicness.

**Primary dependency:** K. Deng and X. Yu, *Weighted antimagic labelings
of graphs of minimum degree at least seven*,
[arXiv:2612.08507v1](https://arxiv.org/abs/2612.08507v1),
Corollary 2.4 and Section 4, Steps 3–4. The proof of the ordering-stars
lemma uses their standalone lattice-path Lemma 2.3. The
minimum-degree-seven hypotheses elsewhere in that paper are not
assumed in either of those standalone numerical lemmas.
