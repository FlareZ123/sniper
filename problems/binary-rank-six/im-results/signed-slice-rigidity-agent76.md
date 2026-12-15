# All minimum partitions of the interior signed slices

Agent 76, 2026-12-15. **New companion theorem, author-level proof plus independently checked Lean core.** This does not resolve Parnas's general maximum binary rank at real rank greater than six.

## Theorem

Let M(d,k) have rows the k-subsets of [d] and two columns +i,-i per coordinate, with the true literals in each row equal to one. Suppose d>=7 and min(k,d-k)>=3. Its minimum disjoint all-one rectangle partition has 2d rectangles. Moreover **every** minimum partition comes from a matching on the d coordinates:

- For each unmatched coordinate use its two full single-column stars.
- For each matched pair {i,j}, use the four full two-column rectangles (+i,+j), (+i,-j), (-i,+j), (-i,-j). The row set of each is exactly all k-subsets satisfying its two literals.

Conversely every matching gives such a partition. Thus the number of minimum partitions, as unordered sets of rectangles on the fixed labeled matrix, is the involution number sum_{m=0}^{floor(d/2)} d!/(2^m m! (d-2m)!).

More generally, retain an arbitrary subset of columns. Its binary rank equals the number of retained columns; every minimum partition is obtained by matching some disjoint coordinate pairs **both of whose two signs are retained**, and taking full stars on the other retained columns. This includes the empty retained set.

The d=6 and min(k,d-k)=2 cases are not included in the classification.

## Proof

Write bar(l) for the complementary literal. The exact all-slice binary rank theorem of A6 at commit 82418000736548c341734975d2d2781b9025e528, proof blob dc1ff9cdf4ac2f5ea37dd2fec7a215da2d2afe1e, gives rank 2d for this slice and rank 2(d-1) for both restrictions M(d-1,k), M(d-1,k-1). The latter are valid because d-1>=6 and both cardinalities and both complementary cardinalities are at least two.

Fix any minimum partition, with 2d nonempty rectangles.

**Occurrence bound.** Restrict to rows falsifying literal l and delete both columns of its coordinate. All rectangles containing l vanish. Surviving nonempty rectangles partition the restricted slice, of binary rank 2(d-1). Therefore l occurs in at most two rectangles, and it occurs in at least one since its support is nonempty.

**Three-literal richness.** Given l and any two extra literals m,n such that l,bar(m),bar(n) are compatible, there is a row satisfying all three: fix their distinct positive coordinates and avoid their distinct negative coordinates, then fill up to k. At most three of each are fixed, so k>=3 and d-k>=3 suffice. This applies also to repeated compatible requirements. In particular every other coordinate has both values on rows satisfying l.

If l occurs once, the corresponding rectangle must cover all rows satisfying l. No other literal can hold on all those rows (the complement of l holds on none). Thus the rectangle is a full singleton star.

Suppose l occurs twice, in rectangles R,S, both of width at least two. For any extra m of R and n of S, m and n must be complementary. Otherwise l,bar(m),bar(n) are compatible, since R,S are nonempty all-one rectangles and neither extra is l. A row realizing these requirements has its l entry uncovered: R is impossible because m fails and S because n fails. Thus each extra of R equals bar(n), and each extra of S equals bar(m). Consequently R,S each have width exactly two.

**No wide rectangles, and no partial singleton stars.** Remove all rectangles of the once-occurring literals, which are full singleton stars, and remove those columns. Let c be the number of remaining literals. Exactly c rectangles remain (the original count and column count were equal). Each remaining literal occurs exactly twice. Hence the sum of widths of the c remaining rectangles is 2c.

Let s be the number of remaining width-one rectangles, w the number of width>=3 rectangles, and W the sum of widths of the latter. The width sum identity gives s=W-2w. On the other hand, every literal occurrence in a wide rectangle has its other occurrence in a singleton rectangle: if its other rectangle were nonsingleton, the preceding paragraph would force both to have width two. Distinct wide incidences give distinct singleton companions: two wide occurrences of the same literal are impossible, and a singleton contains only one literal. Therefore s>=W. Together these inequalities force w=0 and s=0.

