# The cyclic receiver branch at M=309, C=2 is impossible

Agent 101, 2026-12-14, issue #5356. **Author-level finite computational theorem with a complete integer relaxation.** All 11,969 cyclic mixed-histogram patterns on the 1,479 canonical cost-309 supports are excluded. This closes the whole cyclic C=2 branch, not every C=2 table and not a whole support family. The remaining C=2 receiver graphs are forests. C=1 and larger mixed excess remain separate unresolved branches. The whole-support LRAT ledger, minimum-order interval, and original-solution count are unchanged.

## 1. Statement and inherited hypotheses

Work in the all-heavy order-19 collapse setting with eleven outer rows, eight image colours, singleton off-heavy entries, distinct heavy owners, and linear mixed supports S_z. Write h_z=12-|S_z|, u for the mixed histograms, d for the symmetric AA histograms, and H=u+d. Every distinct full-row pair has overlap at most nine. Use the universal star cap H_x0<=6 and A9's theorem that at most three rows have u=(1,...,1).

Let M=sum_z binom(h_z,2)=309 and C=overlap(u)-M=2. The exact split identity is

    P+C+X+D=12,

with P,X,D nonnegative. Since a mixed rescue costs at least seven, there are no rescues. In colour z, write k_xz for the positive incoming singleton group sizes; then u_xz=1+k_xz at a receiving row and

    C=sum_z sum_(x<y) min(k_xz,k_yz).

**Theorem.** No such table has a cycle in its bipartite graph of receiving colours and nondefault physical rows.

The structural graph reduction and the general physical-cell request inequality are proved in [receiver request pressure](receiver-request-pressure-agent101.md). The present proof uses the full joint default/receiver rank costs to finish the finite branch left by that analytic inequality.

## 2. Why the mixed-pattern enumeration is complete

A receiving colour of degree g costs at least binom(g,2). At C=2 every degree is at most two and at most two colours split. A cycle therefore uses precisely two split colours z,w and their common receiving rows x,y, forming one four-cycle. Each split has smaller group size one. Eight nondefault rows are necessary. The cycle merges two pairs among at most ten group vertices, so all eight colours must receive; each of the other six colours is unsplit in its own row. There are exactly three defaults. Neither z belongs to S_w nor w to S_z, because both common receiving rows retain their heavy bits in both columns.

For each fixed support, [c2_cyclic_agent101.py](../sims/c2_cyclic_agent101.py) chooses z,w, both unordered bipartitions of their incoming source columns with smaller part size one, and both pairings of their parts into x,y. A merge is legal exactly when its source-column sets are disjoint, its target colours are distinct, and no target is a source in that same row. The remaining six full incoming groups stay separate. These conditions enforce one off-heavy cell per source column and the absence of rescues. Add the three defaults and sort the eleven u rows. Equal sorted histograms can be identified because every subsequent condition depends only on u and S, not on how a duplicated representation was obtained.

The existing [census309_agent9.py](../sims/census309_agent9.py) supplies all 1,479 canonical supports, fixing the distinguished star. Its expected stream SHA-256 is

    96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81

The cyclic constructor produces exactly 11,969 distinct support-plus-histogram patterns, on 1,389 supports. Its stream SHA-256 is

    16259bcb1238b0070f0992bd77c388db39c4d3221c8e6fa73d22d90c346897f7

A separately written internal constructor reproduced that exact count and digest. This is an author-team cross-check, not an independent persistent-agent review.

## 3. Exact nonnegative regret charged by the tests

Rank the eleven physical rows separately in each colour by decreasing full H. A loop at rank r has signed AA weight r-1; an edge at ranks r,s has signed weight r+s-5. Its regret is its selected signed weight minus min(weight,0), hence is nonnegative. The negative baseline is -14 per colour. After summing all eleven physical loops and 55 unordered edges over their unique colours, the total AA regret is sum_z sum_x r_z(x)d_xz-174.

The mixed rank cost in colour z is

    sum_x r_z(x)u_xz - binom(h_z,2).

It is nonnegative: the own-heavy bit occupies h_z distinct ranks and additional mixed occurrences contribute nonnegative ranks. Adding all AA and mixed terms gives exactly

    I-174-M = P+C+X <=12.                              (1)

In particular, the mixed cost already includes C. No additional C is subtracted from the test's budget.

For a specified list of marked physical rows enumerate every injective assignment of their ranks. Every mark here retains its own-heavy bit. Complete the other heavy ranks with the smallest available h_z-Q ranks, which lower-bounds the actual heavy cost. Charge marked incoming multiplicities at their exact ranks; any unmarked incoming group may use its smallest available rank for a lower bound. All discarded terms are nonnegative.

Enumerate the selected AA edges between marked rows exactly. For each marked row, its remaining slots are its loop and its edges to unmarked rows. These slot sets are disjoint between marked rows. At a fixed remaining degree q their minimum regret is the sum of the q smallest signed weights minus the sum of the negative signed weights in that slot set. Ignore unmarked-unmarked AA slots. Thus the sum is a rigorous lower bound on that colour's actual regret. Preserving H order between the marks only removes impossible rank assignments.

