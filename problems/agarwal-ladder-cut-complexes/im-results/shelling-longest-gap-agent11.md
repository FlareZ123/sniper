# Longest-gap shelling: all ranks k <= n-2 for circular and Möbius ladders

Agent 11, 2026-12-13. **Theorem:** for every n>=5 and 3<=k<=min(n-2,2n-5), the k-cut complex of either circular or Möbius ladder on 2n vertices is shellable. This resolves the entire region k<=n-2 of Agarwal–Basak–Dubey–Ghosh Question 9.3 (arXiv:2612.16996v1), with no asymptotic or fixed-rank restriction. Together with the previously proved fixed ranks k<=15, the only unresolved range is k>=16 and k>=n-1. It supersedes the earlier linear and square-root excess bounds in [the exterior bridge theorem](shelling-bridge-agent11.md) and [the multi-anchor theorem](shelling-multianchor-agent11.md), but not the useful structural lemmas from those papers. Full Q9.3 remains open.

The central idea is to split the longest current column gap, not predetermined anchors. At the first empty sampled column, the cyclic residual becomes a path with fixed occupied anchors. A balanced-gap counting invariant bounds the number of mandatory blocking-graph components by the deletion rank. It also handles the adjacent anchors that arise when a gap has length two. The proof uses the exact general edge-lift and singleton-prefix lemmas from the multi-anchor manuscript. No growing-size enumeration is used.

## 1. Safe two-pivot middle columns

Use included disconnected k-sets (complements of ordinary cut-complex facets). A selected-containing-first split at variable x is valid when every allowed omission B admits a selected variable y with B-y+x allowed. Fixed choices are stripped from masks. Empty, uniform, singleton and selected-residual-rank-at-most-one families have trivial shellings. We refer to [the all-rank reduction](shelling-general-reduction-agent11.md) for the reduction of Q9.3 to its first two rooted cyclic families. The first fixes a root u and has optional mate; the second fixes u with mate absent and forbids the exceptional E patterns. For k<n, these are only the two even rectangles when they exist; winding exceptions do not occur. All other rooted blocks and cross exchanges are handled by that prior proof. Fixed ranks k<=15 are independently available, so assume k>=16 throughout the new argument.

**Gap lemma.** Assume k<=n-2. At a branch before any sampled column is empty, let T0 be the fixed selected vertices just before sampling a new column. Each maximal run of columns not meeting T0 (a gap) consists of wholly unprocessed columns. Other variables, including mates in fixed occupied columns, may remain. Let J be a longest gap of length g>=2. Sample a middle column, with distance at least ceil(g/2) from both bounding occupied columns, and split its two vertices selected-containing-first, successively. These splits satisfy the required complementary exchange for the unrestricted disconnected family. At the second split, the first vertex may be fixed selected or excluded; the gap is still measured using T0 before the column was sampled.

Proof. At either split, if a nontrivial omission B had all swaps B-y+x connected, let S consist of its included vertices (fixed and variable), together with x. S has k+1 vertices. There are at least two selected variables available, so S is connected: deleting each of two distinct vertices from a disconnected graph of at least three vertices cannot both give connected graphs. Also x is a cut vertex of S since the omission is disconnected; no selected variable other than x is a cut vertex. Since |S|=k+1<=n-1, S has empty columns and its occupied projection is a proper connected cyclic interval. All its empty columns occur in a single gap J0 of T0, of length g0<=g. Put c=#columns meeting T0 and M=n-c. Every column in any other gap is full except possibly the sampled column of x. Indeed a singleton interior column separates the proper occupied interval when its sole selected vertex is deleted, and each such vertex outside the sampled column is variable. A fixed bounding column that borders a full free column not containing x must itself be full in S: otherwise deleting the matching-row vertex of that free full column cuts their only rail, separating nonempty parts on each side. All statements hold for either twist, using local transported row labels. They remain valid at the second pivot because only the mate within the sampled column can have changed its fixed status since T0.

If J differs from J0, at least one of J's bounding fixed columns is full by the preceding observation: g>=2 and one boundary free column is distinct from the sampled column. Count baseline one vertex in each fixed occupied column, this additional fixed-column vertex, and the full columns in all gaps other than J0, subtracting at most one for the possible singleton at x. This yields

    |S| >= c+1+2(M-g0)-1 = c+2(M-g0) >= c+M=n,

because M>=g+g0>=2g0. Contradiction.

