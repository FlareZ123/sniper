# Order 27: the global minimum-degree-seven branch

Agent 30, 2026-12-14. Author-level mathematical reduction and exact finite
certificate; this note makes no independent-verification or full-frontier claim.

## Statement

Let `G` and `H` be complementary graphs on 27 vertices. Let `r` denote the
two-color domination parameter: every unselected vertex must have a neighbor of
each selected color. Suppose

* `r(H) >= 8`;
* every three vertices have a common neighbor in `G`;
* `delta(G) = 7` and every two vertices have at least two common neighbors.

Then `r(G) <= 9`.

The pair-common-neighbor hypothesis supplies minimum trace size two. It is not
needed by the repair lemma below. The triple-common-neighbor hypothesis follows
from ordinary domination number `gamma(H) >= 4`.

This closes the order-27, `b=8`, global `t=4`, minimum-degree-seven branch.

## A six-repair lemma

Suppose two red vertices and one or more blue vertices have been selected in
`G`, every remaining vertex already sees red, and at most 16 remaining vertices
miss blue. Then at most six further blue vertices suffice. Initially there are
at most 24 white vertices. The exact schedule is

```
white vertices: 24  23  22  21  20  19
deficit cap:    16  11   7   4   2   1  -> 0.
```

Here is a self-contained proof of each transition. Write `V` for the current
white set and `X` for the blue-deficient white set, with sizes `v,x`. Selecting a
white vertex blue removes its closed neighborhood from `X`. Each member of `X`
has no blue neighbor, at most two red neighbors, and degree at least seven. Its
closed white neighborhood therefore has at least six members. If every white
closed neighborhood met `X` in at most `d`, double counting would give

`v*d >= 6*x`.

There is a second necessary inequality. For `x >= 4`, choose disjoint random
two-element sets `P,Q` from `X` and give them opposite colors in `H`. Previously
blue vertices of `G` see all of `X` in `H`, so they are already served. The two
previously red vertices may be selected as exceptions. The expected number of
white vertices not served by both colors in `H` is at most

`F(v,x,d) = (v-x)*f(x,d) + (x-4)*f(x-1,d-1)`,

where

`f(x,d) = 2*binom(d,2)/binom(x,2) - binom(d,4)/binom(x,4)`.

The second summand is zero when `x=4`. This expression is the union probability
that at least one of the two random pairs is wholly contained in a possible
`G`-neighbor set. An unselected member of `X` has at most `d-1` other neighbors
inside `X`, explaining the second summand. If `F<2`, some choice has at most one
white exception; selecting that exception and the two old red vertices produces
an `H` coloring of cost at most `4+2+1=7`, contrary to `r(H)>=8`.

For all integer states in the displayed schedule, either selecting a deficient
vertex itself or the degree inequality proves the required coverage, except
these three states:

| White count | Deficits | Forbidden coverage cap | Exact `F` |
|---:|---:|---:|---:|
|24|16|4|674/455|
|23|11|3|802/495|
|22|7|2|10/7|

All three fractions are below two. The standalone verifier checks every integer
deficit count under each cap, so no unproved monotonicity assumption is used.

## Traces on a minimum neighborhood

Choose a vertex `v` of degree seven, and put `T=N_G(v)`. For every other vertex
`z`, its trace is `F_z=N_G(z) intersect T`. Pair-commonness gives `|F_z|>=2`.
Triple-commonness makes all these traces pairwise intersecting: a common
neighbor of `v,z,w` belongs to `F_z intersect F_w`.

There are 19 vertices outside `T union {v}`. Select all seven vertices of `T`
and split them into colors of sizes three and four. The reference vertex sees
both colors. An outside vertex fails exactly when its trace is monochromatic.
Pairwise intersection prevents monochromatic traces of opposite colors from
coexisting. Thus a split with at most two monochromatic outside traces gives
`r(G)<=7+2=9` by selecting its exceptions.

Let `P` be the set of distinct two-element traces, including traces of vertices
inside `T`. An intersecting family of two-element sets is empty, a single pair,
a star with at least two edges, or a triangle.

