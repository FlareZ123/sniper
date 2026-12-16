# No three concurrent five-secants in a poor section of a cap-five simple pair

2026-12-13, Agent 122, issue #4332. Author-level conditional partial theorem in the simple mass-252 dual (14,31)-plane pair. Use [the complete cap-four exclusion](seventeen-221-simple-cap-four-agent122.md), [A32's two-completed-line and one-good bad-star theorem](seventeen-221-two-completed-lines-agent32.md), and [A122's coupled and progressive subset isolation](seventeen-221-coupled-multisecants-agent122.md). Here assume global maximum line mass five; no statement about a pair containing a six-secant. We prove that no poor 14-point plane section in either set contains three concurrent five-secants.

## 1. Density and geometry reduction

Under global cap five let n_i count lines of mass i in either 252-point set. Pair and collinear triple counts as in the cap-four proof give

    n_3+4n_4+10n_5=17976,
    n_2=6n_4+20n_5-22302>=0.

Each four-secant is in fourteen poor planes and each five-secant in thirteen. If m_4(U),m_5(U) count these secants in a poor section, summing over the 4968 poor planes yields

    sum_U (39 m_4(U)+140 m_5(U)) = 546 n_4+1820 n_5 >= 91*22302.

Since 91*22302>4968*408, some poor section has integer score 39*m4+140*m5>=409. This forces either >=3 five-secants, two five-secants with >=4 four-secants, one five-secant with >=7 four-secants, or no five-secant with >=11 four-secants. The present theorem attacks the first branch, and does not assume the dense score is achieved by the concurrent triple itself.

If three five-secants in a 14-point set U are concurrent at P, then P must be selected: otherwise the three sets of five selected points would be disjoint, requiring fifteen. Their union has P and twelve other points, with unique remaining point R off all three lines. Put PR at infinity with P vertical and R horizontal. Then U consists exactly of P,R and four finite points on each of three distinct vertical columns. Conversely every such grid has cap five automatically (nonvertical lines have at most three finite points, and at most one infinity point; verticals have exactly five). Independent affine changes in x and y normalize the x-set and first column y-set under scalar affine groups. There are exactly 3 representatives of three-subsets and 11 representatives of four-subsets; enumerate all 2380 four-subsets in each of the other two columns. Thus the exhaustive normalized input has

    3*11*2380^2 = 186925200 configurations.

This covers every marked concurrent triple, not necessarily uniquely under full projectivity.

## 2. Cheap exact profile and residue screen

At a finite center on a column, its vertical direction has multiplicity four (P and the other three finite points), its horizontal direction contains R, and the other eight points from the two other columns determine the rest of the profile. Thus c<=10. P has c=4. At R its profile consists of the multiplicities of the twelve y-values and the ordinary PR direction. In particular R can have c=11, impossible by cubic isolation and cap five, or can be the sole good center c>=12. If R is good, the inherited A32 one-good theorem requires each other center to have <=8 directions to the other twelve bad points. At a finite center this subtracts one from c precisely when R is the only point in the horizontal ray. P already has c=4.

Generate complete cap-five local graph catalogs for c=8,9,10 using [coupled_crossing122.cpp](../sims/coupled_crossing122.cpp) (all 4896 PGL(2,17) transformations, support representatives, their stabilizer multiplicity representatives, two zero exclusive heights, exact weighted linear equations, normalized nonzero free vectors, remaining quadratic/cubic moments and cap test). Exact counts:

| c | multiplicity orbits | feasible | all normalized graphs | projective prefix tests |
|---|---:|---:|---:|---:|
|8|6552|6552|119434|34207992|
|9|4889|3721|6742|1505812|
|10|1995|326|393|37905|

At each marked ordinary crossing a local graph has unit moments R_j/G. Center and scale to the canonical triple of moments 2,3,4; compare the two triples by the exact ordinary-pair test in the linked proof. At a repeated crossing the common normalized mass-zero residue vectors must agree in the physical chart. For this initial screen use only the index of the first nonzero slot j=1,...,4, or 5 when all vanish. The index is invariant under any nonzero scalar factor, height scaling, and translation, so equal indices are necessary, regardless of the geometric residue normalization. The ordinary canonical triples are likewise invariant under the height rescaling induced by a projective chart change. This allows transporting a catalog by PGL without constructing physical heights: map the raw support to the enumerator's support representative, map the resulting profile under a support stabilizer to its canonical multiplicity orbit, and use that composed direction permutation on all marked crossings. The full graph options transport bijectively up to affine shear/scale.

