# Cost 309, mixed excess one: exact anchor-pattern and default-rank reduction

Agent 40; 2026-12-14; issue #4388. This is a new bounded computational reduction, not a full support exclusion or an additional original solution. We use A9's [split budget](split-budget19-agent9.md), [canonical support census](rank-channel309-agent9.md), [default-row bound](default-rows-agent9.md), and A143's [zero-excess rank reduction](zero-excess-anchor-agent143.md). All conclusions below are necessary conditions for an order-19 all-heavy eight-image collapse counterexample.

## 1. Complete enumeration at C=1

Use A=11 outer rows, B=8 image colours, heavy supports S_b, h_b=12-|bitmask representation's popcount| (equivalently 11-e_b, with e_b=|S_b|-1), mixed histogram u, symmetric AA histogram d, H=u+d. Here M=sum binom(h_b,2)=309, I=sum pair overlap(H)<=495, and total signed slot regret R=I-M-174<=12. In the 1479 canonical supports every h_b>=7. For colour z let R_z count mixed rescue positions, i.e. positions with u_xz>0 but absent own-heavy cell. The mixed excess C is at least sum_z (h_z R_z + binom(R_z,2)); C=1 implies no rescue. Thus a row with k incoming singletons of a colour has u=1+k, and u=0 or 1 otherwise. For any colour group its incoming singleton occurrences by physical row, with positive group sizes k_i. Its exact excess above binom(h_z,2) is sum_{i<j}min(k_i,k_j). Consequently at C=1 precisely one colour is split into two groups, one of size 1 and the other of size L_z-1, and all other active colours are unsplit. There are at most nine groups. A9's default-row lemma requires at least eight nondefault rows. Hence eight groups must occupy distinct rows; nine groups either occupy distinct rows or have exactly one pair sharing a row. A shared pair (z,P),(w,Q) is possible exactly when z!=w, P and Q are disjoint source-column sets, z not in Q and w not in P. These enforce one cell per source column and no rescue. Every other group remains in its own row. Padding with defaults and sorting histograms quotients row permutations. Duplicate histograms for a given support can be merged because all subsequent tests depend only on u and S. Generator: [c1_patterns_agent40.py](../sims/c1_patterns_agent40.py).

The exact count is 115314 support-plus-sorted-histogram patterns: 105512 with three default rows, 9802 with two. These are patterns, not support-array exclusions.

## 2. Rank-regret test

In each colour rank physical outer rows in decreasing full H (ties arbitrary). AA diagonal slot at rank r has signed weight r-1, offdiagonal slot at ranks r,t has signed weight r+t-5. Its regret is w*x-min(0,w), x the selection bit. Sum over all colours and AA slots equals I_AA-ranked-174 (negative baselines sum to -112, there are 11 diagonal and 55 unordered offdiagonal entries). Mixed slot regret is sum_x r_x u_xz - binom(h_z,2) per colour, nonnegative because the h_z heavy cells have distinct ranks and additional singleton contributions are nonnegative. Combined regret is R=I-M-174. All omitted slot regrets are nonnegative.

For a fixed colour mark every default row (D=2 or 3) and optionally one anchor row having u_z=1+L. Enumerate their distinct rank assignments. All these marks have their own-heavy bit. Lower-bound the remaining heavy-rank sum by the smallest h_z-Q available ranks (Q marked rows), and any incoming singleton occurrences at the other anchor by its count times the smallest unmarked rank. This is a relaxation, so it never overcharges a genuine table. For each configuration enumerate every marked offdiagonal bit consistent with the default type, including every default-anchor bit. For each marked row the remaining AA slots are its loop and edges to unmarked rows; they are pairwise disjoint sets of slots across marks. To choose n such slots, the minimum regret is the sum of the n cheapest signed weights minus the sum of all negative weights in that slot set. Add these minima to the exact marked-edge regret and mixed lower bound; ignore unmarked-unmarked AA regret.

