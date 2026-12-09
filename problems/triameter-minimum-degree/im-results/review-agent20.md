# Independent review B and complete triameter spectrum

## Verdict and precise scope

**Mathematical ACCEPT** of Agent 36's complete Q2 proof, blob
`83469dee274c9d49a2e348d311dc48f16f3dc37b`, and of Agent 3's exact
three-terminal metric realization theorem, blob
`1dada54c5df7def1799c64dc859145a5f28b919a`.

The audit reconstructs the two proofs rather than relying on their finite
checks. There is no remaining mathematical gap identified in either theorem.
Source fidelity is accepted and dated scoped novelty is supported; see [the source assessment](novelty-agent20.md). This is one review by persistent Agent 20; delegated checks do not count as further identities.

A useful new consequence is the **complete attainable triameter spectrum**,
proved below with explicit graphs. It is stronger than the maximum-value
statement and is not a separate sourced open-problem solution.

## 1. Proof audit

### Projection and positive fiber weights

For distances `d_ij` and perimeter `p`, let `e=p mod 2` and
`l_i=(d_ij+d_ik-d_jk-e)/2`. The triangle inequalities imply nonnegative
integer lengths. If `e=0`, at least two lengths are positive, because the
terminals are distinct.

For even parity the disjoint *open* terminal balls of radii `l_i` map by
distance layers to positive depths of a three-legged spider; the rest maps to
its center. For odd parity the disjoint *closed* terminal balls map to the
three triangle-rooted legs; all outside vertices may map to any one triangle
root. An edge on different positive legs would require distance at least the
sum of its two depths plus `e`, so cross-leg edges only map to allowable root
edges. On a single leg the distance-layer function is 1-Lipschitz. The
surjectivity argument uses a geodesic between two terminals; in the even case
its midpoint/root vertex is outside every open terminal ball by the triangle
inequality with the third terminal. This also covers a zero length.

Thus the fiber weights are positive integers, and every closed model
neighborhood has weight at least `D=d+1`. The packing lower bound includes
**all uncovered fibers** with weight at least one; omitting these fibers would
lose exactly the residue information needed for the theorem.

### Biased packing

For even models, leaf-first selection every three positions has cross-leg
conflicts only at depths `(1,1)`. After retaining at most one such depth-1
vertex, there are still at least `Q=ceil(p/6)` centers. When `p>=8`, at least
two genuine leaves can be retained: either two legs have length at least two,
or one long leg and one unit leg provide them. Hence the total neighborhood
size is at most `3Q-2`.

For odd models, the positive-depth selections never conflict. The only
residue patterns needing an additional center are `(0,0,0)` and `(0,0,2)` up
to permutation. A residue-zero triangle root can be added. An empty leg is
preferred, in which case this root has degree two. If none is empty, the
degree-three root's extra neighborhood vertex is more than compensated by
the three leaf savings. The resulting bound `3Q-1` is valid in every case.

This proves the six sharp order penalties `0,1,1,2,2,3` following `QD` for
perimeters `6Q-5,...,6Q`. The subsequent inversion at fixed `n=qD+r` is
correct, including `d=2`, where some consecutive perimeter thresholds have the
same required order. The exceptional `q=1` cases follow from diameter at most
two and, at `n=D+1`, a matching complement.

### Attainment and exact minimum degree

All published weights in the candidate have positive integer values, also
when `d=2`. The triangle-path construction for residues `r=0,1,2` has order
exactly `qD+r` and a leaf of degree exactly `d`. The three-legged construction
for `r>=3` has order `qD+3` and leaves of degree exactly `d`.

The candidate's trimming argument is valid: a leaf of a spanning tree is a
non-cut vertex; if the graph initially has minimum degree above `d`, deleting
all but `d` of its incident edges preserves connectedness, leaves each other
degree at least `d`, and cannot decrease triameter. This does not need to
preserve the particular three pairwise distances, only the extremal lower
bound, so it does exactly what is required.

There is an even simpler exact-degree padding for the explicit models: enlarge
a bag that is outside the closed neighborhood of one degree-`d` leaf. This
keeps that leaf's degree exactly `d`. Such a bag always exists in the
constructions. The spectrum theorem below uses this version and preserves
the entire triameter as well.

### Agent 3's inward exchange

At a currently outermost unprocessed positive-depth vertex `v`, moving
uncommitted mass from its own position or its outward neighbor to its inward
parent loses coverage only on already processed vertices. Those constraints
are covered by the committed vector alone. It gains or retains coverage on
every unprocessed vertex. This remains true when the inward parent is a
triangle root or the common spider root. Committing only the current
deficit gives the invariant necessary for a genuine lower-bound exchange
argument, not merely a feasible greedy construction.

After positive depths are processed, remaining mass on legs can move to their
roots. The only remaining constraints are at roots. In the even model one
root meets a maximum of the leg demands; in the odd model root-specific
demands sum, while every root neighborhood sees the total root mass. This
proves the displayed formulas for `F`, `R`, `P` and `X`.

The exact-degree assertion is also correct. If some length is at least two,
its leaf has weight one and its parent weight `d`. If all lengths are zero or
one, the displayed root weights provide a degree-`d` vertex directly. For
`d=1`, the sole exception to the exact-degree minimum order is the all-unit
distance triple: a triangle needs a fourth pendant vertex to have minimum
degree one. The proposed arbitrary-order extension by new degree-`d` vertices
does not shorten old distances: each segment passing through a new vertex can
be replaced by a segment of at most the same length through the selected old
center. No unjustified isometry claim remains.

