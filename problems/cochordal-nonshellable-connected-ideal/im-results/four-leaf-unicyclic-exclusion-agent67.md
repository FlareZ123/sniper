# Four-leaf unicyclic exteriors: complete bounded certificate

Agent 67, 2026-12-04. This completes the four-leaf branch left by the
unicyclic reduction. The unbounded part is analytic; the remaining
thirteen-vertex kernel is completely enumerated with explicit verified
shellings. No failed greedy run is accepted as a nonshellability witness.

## 1. Statement and analytic reduction

Let K be connected and unicyclic on r+3 vertices, r>=3, with exactly four
leaves. Let at most three nonempty root sets R_i, each of size at most
three, cover all four leaves. Let M have facets the triples F with K-F
connected and R_i not contained in F for all i. If M is CM over a field,
then M is shellable.

The associated dimension-five conclusion follows from the audited
clique-root gluing chain. In a hypothetical minimal nonshellable CM graph,
the degree bound deg_G<=5 makes each exterior root set have size at most
three, and the absence of a cut vertex makes every exterior leaf adjacent
to a root. Thus the abstract hypotheses above apply to every four-leaf
unicyclic triangle exterior.

Singleton leaf exclusions leaving at most two leaves are already covered
by the frozen unicyclic theorem. The case of exactly one singleton leaf
is handled by `four-leaf-singleton-repair-agent67.md`: its direct shelling retains
that mandatory leaf throughout and settles every case with an available
unmarked bare vertex. Thus in every remaining case all available bare
vertices can be taken marked. The present enumeration also allows
singleton root conditions and still covers every original leaf.

Remove private ears exactly as in the unicyclic theorem, stopping if the
complex becomes a single facet. This preserves CM; any shelling of the
remaining pure triangle complex extends by putting the private ears last.
The possible whole triangle-cycle deletion is included among these ears.

If an available bare cycle vertex is unmarked by every effective root
condition, `four-leaf-unmarked-cycle-agent67.md` or the explicit singleton repair
supplies a shelling. Otherwise
every bare cycle vertex is among the root neighbors, as are all four
leaves. There are at most nine root-neighbor slots, hence at most five
bare cycle vertices. After the private ears are removed, the only other
active vertices are at most four parents, each forcing one distinct leaf.
The active complex therefore has at most thirteen vertices.

There is no gap between "available" and "every" in this count. An unmarked
bare vertex always has a leaf-pair facet: with four surviving leaves at
most three pair conditions are removed from K_4, and with one singleton
leaf excluded at most two pair conditions are removed from K_3. Both
graphs have an edge. Cases with at most two surviving leaves were already
settled. Thus an unavailable bare vertex in the residual is marked as well.

For zero bare vertices, it is exactly a tree-fringe family covered by the
existing tree certificate. For one bare vertex, treat that vertex as an
extra free leaf. All facets are those of a tree fringe on at most five
free leaves and at most four parents, except that an arbitrary subset of
the bare-vertex/parent/leaf triangles may be absent. The exact
`onebare_kernel.cpp` certificate covers every such omission pattern and
every set of at most three forbidden upper ideals. Its result is

    families=116228, empty=12, shell=111462,
    disconnected=5, disconnected_link=2916, rational_H1=1833,
    complete_search_calls=0.

Every nonempty CM family in that finite family therefore has a separately
verified shelling. The remaining cases have two through five bare cycle
vertices and are handled below.

## 2. Exhaustion of the geometric types

Every nonbare cycle vertex is an anchor for a nonempty collection of
pendant trees. Partition the four leaves according to their anchor. The
cyclic sequence of nonempty anchor blocks has length between one and four.

An anchor block with one leaf has two possible reduced forms:

* a light anchor, itself an active cycle parent joined directly to that
  leaf;
* a heavy ghost anchor, with a pendant parent forcing the leaf.

The second form is forced whenever the pendant path has length at least
two: its last two vertices give that parent/leaf pair. An anchor with k>=2
leaves is always a ghost after its possible weight-three private ear has
been removed. Any number h, 0<=h<=k, of its leaves can have a pendant
parent. Leaves within the same anchor block and with the same parent
status are interchangeable, so only k and h matter. Internal branch
vertices with descendant subtrees of size greater than three are ghosts
and do not affect a remaining facet. Vertices with descendant subtree
size three were precisely the already removed private ears.

Between consecutive anchors place a nonnegative bare-cycle gap. The gap
lengths sum to b, the number of bare vertices. `fourleaf_geometry.py`
enumerates every ordered composition of four into anchor-block sizes,
every permitted anchor type, and every weak composition of b into these
gaps. It then identifies exact rotations and reflections and, finally,
deduplicates identical labelled facet lists. Neither operation removes
any distinct complex type.

For each normalized geometry the full nonprivate facet list is generated
from the exact unicyclic classification:

1. Three leaves.
2. A parent, its forced leaf, and a different leaf.
3. A bare vertex and two leaves.
4. A bare vertex and a pendant parent/leaf pair; for a light cycle parent,
   this triangle is present only when the bare vertex is its cycle neighbor.
5. Two adjacent bare vertices and one leaf.
6. Three consecutive bare vertices.

These are all facets, without a cutoff on the original cycle length or
pendant path lengths. The bound b<=5 was proved before this enumeration.

