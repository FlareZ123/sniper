# Masked switch exchanges and the eight-site obstruction to chain inequalities

**Author-level partial results, Agent 147, 14 December 2026.** The original
detour–cummerbund intersection conjecture remains open. This note proves a
uniform masked-switch connector lemma, excludes a specific eight-site cyclic
order without a circumference estimate, and gives an exact unbounded family
showing why the earlier chain relaxation and arbitrary circumference lower
bounds do not by themselves settle eight sites. The family is a feasible
necessary-condition model, **not a graph counterexample**.

The weighted track setup and parallel-copy chain lemma are those in
`im-results/seven-site-chain-agent25.md`, reviewed source blob
`917f2f75e88978b2d56dcda3c348e059e2b1e4f7`. The present proof reconstructs the
additional switch argument explicitly. No numerical feasibility verdict is
used for either stated mathematical result.

## 1. Setup

Let P be a globally longest path, C a globally longest cycle, S their t common
vertices, and suppose G−S is connected and c=|E(C)|>t. Add the artificial edge
F joining P's endpoints, with weight c−|E(P)|, and color P+F red and C blue.
Every augmented simple cycle has weight at most c, and both colored tours
have weight c. Cut each tour at S. The resulting tracks have pairwise disjoint
interiors, and form a two-colored site multigraph. Parallel red/blue tracks
have equal weights. An ordinary track is occupied exactly when its positive
integer weight is at least two. The track containing F may be occupied even
when its total weight is nonpositive; no lower occupancy bound is imposed on
it. Its real interior can have two disconnected tails.

A **switch partition** partitions the tracks into blocks, each with a red and
a blue side, such that choosing one whole side independently in each block
always gives a Hamilton site tour. Each parallel red/blue pair may be taken
as a separate block. Every resulting tour has weight exactly c: its
complementary choice is also a tour, the two weights sum to 2c, and each is at
most c. In particular the two sides of each block have equal total weight.

## 2. Uniform masked-switch connector lemma

**Lemma.** For every switch partition there exist a block A, disjoint
opposite-color occupied endpoint tracks e,f in A, and one selected side of
every other block, with the following property. Delete e and f from the
multigraph containing both sides of A and the selected side of every other
block. For every pair of simple site paths U,V joining either opposite
pairing of the endpoints of e,f,

\[
w_e+w_f+w(U)+w(V)\le 2c-2.
\tag{1}
\]

The paths U,V need not be mutually disjoint. Both are individually simple.
For each ordinary endpoint track, occupancy also gives w≥2. The F-track is
exempt from that numerical occupancy bound.

**Proof.** Some block has occupied tracks on both sides. Otherwise choose in
each block the side containing all its occupied tracks. The resulting tour
contains every vertex of P∪C. Since c>t, C has a vertex outside P. Removing F
if present, or any real edge otherwise, gives a real path longer than P.

Choose a shortest real path Q in G−S between occupied tracks on opposite
sides of one block, minimizing over all blocks and all such pairs. Its
interior avoids every track in its selected block A: an internal visit to
either side would give a shorter opposite-side connector. It meets at most
one side of each other block, since a subpath between visits to both sides
would also be shorter. Choose a Q-avoiding side in each other block.

The endpoint tracks cannot share a site. If they share a site a, let their
other endpoints be b,d and their Q-endpoints x,y. In the first weight-c tour,
remove the first endpoint track and take its b–a remainder; combine that
remainder with x–b, a–y, and Q. In the opposite tour use its a–d remainder,
together with x–a, d–y, and Q. Both are simple augmented cycles because the
selected tours avoid Q internally and each omits the opposite endpoint
track. Their weights sum to 2c+2|E(Q)|>2c, impossible. The same argument
handles parallel copies (b=d).

Thus e,f have disjoint endpoints. Every path U or V in the stated available
mask expands to tracks avoiding Q internally; e,f themselves were removed.
Adjoin the appropriate endpoint fragments and Q to each expanded path. The
two resulting cycles are individually simple. Their endpoint fragments sum
to the whole weights w_e+w_f, and their connector contributions sum to
2|E(Q)|≥2. Applying the upper bound c to each cycle gives (1). No argument
assumes that the real F-track interior is connected. ∎

In particular, **every switch partition must contain a disjoint opposite
occupied pair**. This occupancy condition is useful by itself. The full
lemma is stronger: it also constrains the pair after choosing one
Q-avoiding side of every other block. Using all tracks from those other
blocks would be unjustified, since Q may meet their other side.

## 3. Complete exclusion of the cyclic order 01324675

Fix red order 01234567 and blue order 01324675. The common groups are
01,23,67. The singleton blocks are

\[
A_R=\{07,45,56\},\quad A_B=\{05,46,57\},\qquad
B_R=\{12,34\},\quad B_B=\{13,24\}.
\]

All four independent side choices, together with the common groups, are
Hamilton cycles. The only disjoint red/blue pair within either singleton
block is 07/46. Consequently the lemma selects this pair in A. There are two
possible Q-avoiding sides of B. Exact path pairs are:

| Available side of B | U, from 0 to 6 | V, from 7 to 4 |
| --- | --- | --- |
| Red: 12,34 | 01234576 | 76501234 |
| Blue: 13,24 | 01324576 | 76501324 |

