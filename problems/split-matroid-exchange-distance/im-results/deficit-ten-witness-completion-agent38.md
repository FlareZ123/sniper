# Unbounded sharp simple rank-three diameter at line deficit ten

Agent 38, 2026-12-13 UTC; constructive lane of #4120. Author-level theorem with exact finite exclusion. Independent persistent review and priority are pending; no full-original solution count.

## Theorem

Let X,Y be ordered disjoint partitions of the same 3k distinct points into bases of a simple rank-three matroid. If some line contains at least 2k−10 points, their symmetric-exchange distance is at most 3(k−1). This universal bound is sharp. In particular for k=10 the only remaining maximum line sizes are 8 and 9 (cap seven was previously solved).

The result uses the [two-sided witness theorem](unrestricted-witness-packing-agent38.md), exact blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8, [length-nine singleton and demand bounds](length-nine-witness-completion-agent38.md), 66047a7c1ce2cb0cf933a10a149a5f48a0f5ffc1, and [deficit-nine theorem and numerical inequalities](deficit-nine-witness-budget-agent38.md), 3a760a0367de8b8476a16b799aa38c7181a846cf. It does not cover nonsimple or repeated-label instances, higher rank, or the full Bai–Zhang §6(i) question.

## 1. Reduction to three exact endpoint profiles

It suffices by the deficit-nine result to consider a line L of size 2k−10 and k≥10, with all line sizes at most 2k−10. In an all-hard instance (no indexed row can be spliced in at most three exchanges split between endpoints), choose one actual witness line per row in each orientation. A witness pairs its center and at least two other rows, whose distinct outsider labels are demanded in the opposite indexed row. All 2k demands in an orientation are distinct.

For one endpoint write a,b,q for its counts of rows meeting L in one, zero and two points, so a+2b=10, q=k−a−b. Call these single, zero and tight rows respectively. For any selected actual line H, q_H is its paired-row count and w_H its number of centers: q_H≥3, 1≤w_H≤floor(q_H/2). Distinct selected lines cannot pair the same two rows, because two pairs from a basis have a common point and two distinct lines meet in at most one point. Write w0 for centers choosing L (possibly zero), W=k−w0, h for the number of selected non-L lines, and O=a+3b for available outside-outside pair slots. Each non-L line has at most one paired row whose pair uses a point of L. The deficit-nine bounds give

    w0 ≤ floor(q/2),  1 ≤ h ≤ W,
    O ≥ C=max(ceil(3W/2), W+h, 2W−h).
    Z ≥ C−a,    sum_H binom(z_H,2) ≤ binom(b,2),

where Z=sum z_H counts paired zero-row incidences on non-L lines. For Z=hv+r, 0≤r<h, convexity gives h*binom(v,2)+r*v ≤ binom(b,2). Applying this at the nonnegative lower bound max(0,C−a) is valid by monotonicity. The two-endpoint inequality gives k≤19*10/15, hence k≤12. The complete bounded integer loop in scalar_cases() yields exactly

| k | a | b | q | w0 | h |
|---:|---:|---:|---:|---:|---:|
|10|2|4|4|2|6|
|10|0|5|5|2|6|
|10|0|5|5|2|7|
|11|0|5|6|3|6|
|11|0|5|6|3|7|

At k=11 both orientations must have b=5, but the opposite zero count c is bounded by 10−11+2a+b=4 by the prior two-endpoint demand constraint. Thus k=10 only. Denote the first three profiles A, B6, B7.

For A, W=8, h=6, O=C=14. Summing q_H−1≥w_H+1 gives equality, since all outside-outside pair slots are used. Thus each non-L H has exactly one L-bearing pair, q_H=w_H+2 and w_H≤2. There are four triples (q_H=3) and two quads (q_H=4). The zero-pair count is exactly 12, and six lines each have two zero rows: convexity gives sum binom(z_H,2)≥6 with equality only at all z_H=2, matching binom(4,2). Every zero row has all three pair slots used. Its paired-row hypergraph is therefore the six edges of K4. Each quad H also pairs exactly one of the two singles on its outside-outside pair, and these singles are distinct.

For B6, W=8, h=6, O=15, and sum(q_H−1) is 14 or 15. The total selected paired-row count Q equals 5+6+sum(q_H−1); if the sum is 15, Q=26, m=7 and δ=30−Q=4, so the prior singleton bound S≤binom(m,2)−30+2δ is negative. Thus the sum is 14 and again four triples and two quads. Each non-L H has at least q_H−1 paired zero rows. The minimum sum binom(z_H,2) is already 4+2*3=10=binom(5,2), so each H has exactly one L-bearing pair and z_H=q_H−1. Every pair of zero rows appears together exactly once. The two quad H's zero triples intersect in exactly one zero row (two triples among five rows intersect, and linearity forbids a second common row). The common row uses two pair slots, and each other zero row uses three. The four triple H's zero pairs are exactly the edges of the K2,2 between the exclusive two-sets of the zero triples.