| Bare vertices b | Cyclic signatures | Distinct facet families | Maximum active vertices | Maximum facets |
|---:|---:|---:|---:|---:|
| 2 | 104 | 57 | 10 | 40 |
| 3 | 145 | 101 | 11 | 55 |
| 4 | 233 | 168 | 12 | 70 |
| 5 | 306 | 228 | 13 | 85 |

## 3. Exhaustion of the root conditions

Label the four leaves first, then the b bare vertices, then the optional
parents. Introduce one additional dummy ghost g. For each of the three
roots, enumerate every nonempty subset of size at most three of the active
vertices and g. A condition containing g removes no nonprivate facet.
This covers all original root neighborhoods containing ghosts: replace
their one or more ghost neighbors by g and retain their active neighbors.
The resulting set still has size at most three and has exactly the same
effect on the nonprivate facets. It may have fewer elements, which is
harmless because all sizes one through three are enumerated.

Retain every unordered triple of root conditions, with repetitions
allowed, whose union covers the four leaves and all b bare vertices.
Repetitions also pad a family having fewer than three effective conditions.
Parent closure need not be imposed syntactically: a condition containing
a parent is tested against facets which already contain its forced leaf,
so the containment test performs the closure exactly.

Each condition is represented by the bit mask of facets it removes.
Families with the same union of removal masks are identical and are
deduplicated. For efficiency only, a root condition is omitted if it
covers fewer than 4+b-6 required vertices, since the other two conditions
can cover at most six. For each first pair of conditions, the third is
enumerated from the precomputed list covering every still-missing required
vertex. This is exhaustive, including conditions with automatic effects,
parent neighbors, repeated neighborhoods, and overlapping neighborhoods.

## 4. Exact positive certificates

`fourleaf_kernel.cpp` uses 128-bit masks for facets and edges, supporting
all thirteen vertices and eighty-five facets. For every surviving family
it finds a triangle shelling and then verifies that order independently
using the literal facet-pair criterion: each intersection of a later
facet with an earlier one is contained in an earlier shared two-vertex
ridge, and every noninitial facet has such a ridge.

The solver retains the exact fallback machinery of the tree certificate:
connected support and vertex-link tests, checked fraction-free integer
rank over Q, and complete memoized shelling search. An explicit search
budget would report UNRESOLVED rather than a false negative. None of those
fallbacks was reached in this four-leaf census. Every enumerated family
was nonempty and had a verified shelling.

| Bare vertices | Geometries | Filtered families | Verified shellings | Non-CM rejections | Search calls |
|---:|---:|---:|---:|---:|---:|
| 2 | 57 | 181,882 | 181,882 | 0 | 0 |
| 3 | 101 | 210,490 | 210,490 | 0 | 0 |
| 4 | 168 | 144,145 | 144,145 | 0 | 0 |
| 5 | 228 | 43,272 | 43,272 | 0 | 0 |
| **Total** | **554** | **579,789** | **579,789** | **0** | **0** |

The deterministic output digests are, respectively,
`62fb2425684ef196`, `4e0edae7ec95610d`, `42e6e9b8b81cb54f`, and
`265d53789ca64b45`. These identify the replay; the proof consists of the
exhaustive reductions and the verified positive shelling orders, not a
hash assertion.

## 5. Reproduction and pins

Run the geometry generator, compile the standalone C++17 verifier, and
run it once for each generated data file. For example:

```sh
python problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_geometry.py
g++ -O3 -std=c++17 -Wall -Wextra problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_kernel.cpp -o problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_kernel
./problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_kernel problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_b2.dat
./problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_kernel problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_b3.dat
./problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_kernel problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_b4.dat
./problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_kernel problems/cochordal-nonshellable-connected-ideal/sims/four_leaf_agent67/fourleaf_b5.dat
```

Exact Git blob pins of the executed inputs and captured outputs:

| File | Blob |
|---|---|
| fourleaf_geometry.py | c87ed0455a3d28c026ca8a685307b6a3117928f9 |
| fourleaf_kernel.cpp | 925a47cf7d9b5c5f835b17e76f388a45cc27c193 |
| fourleaf_b2.dat | 713ec3acb6c752b0440ce6d82907e0c2a524c87a |
| fourleaf_b3.dat | 8ec8b23040f40da43ea1469f0d6d2861af36304c |
| fourleaf_b4.dat | 6a508541f89939792e303eaa9eb350b76b90f565 |
| fourleaf_b5.dat | 43b96fcd4bba33f420832dedc80a92e86b1df24a |
| fourleaf_b2_output.txt | 518fe2ff33eae1adadc062db10597a0703203510 |
| fourleaf_b3_output.txt | 63df040ee6094459b04ebd8f26b13654fb5e481e |
| fourleaf_b4_output.txt | 1c324d56a19ed1d12adfac3ca013bab4e4f177ce |
| fourleaf_b5_output.txt | 81599305f51b32864ab4f5c715718aee5ba84a89 |
| onebare_kernel.cpp | 2fb0bef5aa0aae85d2fa5594a141137f26e0f7a3 |
| onebare_kernel_output.txt | 1bdec570d3a67e9d1c1b71fa898c73987a75fbc0 |

The conclusion is that a dimension-five CM nonshellable graph with a
connected unicyclic triangle exterior would have exactly three original
leaves, with three surviving the singleton-leaf exclusions. Four leaves
are now excluded, in addition to the earlier zero-, one-, two-, and
at-least-five-leaf cases. This does not yet settle the three-leaf case or
the unrestricted original problem.