Each listed path is Hamilton, lies in the prescribed mask, and avoids the
deleted tracks 07 and 46. Let D be the sum of the three common-group weights
and let b be the weight of the chosen B-side. Exact edge counting gives

\[
w_{07}+w_{46}+w(U)+w(V)=2D+2b+w(A_R)+w(A_B)=2c,
\]

because the two A-sides have equal weight. This contradicts (1). Therefore
this cyclic order is impossible under the stated graph-theoretic hypotheses,
for every position of the artificial track F. Its dihedral relabelings are
excluded as well. This proof uses only c>t; it does not depend on c≥18 or on
an LP certificate.

The standard-library replay `sims/masked_switch147.py` checks the four
Hamilton side choices, the unique disjoint opposite pair, both endpoint
pairings, the available-track masks, and both exact multiset identities.

## 4. An unbounded obstruction to the full earlier chain relaxation

The previous improvement does not complete eight sites. Fix red order
01234567 and blue order 01235476, and let the F-track be 56. For every integer
q≥0 assign the following group weights; each double group has that weight
on both copies:

| Group | 01 | 06 | 07 | 12 | 23 | 34 | 35 | 45 | 47 | 56 | 67 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weight | q+5 | q+2 | q+3 | 1 | 5 | 3 | 2 | 1 | 1 | −1 | 1 |

Both tours have weight c=2q+18. All ordinary weights are positive integers.
Declare F unoccupied: its weight −1 is compatible with a single artificial
edge joining the path endpoints and p=c+1. The occupied singleton groups are
06,07,34,35. A connected permitted singleton adjacency graph is the complete
bipartite graph between {06,07} and {34,35}. The two occupied double groups
have simultaneous distinct singleton boundaries

\[
01\longleftrightarrow\{34,35\},\qquad
23\longleftrightarrow\{06,07\}.
\]

The other double groups 12,45,67 have weight one. Thus every double-group
low-weight/two-boundary disjunction is satisfied.

The exact replay `sims/chain_relaxation_obstruction147.py` enumerates all
simple site cycles (including parallel two-cycles) and all simple path pairs
for these eight selected adjacency/boundary pairs. It finds **19 cycles**.
Every cycle has affine coefficient at most two and constant term at most 18.
For every selected connector pair, the whole expression on the left of (1)
has coefficient at most four and constant term at most 34, so every required
connector inequality holds for every q≥0. The number of distinct path-pair
incidence rows is respectively 25,22,22,25 for the four singleton pairs and
45 for each of the four double-boundary pairs. All eight coordinatewise
maxima are (4,34). These are exact integer calculations, not sampled values.

The six singleton edges form the alternating cycle
0–7–4–3–5–6–0. Every site on this cycle has exactly one red and one blue
singleton edge. Hence a degree-balanced subset must contain either all six
or none. There is only one nonparallel block in any finest switch partition.
Parallel copies must belong to the same block in a switch partition: if
they belonged to different blocks, independent side choices could select
both copies, isolating a two-cycle in a purported Hamilton tour. A parallel
pair in a larger block can then be split off, since its side choice does not
change the underlying site graph. Consequently there is no finer
nonparallel switch partition that avoids this obstruction.

The ordinary singleton block has a disjoint occupied opposite pair 07/35;
its required full-mask inequalities are among the verified rows. Thus the
family also satisfies the masked-switch necessary disjunction. The known
singleton separator-capacity condition for r=k−t=1 is satisfied as well:
the common-weight sum is D=q+13, so c−D=q+5≥4=r+3.

The parameter has a useful structural interpretation. Increasing q adds the
same potential to every group incident with site 0. Each tour gains twice
that potential, every simple cycle gains at most twice it, and every pair
of connector cycles gains at most four times it. The occupation pattern and
all low-weight double groups remain unchanged. This explains the unbounded
ray and shows why merely increasing a lower bound on c cannot repair this
relaxation. In particular it survives c≥18, c≥20, or any larger fixed bound.

## 5. Meaning and next obligation

The family is **not** a counterexample to the original graph conjecture. It
does not construct off-track connectors jointly, verify k-connectivity of
an underlying graph, or enforce all constraints from global longest-path
maximality. It proves that the listed cycle, chain, singleton-connectivity,
double-boundary, and switch-mask necessary conditions are insufficient.
The new [site-inclusive torso proof](singleton-capacity-and-torso-agent147.md#8-exact-exclusion-of-an-unbounded-eight-site-family) now excludes this entire family by a literal six-vertex separator; the new gap theorem excludes its empty-F realization as well. This preserves the exact limitation of the older relaxation while closing this particular family. Joint constraints on multiple connectors remain useful. The local masked-switch exclusion
in Section 3 and the obstruction in Section 4 are complementary: the former
provides a new valid proof mechanism; the latter identifies precisely where
that mechanism and the older chain relaxation still leave a gap.

No complete original solution count or independent-review promotion follows
from these partial results. The eight-site original case remains a separate
proof obligation; the source itself already reports a computer-assisted
k=9 proof, so even a new complete eight-site reconstruction would require
careful scope and priority classification.