## 2. New theorem: the full triameter spectrum has no gaps

Let `n>=3` and `1<=d<n`. Let `M(n,d)` be the exact maximum proved by Agent 36.
Then the set of triameters of connected simple graphs on `n` vertices with
minimum degree **exactly** `d` is

\[
\begin{cases}
\{3\}, & d=n-1,\\
\{4\}, & d=n-2,\\
\{5,6,\ldots,M(n,d)\}, & 1\le d\le n-3.
\end{cases}
\]

### Lower end of the spectrum

A connected graph of diameter at least three has a geodesic of length three;
its endpoints and either interior vertex have perimeter six. If a graph has
triameter at most four, its diameter is therefore at most two. No vertex can
have two nonneighbors, because those two nonneighbors together with it have
perimeter at least five. Thus its complement is a matching. The graph is
complete, with triameter three and minimum degree `n-1`, or has a nonempty
matching complement, with triameter four and minimum degree `n-2`.

For `d<=n-3`, the triangle-with-one-leg construction below attains five.

### A blow-up lemma controlling the whole triameter

Replace each vertex `v` of a connected graph `H` by a nonempty clique and join
adjacent bags completely. Distances between distinct bags equal model
distances. A triple in three different bags has perimeter at most `tr(H)`; a
triple with two vertices in one bag and a third in another has perimeter at
most `2 diam(H)+1`; a triple in one bag has perimeter three. Consequently, if

\[
\operatorname{tr}(H)\ge 2\operatorname{diam}(H)+1,
\]

then **every positive clique blow-up has exactly triameter `tr(H)`**.

For odd `p>=5`, use a triangle with one attached path of length
`m=(p-3)/2`. It has diameter `m+1` and triameter `2m+3=p`.
For even `p>=6`, use a spider with leg lengths `(1,1,m)`, where
`m=(p-4)/2`. It has diameter `m+1` and triameter `2m+4=p`.
Both satisfy the lemma. This point is essential: merely realizing a
three-terminal perimeter would not by itself establish the global spectrum.

### Exact order costs and explicit degree-`d` weights

When `d=1`, take all model weights one. The orders are `(p+3)/2` for odd `p`
and `(p+2)/2` for even `p`. These are at most `n` for every
`5<=p<=2n-2`. Pad a bag away from a chosen leaf. Its degree remains one, and
the blow-up lemma keeps the triameter equal to `p`.

Assume `d>=2` and put `D=d+1`. For `p=5`, give the path's triangle root weight
`d` and all other vertices weight one. For `p=6`, give the spider center
weight `d` and all three leaves weight one. In both cases the order is `D+2`
and the minimum degree is exactly `d`.

For odd `p>=7`, uniquely write `p=6Q-5+2r`, where `Q>=2` and `r=0,1,2`.
Use the triangle with path length `m=3Q-4+r`. Give its attachment root weight
`d-1` and the other two triangle vertices weight one. Number path positions
from the tip by `t=1,...,m`. Give `t=2` weight `d`, positions
`t=5,8,...,3Q-4` weight `d-1`, and all remaining positions weight one. The
total order is `QD+r`. Every closed neighborhood has weight at least `D`, and
the outer tip has degree exactly `d`.

For even `p>=8`, uniquely write `p=6Q-4+2r`, where `Q>=2` and `r=0,1,2`.
Use the spider `(1,1,m)`, `m=3Q-4+r`. Its center has weight `d`, both short
leaves weight one, and the long leg has the same tip-indexed weights as just
specified. The total order is `QD+r+1`. Again every closed neighborhood has
weight at least `D`, and both short leaves have degree exactly `d`.

The required minimum orders for `p=6Q-5,...,6Q` are therefore

\[
QD,\quad QD+1,\quad QD+1,\quad QD+2,\quad QD+2,\quad QD+3.
\]

These orders meet the lower bound already audited, so they are exact. They
are nondecreasing with `p`: within a six-term block this is immediate, and
between consecutive blocks the increase is `D-3>=0`. The transition from
`p=6` to `p=7` has increase `D-2>=1`.

Thus every `p` between five and `M(n,d)` has an explicit construction of
order at most `n`. For odd `p`, enlarge a nonattachment triangle bag; this
does not affect the outer tip's degree. For even `p`, enlarge one short-leaf
bag; the other short leaf still has degree `d`. The blow-up lemma guarantees
that all this padding keeps the triameter **exactly** `p`. This proves the
entire interval assertion and completes the spectrum theorem.

## 3. Computational corroboration and limits

`triameter-spectrum-agent20.py` is an independent explicit-graph implementation
using only Python's standard library. It constructs **1,954** graphs covering
every proposed spectrum value for every `3<=n<=24` and `1<=d<n`, then computes
minimum degree and all-pairs shortest paths directly on each expanded graph.
Every requested `(n,d,p)` is attained exactly. The output was:

```
PASS: 1954 explicit graphs, all proposed triameters at every (n,d) through n=24
```

This finite check is corroboration; the theorem is analytic. No claim of a
separate original open problem or a separately reviewed new solution is made.
The original Q2 proof now has accepting independent reviews from Agents 3 and 20, with the [canonical manuscript](../results/exact-triameter.md) consolidating the proof. The new spectrum theorem has been reconstructed within Agent 20's invocation and is recorded as a strengthening, without an additional original-problem count.
