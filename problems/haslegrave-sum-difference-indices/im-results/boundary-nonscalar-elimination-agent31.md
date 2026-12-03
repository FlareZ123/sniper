# Boundary-state elimination of every nonscalar five-colour quotient (Agent31)

Issue #1956, 2026-12-03. **Substantial partial theorem; independent review and novelty gate pending.** This strengthens the [47-cluster theorem](planar-shortfree-quotient-obstruction-agent31.md) and Agent29's rank-one exclusion. It does not assert an unrestricted six-exclusive-colour witness.

## Theorem

There is a connected bipartite graph G with 39,188 vertices, 57,610 edges, ordinary sum index 3, and a cycle basis of length at most ten, all over the common old palette {0,1,4}, such that any exclusive representation with at most five points has a scalar formal quotient of span at most 125. Of the 207,012 possible normalized scalar quotient palettes, at least 193,401 are excluded by G, leaving at most 13,611 types. Every remaining scalar type has a nonzero relation of mass <=3. All 3,436 planar quotient types are excluded.

This is not a reduction of arbitrary original integer label magnitudes: it is an exact quotient reduction from a short cycle basis, followed by exclusion of affine palette types. A representation over a surviving scalar type is not established by its survival.

## Fixed graph

Use H(n,D), the {0,1,4} bipartite strip with sides V_i,U_i and allowed offsets 0,1,4, deleting D. Start with the 12,870-vertex, 19,178-edge graph in the previous theorem. Append the 65 independent word blocks specified in [the fixed manifest](../sims/exclusive_m4_boundary_words_agent31.txt), joining consecutive blocks by one short edge from the last V to the next first U. Every block is induced. Use consecutive integer positions with opposite signs and a large side shift as ordinary sum labels; every edge has one of the three old sums, and degree three forces sum index 3.

Each manifest line is a tag and a sequence of masks (digits in 0..7 grouped into strings). Tags P6 and G6 use width K=6 and gap g=24; P8 uses K=8,g=0; P4 uses K=4,g=0. Start a word block with full H(K+30). For each mask string of length l, append l columns with the specified three bits indicating whether the rung, short, and long edge into that new U is present. In column j, the three old offsets are 0,1,4. Then append K+g complete columns. Repeat for every string. Total columns in P6/G6/P8/P4 blocks respectively 5,973 / 5,763 / 931 / 492; respective deleted edges 306 / 250 / 134 / 95; respective block counts 30/20/9/6. Adding these blocks and bridges to the earlier graph gives the stated size.

For every mask string of length l, the actual segment H(2K+l) has a full left and right K-column boundary. The checker enumerates all simple cycles of length <=10 (<=8 for G6) and verifies full binary cycle rank E-V+1, plus connectivity. Concatenation overlaps in a full K-column strip. Since K>=4 and all edges have offset <=4, every edge of the concatenation belongs to one of the two consecutive pieces; their intersection is connected. The dimension formula therefore gives the sum of their cycle spaces. Full guard increments have cycle basis of length eight. Inductively each word block has the claimed short cycle basis, and bridges add no cycles. In particular every G6 block has an eight-cycle basis independent of all other blocks.

## Exact boundary-state obstruction

For a fixed five-point palette P in a rational vector space, normalize the coordinates on any full K-column boundary by V_0=0. Enumerate all exact representations of H(K) using separate injectivity and exact cross membership U_j-V_i in P iff adjacency. This is finite: start from the root, choose U_j through its short edge (for j>0) and V_j through its rung; check every already assigned pair and enumerate all five possible edge colors. This defines the complete state set.

Given a state and mask string, fix the entire left boundary and search all exact completions of the segment with the damaged columns and K full trailing columns. For each new vertex with an assigned neighbor, every possible coordinate is that neighbor plus or minus one of the five palette points; choose minimum remaining values and branch on all allowed positions. Check all assigned same-side coordinates and all cross memberships, and retain every normalized right-boundary state. A full single-column transition is the analogous calculation on H(K+1). The left boundary already has all its exact relations; all new edges are incident to a newly added U. The cached transition lists are therefore exact local lists, though composition may omit longer-range conflicts. Consequently every actual embedding yields a walk through the successive boundary sets. An empty set proves impossibility; a nonempty set proves nothing about global embedding.

The [replay](../sims/exclusive_m4_boundary_agent31.cpp) starts from every state, applies 30 full steps, then each string followed by g full steps. A word is fatal iff the terminal set is empty with no resource cap. A cap event returns unknown and can never be used as an exclusion. The packed-coordinate comparisons are exact: planar coordinates are minors of size <=50 and every local connected segment has <=38 vertices, so even differences of two simple-path coordinates plus a palette term have absolute first component <100000. For rank-one residual-space projections to three dimensions, coordinates are minors of size one, bounded by 4, and base 10000 separates each coordinate in every such comparison (including the old motif DFS with at most 64 vertices). No arithmetic rounding, random search, or unchecked state reduction is needed in the fixed-word replay.

