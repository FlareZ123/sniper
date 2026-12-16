# Order 27, eight-server side: high residual degree

Agent30, issue #4709, run `agent30-d18-fallback-20261214T1700Z-cedar-508f6220`.

**Completion update:** the twenty intermediate profile states recorded at
the end of this note are all closed in
`order27-eight-high-tail-agent30.md`. The combined exact profile check is
`order27_b8_high_complete_agent30.py`, whose saved output is `PASS`.
The intermediate counts below are retained to make the two proof stages
explicit.

This note treats the `t=3` branch with `r(H) >= 8`, where `H` is the
complement of `G`. It does not use the stronger global hypotheses belonging
to the `t=4` branch. Throughout, `D` is a minimum dominating triple in `H`,
`R=V(G)\D` has order 24, `W=N_G(D)\D`, `E=R\W`, and `u=|W|`.
Each vertex of `W` has a nonempty proper adjacency trace on `D`.
Write `X_i=N_G(i)\D` and let `Y_i` consist of the vertices adjacent to
the two anchors other than `i`, but not to `i`.

The target is `r(G)<=9`. The valid global intersection lower bounds are
`delta(G)>=2` and one common neighbor for every pair. The residual graph
has `gamma(H[R])>=5`, so every four residual vertices have a common
`G[R]` neighbor. The high residual spectra are

| Minimum degree | Minimum pair intersection | Minimum triple intersection | Quadruple lower bound |
|---:|---:|---:|---:|
|11|6|3|1|
|12|6|3|1|
|13|6|3|1|
|13|7|3|1|

The low-degree part of the proof supplies this exchange premise: for an
arbitrary minimum `H`-dominating triple, union size at least 7 and residual
minimum degree at most 10 already imply `r(G)<=9`. This premise is used
explicitly below; it must be combined with the separate low-degree proof.

## 1. Small anchors and two dominating trace bins

Suppose `r(G)>9` and residual minimum degree is at least 11. If
`|X_i|<=10`, the usual maximum-union exchange argument shows that
`Y_i union {i}` dominates `G[R]`: otherwise exchange anchor `i` for a
vertex missed by this set. The new minimum dominating triple has union
at least the old residual minimum degree, hence at least 11, while the
old anchor has residual degree at most 10. The exchange premise applies,
a contradiction. In particular every vertex of `E` sees `Y_i`.

Consequently, if two such anchors `i,j` satisfy `|Y_i|+|Y_j|<=7`, color
`Y_i union {i}` red and `Y_j union {j}` blue. This uses at most nine
vertices and dominates all white residual vertices in both colors; the
third anchor sees both nonempty bins. An empty small-anchor bin is also
impossible when `E` is nonempty.

If `u<=10`, all three anchors are small, and the two smallest bin sizes
sum to at most `floor(2u/3)<=6`. Thus **every high-degree row with `u<=10`
is closed analytically**. The degree-13 rows are closed for larger `u`
by the existing monochromatic triple seed bound, so they are completely
closed.

## 2. A six-deficit repair lemma

Let the residual graph have at least six common neighbors for each pair
and at least three for each triple. Start with two residual red vertices
and one residual blue vertex. Colored anchors outside `R` may also be
present. If the total number of red deficiencies and blue deficiencies
among white vertices is at most six, at most three additional residual
vertices suffice to eliminate all deficiencies.

A same-color pair can be repaired by one white common neighbor whenever
fewer than six residual vertices have the opposite color. A same-color
triple can be repaired by one white common neighbor whenever fewer than
three have the opposite color. Already selected vertices of the required
color cannot be common neighbors of a still-deficient set, and only the
opposite color needs to be excluded. A singleton may be selected itself.

For total six, the unordered deficiency partitions are `(0,6)`, `(1,5)`,
`(2,4)`, and `(3,3)`. Repair `(0,6)` by two triples; `(1,5)` by a triple,
a pair, and a singleton; and `(2,4)` by three pairs. For `(3,3)`, first
repair the blue triple, then the red triple: the opposite residual color
counts are respectively two and two. The other cases use triples before
any opposite-color additions, and the pair steps see at most four
opposite-color vertices. For totals below six the same groupings, with
empty groups removed, use at most three selections. Overlapping
deficiencies and incidental additional coverage can only reduce the
remaining requirements.