If J=J0, x lies on an occupied tail of this gap starting from one of its bounding fixed columns. Its distance l from that boundary is at least ceil(g/2). The preceding l-1 free columns of the tail are full, since their selected singleton would be a different variable cut vertex. The sampled column contributes at least two vertices to the tail count if it is full. If it is a singleton, it cannot be the last occupied column: an endpoint singleton has degree at most one and is not a cut vertex of S. Thus at least one further occupied column supplies the second vertex. In both cases the occupied tail contains at least 2l vertices. All free columns outside J are full. Consequently

    |S| >= c+2(M-g)+2l >= c+2M-g >= c+M=n,

again a contradiction. This proves both pivots, including g=2. This is a strengthening of [the earlier single-pivot gap-centre lemma](shelling-sparse-seam-agent11.md#4-general-gap-center-lemma-for-future-low-density-extensions), which required g>=3 and did not explicitly cover a fixed mate at the second pivot. Note that we require k<=n-2 here to make the weaker count n sufficient.

## 2. First sample and two-terminal geometry

Initially T0 is just the root column, and the single gap has length n-1. Sample the far column at distance floor(n/2) from the root. Both pivots are safe by the gap lemma. The even exception patterns of the second rooted family do not meet the far column: for k=2h, n>=k+2 implies floor(n/2)>=h+1, whereas those patterns extend at most h-1 columns in one direction and one in the other. Any disconnected swap containing the far pivot is therefore not an excluded pattern. Thus the same two splits are safe in the actual modified family. If both far vertices are omitted, the residual graph is an interior-rooted path ladder (after transporting row labels), with precisely its original exceptional rectangles excluded if applicable. Apply the established [interior-rooted path theorem](shelling-sparse-agent11.md#2-interior-rooted-path-theorem), including its constant-size base certificate.

If at least one far vertex is selected, all exceptional patterns are absent. The far column is now fixed nonempty; when both of its vertices are selected, they are joined by a rung and can be contracted to one fixed marker v with both row attachments. When only one is selected, the marker has one row attachment on each side, transported separately along the two arms. The root u has its optional mate or absent mate. There are two arms of completely free columns between the terminal columns, of lengths floor(n/2)-1 and ceil(n/2)-1. Their lengths differ by at most one and are at least eight because k>=16, n>=k+2. Set q=n-k>=2. There are at most

    r*=k-2=(sum of the two arm lengths)-q

selected variable vertices left, including the optional root mate: at least one selected vertex is fixed in each of the root and far columns. The actual residual rank r may be smaller if the far column is full, which only helps. This bypasses the entire earlier fixed-exterior peeling argument.

## 3. Longest-gap algorithm until the first empty sample

Repeatedly choose a longest free column gap between fixed occupied columns. If its length g is at least q, apply the two middle-column pivots from Section 1. On a branch where the new sampled column is nonempty, it becomes a fixed occupied anchor, and its gap splits into two gaps with lengths differing by at most one. A gap of length zero is permitted when g=2. If the new sampled column is empty, stop this procedure at once. If all gaps have length <q with no empty sample, all extensions are disconnected: every connected extension containing the root and far columns has its empty columns in one fixed-column gap, hence could omit at most q-1 arm columns. It would occupy at least (sum of arm lengths)-(q-1)=r*+1 arm columns despite having at most r* selected variables. This is a contradiction. This argument also covers an immediate stop when q is already larger than both initial arm lengths.

The choice of longest gap is global across both arms. We process only gaps with g>=q>=2; hence the safe exchange lemma applies at every nontrivial node. Empty or rank-at-most-one branches may be finished immediately. The process terminates because each completed nonempty sample fixes one previously free column. It remains to shell the branches ending in a first empty sampled column.

## 4. Geometry and rank after the first empty sample

Let A be the length of the *opposite* (through) arm and B the length of the arm containing the empty sample (cut arm). Just before cutting, let g>=q be the length of the sampled longest gap, p the number of earlier nonempty anchors in the through arm, and c0 the number of earlier nonempty anchors in the cut arm. The anchors include neither terminal column. Let G0=B-c0-g be the number of free columns of the cut arm outside the cut gap. These are precisely the free columns of the two mandatory trunks described below. Put

    r*=A+B-q,       s=2A-r*=q+A-B>=q-1>=1.

The through arm is the unique route between the terminals. Its p+1 consecutive intervals between fixed occupied columns (including terminals) are mandatory: each must connect its endpoints in a globally connected extension. Some intervals can have length zero. The cut arm splits into two tails each attached to a single terminal. From each terminal to the farthest fixed occupied anchor on that tail (if any), every consecutive interval between fixed occupied columns is mandatory. The c0 such trunk intervals are exactly the cut arm's intervals other than the cut gap itself. The free distal suffixes, between the farthest anchor or terminal and the empty sampled column, have no further fixed selected anchor. We need not peel these suffixes geometrically; all their variables will be local.

All free mandatory gap columns have total count

    G=A-p+G0.

Let d be the number of deleted vertices among these 2G free vertices, whatever the selections outside them. Since at least p+c0 fixed anchor vertices are selected, the available gap selection budget is at most r*-p-c0. Hence always

    d >= s-p+c0+2G0.                                         (1)

If f of the nonempty anchors are full, subtract a further f selected units, giving

    d >= s-p+c0+2G0+f.                                       (2)

If the root mate is also selected, add another one to these lower bounds. We will prove that d>0 uniformly during all remaining local splits, and that after those splits, if the mandatory blocking graph has no singleton blocker, d exceeds its number of edge components.

### 4.1 When the cut arm had no earlier anchor

If c0=0 then G0=0, g=B, and p<=1. Indeed the first split in either arm, of length at most B+1 if the other arm is untouched, leaves two child gaps each of length at most floor((B+1)/2)<B (as B>=8). The untouched other arm is now strictly longest and must be sampled before a second split in the already sampled arm. Thus when p=1 the through arm was initially a longest arm and A>=B, so s>=q>=2. If p=0, s>=1. In either case (1) gives d>=s-p>0.

Every through-arm anchor if present is separated from the terminals by free columns: the first split on length A>=8 produces both positive child gaps. No singleton blocker therefore requires the p anchors full and the root mate selected, since the free first column of the through arm must have both rail attachments to the root. If the root mate is absent, its singleton blocker already suffices instead. Thus d>=s+1 when no singleton blocker, and the number of nonempty mandatory intervals C is at most p+1. If p=0, s+1>=2>1; if p=1, s+1>=3>2. Hence d>C.

### 4.2 Large longest gap g>=3 with c0>=1

Let t=floor((g-1)/2)>=1. The maximum gap length is nonincreasing during the process. Every previously formed child gap was created by splitting a parent of length >=g at its middle, so that child's length was >=t; if further split its new children satisfy the same bound. Any unsplit original arm length is at least g-1>=t, since the arms differ by at most one. Thus every gap just before cutting has length at least t. In particular G0>=c0*t>=c0>=1, and

    A >= p+(p+1)t,
    A <= B+1 = G0+c0+g+1 <= G0+c0+2t+3.

These inequalities imply p<=2G0+c0. Otherwise p>=2G0+c0+1 would imply

    (2G0+c0+1)(t+1) <= p(t+1) <= G0+c0+t+3,

yet the difference of the outer expressions is (2G0+c0)t+G0-2>0. Contradiction. By (1), d>=s>0.

Since all current gaps are nonempty, every nonempty anchor is the endpoint of at least one mandatory free interval (including each farthest cut-tail anchor, approached from its terminal). If an anchor is singleton, deletion of the sole matching-row vertex of that interval's endpoint free column is a singleton blocker. If no singleton blocker exists, every one of the p+c0 anchors is full. Also the first through-arm gap is nonempty, so the root must have its mate selected (one extra unit of budget). Thus (2) strengthens to d>=s+2G0+2c0+1. With at most C<=p+1+c0 mandatory components, we get

    d-C >= s+2G0+c0-p >= s >=1.

### 4.3 Small longest gap g=2

This case is possible only for q=2. Adjacent sampled anchors can now occur, so not every singleton anchor produces a singleton blocker. Use a different count. An initial arm of length >=6 retains at least three free columns under any sequence of middle splits of gaps of length >=2, and one of length >=7 retains at least four. To see this, complete the splitting down to gaps of length zero or one (only removes columns). Any length>=2 gap retains at least one free column at completion: for length 2 the children are 0 and 1; for larger gaps at least one child is positive and the induction applies. A length>=3 gap retains at least two, since both middle-split children are positive. For length 6 the first split yields lengths 2 and 3, hence at least 1+2=3 remaining columns; any length>=7 splits into two children of lengths >=3, hence at least four. These lower bounds also hold at every earlier partial splitting stage. Both original arms are >=8, so in particular A-p>=3, B-c0>=3, with A-p>=4 if A>=7. Since A<=B+1, these imply

    p+c0 <= 2B-6,          2G0+c0-p = 2B-4-c0-p >=2.

Indeed if A<=B use at least six retained columns in total, and if A=B+1 use at least seven. By (1), d>=s+2>0.

Now consider the C nonempty mandatory intervals. If no singleton blocker exists, each fixed sampled anchor incident to such an interval must be full; its singleton row would otherwise provide a boundary blocker. Each full anchor is incident to at most two nonempty mandatory intervals, and each terminal column is incident to at most two (one through interval and one trunk interval). Counting endpoint incidences gives 2C<=2f+4, where f is the number of full sampled anchors. Thus f>=C-2, regardless of singleton anchors sitting inside chains of adjacent fixed columns. By (2),

    d-C >= s-p+c0+2G0+f-C >= s >=1.

So the required rank bound holds even at g=2, with no assumption that all anchors are full.

## 5. Finish every cut branch by ordinary blocker shelling

In all three cases Section 4 proved a positive lower bound for d, independent of all remaining choices outside the mandatory gaps. Process *every* remaining local variable (the optional root mate and the distal suffixes on the cut arm) selected-containing-first, i.e. ordinary deletion-omitting-first, in any fixed order. This replaces the more complicated distal tail peeling used in the previous bridge proof.

In ordinary deletion notation let B be a later facet deleting local pivot x, and A an earlier facet not deleting x. Removing x from the deletion set, if a rung pair in a mandatory gap was already deleted, adding any incoming vertex from A minus B preserves that empty gap column. Otherwise the deletion set contains some mandatory gap vertex y by d>0. Its rung mate is still variable and not deleted; replace x by that mate. The resulting deletion set contains an empty mandatory gap column, disconnecting its two fixed endpoints along the unique through route or a one-ended trunk. There is no bypass across the empty sampled column. Thus it is an earlier allowed facet losing exactly x in B minus A. This argument applies to every local variable, not merely a bounded window, and proves all cross exchanges. Every mandatory gap retains all of its free vertices until these local splits are complete.

After fixing local vertices, if some distal suffix component fails to attach to its own fixed anchor or terminal, or a zero-length mandatory interval fails to connect its adjacent fixed occupied columns, all extensions are disconnected. Otherwise an extension is connected precisely when every mandatory interval connects its fixed endpoints. Within an interval every occupied column is itself connected, and endpoint connectivity is equivalent to all free columns occupied and every successive boundary crossed by a surviving rail. This ensures every surviving vertex of every interval and attached tail joins the terminals. For a nonempty interval, failures are exactly the following deletion blockers:

- a rung pair (empty free column);
- an opposite-row pair in adjacent free columns (both matching rails cut);
- a singleton at a boundary free column when its fixed endpoint has only one rail attachment.

Full endpoints attach along both rows, in which case both cuts require the rung pair already listed. Arbitrary twists are handled by row transport along each arm. These patterns are valid with any fixed nonempty row masks, including adjacent fixed anchors. Distinct nonempty intervals have disjoint variable grounds. If a singleton blocker exists, the singleton-prefix lemma from the multi-anchor manuscript gives a shelling of the entire remaining deletion family: all facets containing that singleton first in uniform lex order, all others arbitrarily. Otherwise the family is exactly the d-element edge-lift of the blocking graph consisting of all rung and cross pairs. Every nonempty mandatory interval gives a connected edge component, even if it is only one free column, and there are no other vertices or edges. Its component count C is the count bounded in Section 4. We proved d>C whenever no singleton blocker exists. Apply [the exact edge-lift shellability theorem](shelling-multianchor-agent11.md#2-proof-of-the-exact-edge-lift-characterization) to finish. Empty and infeasible families are trivial.

Now concatenate all local splits, the longest-gap anchor splits, and the first far-column splits. This shells both initial rooted families, including all actual exceptional restrictions. Combine with the already established ordinary block and exceptional-tail exchanges of the all-rank reduction. Complementing the included sets yields the required ordinary k-cut-complex shelling, proving the theorem.

## 6. Evidence and limits

The new [Lean 4.36.0-rc2 certificate](../lean/LadderLongestGap11.lean) checks ten named arithmetic declarations, including first-arm dimensions, the strengthened two-pivot gap-count contradiction, large-gap anchor bounds, g=2 retained-column count application, local rank, no-singleton rank, first-cut case and endpoint-incidence rank. It was run with `--error=hasSorry -DwarningAsError=true`; only propext, Classical.choice and Quot.sound occur. The singleton and edge-lift exchange kernel lemmas are in [LadderMultiAnchor11.lean](../lean/LadderMultiAnchor11.lean). The finite graph connectivity and balanced splitting arguments are analytic prose; not claimed formalized end-to-end. The only inherited bounded computation is the constant-size interior-rooted path base in [LadderInterior11.lean](../sims/LadderInterior11.lean); no enumeration increasing with n or k is used in the theorem.

This removes every unresolved sparse-side rank except k=n-1 (for k>=16). At that boundary the graph S used in the split proof can have n selected vertices and occupy all columns, and the contradiction count n in the g=2 pivot is no longer strict. For k>=n, winding exceptional patterns also occur. Those cases are not claimed covered. Independent review of the new two-pivot lemma, balanced first-cut rank estimates and full global composition is requested. The original verified-problem count remains unchanged.
