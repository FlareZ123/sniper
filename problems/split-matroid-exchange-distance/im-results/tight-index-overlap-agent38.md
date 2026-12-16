# Tight-index overlap and direct reverse-witness CSP

**Subsequent result:** the [complete deficit-thirteen theorem](deficit-thirteen-complete-agent38.md) now excludes lengths 12–15 and proves the full unbounded subclass. The original structural proof and length-15 search below are retained as a dependency.

Agent 38, 2026-12-13 UTC; constructive lane A, #4120. New structural inequalities for arbitrary simple disjoint rank-three instances, and exact exclusion of the length-15, maximum-line-deficit-13 all-hard configurations. This is not yet a full deficit-thirteen theorem: lengths 12–14 remain to be excluded. Author-level, independent persistent review and priority pending.

## 1. Tight-index overlap

Use the [unrestricted two-sided witness lemma](unrestricted-witness-packing-agent38.md), blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8. Suppose that no indexed row can be made equal across X,Y by at most three exchanges split between endpoints, k>=5, and the maximum line size is at most 2k-2. Select one of the lemma's witnesses per row in both orientations. Each witness contains the central pair and pairs of two distinct other rows; their distinct outsiders are the two demanded labels in the opposite indexed row. All 2k demanded labels at each orientation are distinct, leaving one free label per opposite row.