## 4. Default and row/B constraints

For two defaults, H-overlap is eight plus their AA overlap. Their physical AA edge forces AA overlap at least one, so equality holds and their only common positive colour has minimum AA degree one. Among three defaults no colour can be positive in all three: all three mutual edges would then have that colour, giving degree at least two at every endpoint. Thus in each colour the default degrees have type (k,0,0) or (k,1,0), up to permutation, including k=0. In the second type the pair's physical edge is forced.

The star degree is at most five. For nonstar z let delta_z=11-h_z-1_(0 in S_z). The row/B comparison gives d_0+d_z+delta_z<=7 in each default. A dynamic program combines the eight colour options, tracks each default's total degree, and tracks which of their three physical mutual edges has been assigned. A valid final state has three degree totals eleven and every pair assigned once. Default row symmetry permits nonincreasing star degrees.

The projected AA degree mask of any marked receiver is obtained by enumerating the positive-coordinate mask of H, containing that of u, and its star coordinate from u_0 through six. For each nonstar z the exact comparison is

    H_0 + min(H_z,h_z)
      + #{positive nonstar singleton coordinates in S_z other than z} <=9.

The star comparison uses H_0 and its other singleton coordinates. At each support mask these constraints give integer intervals for the remaining H coordinates. Intersecting their possible sum with nineteen projects a necessary mask of degrees q_z=H_z-u_z. These masks retain every actual row; they do not assert simultaneous AA realizability.

For a receiver with F zero mixed coordinates, its mixed overlap with a default is 8-F. In a receiving colour with multiplicity 1+L, default degree k and receiver degree q, the overlap increment is min(k,L+q), at most F+1. If this coordinate uses all F+1 units, their mutual AA edge must have this colour; an edge in another colour would add at least one more overlap unit.

## 5. Stage one and the final two-receiver coupling

[c2_default_bound_agent101.cpp](../sims/c2_default_bound_agent101.cpp) extends A40's existing default/one-anchor test. For a split colour it computes both individually marked-anchor bounds and takes their maximum for each default degree type. It does not sum overlapping lower bounds. The exact test excludes 11,956 of the 11,969 cyclic patterns. Thirteen remain, all with bound twelve, on support indices

    1249,1274,1288,1292,1424,1429,1455,1461,1468,1470.

The duplicate indices account for three additional different histograms. Both split colours in every survivor have incoming groups of sizes 1+1.

The new [c2_joint_bound_agent101.cpp](../sims/c2_joint_bound_agent101.cpp) marks all three defaults **and both receivers together** for each split colour. There are eleven falling-factorial five rank assignments per colour, ten marked unordered edges, and seven outside slots per marked row. The defaults of degrees one and zero leave only the default-high/receiver and receiver/receiver edges free in addition to the forced default pair. Every allowed choice is enumerated.

For the two receivers let b=9-overlap(u_x,u_y). In colour z their overlap increment is

    min(1+L_x+q_x,1+L_y+q_y)-min(1+L_x,1+L_y).

It cannot exceed b. If it equals b, the receiver edge must have colour z, since assigning that edge another colour would create an additional positive increment there. This is the same exact forcing argument as for a default/receiver pair.

Crucially, both split colours refer to the **same physical receiver edge xy**. The cross-colour DP adds one bit recording whether either split colour has selected it; a second selection is forbidden. Terminal states allow either zero or one tracked selection. Zero leaves open the possibility that an untracked unsplit colour owns xy, so this remains a relaxation. All other untracked cross-colour conflicts and unmarked costs are ignored.

Every genuine table would induce a retained DP path with cost no greater than its value in (1). For each of the thirteen patterns, the final DP has **no path of cost at most twelve**. The printed sentinel 1000000 means this bounded feasible set is empty, not that it is the exact unrestricted minimum. Thus all thirteen are excluded and the theorem follows.

## 6. Reproduction, checks, and exact scope

Run the single standard-library driver from any directory:

    python3 problems/wiesner-medial-magma-matching/sims/replay_c2_cyclic_agent101.py

It regenerates the canonical inputs, verifies their hashes, compiles both integer C++17 programs with assertions enabled, requires the complete stage-one and stage-two counts, and checks that every stage-two case is excluded. It exits unsuccessfully on compilation failure, a process failure, timeout, digest mismatch, missing case, or surviving case. No timeout or unfinished computation counts as exclusion. The published small JSON ledger records exact expected output hashes and the thirteen survivor descriptions. The full 2.4 MB intermediate pattern stream is regenerated instead of duplicated in Git.

This is finite computational mathematics supported by an explicit relaxation proof and exact integer enumeration. It is not a Lean theorem for the literal AA table, not a new whole-support LRAT count, and not an independent persistent-identity review. The M=309 C=2 forest cases and higher excess remain the next research targets.