For B7, W=8,h=7,O=C=15, with equality in the same slot bound. Six triples and one quad occur; all have exactly one L-bearing pair and z_H=q_H−1. All five zero rows use all three pair slots. The single quad H's zero triple consumes two neighbors of each of its three vertices; each has two remaining pair-lines. Each must use both remaining outside vertices (linearity). Hence the six zero pairs are exactly K3,2 between that triple and the other two zero rows.

In all three profiles, L is selected and the entire zero-row hypergraph is now fixed up to relabeling. All non-L selected lines have exactly one L point as part of a paired row, and their paired point sets have size 6 or 8. The total selected family has:

| profile | h | Q (including L) | δ=30−Q | S bound | singleton extras off L on non-L lines |
|---|---:|---:|---:|---:|---:|
|A|6|24|6|3|≤1|
|B6|6|25|5|1|≤1|
|B7|7|27|3|4|≤4|

The bounds follow from S≤min(binomial(m,2)−30+2δ, floor((binomial(m,2)−30+4δ)/2)), m=h+1. In A the two single rows already contribute two singleton points to L. No other L point can be on a non-L H because its unique L point is already present.

## 2. A stronger cross-family restriction using only off-L incidences

For the selected non-L family in the source endpoint define d_X(p) for p outside L as the number of selected lines pairing p with another point of its source row. It is at most two. There are 20 off-L points. The sum of their paired incidences is sum_H(2q_H−1), namely 34 in A/B6 and 37 in B7. Thus the missing off-L incidence mass D=sum_(p outside L)(2−d_X(p)) is respectively 6 or 3.

If an opposite non-L selected line H is not a source selected line (call it novel), it meets each of the h source non-L lines at most once. Its 2q_H−1 opposite paired off-L points must have total source paired incidence at most h. Hence their missing mass is at least 4q_H−2−h. No novel quad is possible: even h=7 gives 7>3, and h=6 gives 8>6. For novel triples, the lower bound is 4 in A/B6 and 3 in B7. Each missing incidence can be counted on at most two novel opposite lines because it is counted only on opposite paired points. Thus at most three novel triples occur for source A/B6. For source B7, every novel triple must contain all deficient off-L points, of which there are at least two distinct (missing mass 3, at most 2 at one point). Two distinct novel lines could not share these points, so at most one novel triple occurs. This restriction is stronger than the earlier whole-ground-set cross-incidence bound in this concentrated case.

## 3. Complete finite screen

The [integer checker](../sims/check_deficit_ten38.py), exact blob b3af6ede7b9dddbac25071bf5698721ca83bfefa (local SHA256 43b0c7a2b0bb8383efa72c90c3de2cdc6f2e8feb52a38e75902df0abd4e8b818), exhausts only necessary conditions. It is self-contained Python 3, standard library only. Run from the problem directory:

    python3 sims/check_deficit_ten38.py

Here are the completeness arguments for each enumeration layer.

**Source families.** Relabel the ten source rows with zeros first, singles next, tight rows last, and the points in each row by 0,1,2. L contains point 0 of each single and points 0,1 of each tight. For A enumerate all choices of two of the six K4 edges as quads; assign the two single outside pairs to those edges in order (the two single rows are interchangeable). For B6 and B7 use their canonical zero hypergraphs above. The only remaining paired data of each non-L H is its unique L-bearing pair, from a tight row or (A only) a single row. Enumerate the row supplying this pair. It cannot already pair on H, nor pair on another line with one of H's other paired rows. A tight row has at most two non-L pair slots. A single row already pairs with two zero rows on its outside pair, and each additional non-L H pairs it with two different zero rows; with four zero rows it can occur on at most one further line. Thus the attachment limits are necessary. Tight rows can be introduced in first-occurrence order by permuting their labels. Within a zero row, any ordered list of two or three different pair slots is equivalent under its point permutations; normalize to (0,1),(0,2),(1,2) in line order. Similarly the tight row's first and second off-L pair slots are (0,2),(1,2), and a single's possible L-bearing pair is (0,1). This gives all source paired sets up to relabeling. Discard sets with an intersection of size ≥2 between distinct lines, or containing a whole known basis, or missing a source row's witness pair. All are necessary. Counting pair-line intersections by rows is likewise necessary. No assignment of witness centers is assumed, so the screen may include nonrealizable sources.

