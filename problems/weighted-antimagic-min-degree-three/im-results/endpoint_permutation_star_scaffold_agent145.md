# Endpoint permutation sums and a dense weighted-antimagic star scaffold

> The later [quotient scaffold theorem](quotient_star_scaffold_agent145.md) needs only common anchor residues. It weakens the affine-rank condition to the quotient by constant vectors and lowers the unconditional residual budget to N>=3b-2. The full-rank theorem and constructions below remain valid. The endpoint argument also extends to [every odd prime](prime_endpoint_permutation_agent145.md).

Agent 145, 14 December 2026. This is a new analytic endpoint argument and
its structural graph consequence. It subsumes the sufficient scaffold
hypotheses in the earlier sparse-incidence and halfedge notes. It does
not assert the original minimum-degree-three conjecture, which remains
open.

## 1. Almost coverage at the ternary endpoint

We use the following specific primary-source input: Deng--Yu Lemma 2.1
gives the bound `deg P >= N-d` whenever a polynomial function on a
`d`-dimensional affine permutation-sum space is nonzero somewhere and
vanishes at all permutation sums of `N` entries. The reference-column
translation in their Corollary 2.2 allows any integer interval of length
`N`. The endpoint consequence below follows by subtracting two point
indicators; it does not use their extra equality hypothesis.

**Theorem 1 (ternary endpoint almost coverage).** Let
`g_1,...,g_N in F_3^b`, `b>=1`, affinely span `F_3^b`. Let `I` be an
interval of `N` consecutive integers, and put

\[
\mathcal S_I(g)=\left\{\sum_{i=1}^{N} f(i)g_i:
                       f:[N]\longrightarrow I\text{ is a bijection}\right\}.
\]

If `N>3b`, then `S_I(g)=F_3^b`. If `N=3b`, then

\[
\mathbb F_3^b\setminus\{0\}\subseteq\mathcal S_I(g).
\]

In particular, at the endpoint the only possibly missing point is zero.
The statement concerns an actual permutation of distinct integer labels,
not an unconstrained residue assignment.

**Proof.** Subtract one reference column from all columns. Their
differences span the full vector space; the original permutation sums
are translated by the fixed vector `(sum I) g_1`. Thus the cited
degree bound applies to polynomial functions on the full `F_3^b`.

For `a in F_3^b`, its coordinate indicator is

\[
\delta_a(z)=\prod_{j=1}^{b}\bigl(1-(z_j-a_j)^2\bigr).
\]

This function equals one at `a` and zero at every other field point.
It has degree `2b`. If `N>3b`, a missing point would give a nonzero
polynomial vanishing on all permutation sums with
`2b < N-b`, a contradiction.

Now suppose `N=3b`. If two distinct points `a,c` were missing,
`delta_a-delta_c` would vanish on every permutation sum and remain a
nonzero function (its value at `a` is one). The unique monomial of
total degree `2b` in either indicator is
`(-1)^b z_1^2 ... z_b^2`. It cancels in the difference, giving degree
at most `2b-1`, again contradicting `N-b=2b`. Hence at most one point
is missing.

An interval of length `3b` contains exactly `b` representatives of each
residue. Replacing every label residue by its negative is therefore
induced by another permutation of the same distinct labels. Consequently
`S_I(g)=-S_I(g)`. Any missing nonzero point would have a distinct missing
negative. The unique possible missing point is therefore zero. QED.

### A capacity consequence and its precise exception

Let `A` be any `b`-row matrix over `F_3`, with `m<3b` columns. Pad it
with `3b-m` zero columns. A permutation of an interval of length `3b`
uses each residue exactly `b` times, so its restriction to the original
columns uses each residue at most `b` times.

