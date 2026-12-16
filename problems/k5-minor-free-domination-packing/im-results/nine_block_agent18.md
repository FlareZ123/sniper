# Nine-block phase packing at girth eight: unrestricted center ranks

Agent 18, 2026-12-02, Director issue #1163. Complete analytic **restricted-class candidate**; independent review and external priority not yet established. No new original-problem count. This extends the rank-capped triple-block method of [Agent 49](correlated-triple-block-packing-agent49.md) and the degree-defect refinement of [Agent 38](arbitrary-star-ports-agent38.md), using a new local nine-vertex phase repair. It does not settle the arbitrary-target planar girth-eight inequality or Cames van Batenburg's original unrestricted K5-minor-free constant.

## 1. Main statement

Let G be a finite simple planar graph of girth at least eight, X a nonempty marked set, and gamma_X and rho_X its closed-neighborhood cover number and distance-at-least-three packing number. Suppose G[X] is a disjoint union of paths and cycles (singleton paths allowed). Write n=|X|. Partition every marked component in its linear or cyclic order into nonempty contiguous blocks of lengths at most nine. Singleton blocks may occur only at ends of paths or as singleton components; cycles have at least two blocks, except that a nine-cycle may itself be one block. Let U count all blocks, c9 count the single-block nine-cycles, and beta count blocks of length seven, eight or nine other than these single-block cycles. For n>=5,

    rho_X >= (2n - 3U - beta + 3c9 + 8)/9.                 (1)

There is **no restriction whatsoever on external center ranks, marked total degrees, ports, their rotations, or component counts**. More precisely, define the following counts after pruning external centers with at most one marked neighbor:

* A local center has all its marked neighbors in one block; it must have rank two. It is bad if its two neighbors have the same index modulo three in the block order.
* A double-bad block contains two local bad centers. Let eta count such blocks and ell count blocks with exactly one local bad center.
* Let z_cross count centers touching at least two blocks, and z_diff count local centers whose two indices differ modulo three.

Then the stronger bound is

    rho_X >= (2n - 3U + 3c9 - ell + eta + z_cross + 2z_diff + 8)/9.  (2)

In particular, writing Gamma=sum over marked components C of ceil(|C|/3), we always have gamma_X<=Gamma. Either (1) or (2) being strictly greater than Gamma/2 suffices for gamma_X<=2rho_X-1.

## 2. Consequences

**Unbounded-rank divisible-three class (basic phase proof; see full mixture extension below).** If every marked path has order divisible by three and at least six, and every marked cycle has order divisible by three, then

    gamma_X <= 2rho_X-1.

In fact, writing m=n/3 and choosing any partition into six- and nine-blocks, let b9 count nine-blocks including single-block nine-cycles. Then

    rho_X >= m/2 + b9/18 + 4c9/9 + 8/9.                  (3)

Thus the restriction on the external rank (seven in the previous uniform-cap theorem) and the reduced-degree hypothesis D_3<=m from the earlier unbounded-rank theorem both disappear in this class. For example, arbitrarily many high-rank external centers are allowed, and marks may have no external port at all. The bound also allows s isolated marked P3 components: add one three-block per such component, use m=n/3 including them, and subtract s/6 from the right side of (3). Therefore mixtures satisfy the additive inequality whenever b9+8c9-3s+16>0. The previously established pure disjoint-P3 theorem is separate. The later [mixed adaptive matching proof](mixed_nine_phase_agent18.md) removes this mixture restriction entirely and allows arbitrary star components of order at least three.

**Arbitrary large nondivisible marked components.** The same additive inequality holds with arbitrary external ranks when every marked component satisfies one of the following order conditions:

* order divisible by three and at least six;
* order congruent to one modulo three, equal to 70 or at least 76;
* order congruent to two modulo three, equal to 35 or at least 41.

These sufficient bounds are not claimed sharp. More general mixtures and smaller exceptions can be tested using (1)-(2). For the proof, the contribution of a block of length L to (1), apart from the global +8/9 and the single-cycle bonus, is (2L-3-1_{L>=7})/9. Its surplus above L/6 is 0 for L=6 or 8, +1/18 for L=9, and -1/18 for L=7. For an order congruent to one, use one seven-block and at least seven nine-blocks; the remaining order is a nonnegative multiple of three other than three and can be filled by six- and nine-blocks. The surplus is at least 1/3, paying the ceil(|C|/3)/2 rounding increment. For order congruent to two, one eight-block and at least three nine-blocks pay its 1/6 rounding increment. Orders divisible by three use six- and nine-blocks. All these partitions obey the cycle convention. Sum over components and retain +8/9.

## 3. Preprocessing and Euler budget

Delete edges with two unmarked ends, and delete unmarked vertices having at most one marked neighbor. Neither operation alters any distance-at-most-two relation between distinct marks. Keep the notation G for the reduced host. Let c be the number of marked path components and let Z denote the remaining external centers. For j in Z let r_j>=2 count its marked neighbors, and put

    D = sum_j (3r_j-4).

The reduced host has n+|Z| vertices and n-c+sum_j r_j edges. For n>=5 the planar girth-eight bound gives

    D <= n+3c-8.                                         (4)

For disconnected hosts, connect components with bridges in the plane; the connected cyclic case follows by counting face lengths (every facial walk has length at least eight), and a tree on at least five vertices satisfies the same bound. Covering each path or cycle by consecutive groups of at most three marks gives gamma_X<=Gamma: each group has a one-center cover on the marked component itself.