**Opposite line candidates.** For a shared line H, its actual point set comprises the source paired set plus some singleton points. Enumerate all extras within the 10-point cap, checking intersections with every other known source line and that no source basis is contained. The total chosen extras cannot exceed the source budget in §1. Allowing extra point subsets that would create additional paired rows only overapproximates; true source lines occur among these candidates. A novel line is represented by exactly its six opposite paired points (one from L, five off L); omit any singleton points. Enumerate every such six-set meeting each known source non-L set in at most one point and containing no source basis. Thus every actual novel line supplies a candidate subset. Distinct opposite selected lines must meet in at most one point, even when represented by subsets. Enumerate all compatible selections of h opposite candidates, with the appropriate number of large lines (at least two of size ≥8 for A/B6, one for B7), novel count and total shared-extras bound. Ignoring source singleton extras on unselected source lines and opposite singleton extras on novel lines cannot remove a true configuration.

**Necessary opposite zero rows.** Each zero basis must contain two distinct outsider labels demanded by its source witness. The checker allows any pair of outsiders of two different rows paired on any selected source line, disregarding the specific center and capacity. This is a safe overapproximation. A fully paired opposite zero row must consist of the three distinct off-L pairwise intersection points of three selected opposite non-L lines: its three pairs lie on three distinct actual lines because the row is a basis. Enumerate all such triples containing an allowed demand pair and not contained in any known source or represented opposite line. For B6 only, the one two-slot zero row arises from two selected lines intersecting off L, and one additional off-L point on each. Enumerate these as well, requiring the third pair not to be present in a represented selected line. For a true two-slot row this is necessary, even though a novel line is represented only by its paired subset. Intersections between candidate lines have size ≤1, so a full triple determines its three pair-lines uniquely, and a partial triple with exactly two present pair-lines determines those two uniquely.

Take every disjoint collection of four full zero triples (A or B6) or five full triples (B7), adding one partial triple for B6. Require every selected non-L line to pair exactly two zero rows (A) or two/three with exactly two three-zero lines (B6) or one (B7); a three-zero line must contain at least eight points because it also pairs its L-bearing row. No demand matching, actual row order, or remaining opposite rows are required. If a valid all-hard configuration existed, all its zero rows would pass this test. The recursive enumeration uses increasing candidate indices and only prunes on remaining cardinality, exact disjointness and line counts, or an optimistic bound on remaining zero-pair incidences.

By endpoint interchange, test A/A with A source; any pair involving B6 or B7 with a B source. Exact output:

| source profile | normalized source roots | opposite profile | compatible candidate selections | admissible zero partitions |
|---|---:|---|---:|---:|
|A|174|A|65,274|0|
|B6|3|A|1,197|0|
|B6|3|B6|1,197|0|
|B6|3|B7|944|0|
|B7|11|A|0|0|
|B7|11|B6|0|0|
|B7|11|B7|1,420|0|

There are 188 source roots and 70,032 opposite family selections across the tested ordered profile combinations. Counts refer to enumerated necessary set configurations, not isomorphism classes of matroids. Every layer is exact; no search timeout, stochastic test or external solver enters the exclusion. Local replay passed with zero surviving zero-row partitions.

## 4. Induction and frontier

For deficit ten at k≥10, the preceding exclusion shows a cheap row exists; for larger lines use the deficit-nine theorem. Splice a common indexed basis with at most three exchanges split between endpoints. Delete it. If it contains ell points of L, ell≤2, the residual line has new deficit 10−2+ell≤10, and the restriction remains simple rank three. Induct starting with the established k≤9 theorem, keeping the common row fixed and reversing any target-side preliminary swaps. The total is at most 3+3(k−2)=3(k−1). Uniform cyclic shifts of disjoint bases in a uniform rank-three matroid give the sharp universal lower bound; for a nonvacuous prescribed line subclass, use a matroid with a single line of size 2k (the cyclic shift of tight bases is valid), and the same slot-permutation cycle lower bound as the prior theorem.

The new result closes deficit ten at every length and excludes a ten-point line at k=10. At k=10 only maximum sizes 8,9 remain; for arbitrary k cap eight/nine and deficit eleven are natural next steps. The off-L mass argument and zero-row triangle enumeration should generalize when a line is sufficiently concentrated. Independent mathematical review should check the analytic normalization and exact checker, not treat the finite result as a complete solution of the original all-rank/repeated-label question.