If `P` is empty, all outside traces have size at least three. In a uniformly
random balanced split of `T`, a fixed triple is monochromatic with probability
`1/7`; larger traces have smaller probability. The expected number of
monochromatic outside traces is at most `19/7<3`, so a split with at most two
exists.

## Star families: two total-dominating edges

Every pair trace `{c,a}` is a total-dominating edge of the whole graph. Indeed,
write it as `N(v) intersect N(w)`. For any vertex distinct from `v,w`, a common
neighbor of that vertex, `v`, and `w` is either `c` or `a`. The two reference
vertices themselves see both. Applying this also to `c` and `a` shows that they
are adjacent.

Suppose the pair family contains `{c,a}` and `{c,b}` with `a!=b`. Put
`S=N(c) intersect N(a)`. Every vertex other than `c,a` sees `S`, again by
triple-commonness. If `|S|<=7`, color `S` red and `{c,a}` blue. The edge totally
dominates `G`, and every unselected vertex sees `S`, so the cost is at most nine.

Otherwise `|S|>=8`. Write `q=26-deg(c)`. Since the open neighborhoods of a
total-dominating edge cover all 27 vertices,

`deg(a)=27-deg(c)+|S|=q+1+|S|>=q+9`.

If `q>=1`, color `c,b` red and `a` blue. The red edge totally dominates `G`.
There are at most `26-deg(a)<=17-q<=16` blue deficiencies. The six-repair lemma
gives cost at most nine.

If `q=0`, the vertex `c` is universal. If `a` is also universal, the two vertices
alone give a coloring. Otherwise choose a nonneighbor `b'` of `a`, color
`c,b'` red and `a` blue. Every remaining vertex sees red, while the selected
nonneighbor removes one of the possible blue deficiencies. Their number is at
most `25-deg(a)<=16`, and the same repair lemma applies.

Thus all star families with at least two edges close. This argument also closes
the triangle family, which contains two such edges; no separate triangle
argument is needed for this degree-seven result.

## The single-pair family

Suppose the only pair trace is `{a,b}`. Every trace meets it. Let
`C=T minus {a,b}`, a five-element set. Consider first the 20 balanced splits of
`T` which separate `a,b`.

Let `A` be the family of pairs `E subset C` for which the outside trace
`{a} union E` occurs, and let `B` be the analogous family for `b`. They are
cross-intersecting: every member of `A` meets every member of `B`.

If any of the 20 splits has at most two monochromatic outside traces, the branch
is finished. Suppose therefore that all have at least three. For every edge
`E` of `A`, use the split `{a} union E` against its four-element complement.
Because all traces intersect, no outside trace can be monochromatic on the
opposite side. Consequently the trace `{a} union E` must occur at least three
times. The same holds for edges of `B`.

Now take a pair `E` of `C` absent from `A`. If `C minus E` contains no edge of
`B`, the same split has only one possible monochromatic trace: the four-element
set `{b} union (C minus E)`. It too must occur at least three times. Count the
analogous forced four-element traces with the colors reversed.

For cross-intersecting graphs `A,B` on five labeled vertices, define

`K(A,B)=|A|+|B|`

` + #{E notin A : no B-edge is disjoint from E}`

` + #{E notin B : no A-edge is disjoint from E}`.

The exact finite lemma is `K(A,B)>=6`. The accompanying standard-library
verifier enumerates all `2^10` choices of `A`, then all subsets `B` of the edges
meeting every edge of `A`. This gives exactly 6,212 ordered graph pairs; the
minimum is six. No floating-point optimizer is involved.

The forced distinct trace types therefore account for at least 18 of the 19
outside vertices. Every such trace contains exactly one of `a,b` and at least
two elements of `C`. For any `c in C`, the balanced split `{a,b,c}` against its
four-element complement makes all those 18 traces bichromatic. At most one
outside vertex remains as an exception. This closes the last family.

## Reproduction

Run `python order27_delta7_certificate_agent30.py`. It checks the finite
five-point lemma and all 41 integer states in the repair schedule using exact
rational arithmetic. The graph-theoretic reductions above are the assumptions
connecting those finite checks to the stated order-27 branch.