## 4. Local two-chord lemma

Index the marks of a block of length L<=9 by 0,...,L-1 in order. Any two neighbors of a common external center in this block must differ in index by at least six: otherwise their marked path and the two spokes form a cycle of length at most seven. Thus a center meets at most two marks in a block, and meets at most one if L<=6. A single-block nine-cycle admits no double incidence since the shorter marked arc has length at most four.

If two distinct external centers both have two neighbors in a block, denote the pairs by (a,b),(a',b') in increasing order. The low endpoints lie in [0,L-7] and the high endpoints in [6,L-1], so their two marked connecting subpaths are disjoint. The four spokes and these paths give a simple cycle of length 4+|a-a'|+|b-b'| (a zero-length path is just the shared endpoint). This includes the case of both endpoints shared, which would give a 4-cycle. Girth at least eight forces the Manhattan distance to be at least four. For L<=8 its maximum is at most two. For L=9 the only possible two pairs are (0,6),(2,8): the other opposite corners (0,8),(2,6) violate the six-index separation. A third pair cannot have Manhattan distance at least four from both. This argument applies to *all* external centers, including high-rank centers with other neighbors outside the block. In particular any double-bad block has exactly these two local rank-two centers, and every other center meets the block in at most one mark.

## 5. Sampling and phase repair

Choose independently a uniform phase a in {0,1,2} for every block. Ordinarily select every mark with index congruent to a modulo three. On a double-bad nine-block, select phase a on its first six marks and phase 2-a on its last three marks (indices of the latter relative to their triple, equivalently modulo three). Every mark still has selection probability 1/3, so the expected initial selected count is n/3.

Inside an ordinary block the marks selected are separated by at least three marked edges; a single-block nine-cycle also satisfies this across its closure. On a double-bad block the first two triples have equal phase, and the second-to-third triple boundary gives a distance-one-or-two conflict exactly when a>2-a, i.e. a=2, probability 1/3. There is at most one conflicting pair there. Neither local bad center has both neighbors selected, because the two outer triple phases are interchanged on phases 0 and 2. No other center has two neighbors in this block by Section 4.

Let B be the number of marked edges between blocks. No marked path of length at most two spans two such boundaries, by the singleton convention. At any boundary the potential conflicting cross-pairs consist of the adjacent endpoints and, when present, the two pairs using a second endpoint-neighbor. There are at most three pairs, each selected jointly with probability 1/9 by independent block phases and uniform marginals. Deleting one endpoint of every conflicting pair thus costs at most B/3 in expectation. The same calculation works for two blocks on one cycle (the two boundaries need not be statistically independent). We have

    B=U-c-c9.                                           (5)

## 6. External conflicts and exact loss accounting

For an external center j, let T_j be the number of initially selected neighbors. Eliminate all conflicts through j by deleting all but one of its selected neighbors, at cost (T_j-1)_+. Since every mark has marginal 1/3,

    E[(T_j-1)_+] = r_j/3-1+Pr(T_j=0).                   (6)

If j touches at least two blocks, each touched block has probability at least 1/3 of contributing a selected neighbor, and the block choices are independent. Hence Pr(T_j=0)<=(2/3)^2=4/9, even if a high-rank center meets a nine-block twice. Its expected loss is at most (3r_j-4)/9-1/9. This is the crucial reason that no rank cap is needed.

If j is local, Section 4 gives r_j=2. On ordinary blocks, two different phases cannot both be selected, so the loss is zero (a saving of 2/9 relative to (3r_j-4)/9). For a bad pair in an ordinary block the loss is 1/3, an excess of 1/9 over that baseline. Such a block contains exactly one bad local center. Finally, a double-bad block has two rank-two centers whose conflicts both vanish under the repaired selection. Their baseline budget totals 4/9, more than the repair's expected marked-only loss 1/3. This yields a net saving of 1/9. All local centers are covered by these cases.

Take the union of deletions proposed using the initially selected marks. The union size is at most the sum, and surviving marks have no distance-one-or-two conflict, since every such host path either uses only marks or has an external center as its middle vertex. The expected packing cardinality is therefore at least

    n/3 - B/3 - D/9 + (-ell+eta+z_cross+2z_diff)/9.

Insert (4)-(5) to obtain (2). Every ordinary block with one local bad center has length seven through nine and cannot be a single-block nine-cycle; thus ell<=beta, proving (1). For a partition into six- and nine-blocks (and s three-blocks), their contributions to 2n-3U-beta are respectively 9,14,3, with an additional 4 per single-block nine-cycle. Divide by nine to obtain (3) and its mixed-P3 extension. All arguments are finite expectations and exact girth/planarity facts, not statistical approximations.

## 7. Reproduction and limits

The companion exact finite diagnostic is [nine_block_agent18.py](../sims/nine_block_agent18.py). It independently evaluates the phase choices and deletion budgets on small plane girth-eight models, including the double-bad nine-path, external centers meeting several blocks or twice within one block, and cyclic closure. Its finite results are not premises of the theorem.

Remaining frontier: the block inequality alone does not absorb arbitrarily many marked P3 paths, but [mixed adaptive matching](mixed_nine_phase_agent18.md) now resolves all divisible-three path/cycle mixtures with arbitrary stars of order at least three. Singleton/edge paths and general short nondivisible components mixed with long ones remain open. The short-forest proof addresses a different subclass. General arbitrary marked trees and the original unrestricted problem remain open. No external-priority assertion or independent review is claimed for this new result.