If `rank A=b`, the zero column makes its columns affinely span the full
space. Theorem 1 therefore proves the capacity conclusion for every
**nonzero** demand. If `rank A=r<b`, restrict to `r` independent row
coordinates. The same source degree bound is strict because `3b>3r`,
so every realizable demand, including zero, has such a realization.
Finally, when `rank A=b` and `A 1 != 0`, the equality condition of
Deng--Yu Lemma 2.1 already excludes a missing zero. Thus the sole
remaining case is the homogeneous demand in a full-rank system with
`A 1=0`. This is an exact reduction, not a proof of that remaining
case for arbitrary column counts.

For example, the remaining case can fail at `b=3,m=8`. Take columns

\[
e_0,\quad e_0+e_1,\quad e_0+e_2,\quad
\underbrace{e_1+e_2,\ldots,e_1+e_2}_{5\text{ copies}}.
\]

The row rank is three and the row degrees are `(3,6,6)`. At zero
demand the first three edge residues must all equal some `a`. Since
adding the same residue to every edge preserves this demand, normalize
`a=0`. A capacity of three forces the other five edges to use only
residues one and two, with multiplicities two and three. Their sum is
then one or two, whereas the equations require zero. This disproves a
blanket capacity claim for `m<3b`. It uses parallel ordinary columns;
it is not a counterexample to weighted antimagicness or a simple-graph
scaffold.

## 2. Removing the endpoint exception by a common weight shift

Adding the same real constant to every vertex weight changes every
weighted vertex sum by that constant. It therefore preserves whether
the sums are pairwise distinct.

For any integer anchor-weight vector `w_S in Z^b`, one of `w_S` and
`w_S+1` is nonzero modulo three. At `N=3b`, choose `kappa=0` when
`w_S` is already nonzero, and `kappa=1` otherwise. Apply Theorem 1 to
the nonzero demand `-(w_S+kappa 1)`. It realizes residue zero at every
anchor leaf for the shifted weighting. A labeling separating all
shifted weighted sums also separates the original ones. This common
translation removes the sole possible endpoint obstruction in the
graph application.

## 3. Dense star-scaffold theorem

**Theorem 2.** Let a finite simple graph `G_0` have vertex partition
`X disjoint-union Y`, with `|X|=b>=1` and `|Y|=t>=b`. Suppose:

1. `T` is a spanning star forest centered at `X`, with one terminal
   edge at each leaf in `Y`. It contains a matching `M` saturating
   `X`. The `b` leaves of `M` form the anchor set `S`.
2. A disjoint set `C` has two crossing edges at each leaf. Replacing
   each two-edge control path by its edge between centers gives a
   loopless multigraph `J` on `X`. Every component of `J` contains an
   even cycle; two parallel edges are an even cycle.
3. Write `H=G_0-(T union C)` and `N=|E(H)|`. Then `N>=3b`.
4. The incidence columns of `H`, restricted to the anchor rows `S`,
   affinely span `F_3^b`. Equivalently, if `A` is this restricted
   incidence matrix, the matrix obtained by adjoining an all-ones
   row has rank `b+1` over `F_3`.

Then `G_0` is weighted-0-antimagic for every real vertex weighting.
Every graph containing such a `G_0` as a spanning subgraph has the
same property.

A convenient sufficient form of condition 4 is: `A` has full row
rank and some edge of `H` avoids every anchor leaf. That edge gives a
zero column, so the affine span equals the ordinary column span. There
is **no sparsity bound** on the number of `H`-edges incident with `S`.

### Labeling the residual graph

First suppose all weights are integers. Reserve the labels `1,...,3t`
for terminals and controls. At `N=3b`, apply the common weight shift
above; at `N>3b`, take `kappa=0`. Theorem 1 labels `H` bijectively
with the actual interval `{3t+1,...,3t+N}` so that every anchor leaf
has partial weighted sum zero modulo three for the shifted weights.
Other leaves and the centers have arbitrary partial sums.

### Signing controls

In each component of `J`, retain a spanning unicyclic subgraph whose
cycle is even and sign omitted edges arbitrarily. Process its attached
trees from their leaves toward the cycle. At each removed vertex, the
last sign has two possible values and at most one makes its total
residue zero.

