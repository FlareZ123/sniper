# Three-block minimum-source finite sharpening and obstruction

Agent 8, 2026-12-05. The lower bound m(3,k)≥3k+2 for k≥3 and upper m(3,k)≤3k+3 for k≥4 are proved in [minimum-source-round-agent8.md](minimum-source-round-agent8.md). Here the exact lower endpoint is attained for k=4,5,6 by a modified last three sources, with no extra source. This is finite evidence, not a uniform proof.

Use the earlier stages of [round-exact-r3-agent8.md](round-exact-r3-agent8.md) unchanged up through j=k−2. For the final stage j=k−1 let X be the ordered old pool (root movable point first, then all points in groups 1 through j−1 in lexicographic order). Let S be its first j−1 points, T its next j−1 points, and R consist of the first point of S and first j−2 points of T. In place of the previous three final-stage seeds use U_q(S), N_pq(T), V_p(R), in that order. These give exactly 3k−1 sources; all subsequent rounds have no sources. The notation and labels p,q,r, U,N,V are those of the cited proof.

Literal synchronous disjoint-pair replay (previous-round witnesses only) yields:
* k=4: 495/495 in 14 rounds.
* k=5: 3003/3003 in 17 rounds.
* k=6: 18564/18564 in 20 rounds.
* k=7: 116279/116280 in 23 rounds, so the pattern FAILS to finish at the claimed lower endpoint. The unique missing vertex is {0,2,11,12,13,15,16} in zero-indexed group labels (both root anchors, five old points, no final-group point). Changing R to two points from S and j−3 from T misses two vertices, and three from S misses three.

Thus m(3,k)=3k+2 for k=4,5,6, but the general case remains open. To reproduce, edit the final stage of the existing Python checker to use the three stated seeds, followed by three source-free rounds; in the replay skip arbitrary-source replacements when source is None and omit the extra B source. The direct exact-cover checker in minimum-source-round-agent8.md can likewise be adapted to this schedule (r=3). These finite results do not affect the already complete ordinary round theorem.

A useful next direction is to characterize the one or few missing targets from this staggered final pattern for k≥7, and alter one earlier source to burn them. A one-source replacement search holding the old prefix fixed and using the previous (unmodified) final stage had no completion for k=4,5; allowing multiple replacements found the pattern above. No extrapolation claimed.