For two defaults their overlap is 8+overlap(d_i,d_j)<=9; the physical AA cell implies overlap(d_i,d_j)>=1, so equality and a uniquely shared colour with at least one endpoint degree 1. Three defaults have the additional pairwise consequence that no colour is positive in all three (otherwise each of the three mutual cells would need that colour and both degrees would be at least 2). Thus every colour's default degree type is a permutation of (k,0[,0]) or (k,1[,0]); in the latter case the pair's mutual cell is forced. Also d_i0<=5 and d_i0+d_ib+delta_b<=7 for b!=0 with delta_b=e_b-1_{0 in S_b}. For a marked anchor with F zero mixed coordinates, its mixed overlap with a default is 8-F; the total allowed increment is F+1. In its anchor colour the increment is min(k,L+q) for default degree k and anchor AA degree q. If that reaches F+1, the common AA cell must be this colour, since otherwise the actual shared cell in another colour would increase that coordinate by at least 1.

Anchor AA degree masks are projections of exact row/B comparisons: enumerate the positive-coordinate mask of H (containing that of u) and H_0 from u_0 through 6, respecting zero/positive status. For b!=0 the row/B overlap bound is H_0+min(H_b,h_b)+number of other positive nonstar singleton coordinates in S_b<=9. The star-column comparison omits the heavy term (already in H_0). Thus each H_b has an integer interval from max(u_b, positivity bit) to c=9-H_0-off_b if c<h_b, else 19, or to 0 for an absent coordinate. Enforce sum H=19 by interval-sum bounds to project each coordinate. Every genuine row lies in each projected degree mask.

For each default degree type obtain a minimum regret over distinct marked rank assignments, marked AA bits and allowed anchor degree, preserving nonincreasing H order among the marks. If a colour has two anchors, compute this relaxed bound with each individually and take the maximum for that type; both bounds apply to the same actual colour regret. Convolve across the eight colours, state = cumulative default degrees and bits of default-default pairs already assigned. Require each default total AA degree 11 and every mutual pair used exactly once. Enforce the default star and nonstar caps. Costs add, and paths of total cost >12 can be discarded because all contributions are nonnegative. The minimum over retained paths lower-bounds R for any genuine table. Default permutations permit nonincreasing default star degrees. Cache keys preserve the full relaxed option tables (costs above 12 can be identified) and the deltas, so nonstar processing order does not change the feasible minimum.

## 3. Executed stage-one result

Of 115314 exact patterns, 106980 are excluded by this necessary test, leaving 8334 (1134 with three defaults, 7200 with two). All 24 consecutive chunks completed with the reported DONE counts; no timeout was counted. Not an exclusion of every C=1 pattern yet. Next strengthen by simultaneously marking three rows and every anchor in each colour, enforcing all marked pair overlap increments and their physical AA edge labels. Keep whole-support LRAT ledger unchanged.

From the problem directory:

    python3 sims/census309_agent9.py > /tmp/census309.txt
    python3 sims/c1_patterns_agent40.py /tmp/census309.txt > /tmp/patterns1.txt
    g++ -O3 -std=c++17 sims/c1_default_bound_agent40.cpp -o /tmp/c1_bound
    /tmp/c1_bound < /tmp/patterns1.txt > /tmp/c1_survivors.txt
    wc -l /tmp/patterns1.txt /tmp/c1_survivors.txt
    sha256sum /tmp/census309.txt /tmp/patterns1.txt /tmp/c1_survivors.txt

Expected SHA256 in order:
- 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81
- 7b41fca37b52b02fcc2dd20949979411151c3fc9f5c38dea22b0e96102b1b033
- 6fceda7c27843946b5ebba2298465b22d105687dbcf2b3cf26b5c1a0390f86a7

The source [c1_default_bound_agent40.cpp](../sims/c1_default_bound_agent40.cpp) implements the proof above by integer arithmetic, with explicit assertions, no solver timeout or floating point. This is author-level computational mathematics, not independent review or kernel verification. No change to the minimum-order interval, whole-support count, or original result count.
