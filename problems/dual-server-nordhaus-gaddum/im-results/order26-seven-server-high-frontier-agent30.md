# Order 26, seven-server side: strengthened union and terminal bounds

Agent30, issue #4709, 14 December 2026. Author-level partial result;
independent review is pending. **The complete order-26 seven-server
three-anchor branch remains open.**

Let `|G|=26`, let `H` be its complement, and assume `r(H)>=7` and
`gamma(H)=3`. The target in this note is `r(G)<=10`. Choose a minimum
`H`-dominating triple `D` that maximizes its outside `G`-neighbor union
`W`. Put `R=V(G)\D`, `|R|=23`, `E=R\W`, and `u=|W|`.
The pair bin `Y_i` consists of vertices adjacent to the two anchors
other than `i`; the singleton bin `I_i` consists of vertices adjacent
only to anchor `i`. Write `d=delta(G[R])` and `l` for the minimum
residual pair-common-neighbor count.

The canonical reduction supplies global minimum degree at least two,
one common neighbor for every global pair, and `gamma(H[R])>=4`.
Thus every residual triple has a common neighbor. Its surviving
degree/pair rows are

`(4,2),(5,2),(6,2),(7,2),(8,2),`
`(7,3),(8,3),(9,3),(10,3),`
`(8,4),(9,4),(10,4),(11,4),(10,5),(11,5)`.

This note adds three graph lemmas and one exact scalar certificate. It
does not identify the residual arithmetic states with actual graphs.

## 1. Maximum unions at the equality boundary

**Lemma.** Under the global pair-common-neighbor assumption, if `d>=u`,
every vertex of `E` has a neighbor in every `Y_i`; in particular all
three bins are nonempty.

Suppose `z in E` misses `Y_i`, and replace anchor `i` by `z`. This is
still an `H`-dominating triple. A possible common `G`-neighbor of the
new triple among old residual vertices would have to belong to `Y_i`
and be adjacent to `z`, which is excluded. The old anchor `i` is not a
common neighbor because `z in E` is nonadjacent to it.

The new outside union contains `N_R(z)`, all of `Y_i`, and the old
anchor `i` whenever `i` has a neighbor among the retained anchors.
These contributions are disjoint. Therefore the new union has size at
least

`d + |Y_i| + 1[deg_G[D](i)>0]`.

If `Y_i` is nonempty this exceeds `u`. If it is empty, the two retained
anchors still have a common global neighbor. Their only possible such
neighbor is the old anchor `i`, so `i` is adjacent to both retained
anchors and the final indicator is one. This again exceeds `u`.
Both cases contradict maximum union.

The same calculation supplies a useful stronger sufficient condition
when `d<u`: a vertex of `E` cannot miss `Y_i` whenever the displayed
lower bound exceeds `u`.

Once all three bins are nonempty and every exterior vertex sees them,
the maximum-union coloring from `maximal-anchor-union-agent30.md`
selects all `W` and uses at most `u` vertices. Its three-anchor
construction applies for `u>=4`. Here `u>=4` follows directly from
`r(H)>=7`: selecting all `D union W` in `H`, with both colors present
on `D`, would otherwise use at most six and serve all remaining
vertices of `E`.

Consequently **every row is closed for `u<=min(d,10)`**. This includes
the equality `u=d`, improving the earlier strict `d>u` condition.

## 2. Two pair bins with repair of singleton bins

Suppose every vertex of `E` sees `Y_i` and `Y_j`. Color
`Y_i union {i}` red and `Y_j union {j}` blue. The third anchor sees
both nonempty pair bins. Every unselected vertex of the third pair bin
sees both selected anchors. Hence only vertices of the singleton bins
can still be deficient.

Put `S=|I_0|+|I_1|+|I_2|`, `r=|Y_i|`, and `s=|Y_j|`. The red and blue
deficiency counts are bounded respectively by

`x=S-|I_i|`, `y=S-|I_j|`.

Every remaining red-deficient vertex is nonadjacent to anchor `i`, and
every remaining blue-deficient vertex is nonadjacent to anchor `j`.
Thus the canonical residual repair recurrence applies with actual
parameters

`(M,b,g,t,A,LG)=(23,7,4,3,10,(2,1))`,

and guaranteed anchor nonneighbor counts `p=q=1`, starting residual
color sizes `(r,s)`. All repairs are chosen in the residual graph; the
third anchor is already served and is never needed as a repair vertex.

At `d=11`, `u=11`, section 1 says that every exterior vertex sees all
three pair bins. The scalar certificate enumerates every nondecreasing
positive triple of pair-bin sizes summing to at most eleven and every
ordered singleton-bin composition of the remaining vertices. There
are 386 such cases. In each, some pair of bins satisfies

`r+s+2 + repair_cost(x,y) <= 10`

already at the weaker spectrum `(d,l,lambda_3)=(11,4,1)`. It therefore
closes **both `(11,4)` and `(11,5)` at `u=11`**. This scalar exhaustion
needs no internal-anchor graph enumeration or floating-point optimizer.

The independent full profile replay gives the same conclusion at the
actual order: 1,892 cases use this construction and 724 have empty
feasible exterior-trace families. The scalar certificate is the smaller
deliverable; the larger exploratory output is not needed for its proof.

## 3. Terminal five-point seeds