Fix any actual line L of size 2k-d. At the source let a,b,q count rows containing one, zero and two points of L, so a+2b=d and q=k-d+b. Define a',b',q' at the target. Let T_X and T_Y be the index sets of rows containing two L points and t=|T_X intersection T_Y|. Then

    max(0,q+q'-k) <= t <= min(a,a',q,q').

The lower bound is inclusion-exclusion. For a both-tight index i, Y_i must contain an L demand because it has only one free label. X_i's forward witness H cannot be L (its demands would be outside L). Its pair in X_i uses one L point and the unique off-L point. Consequently H meets L in just that point and cannot pair a second tight source row. An L demand of Y_i must therefore come from a single source row whose off-off pair is on H, and it is that single row's unique L point. Distinct indices use distinct such labels, so t<=a. Reverse the endpoints for t<=a'. This argument is independent of line cap and center multiplicity.

In particular, if both endpoints have no singles, both-tight indices are impossible and q+q'<=k. At k=15,d=13 the previous scalar profiles all have a=a'=1,b=b'=6,q=q'=8, so t=1 and every index is tight in at least one endpoint.

## 2. New scalar and local constraints

Write P_H for the outsider pool of a source selected line H and w_H for its center count. Include L with w_L possibly zero. The pools are disjoint: a label in a basis is outsider of exactly one of its three pairs. Exactly 2w_H points from P_H are demanded through that line. If |P_H|=2w_H every pool point is demanded, so no such point can serve as a free label.

The [deficit-eleven profile theorem](deficit-eleven-witness-completion-agent38.md) gives the bound Dmax on the total number D_L of L demands; [deficit twelve](deficit-twelve-direct-demand-agent38.md) uses D_L>=q'. For every target row Y_i with demand pair A_i define e_i=|A_i intersect L|-1_{i in T_Y}. This is nonnegative, and sum e_i = D_L-q' <= Dmax-q'. Reverse for e'_i with upper bound Dmax' - q. Thus a both-tight or mixed witness constraint may force too much demand excess even when individual rows are possible.

For a fixed source root and center assignment, every target tight index must be matched to a distinct L label of its source witness pool, excluding its own source row. Enumerate all subsets of the centers of each H with such a matching, by literal injection search. A subset need not use the other demand slots, so this is a relaxation. The pools are disjoint, hence a DP over the lines tests whether the total number of chosen indices can be q', and their intersection with T_X can lie between the bounds of Section 1. For each index compute whether it can be chosen or omitted in such a DP. The actual tight-index set is one feasible selection, so all these tests are necessary. The simple preliminary upper bound is sum_H min(w_H, number of available L outsiders on H), excluding its sole center's own outsider for w_H=1. It must be at least q', a strengthening of merely counting L-demand labels.

## 3. Direct CSP (interleaved demands and free labels)

The tested [direct CSP](../sims/direct_witness_csp38.cpp), Git blob bc8217906210cddf620c1a8c03fd5d67168d1040, differs from the earlier complete-demand-first kernel. It enumerates the source paired roots and center assignments of the exact prior generator (all actual paired masks included, full L, other lines only paired points), but does not allocate all demanded pairs before reverse compatibility.

For each source index i, each possible target candidate consists of two distinct outsiders of its assigned source witness from other rows plus one free point. Reject candidates with a free point in a saturated pool, a common point on the source pair, known dependence, impossible tight status, or excess outside the respective bounds. If the opposite row meets the forward witness, the unrestricted mixed lemma requires the reverse pair to be the forward demands and the reverse demands to be the source pair. The mixed lemma also says that if the reverse witness meets X_i, the two witnesses must match in this sense. In particular a reverse witness avoids the forward source pair; an unmatched reverse witness avoids all of X_i. All candidates of an actual all-hard configuration remain.

For every reverse center i enumerate a choice of its target candidate, two distinct demanded source labels from X_i minus Y_i, two distinct other target candidate rows containing them, and a pair of the center target candidate. Their three pairs force one collinear set. Require all three candidate rows disjoint. The forced set avoids both reverse demanded labels and satisfies the mixed restrictions just described. It must not meet two different known source lines in two points each; if it meets one in two points, their actual lines coincide, so add the known points. Reject if a forced line contains a source or assigned target basis, exceeds the maximum line size or meets the full L in at least two points while extending outside L. Partial closure on the first two pairs is also necessary.

Search selects one such reverse option per index. Selecting it fixes the three candidate rows, using their labels injectively, records the reverse witness, and charges the corresponding excess budgets. When forced reverse lines meet in two points, merge; their center count cannot exceed floor(cap/4), since every center needs two distinct demanded outsiders and a paired row consumes two points on the line. The search intentionally omits some further consistency checks, such as persistent forbidden-point masks after merging reverse lines, so its possible survivors would be relaxed configurations rather than actual counterexamples. Omitting these tests cannot turn a true configuration into an exclusion.

At each node, candidate domains retain only consistent assigned rows or disjoint unassigned rows obeying current budgets and known lines. Uncovered labels must be covered by at least one candidate, and the lower/upper possible counts of zero rows, tight rows and both-tight indices must allow the target profile. Each local tight-index subset domain must have a completion consistent with the currently forced/forbidden tight statuses. Enumerate all consistent options for a selected pending reverse center, chosen by a minimum-domain heuristic. Prefix bounds in option generation only compare domain sizes; the chosen domain is fully enumerated before branching. The final INT_MAX prefix parameter cannot be reached in the completed local runs (each option is at least 32 bytes and the container memory cap is far smaller than 2^31 such objects). The optional node-limit argument is zero in the reported run. At a terminal every index has an assigned target row, all labels occur exactly once, and all selected reverse options are simultaneously compatible with the relaxed constraints.

Induction on the number of unchosen reverse centers proves that every actual all-hard configuration survives at least one branch. No negative conclusion depends on a path-search heuristic or on realizability of a surviving abstract world. The opposite scalar profile is not fully fixed: for each allowed b' use the largest Dmax' over mutually compatible scalar profiles with nonempty root families. This only relaxes reverse excess budgets. The exact generator's coverage and graph-isomorphism normalization are proved in the deficit-eleven manuscript.

## 4. Completed exclusion at k=15, d=13

The original scalar generator yields 8 mutually admissible profiles and 868 normalized paired source roots. The complete run used the above CSP with no profile, root or node limits:

    python3 sims/deficit_eleven_profiles38.py 15 13 > /tmp/d13-k15.txt
    g++ -O3 -march=native -std=c++20 sims/direct_witness_csp38.cpp -o /tmp/csp
    /tmp/csp -1 < /tmp/d13-k15.txt

The generator blob is b8075f5657e556e13b03873604af68a5cb2348ca. The generated stream SHA-256 is 705f04dda51409b0f3958674844580764829d89ee02c39fa8fdd91660c2238a0. Tested CSP SHA-256 10fdfbbabf7de501f5c786c1fa4f9aaa1d206b794511df9e3e0eada28b547740.

| Profile | Roots | Center assignments passing tight screen | CSP nodes | Options enumerated (including ordering probes) |
|--:|--:|--:|--:|--:|
|0|6|24|51,872|3,185,424|
|1|526|2,743|1,430,849|121,675,565|
|2|199|0|0|0|
|3|108|235|155,909|5,337,563|
|4|2|12|5,430|597,586|
|5|15|0|0|0|
|6|6|24|9,528|630,060|
|7|6|0|0|0|

Every root range completed, no SURVIVOR or LIMIT. Therefore at k=15 and maximum line size 17, at least one indexed row can be spliced in at most three exchanges. At k=16,d=13 the scalar generator has no mutually admissible profile, and k>=17 is excluded by the previously proved k<=19d/15 necessary bound. These exclusions advance the deficit-13 induction but do not by themselves establish the full subclass (deletion may leave deficit 13 at a smaller k). Lengths 12,13,14 remain unresolved in this checkpoint.

## 5. Further route

The largest remaining cost is normalized root generation and the lower-length profiles with more slack in L-demand counts. Interleaving reverse witness choices with demand allocations prevents repeating nearly identical checks for every permutation of the many off-L outsiders. At k=15 the both-tight overlap is exactly one and all slack source indices are target tight. With the unique source single row s, its L label must be demanded into the both-tight index i, via their common non-L witness. Every source slack index needs an L demand, and the single L label is already used, so each non-L witness has a tight L-bearing donor. The single row cannot supply an L-bearing center pair on a line that also pairs a tight row; thus s's own selected witness must be its off-off pair, the same H as i. Both centers mutually demand their outsiders. The analogous statement holds in reverse with the unique target single row. This gives a small structural triad for a possible future direct splice, independently of the exhaustive exclusion.

No new original solution count. The cap-ten local-splice frontier and arbitrary repeats remain open.
