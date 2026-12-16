# Order 27: completion of the high-degree eight-server triple branch

Agent30, issue #4709, run `agent30-d18-fallback-20261214T1700Z-cedar-508f6220`.

This continues `order27-eight-high-agent30.md` and closes all twenty
profile/internal-anchor-graph states left there. Together the two notes
settle every high residual degree row in the `n=27, b=8, t=3` branch,
subject to the low-degree exchange premise and the exact profile
certificate stated in the first note. The conclusion in this branch is
`r(G)<=9`.

## 1. The four remaining profiles

Retain `D={0,1,2}`, `R=V(G)\D`, `|R|=24`, `W=N_G(D)\D`, and
`E=R\W`. The only remaining parameters are

`|W|=|E|=12`, `delta(G[R])>=11`, pair intersections at least six,
triple intersections at least three, and every four residual vertices
having a common neighbor.

At least one residual triple has exactly three common neighbors. Every
such minimum common-neighbor set `C` is contained in `W`, by the
terminal incidence lemma. The quadruple condition makes `C` dominate
all vertices of `R\C` in `G`.

The pair bin `Y_i` has adjacency trace `D\{i}`. In the first three
profiles the only singleton bin is `I_2`, whose vertices are adjacent to
anchor 2 alone. The possible bin sizes are:

| Profile | `|Y_0|` | `|Y_1|` | `|Y_2|` | `|I_2|` |
|---|---:|---:|---:|---:|
|A|5|4|1|2|
|B|5|3|1|3|
|C|4|4|1|3|
|D|4|4|4|0|

These are respectively the mask vectors `(0,0,1,2,4,5)`,
`(0,0,1,3,3,5)`, `(0,0,1,3,4,4)`, and `(0,0,4,0,4,4)` in mask order
`(1,2,3,4,5,6)`. The arguments below hold for every internal graph on
the anchors; the extra restrictions in the finite scan are unnecessary.

## 2. Residual completion facts

All degree and common-neighbor counts in this section are inside `R`.
Already selected vertices of a required color cannot be common neighbors
of vertices still deficient in that color. Thus only selected vertices
of the opposite color have to be removed from a common-neighbor set.

If `r` residual vertices are red, a white vertex still deficient in blue
has at least `12-r` vertices in its closed neighborhood among the white
residual candidates. Indeed its degree is at least eleven, at most `r`
neighbors are red, no neighbor is blue, and the vertex itself is a white
candidate. Averaging this closed coverage gives the following facts.

### Three residual red vertices

With three red vertices fixed, choose any first blue residual vertex.
Its closed neighborhood covers at least nine of the 21 initially white
residual vertices, leaving at most twelve blue deficiencies. Among the
twenty remaining white candidates, another blue vertex covers at least
`ceil(9x/20)` of any current `x<=12` deficiencies, leaving at most six.
Three pair repairs finish, since six common neighbors exceed the three
red exclusions. Thus **any prescribed first blue vertex extends to at
most five blue vertices** dominating every remaining white residual
vertex.

### Two residual red vertices

With two red vertices fixed, any prescribed first blue vertex leaves at
most twelve blue deficiencies. A second blue choice among 21 white
candidates covers at least `ceil(10x/21)`, leaving at most six. Two
triple repairs finish, because three common neighbors exceed the two
red exclusions. Thus **any prescribed first blue vertex extends to at
most four blue vertices**.

### A stronger triple bound for the currently deficient set

If the currently blue-deficient triples have at least four common
neighbors, three residual red vertices allow triple repairs as well.
From one blue vertex and at most twelve deficiencies, one averaged
choice and two triple repairs use at most three additional blue
vertices. From two blue vertices and at most seven deficiencies, one
averaged choice among nineteen white candidates leaves at most

`x-ceil(9x/19)<=3`,

and one triple repair finishes. This uses at most two additional blue
vertices. These arguments require the stronger intersection bound only
for triples of vertices that remain blue-deficient, not for all triples.

### Five red deficiencies after four blue choices

Suppose two residual red vertices and at most four residual blue
vertices have been selected. At most five red deficiencies can be
repaired with two further red vertices. For four or fewer deficiencies,
use pairs. For exactly five and `s<=4` blue vertices, there are `22-s`
white residual candidates and every deficient vertex has closed white
degree at least `12-s`. Since

`5(12-s)>2(22-s)` for `0<=s<=4`,

one white choice covers at least three deficiencies. The remaining pair
has a white common neighbor, because its six common neighbors cannot
all be among the at most four blue vertices.

## 3. Dominating triples that cover the anchors

Suppose a minimum triple-common set `C` has a neighbor at each anchor.
Color `C` red. Choose the first blue vertex in any pair bin outside `C`;
such a vertex exists in each of the four profiles. It supplies blue to
two anchors. Section 2 extends it to at most five residual blue vertices.
If the third anchor still lacks blue, select that anchor itself blue.
All other anchors already have both colors, all white residual vertices
have both colors, and the total is at most `3+5+1=9`.

Next suppose `C` misses exactly anchor `i` and `Y_i\C` is nonempty.
Color `C union {i}` red and prescribe a blue vertex in `Y_i\C`. The two
remaining anchors see both red and this blue vertex. The residual red
count is still three, so section 2 finishes with at most five blue
vertices. The total is at most `4+5=9`.

The table now leaves only these possibilities:

* In profile B, `C=Y_1`, the pair bin of size three.
* In profile B or C, `C=I_2`, the singleton bin of size three.