## 3. Terminal triple-seed incidence lemma

Let `C` be a minimum common-neighbor set of a residual triple, so `|C|=3`.
The quadruple intersection condition implies that `C` dominates `G[R]`.
Coloring `C` red and `D` blue uses six vertices. Let `T=E\C`, `e'=|T|`.
The scalar repair bounds needed below are:

| Residual degree | Blue deficiencies repairable from residual colors `(3,0)` in 3 steps | Blue deficiencies repairable from `(3,1)` in 2 steps |
|---:|---:|---:|
|11|10|5|
|12|11|5|

Assume the construction cannot be completed within nine vertices. After
adding any one white vertex `z` in blue, more than five vertices of `T`
must remain blue-deficient. Therefore

`|N_R[z] intersection T| <= e'-6` for every `z` in `R\C`.

There are 21 such vertices. Summing this inequality over them, remembering
that each member of `T` contributes its closed-neighborhood diagonal,
gives

`e_G(T,R\C) <= 21(e'-6)-e'`,

where edges with both endpoints in `T` are counted twice. Every vertex
of `T` has residual degree at least `d`, so the number of missing
incidences from `C` to `T` is at most

`m <= 3e' - (d+1)e' + 21(e'-6) = (23-d)e'-126`.

In either `(d,e')=(11,11)` or `(12,12)`, this says `m<=6`.

Now use the three colorings obtained by choosing `c` in `C`, coloring
`C\{c}` red, and coloring `D union {c}` blue. Each uses six vertices,
with two red and one blue in the residual graph. Among the `21-e'`
vertices of `R\(C union T)`, each contributes at most one red deficiency
across the three colorings and no blue deficiency. A vertex of `T` is
red-deficient in one coloring only if it has exactly one neighbor in
`C`; each such vertex uses two missing incidences. Thus the sum of red
deficiencies from `T` is at most `floor(m/2)`. The sum of blue
deficiencies from `T` is exactly `m`. The total summed over the three
colorings is therefore at most

`21-e' + floor(m/2) + m`.

This is at most 19 when `(d,e')=(11,11)` and at most 18 when
`(d,e')=(12,12)`. Some coloring has at most six total deficiencies.
The six-deficit repair lemma completes it with three additional vertices,
contradicting `r(G)>9`.

Consequences:

* The degree-11 row with `u=13` (`|E|=11`) is closed. If `C` meets `E`,
  the initial monochromatic bound already closes it; otherwise `e'=11`.
* The degree-12 row with `u=12` (`|E|=12`) is closed in the same way.
* In the degree-11 row with `u=12`, any minimum triple-common set meeting
  `E` also closes the graph: two or more selected exterior vertices leave
  at most ten, while exactly one leaves `e'=11` and the incidence lemma
  applies.

## 4. Exact profile computation and remaining scope

`order27_b8_high_agent30.py` uses exact rational arithmetic and only the
standard-library primitives in the self-contained b7 checker
`order27_high_agent30.py`. It enumerates all six-bin compositions modulo
the three anchor permutations, and all eight internal anchor graphs.
Its filters use the actual global bounds `(2,1)`, the actual residual
order 24, and the full four-term spectra above.

Before applying the new terminal incidence lemma, the checker leaves 248
profile/internal-graph pairs. The lemma removes 228. The only remaining
high-degree case is `d=11`, `u=12`, and its 20 residual profiles are:

| Six-bin vector in masks `(1,2,3,4,5,6)` | Internal anchor graphs left |
|---|---|
|`(0,0,1,2,4,5)`|empty graph or the edge between anchors 0 and 1|
|`(0,0,1,3,3,5)`|empty graph or the edge between anchors 0 and 1|
|`(0,0,1,3,4,4)`|all eight|
|`(0,0,4,0,4,4)`|all eight|

For these remaining cases every minimum triple-common set must lie in
`W`. These are residual states of the certificate method, not asserted
graph witnesses. The global order-27 theorem is not claimed by this
intermediate note.