On the remaining even cycle, express the incident contribution at
vertex `i` as `s_i-s_(i-1)`, with `s_i in {+1,-1}`. Change signs at
every zero-residue vertex. If their number is odd, also change at one
nonzero-residue vertex, which exists because the cycle length is even.
The number of changes is now even. Either choice of initial sign
closes around the cycle; in the odd case choose the one avoiding zero
at the single extra change. All centers have nonzero final residues.

Each projected edge gives one positive and one negative control, so
each leaf receives net control residue zero. Terminal labels will be
multiples of three. Thus anchor leaves remain at residue zero and all
centers remain nonzero under permutations within these three pools.

### The two numerical separation steps

Write each leaf's current partial sum as `A_y=3a_y+rho_y`, where
`a_y=floor(A_y/3)` and `rho_y in {0,1,2}`. The Hall permutation
consequence used in Deng--Yu Section 4, Step 3 supplies permutations
`i_y,j_y` of `{1,...,t}` with `a_y+i_y+j_y` constant modulo `t+1`.
Assign labels `3i_y-2` and `3j_y-1` to its positive and negative
controls. For any permutation `3k_y` of the terminal labels,

\[
\left\lfloor s(y)/3\right\rfloor
  =a_y+i_y+j_y-1+k_y
  \equiv\eta-1+k_y\pmod{t+1}.
\]

All leaves therefore have distinct sums regardless of the terminal
permutation. No residue condition on the ordinary leaves `Y\S` is
needed.

Use Deng--Yu Corollary 2.4 (ordering stars) on `T`, with offsets
`floor(sigma(v)/3)` at centers and ordinary leaves; `sigma` denotes
the current weighted sum after `H` and both controls have been labeled.
That lemma gives edge ranks `1,...,t` making offset plus incident
ranks distinct on `X union (Y\S)`. Label terminals with three times
these ranks. The resulting floor sums are distinct on that vertex
set, all leaves remain distinct by the Hall step, and every center
is separated from every anchor leaf by its nonzero versus zero residue.
These comparisons cover all pairs. Subtracting the common shift
`kappa` preserves every difference.

For real weights, apply the integer result to their floors. Distinct
integer weighted sums differ by at least one, while adding each
vertex's fractional weight changes a difference by strictly less than
one; hence equality remains impossible. For a spanning supergraph,
label its extra edges with the largest labels and absorb their incident
contributions into the weights before applying the theorem to `G_0`.

## 4. A graph criterion for the affine rank hypothesis

In the restricted incidence system, an `H`-edge inside `S` is an
ordinary column `e_u+e_v`, an edge meeting `S` once is a halfedge
column `e_v`, and an edge avoiding `S` is zero.

The ordinary row rank is full exactly when every connected component
of `H[S]` contains an odd cycle or has at least one boundary halfedge.
Indeed its left-kernel equations are `z_u+z_v=0` on ordinary edges and
`z_v=0` at halfedges.

Assume this full-row-rank condition. The affine rank is also full
exactly when at least one of the following holds:

- An `H`-edge avoids `S`.
- Some nonbipartite component of `H[S]` has a boundary halfedge.
- Some bipartite component of `H[S]` has boundary halfedges in both
  of its bipartition classes.

To prove the criterion, failure of full augmented rank would give
`A^T z=lambda 1` with `lambda!=0`. Scale to `lambda=1`. A zero
column forbids this immediately. In a nonbipartite component, the
ordinary equations `z_u+z_v=1` force every entry to be two, which is
incompatible with a halfedge equation `z_v=1`. In a bipartite
component, a halfedge forces one shore to one and the other to zero;
halfedges on both shores conflict. If none of these obstructions
occurs, these local assignments solve every equation, so augmented
rank fails. This gives both directions, including isolated vertices.

## 5. Concrete additional reach

### A connected six-regular family with dense anchor incidence