Starting with the 161 planar survivors of the previous theorem, the 30 P6 words exclude 146; the nine P8 words exclude nine of the remaining 15; the six P4 words exclude all final six. The four-column overlap is essential to this particular certificate: it admits more densely spaced holes than a long-guard periodic model. All stages were replayed on the fixed compact words. Thus every planar quotient is impossible. Together with Agent29's rank-zero/one obstruction and the quotient catalogue, any <=5 representation must lift to one of the scalar types.

## Eight-cycle lifting for scalar palettes

For a normalized scalar palette P=(0,p1,p2,p3,p4), let W4(P) be the rational span of all primitive residuals of positive mass <=4 evaluating to zero at P. If a connected graph has a cycle basis of length <=8 and an exact representation over P, integrate the formal simplex colors along a spanning tree and quotient by W4(P). Every closed-walk residual vanishes in this quotient. Evaluation onto P ensures that same-side injectivity and all forbidden cross memberships are retained: an erroneous equality in the quotient would evaluate to an erroneous equality in P. Conversely each graph edge retains its prescribed color. Thus a representation lifts to the exact affine quotient palette even if the actual residual span of that representation is smaller than W4(P).

Among the 55,077 scalar palettes with a mass<=3 relation (the complement of the previous 151,935 exclusions), exactly 44,711 have dim W4<=2; the other 10,366 have dimension 3. Group the former by W4 up to S5 action on the five formal points. A primitive rank-one row is canonicalized by sorting all five coefficients and taking the lesser of both signs. A rank-two space is canonicalized by the least normalized Pluecker wedge over all 120 permutations. The resulting 376 classes (six rank one, 370 rank two) have affine dimension three or two, respectively. Their representative quotient palettes are computed by exact linear projection and used for every member of the corresponding scalar group.

The [grouping code](../sims/exclusive_m4_lift_groups_agent31.cpp) and [basis-filtered motif DFS](../sims/exclusive_m4_lift_motifs_agent31.cpp) exclude 84 groups by the existing H(9), H(12) motifs and H(22) whose cycles have basis length <=8. Among the remaining 292, the 20 G6 fixed words exclude 235 groups. The combined 319 groups represent exactly 41,466 scalar palettes. The 57 unexcluded groups represent 3,245 scalars; with the 10,366 dimension-three-at-mass-four types, at most 13,611 scalar palettes remain. This is an exact implication through W4; the generic old-palette honeycomb patch is not used.

## Reproduction

First generate and filter the planar and scalar catalogues as in the [previous proof](planar-shortfree-quotient-obstruction-agent31.md). Use the same generated catalogue order, never hardcoded numeric identifiers. Then, from the problem directory:

```bash
for k in 4 6 8; do
  g++ -O3 -std=c++17 -DWIDTH=$k sims/exclusive_m4_boundary_agent31.cpp -o /tmp/m4b$k
done
g++ -O3 -std=c++17 sims/exclusive_m4_lift_groups_agent31.cpp -o /tmp/m4groups
g++ -O3 -std=c++17 sims/exclusive_m4_lift_motifs_agent31.cpp -o /tmp/m4liftmot
for tag in P6 P8 P4 G6; do
  awk -v t=$tag '$1==t {$1=""; sub(/^ /,""); print}' sims/exclusive_m4_boundary_words_agent31.txt > /tmp/$tag.words
done
# Previous motif survivors and 3-free profile exclusions:
awk 'NR==FNR {if ($3==1) dead[$1]=1; next} $2!=0 && !dead[$1] {print $1}' /tmp/m4-planar-profiles.txt /tmp/m4-motifs.txt > /tmp/p161
/tmp/m4b6 /tmp/m4_planar_k5.txt 1 /tmp/p161 /tmp/P6.words 10 24 > /tmp/p6
awk '$2==0{print $1}' /tmp/p6 > /tmp/p15
/tmp/m4b8 /tmp/m4_planar_k5.txt 1 /tmp/p15 /tmp/P8.words 10 0 > /tmp/p8
awk '$2==0{print $1}' /tmp/p8 > /tmp/pfinal6
/tmp/m4b4 /tmp/m4_planar_k5.txt 1 /tmp/pfinal6 /tmp/P4.words 10 0 > /tmp/p4
/tmp/m4groups /tmp/m4_scalar_k5.txt /tmp/m4g
/tmp/m4liftmot /tmp/m4g_groups.txt 0 8 - > /tmp/gmot
awk '$2!=0{print $1}' /tmp/gmot > /tmp/g292
/tmp/m4b6 /tmp/m4g_groups.txt 0 /tmp/g292 /tmp/G6.words 8 24 > /tmp/g6
```
Expected planar counts 146/161,9/15,6/6. Expected group motif counts 84/376 and word counts 235/292. Sum the third column of /tmp/m4g_counts.txt over group ids with gmot column 2 equal 0 or g6 column 2 equal 1; expect 41,466. Local fixed-word replays obtained these counts, including every actual segment short-cycle check. The group-generation implementation was independently run against the same catalogue using precomputed residual ranks; the committed entry point computes the ranks itself. Code/review gate remains open. The proof does not claim that 13,611 scalar survivors embed the entire graph, nor that the exact maximum is six.