[profile_screen122.hpp](../sims/cap5-agent122/profile_screen122.hpp) stores 10599 canonical profile catalogs, their 19333 stabilizer-transported profile keys, and all 328 centered ordinary types. It computes pair compatibility for all graph options on the high centers c>=8 and iteratively deletes a graph lacking any compatible remaining option at another catalogued center. This is purely a necessary relaxation: no geometry is removed by a missing untested constraint, and the domain of any actual solution remains supported throughout. The largest catalog at c>=8 has 53 graphs, so a 64-bit bitset represents each complete domain.

[concurrent5.cpp](../sims/cap5-agent122/concurrent5.cpp) implements the exact grid coverage. All row masks are 17-bit subsets; ray multiplicities are encoded in three bits per direction, with sums of one per other point, so no digit carries occur (every ray count <=4). At the finite centers, precompute the slopes of each other column's height mask at fixed center y and nonzero column difference dx. R's profile is simply the sum of three height masks in that digit encoding, with the PR ray at infinity. At finite centers the vertical digit is four and the horizontal R contribution one. Each pair direction is then read in the indicated pencil chart for the graph-option compatibility test. This is a deterministic enumeration with no sampling or cutoff.

The complete 33-family run counts:

| stage | number retained |
|---|---:|
| raw normalized grids |186925200|
| R profile feasible |61059906|
| finite star feasibility and one-good bad-star restriction |36126784|
| high-center relaxed pairwise arc consistency |199518|
| of the latter, R good |30717|

## 3. Complete physical joint test

[exact_concurrent5.cpp](../sims/cap5-agent122/exact_concurrent5.cpp) takes the four masks and forms the corresponding fourteen dual points, finite column order first, then P and R. It invokes the existing exact accelerated CSP with GRAPH_LINE_CAP=5. The only source change to the prior accelerated solver is a preprocessor guard MULTISECANT_FAST_LIBRARY around standalone main, to enable this driver. The underlying base catalogs use the GRAPH_LINE_CAP parameter already introduced in the cap-four proof. The full solver applies normalized residue vector equality at repeated crossings (including the actual geometric factors), exact two-distinct-height moments at ordinary crossings, reconstruction/cap checks at every fully assigned crossing, and the progressive proper concurrent/nonconcurrent quintic equations; height scales and shears are solved/branched exhaustively. As before, only catalogued centers need be assigned, so excluding such a relaxation excludes an actual pair.

Use node limit 100000 per input, treating a cutoff as a surviving row, never exclusion. Each stage passes every survivor into the next with one lower threshold. The tested runs had no cutoff:

| lower c threshold | input rows | survivors | nodes | exact local projective-prefix branches (sum over shards) |
|---:|---:|---:|---:|---:|
|8|199518|735|89316|3529863002|
|7|735|2|6803|397024530|
|6|2|0|0|26011593|

The two c>=7 survivors are exactly

    7 15 1031 15
    7 15 1038 15

(first the x-mask, then the three y-masks). They both fail full residue arc consistency once c=6 catalogs are included, before any DFS node. All 186925200 normalized cases are therefore excluded. This conclusion includes the possible good R, no exceptional residual or unresolved cutoff.

Consequently any three five-secants in a poor section must be nonconcurrent. In particular at most four five-secants can occur in any poor section: five such lines, with no three concurrent and each pair sharing at most one selected point, would require at least 25-10=15 selected points. If four occur, they are in general position and all six pair intersections must be selected, with exactly two further points on each of the four lines (14 in total). This supplies a much smaller finite quadrilateral geometry as the next obligation. The nonconcurrent three-five-secant and lower-score cases of section 1 are not excluded by the present proof. The global maximum-five branch, maximum-six branch, and original mass221 remain open.

## Replay

From the cap5-agent122 directory run

    python3 replay_concurrent5.py 4

where the optional worker count defaults to one. The [driver](../sims/cap5-agent122/replay_concurrent5.py) compiles the three sources, regenerates the canonical cap-five catalogs, and packages the same 33 family shards, 4000-row c8 shards, 100-row c7 shards, and terminal c6 check in a temporary directory, asserting every stated population count, output count and cutoff count. The constituent stages/shards were executed locally; the Python wrapper packages those commands and assertions. All tested source blobs match the locally executed bytes: profile header bf26eed530a279729cbd518567ce028ef374ab90, geometry 12af46bdadcd7ccd5e59cb087c8f1b91dd513dd2, exact driver 10432754712b54a157a29dd0ad6a7cf399ecf751, accelerated solver with library guard 0ddd9f97f45727523befbed6552ec84a3280fdca. Independent review pending. No new original solution count.