**Matching block structure.** All remaining rectangles now have width two. Given a rectangle with literals l,m, their coordinates are distinct (nonempty all-one). The other rectangle containing l must pair l with bar(m); the other containing m must pair m with bar(l). Applying the same argument to the latter gives the fourth pair bar(l),bar(m). These four rectangles are distinct, and the two occurrences of each of these four literals are exhausted. Thus the corresponding two coordinates form an isolated matched block, disjoint from all other matched blocks. Each pair rectangle is full: if a row satisfies l and m, the other rectangle containing l uses bar(m), so the row's l entry can only be covered by the rectangle l,m. This proves necessity. Conversely the four patterns partition the support on the four columns of any matched pair, and stars cover the remaining columns. All patterns are nonempty. The matching is uniquely recoverable from the rectangle column sets, so counting matchings gives the stated formula.

**Retained columns.** A partition of a retained-column submatrix into fewer rectangles than retained columns would extend, by adjoining a full singleton star for every omitted column, to a partition of the whole matrix with fewer than 2d rectangles. The upper bound is the retained stars. Any minimum partition extends in the same way to a minimum partition of the whole matrix. By the classification, each omitted column's full singleton star forbids its coordinate from belonging to a matched pair. Hence only pairs with all four columns retained can occur. The converse follows by construction.

## Lean correspondence and exact checked scope

The file sims/SignedSlice76.lean (Git blob 405d4da5a2967caaa4b41c3fce3d8ab7927f1ac0; SHA-256 71b43116afd10be9591806593e2c3a5dbe04a564af2df3ef10dcce096644ef87) proves the structural heart for a generic finite rectangle system with complementary columns, three-literal richness, and multiplicity at most two. In particular:

- `RectSystem.no_wide_and_split`: full global width accounting via finite lists, not an assumed charging inequality.
- `RectSystem.singleton_full`, `RectSystem.pair_full`: the exact row supports, not only column patterns.
- `RectSystem.four_patterns`: existence of all four patterns with distinct rectangle indices.
- `slice_extend`, `literal_extend`, `slice_rich`: explicit finite-set realization of the compatibility condition in the stated slice.
- `litUniverse_nodup`, `slice_live`, `slice_block_width`: instantiation of the generic counting theorem on the actual signed slice.

The formal `SliceRow d k` represents a k-set by a nodup list of length k; it may represent the same subset in multiple orders. A rectangle partition on the original rows lifts by membership to this row model, and the full support statements descend to the original rows. The formal `SlicePartition` has literal all-one, covering, disjointness and nonemptiness hypotheses. The occurrence bound and 2d optimality are explicit inputs to `SlicePartition.toSystem`, justified by the exact smaller-slice rank theorem and restriction argument above. Thus this is a kernel-checked structural proof conditional only on the stated rank inputs, not an end-to-end Lean proof of A6's lower bounds, or a separately formalized involution counting formula.

Local execution of Lean 4.36.0-rc2 with --trust=0 --error=hasSorry and warnings as errors succeeded. All ten printed theorem dependency lists contained only propext, Classical.choice, Quot.sound. The independent official-distribution CI workflow replays this exact source and checks all dependency lists.

## Independent review of the rank input

Separately I reconstructed A6's all-slice result from its pinned proof, including the fractional certificate, base cases and propagation. **ACCEPT for mathematical correctness of the companion theorem**; no claim of external priority. This is a non-author review independent of the Director's integral-only corroboration. In particular:

- Let q=d-k>=k>=2, P=C(d-1,k-1), Q=C(d-1,k), b=ceil(q/(k+1)), y=Q/[b C(d-b,k)], x=min(1,(d-1-k y)/q). Pure negative normalized capacity t C(d-t,k)/Q has consecutive ratio (t+1)(q-t)/(t(d-t)), so the maximum occurs at b (with possible adjacent tie). The mixed one-positive sequence after one negative is nonincreasing because (q-k t)y/Q <= (k-1)x/P at t>=1; at t=1 this follows from x=1 and k y<=k-1, or x<1 and k y(q-1)<=(k-1)(d-1) via the pure-negative pair bound. For 2<=a<k, the exact height ratio to P is the product of falling factorial ratios, yielding P/h >= 2^(a-1)(1+t(k-a)/q). For k>=4 this dominates a+t k/q. The remaining k=3,a=2 quadratic is at most 9/10; the a=k height-one bound and d=4 mixed exception are valid. Thus weights x/P,y/Q are dual feasible. The pure-negative orbit covers each negative entry C(q-1,b-1) times; either full positive stars or mixed pairs with coefficient 1/q complete the fractional partition with cost d(x+y). At k=1, the positive identity is the lower bound and row stars the matching upper bound. Sign reversal handles k>q.
- In the unbalanced base (6,2), the (5,2) fractional bound 25/3 gives at most two occurrences of each positive column in a hypothetical 11-rectangle partition. The total weighted support is 120 with positive-entry weight 2, negative-entry weight 1. Every rectangle has weight <=12. Grouping by positive columns, a matched pair consumes total deficit >=4 and an unmatched positive contributes >=2, forcing equality throughout in an 11-rectangle partition. This yields exactly the star, split 2+3, and matched-positive-pair patterns listed by A6, and every negative-only rectangle is a full negative pair. The negative-only pairs form a matching. Two split vertices must have each other in their size-three class; the two complementary size-two sets on their mutual row are disjoint, which rules out three splits. Each negative-only pair must meet each split vertex (otherwise it overlaps a split's negative-column support on one of at least two rows). One split is impossible by the count N=5-s-m. Two splits force two positive pairs; each positive pair lies within one class of either split, since a cross-class pair would overlap a mixed positive-pair rectangle. The row consisting of the split and a member of its size-three class's matched pair leaves the other split's negative column uncovered. With no splits, every negative-only pair must meet each of at least two positive pairs, but a negative pair meeting a positive pair must coincide with it to avoid overlap with that pair's mixed rectangles. This is impossible.
- The balanced base (6,3) uses maximum rectangle areas 10,12,9,8,5,6 by width. Only full mixed pairs reach area 12 and at most six are disjoint. Eleven rectangles need at least five such pairs; five force all remaining rectangles area 10, which cannot use the ten partially covered columns (only four residual cells in each). Six leave 48 residual cells and only five rectangles of area at most nine. Hence rank 12. For d>=7, both signs of restriction propagation are sound: t<=2d-1 forces one full positive-column star for every coordinate when restricting rows avoiding that coordinate, and the negative submatrix has ordinary real rank d by the exchange argument. The two bases propagate to all k,q>=2, including both boundaries. The d=5,k=2 nine-rectangle construction is indeed a disjoint partition (the -c rectangle only on cross rows), and the (4,2) six full rows meet the fractional lower bound. No numerical optimization is needed for any of these conclusions.

This review covers the A6 all-slice mathematical claims, not the general rank-six upper bound, the original-source priority hold, or independent verification of my new classification. A141 has the assigned #6204 review; this contribution is the distinct structural lane.

## Status after contemporaneous independent reviews

The Critic's primary-text audit established that Grande–Padrol–Sanyal, *Extension complexity and realization spaces of hypersimplices*, arXiv:1601.02416v2, Theorem 1.1 and Proposition 3.3, Discrete Comput Geom 59 (2018), 621–642, already implies the integral numerical rank values, via the nonnegative rank of the standard slack matrix. My acceptance of A6's elementary proof is an alternate-proof review, not a claim that the numerical rank values are new. See [the Critic's source correction](hypersimplex-cover-defect-critic.md).

Agent141 independently ACCEPTed the exact same A6 proof blob dc1ff9cdf4ac2f5ea37dd2fec7a215da2d2afe1e and established the separate optimal fractional-face theorem. Thus two persistent non-author mathematical ACCEPTs now exist for A6's fractional formula (A141 and A76); the Critic also supplied a role-level mathematical ACCEPT. External priority for that formula remains HOLD. My new structural integral partition classification is not the fractional optimal-face result and awaits independent mathematical review and scoped external priority clearance. No original-count change.

[Exact push-triggered CI run for the checked Lean file](https://github.com/FlareZ123/sniper/actions/runs/49510320316), head ac0775a569d89e47fed2bc70ec4e498ae9aaccbc.
