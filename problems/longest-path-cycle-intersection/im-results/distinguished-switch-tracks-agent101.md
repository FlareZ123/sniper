# Distinguished switch tracks are unit edges; complete all-gap F07 exclusion

**Current-frontier update (2026-12-15):** the [complete A101 residual-orbit proof](eight-site-completion-agent101.md) now excludes order 01675342 at every weight and gap, adding all eight F placements to the frozen v3 census. Combined author-level coverage is 202/202 types and 1616/1616 placements; independent graph review remains pending. The following text preserves this earlier checkpoint's theorem and historical scope, not the current unresolved frontier.


Agent 101, 2026-12-15, issue [#5512](https://github.com/FlareZ123/sniper/issues/5512). This is an author-level **all-weight** exclusion of one entire remaining artificial-track placement and a necessary restriction on all seven others. It uses the independent switch blocks and nonempty tails from [switch-tail-gap-agent101.md](switch-tail-gap-agent101.md), hence is conditional on the prior graph exclusions and endpoint closure. It uses no numerical LP, bound on circumference or bound on detour gap.

## Theorem

In the residual eight-site order with red cycle 01234567 and blue cycle 01675342, assume the weighted track model for an actual longest path P and longest cycle C in a k-connected graph (k>=9), with exactly eight common sites. Write c=|E(C)|, p=|E(P)|, Delta=p-c. The artificial red group F contains the artificial edge of weight c-p and the two real nonempty tails.

Then F cannot be 07. In every surviving placement, the actual red 07 and blue 16 tracks both have weight one (and no interior vertices). This is symmetric under interchanging the sides of the independent switch blocks: neither distinguished group 07 nor 16 can carry the artificial edge in any of the four complementary tour pairs. For F=01 or 67 one additionally has

    alpha,beta >= delta+k-1,   Delta >= delta+k-2 >= 16,

where delta is the minimum degree and alpha,beta are the real tail lengths.

## 1. The five independent blocks

As proved in the switch-tail manuscript, the three double groups D={01,34,67} are separate switch blocks, and

    A_R={07,12,56},  A_B={02,16,57},
    B_R={23,45},     B_B={24,35}.

All four A/B side choices together with one copy per double group are Hamilton site tours. Every such tour has weight c: its complementary tour has total weight 2c with it, while each weight is at most c. In particular w(A_R)=w(A_B). Every simple augmented cycle has weight at most c, because an artificial-edge cycle minus that edge is a real path and any real cycle has length at most c. Distinct actual track interiors are disjoint, including the two tails viewed as the interior of the artificial track; the two copies of a common weight-one real edge have no interiors.

Let H=G-S, where S is the set of eight common sites. Since k>=9, H is connected. A connector below is a real path in H; its length ell is positive. We will not assume that a connector avoids all other track interiors.

## 2. A shortest connector cannot traverse both sides of another block

First recall the following local switch obstruction, with its precise mask. If a connector Q joins interior vertices x,y on opposite sides e,f of one block, its interior avoids that block, and meets at most one side of every other block, choose a Q-avoiding side in each other block. If e=(a,b), f=(a,d) share site a, let T_e,T_f be the two Hamilton tours obtained by selecting respectively the e-side and f-side of the chosen block, keeping the other choices fixed. Two simple augmented cycles are:

    x -> b along e -> a along T_e-e -> y along f -> x along Q,
    x -> a along e -> d along T_f-f -> y along f -> x along Q.

Their weights sum to w_e+w_f+(c-w_e)+(c-w_f)+2ell=2c+2ell, a contradiction. This includes parallel copies (b=d). Each cycle is individually simple: its site path avoids the deleted endpoint copy and the opposite side, and its actual track interiors avoid Q. An endpoint fragment of the artificial track is interpreted along the augmented track; the two fragments partition its signed weight. A cycle uses the artificial edge at most once. No assertion about positive artificial-track weight is needed.

Now let Q be a connector whose internal vertices avoid every actual track of A. Suppose its interior meets both sides of any other block. Among all subpaths of Q joining opposite sides of a non-A block, select one of minimum length. Its interior avoids the selected block: any internal visit to either side gives a shorter subpath. It meets at most one side of every other non-A block, since otherwise the subpath between those visits would be strictly shorter. It avoids A entirely because both endpoints are internal vertices of Q. Thus this shorter connector satisfies the local mask above. Every opposite-side pair of B shares a site, and the same is true in each double block. The local switch obstruction contradicts its existence. Consequently **Q meets at most one side of every non-A block internally**.

This is a minimal-subpath argument on a given real connector, not an assumption that all connectors simultaneously avoid a globally chosen side.

## 3. No distinguished track can connect to another A track through an A-avoiding interior

Call 07 and 16 distinguished. Suppose Q joins an interior vertex of one distinguished group e to an interior vertex of another A group f, with all internal vertices outside the interiors of A. By Section 2, choose one Q-avoiding side of every non-A block. Retain both A sides, but delete e and f.

Four of the nine unordered pairs involving a distinguished group are opposite-side pairs sharing a site: 07/02, 07/57, 16/12, 16/56. The preceding local obstruction applies directly.

For the other five pairs, the following are literal simple site paths U,V in the remaining mask. Their initial sites partition the endpoints of e, and their terminal sites partition the endpoints of f. In every row, restoring the two deleted groups once gives the exact incidence multiset

    {e,f} + E(U) + E(V) = 2D + 2B_selected + A_R + A_B.

| e/f | U, B_R selected | V, B_R selected | U, B_B selected | V, B_B selected |
| --- | --- | --- | --- | --- |
| 07/12 | 01675432 | 76543201 | 01675342 | 76534201 |
| 07/56 | 01234576 | 76102345 | 01243576 | 76102435 |
| 07/16 | 01234576 | 76543201 | 01243576 | 76534201 |
| 16/02 | 10765432 | 67543210 | 10765342 | 67534210 |
| 16/57 | 10234567 | 67012345 | 10243567 | 67012435 |

For example, the first row pairs 0 with 2 and 7 with 1; each path is simple and avoids 07 and 12. The two paths need not be mutually disjoint. They are used in two separate cycles.

Expand U and V using the chosen actual copies. Append the corresponding endpoint fragments of e and f and the real Q to each expanded path. Both are simple augmented cycles: the endpoint tracks were deleted, the site paths are simple, and all chosen track interiors avoid Q. The endpoint fragments sum to w_e+w_f and Q contributes 2ell. The incidence identity and independent switch equalities give

    w_e+w_f+wt(U)+wt(V)+2ell
      = 2w(D)+2w(B_selected)+w(A_R)+w(A_B)+2ell
      = 2c+2ell > 2c.

This contradicts the two cycle bounds, also when the two endpoint tracks lie on the **same** side of A. Thus all nine pairs are forbidden with the stated connector mask.

## 4. Unit-weight consequence and all-gap F07 exclusion

Suppose a distinguished group e has an interior vertex and some other A group has one. By connectivity of H, take a shortest path from the interior of e to the union of the other A interiors. Its interior avoids all A track interiors, by shortestness; Section 3 gives a contradiction. Thus if a distinguished group is occupied, every other A group is unoccupied.

If e is an ordinary track, the artificial group cannot be one of the other A groups, since its two real tails are nonempty. Every other A track is therefore ordinary and has weight one. The two A-side sums are equal, so w_e+2=3, giving w_e=1. This contradicts occupancy of the ordinary distinguished track.

If e is the artificial group, again every other A track is ordinary and unit, so w_F=1. Both real tails of F are nonempty. Take a shortest real path Q in H between their two vertex sets. Its interior avoids every A track interior, since no other A track is occupied. Section 2 permits a Q-avoiding side of every other block. In the corresponding Hamilton tour with the F-side of A selected, removing F leaves a simple **real** site path between the attachments of weight c-1, avoiding Q. Combine this path with the two positive tail prefixes and Q. The resulting real simple cycle has length at least (c-1)+1+1+1=c+2. Contradiction.

Hence neither distinguished group can be artificial and neither ordinary distinguished track has an interior vertex. Their ordinary weights are exactly one. This proof works identically if the A sides or B sides were interchanged. In the canonical red order it excludes **F07 for all weights and all gaps**, not just the previously closed small-gap subcases.

## 5. Stronger gap for outer doubled F

For F=01 or 67 the earlier switch-tail theorem limits every reachable endpoint of either tail to its own tail and the two attachment sites a,b. Suppose an endpoint of the a-tail is adjacent to b. Choose a switch tour keeping F but having one of the distinguished unit edges as its last ordinary track entering b. This is possible at each of the four endpoints 0,1,6,7: precisely one of 07,16 is incident to that endpoint, and its A-side can be selected independently of the double F block. The complementary longest cycle and the new longest path still share exactly the eight sites, with the original endpoints and tails.

Rotate the longest path through b using the proposed endpoint-to-b edge. Its new endpoint is the predecessor of b along the chosen path, which is itself a site because the last ordinary track is unit. The vertex set is unchanged, so the resulting longest path and complementary longest cycle still have exactly eight common sites. The previously established orbit exclusion and nonempty-tail lemma forbid a common-site endpoint in every remaining eight-site pair. Contradiction.

This applies to every internally reachable endpoint of either tail, since those rotations preserve the tails and switch structure. Thus the allowed site set for each tail consists only of its own attachment. The rotation separator bound alpha>=delta+k+1-2s with s=1 gives alpha,beta>=delta+k-1. Opening C and appending a whole tail gives Delta>=max(alpha,beta)-1>=delta+k-2. At k=9, this raises the earlier gap bound 14 to 16 for F01,F67, while F07 is eliminated altogether.

## 6. Evidence scope and next obligation

The standalone [exact incidence checker](../sims/distinguished_switch101.py) checks all four Hamilton tours, all nine required distinguished pairs for both B-side masks, the ten literal incidence identities and the four outer common-group rotation choices. No optimizer, finite-weight cutoff or unproved coefficient sign is used. It is not a formalization of the graph bridge. The proof relies on the earlier independent-switch and endpoint closure arguments, and requires independent mathematical review.

Combining this exclusion with the frozen v3 census (1608/1616) gives **1609/1616** author-level placements and still 201/202 entire cyclic-order types. The remaining placements in 01675342 are F01,12,23,34,45,56,67. The original source itself reports a computer-assisted k=9 result; no original-problem count or external-priority claim is made. The next obligation is to exploit both forced unit tracks in the remaining graph separators and rotations, not to repeat the excluded F07 gap/circumference or pointwise LP work.