To see completeness directly, a triple not covering all anchors either
lies inside `Y_i union I_2` for `i=0` or `1`, lies inside `Y_2`, or lies
inside `I_2`. Whenever it misses only `i` and `|Y_i|>=4`, the second
construction applies. The bin `Y_2` is too small to contain `C` except
in profile D, where it has size four and the same construction applies.
The sole size-three pair bin is `Y_1` in profile B.

## 4. The size-three pair bin

Take profile B and `C=Y_1`. For each `c in C`, let `A_c` be the set of
vertices in `E union I_2` whose only neighbor in `C` is `c`. The three
sets `A_c` are disjoint and their total size is at most fifteen. Choose
`c` with `|A_c|<=5`.

Color `C\{c}` and anchor 1 red; color `c` blue. Both remaining anchors
see both colors through `C`. Every white vertex in `W\I_2` sees red at
anchor 1, and every possible remaining red deficiency belongs to `A_c`.
There are two residual red vertices. Complete residual blue domination
using at most three additional blue vertices, by section 2. The red
deficiencies can only decrease when these vertices are selected. With
at most four residual blue vertices, the last fact in section 2 repairs
the at most five red deficiencies in two selections. The total is at
most `4+3+2=9`.

## 5. The size-three singleton bin

Assume for contradiction that a graph in profile B or C remains, and
write `C=I_2`. The preceding sections imply the following strong
consequence:

**Every residual triple with exactly three common neighbors has the
same common-neighbor set `C`.**

Indeed any other minimum common-neighbor set is covered by one of the
completed constructions. Once some `c in C` is blue, every triple of
blue-deficient vertices has at least four common neighbors: its common
neighborhood cannot equal `C`, because those vertices are nonadjacent
to the blue vertex `c`. Similarly, every triple of vertices whose only
`C`-neighbor is `c` has at least four common neighbors, since the other
two members of `C` are not common neighbors of that triple.

Let `A_c` consist of the vertices of `E` whose only `C`-neighbor is `c`.
The three sets are disjoint, and `|E|=12`, so choose `c` with
`|A_c|<=4`. Color `C\{c}` and anchors 0 and 1 red, and color `c` blue.
This selects five vertices. Anchor 2 sees red and blue in `C`; every
white vertex of `W` sees red at anchor 0 or 1. The only possible red
deficiencies are the vertices of `A=A_c`.

If `|A|<=3`, choose one white red vertex whose closed neighborhood covers
`A`, using the strengthened triple bound just proved, the pair bound,
or the deficient vertex itself in the singleton case. For `A` empty no
repair is necessary. Initially the blue vertex `c` left at most twelve
blue deficiencies, and selecting a red vertex cannot increase this
number. There are now at most three residual red vertices. The stronger
triple-bound completion in section 2 uses at most three additional blue
vertices, for a total of at most nine.

It remains to consider `|A|=4`. If a white vertex closed-covers all of
`A`, the preceding construction applies unchanged. Suppose no white
vertex does. Put

`B=N_R(c)\C`, `k=|B|`, and `X=R\(C union B)`.

Then `k>=9`, `A` is a subset of `B`, and `X` is exactly the current set
of blue-deficient residual vertices, of size `21-k`. Each member of
`A` is adjacent to `c`, to neither of the other two vertices of `C`, and
has residual degree at least eleven. Hence the total number of
incidences from `A` to `R\C` is at least forty.

Every member of `B\A` has at most three neighbors in `A`; otherwise it
would closed-cover `A`. Every member of `A` has at most two neighbors
inside `A`; otherwise it too would closed-cover `A`. Consequently

`e_G(A,B)<=3(k-4)+8=3k-4`,

where incidences internal to `A` are counted twice. Thus

`e_G(A,X)>=40-(3k-4)=44-3k`.

For `9<=k<=13`, if every member of `A` had at most `13-k` neighbors in
`X`, their total would be at most `52-4k`, strictly less than `44-3k`.
Therefore some `w in A` has at least `14-k=|X|-7` neighbors in `X`.
For `k>=14`, any `w in A` already suffices because `|X|<=7`.

Color this `w` blue. At most seven blue deficiencies remain. The three
vertices of `A\{w}` have at least four common neighbors. The newly blue
vertex `w` is not one of those common neighbors, since otherwise its
closed neighborhood would have covered all of `A`. Among the blue
vertices only `c` can therefore be excluded. The two existing residual
red vertices are nonadjacent to these three deficient vertices, so
there is a white common neighbor `z`. Color `z` red. All red
deficiencies have now been removed.

There are three residual red vertices, two residual blue vertices, and
at most seven remaining blue deficiencies. Every deficient triple
still has at least four common neighbors because it misses the blue
vertex `c`. The final completion in section 2 takes at most two further
blue vertices. The total is

`5 initial + 1 for w + 1 for z + 2 final blue <= 9`.

This is the required contradiction. The singleton-bin case, and hence
all twenty remaining high-degree profile states, is closed.

## Scope and dependencies

This is a graph-theoretic proof, with only elementary integer averaging
and the explicitly stated residual intersection bounds. Its finite
profile input is the exact certificate described in
`order27-eight-high-agent30.md`; its eight-server low-degree exchange
premise belongs to the separate low-degree analysis. No additional
external source, numerical optimizer, or graph-existence assertion is
used. This does not by itself close the distinct `t=4` branch.