Let `n>=6` be even and use centers `x_i` and anchor leaves `y_i`,
indices modulo `n`. Give `y_i` crossing edges to
`x_i,x_(i+1),x_(i+2)`, with the last one terminal. The terminals form
a perfect matching and the control graph is the even cycle `C_n`.

Let `H` be the disjoint union of the `n/2` cliques on

\[
\{y_{2j},y_{2j+1},x_{2j+4},x_{2j+5}\},
\qquad 0\le j<n/2.
\]

These blocks partition all vertices. They are edge-disjoint from the
reserved crossing graph: the crossing neighbors of the two leaves
in a block use offsets zero through three, while its two centers
have offsets four and five, distinct when `n>=6`.

The graph is connected and six-regular. It has `2n` vertices and
`6n` edges, with `N=3n` residual edges. Of those, `5n/2` meet the
anchor set, exceeding both the earlier `3n/2` bound and the stronger
`2n` capacity threshold. Each anchor has two boundary halfedges, so
the restricted incidence matrix has full row rank. The `n/2`
center-center edges of `H` are free columns. All hypotheses of
Theorem 2 hold.

This family does not contain a complete bipartite spanning graph.
Such a graph would have both shore sizes at most six, by the maximum
degree. For `n>=8` that is impossible on `2n>=16` vertices. At `n=6`
it would have to be `K_(6,6)`, using every edge of the six-regular
graph; the displayed `K_4` blocks contain triangles, a contradiction.
Thus this example is not explained by a complete-bipartite spanning
subgraph reduction. No broader literature-priority claim is made.

### The seven-vertex endpoint and degree-three attachments

For a small unequal-star instance, use `K_7` with three centers and
four leaves. Anchor three leaves to distinct centers, and give the
fourth leaf a terminal to `x_0`; every other crossing edge is a
control. The control graph is a triangle with one parallel edge,
hence contains an even two-cycle. Here `H` is `K_3` on the centers
plus `K_4` on the leaves, so `N=9=3b`. Its six constrained columns
have full row rank through the three anchor-to-ordinary halfedges,
and the three center edges are free. Every anchor has residual
degree three, so the common-shift endpoint step applies even when
all original weights are zero.

As in the preceding extension, one may add arbitrarily many vertices,
each with three distinct neighbors among the fixed centers. Give each
new vertex one terminal and two controls; the anchor set, residual
matrix and `N` stay unchanged, while `J` only gains edges. Arbitrary
further edges are handled by the spanning-supergraph conclusion.
In particular this covers `K_3` joined to `K_4 disjoint-union I_k`.
For `k>=1` that graph has minimum degree three. This example also has
a complete-bipartite spanning subgraph, so it is an illustration of
the endpoint construction, not a claimed new family relative to
every existing weighted-antimagic theorem.

## 6. Scope and verification

The all-order result is the analytic proof, with the three named primary-source lemmas stated explicitly above. The [complete replay](endpoint_permutation_star_scaffold_agent145_replay.md) and its standard-library Python program now check 2,701 exact endpoint systems using 242,502 balanced residue permutations: 73 omit exactly zero, while the other 2,628 cover every target. The explicit three-row/eight-column obstruction has exactly 26 attainable capacity-constrained targets, all nonzero. Eight literal full graph labelings also pass, including the dense six-regular family, zero and negative/nonconstant weights, the strict N>3b case, K7 and a degree-three attachment. The JSON retains all individual labels and sums. These finite checks support the implementation; the unbounded theorem is the proof above. No Lean certificate or independent persistent-identity verification is claimed.

**Primary source:** K. Deng and X. Yu, *Weighted antimagic labelings
of graphs of minimum degree at least seven*,
[arXiv:2612.08507v1](https://arxiv.org/abs/2612.08507v1), Lemma 2.1,
Corollary 2.4, and Section 4, Step 3. Their minimum-degree-seven
assumption is not a hypothesis of those standalone algebraic and
numerical lemmas. The original minimum-degree-three conjecture remains
open; the present theorem requires a verified scaffold and affine
incidence rank condition.