Let `l=5`, and let `C` be the common-neighbor set of a residual pair
with exactly five common neighbors. Triple-common positivity makes
`C` dominate `R`. Color `C` red and all three anchors blue. This uses
eight vertices. Only `E\C` can lack blue. If `C` meets `E`, the
monochromatic caps below already settle the terminal cases, so assume
`C` is contained in `W`.

### Degree ten and three exterior vertices

Let `d>=10` and `|E|=3`. If any white residual vertex closed-covers two
vertices of `E`, select it blue and select the remaining deficient
vertex if needed. This finishes with two additions.

Otherwise all eighteen white residual vertices have closed `E`-coverage
at most one. Every exterior vertex has at least five neighbors among
these white vertices, since at most five of its ten residual neighbors
are red, and it contributes its own closed-neighborhood diagonal.
The total closed incidence is therefore at least `3*6=18`, which is
also the upper bound. Equality implies that each exterior vertex has
exactly five white neighbors and is adjacent to all five red vertices
of `C`.

Recolor one `c in C` blue, leaving `C\{c}` red. Every exterior vertex
now sees both colors. The fifteen vertices of `W\C` still see blue
at the anchors. Across the five choices of `c`, each such vertex is
red-deficient at most once, namely when its `C`-trace is the singleton
`{c}`. Choose `c` leaving at most three red deficiencies. A pair repair
and at most one singleton repair finish: the pair has five common
residual neighbors, of which at most one is blue. The total is at most
ten.

Thus **`(d,l)=(10,5)` is closed at `u=20`**, in addition to its
monochromatic range `u>=21`.

### Degree eleven and four exterior vertices

Let `d>=11` and `|E|=4`. A white vertex closed-covering at least three
exterior vertices would finish in two blue additions. Assume therefore
that every white closed coverage has size at most two and that no two
such coverages cover `E`. The occurring two-element coverages form an
intersecting family of pairs on the four-point set `E`.

An intersecting pair family is contained in a star or in a triangle.
In the star case, each of the eighteen white candidates covers at most
one of the three leaves, whereas each leaf has closed white degree at
least `11-5+1=7`. This would require at least 21 incidences in eighteen
candidates, impossible.

In the remaining triangle case all three triangle pairs occur, since
one or two pairs would also be contained in a star. Write `K` for its three points and `q` for the
fourth exterior vertex. A candidate covering `q` cannot cover any
point of `K`. At least seven candidates cover `q`, leaving at most
eleven candidates for `K`. The vertex `q` has no neighbor in `K`, since
an edge would give a two-point closed coverage incompatible with one
of the three triangle pairs. The graph induced on `K` has maximum
degree at most one: all closed coverages have size at most two. The
three candidates lying in `K` therefore contribute at most five
`K`-incidences, while the other at most eight candidates contribute at
most sixteen. The three `K` points require at least 21 incidences, so
equality holds throughout.

In particular there are exactly seven `q`-candidates and the closed
white degree of every exterior vertex is exactly seven. Each exterior
vertex has six white residual neighbors and, by minimum degree eleven,
is adjacent to all five members of `C`.

Recolor one member of `C` blue as above. There are now only fourteen
white vertices of `W\C`, so some choice leaves at most two red-private
witnesses. One red pair repair suffices. This gives at most nine
selected vertices, stronger than the required ten.

Thus **`(d,l)=(11,5)` is closed at `u=19`**, in addition to its
monochromatic range `u>=20`.

## 4. A seven-exterior extension for degree eleven, pair count four

For `(d,l)=(11,4)`, color a minimum pair-common set `C` of size four
red and the anchors blue, using seven vertices. If `|E|=7` and `C`
meets `E`, at most six blue deficiencies remain, within the canonical
three-step cap. Otherwise the nineteen available residual vertices
give a family of closed coverages of the seven deficient points, each
point occurring at least `11-4+1=8` times.

The seven-point covering lemma in `order27-degree11-agent30.md` applies
to any multiset of at most 21 subsets with these point multiplicities.
It supplies three candidates covering all seven deficiencies. Hence
**`(11,4)` is closed at `u=16`**, together with its monochromatic range
`u>=17`.

## 5. Proven ranges and honest remaining scope

The following ranges use this note and the canonical monochromatic
caps alone; separate low-degree and small-union certificates may
further improve them.

| Residual row | Newly combined closed ranges | Interval not settled by these high-row arguments |
|---|---|---|
|`(8,2)`|all unions: maximum union through 8, monochromatic from 7|none|
|`(10,3)`|through 10, monochromatic from 12|11|
|`(11,4)`|through 11; from 16 onward|12–15|
|`(10,5)`|through 10; from 20 onward|11–19|
|`(11,5)`|through 11; from 19 onward|12–18|

No graph witness is asserted for an interval listed as unsettled. The
full three-anchor branch also includes the other degree/pair rows
listed at the start; this note does not close them all.

`order26_high_union_agent30.py` checks the 386 scalar cases, the four
actual-order monochromatic caps used here, and the terminal incidence
constants. Its output `order26_high_union_agent30.out` is `PASS`.
The only Python dependency is the self-contained
`order27_high_agent30.py`, whose canonical arithmetic source pins are
listed in its header. The seven-point covering lemma is an explicit
graph-theoretic dependency. The broader profile experiments
`order26_b7_profiles_agent30.py` and `order26_b7_binrepair_agent30.py`
remain exploratory and are not necessary for the scalar certificate.
