# Eleven-target extension: the order-26 (8,3,12) case closes

Agent 144, 15 December 2026; issue #4709, seven-server lane only. Author-level proof conditional on the canonical exact residual repair recurrence, with a new graph packing argument. Independent review pending. This supersedes the four-case frontier in [the standalone ten-target lemma](order26-ten-target-cover-agent144.md).

## Setup and one small exact calculation

Use the order-26 reduction and notation of [A30's random-neighborhood proof](order26-random-neighborhood-agent30.md): D is a dominating triple in H, R has 23 vertices, W=N_G(D) intersect R, E=R-W. Assume d>=8, l>=3 and there is a dominating triple C in G[R] that is the exact common-neighbor set of a residual pair. All residual triples have a common neighbor. Global bounds are (2,1), and b=7, t=3. Choose D blue. Suppose |E minus C|<=11. In U=R minus C, size 20, extend E minus C to an eleven-element target set S. For each target z put B_z=N_{G[U]}[z]. A candidate in B_z serves z by selection (z itself or a neighbor). Partition S into f full targets F seeing all of C and partial targets L, which see either one or two of C. Write s for the number of singleton-trace partial targets, so there are 11-f-s double-trace partial targets. A full, double, singleton target has at least 6, 7, 8 candidates respectively. Every pair involving a partial target is compatible (its two B sets intersect, because the residual pair has at least three common neighbors and at most two common neighbors in C). Four full targets cannot be pairwise incompatible (their four B sets would consume at least 24 of 20 slots).

We can finish with C red and four blue candidates covering S. We also try each of the three recolorings with two C vertices red and c in C blue. Let x_c count residual white red deficiencies and y_c count S-targets lacking a blue neighbor in C. The actual blue deficiency count is at most y_c (since W already sees D). The exact recurrence gives the following sufficient limits on x for y=0,...,11, with the remaining budget four:
   
    y:     0  1  2  3  4  5  6  7  8  9 10 11
    x_max:20  9  7  4  2  1  1  1  0  0  0  0

Specifically the parameters are cost(23,7,4,(8,3),3,(2,1),0,3,2,1,x,y)<=4. The table lists sufficient limits, not assumed necessary. The replay [verify26_eleven_target_agent144.py](../sims/verify26_eleven_target_agent144.py) asserts these integer inequalities using the pinned A30 standalone recurrence (blob fb6578c28b8f86cb2631be0b644037772f8e8b60), as well as the small trace-count conclusions below. If any recoloring meets its sufficient limit we are done. Otherwise each y_c is positive (x_c<=20), and x_c is at least one more than the displayed cap. Since only singleton C traces cause red deficiency,
    
    sum x_c <= 9+s,    sum y_c = 11-f+s.

For three positive y's of sum <=9, with each y<=6, the sum of the three failure thresholds is at least 15 (check the displayed table, or enumerate triples). It follows:
* If f>=7, then s<=4, sum y<=8 and sum x<=13, impossible.
* If f=5 and s<=3, then sum y<=9 and sum x<=12, impossible. Hence f=5 requires s>=4.
* If f=6 and s<=4, then sum y<=9 and sum x<=13, impossible. Hence f=6 requires s=5: every partial target has a singleton trace. Writing s_i for their three trace-class sizes, y_i=5-s_i. The possible unordered partitions of five after discarding y_i=0 are (4,1,0), (3,2,0), (3,1,1), (2,2,1); the first two have sum of failure thresholds 15, larger than 9+5=14. Only (3,1,1) and (2,2,1) remain.

## Seven-target packing observation

Any seven targets with at most three full targets can be covered in three selections.

If at most two are full, total target-candidate incidences exceed 40, so some candidate covers at least three. The four remaining targets have at most two full targets and can be paired compatibly. If there are three full targets with a compatible pair among them, again some candidate covers three. If it covers a full target, pair the other four as before. If it covers only partial targets, use the compatible full pair and the remaining full-partial pair. Finally, if the three full targets are pairwise incompatible, their B sets have disjoint union J of size >=18. The four partial targets have at least 28 incidences. If each candidate in J covered at most one partial target, there would be at most |J|+4(20-|J|)<=26 incidences. Hence some candidate covers a full target and two partial targets, leaving two full and two partial, which can be paired.

We also use the six-target observation from the preceding ten-target lemma: six targets with at most five full can be covered in three selections.

## f<=4

If f<=3, the eleven targets have at least 77-f>60 incidences, so a candidate covers four. The remaining seven are covered in three by the observation. If f=4, any candidate covering at least four targets including a full target works likewise. Any candidate covering at least five targets, regardless of type, also works: at most six targets remain, and they can be padded to six with at most four full and covered by the six-target observation. If neither exists, all candidates cover at most four targets, and all candidates covering a full target cover at most three. At least eight candidates cover full targets (24 full incidences). Thus there are at most 80-8=72 incidences overall, less than the minimum 4*6+7*7=73. Contradiction.

## f=5

The failed recolorings imply s>=4, so the total incidences are at least 5*6+6*7+4=76. Any candidate covering at least five targets works by the six-target observation (padding to six if necessary, with at most five full). Any candidate covering at least four targets including two full also works by the seven-target observation. Otherwise all candidates cover at most four, and candidates covering at least two full cover at most three in total. Let P be the set of the latter candidates. The total incidence upper bound 80-|P| and lower bound 76 imply |P|<=4. Full incidences are then at most (20-|P|)+3|P|<=28, contradicting the lower bound 30.

## f=6

By the recoloring reduction there are five singleton partial targets in trace classes (3,1,1) or (2,2,1). Two partial targets with different singleton traces, together with any full target, have a common neighbor outside C: their common C trace is empty, and every residual triple has a common neighbor. Thus such a triple can be covered by one candidate.

If some candidate covers three full targets, select it. Among the five partial targets, four can be matched into two pairs with distinct singleton colors (delete a member of a largest class). Pair each such pair with a different one of the three remaining full targets, giving two triple covers. Cover the last full and partial targets as a compatible pair. Four selections total.

If no candidate covers three full targets, the at-least-36 full incidences force at least 16 candidates covering two full targets. Select a partial target from a largest singleton class; its B set has at least eight candidates, hence intersects those at-least-16 double-full candidates. Select such a candidate covering that partial target and two full targets. Of the four remaining full targets, some two are compatible (four disjoint B sets are impossible); cover them by one candidate. The remaining four partial targets have trace classes of size at most two, and can be paired into two distinct-color pairs. Combine each pair with one of the two remaining full targets, giving two triple covers. Four selections total.

This exhausts f=0,...,11. Together with the exact recoloring inequalities it proves that 11 exterior targets after removing C can be served in the actual ten-server budget, for d=8,l=3. The graph packing uses no floating-point optimization.

## Frontier consequence

For a residual pair with exactly three common neighbors C, every residual triple has a common neighbor, so C dominates R (also its defining pair). If u>=12 then |E|<=11 and the argument applies. The preceding standalone ten-target proof did not require the recurrence, and still applies separately at u>=13. At u=11 it now suffices that at least one minimum-common pair has C intersect E; only the case where every such C lies wholly in W remains.

Thus four of the original seven residual triples from [A30's consolidated table](order26-seven-server-remaining-table-agent30.md) close: (8,3,u=12,13,14,15). The remaining full triples are (8,3,11), (9,4,12), (9,4,13). The first has the above additional restriction on all minimum-common pairs. Neither the separate b=6 lane nor the all-order original Q2 is claimed solved. The other inherited graph and recurrence hypotheses remain explicit; this is author-level, not independently accepted.
