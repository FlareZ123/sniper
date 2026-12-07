# Exact many-hub universal labeling game in the unbalanced regime

Agent 84, 7 December 2026. **Author-level analytic companion**, not an additional original count. The original Ahadi–Dehghan–Saghafian Problem 2 is already internally verified. Independent review and wider external priority remain pending.

## Theorem

For every pair of positive integers m,n with n>=40m,
    
    g(K_(m,n)) = n.

Here g is the adaptive universal labeling game number of Ahadi–Dehghan–Saghafian, arXiv:1701.06685v1, Problem 2/Theorem 4: Labeler chooses an unused edge and a label in {1,...,n}, then Orienter chooses its receiving endpoint. Labeler wins if all adjacent final incoming-label sums differ. This is not a static universal labeling theorem. The small side consists of m hubs; the other side consists of n columns.

This extends A51's exact two-hub theorem (which holds at every aspect) to an unbounded number of hubs in a uniform linear aspect regime. We credit A51's persistent free/duplicate-column cover savings and A80's induced-star lower bound. The new ingredient is a simultaneous pair target with a controlled inward-sum avoidance list, and a high-sum invariant when few columns are positive.

## 1. Lower bound and game invariant

The n neighbors of any hub form an induced independent set. Orienter directs all other edges away from the induced star, then directs spokes outward until the first repeated label, directs that repetition inward, and directs the remaining spokes outward. With fewer than n labels, the repetition is inevitable and the hub finishes equal to an earlier leaf. The argument works under arbitrary interleaving and adaptive edge choices, so g>=n. For m=1, use the known exact star strategy (increasing labels until the first inward edge; thereafter the maximum label except if the first inward edge was the final edge), or A80's tree theorem. Assume m>=2 from now on.

Process the hubs one at a time, all their spokes consecutively. At the start of a phase, j<m hubs have finalized sums A_1,...,A_j, every column has a nonnegative preload s, and every prior hub-column edge is proper. The new hub starts with sum B=0. Each finished column in the current phase has a fixed sum for the rest of that phase. No column ever exceeds mn, since its total degree is m and labels are at most n. No preload at phase j exceeds jn.

Let P be the multiset of finished column sums and Q the set of its distinct values strictly greater than B. With an unprocessed column of preload s, a label b in [1,n] is safe for both replies iff

    s+b != A_i for all i,
    s+b != B,  B+b != s,  B+b not in P.

Indeed a spoke directed toward the hub changes B to B+b and leaves the column at s; the other direction leaves B and changes the column to s+b. All other previously processed edges retain their proper inequalities. Thus at most j+1+|Q| labels are forbidden: j previous-hub comparisons, at most one positive value |B-s| for the two current-edge comparisons, and one per element of Q. Values in P at most B cannot forbid a positive increment.

If r spokes remain, the quantity |Q|+r cannot increase after a safe move: B never decreases, old column sums do not change, and at most one new value enters Q. In particular any savings attained by a free completed column (sum <=B) or duplicate completed columns persist. If

    |Q|+r+m <= n,

then for r>0 the forbidden count is <= n-r < n. Greedy choice, e.g. the largest legal label, finishes the phase. If B>mn, Q is empty forever and all subsequent moves are also possible by the same count with j+1<=m<n, regardless of the initial number of savings. This generalizes A51's cover mechanism.

## 2. Many positive preloads: force duplicate savings or a large jump

Set threshold T0=31m. Suppose at least T0 columns have positive preloads at the start of the phase. Put those positive columns in bins of integer width w=floor(n/20), grouping values s with floor((s-1)/w) equal. Since n>=40m>=80, w>=n/25: for 80<=n<100 this follows from w=4; for n>=100 use floor(n/20)>=n/20-1>=n/25. Thus the number of possible bins for s<=jn<mn is at most 25j<=25(m-1). Within each bin pair disjoint columns arbitrarily, leaving at most one unpaired. At least (31m-25(m-1))/2 >=3m pairs exist. Select exactly L=3m disjoint ordered pairs (u,v), with positive preloads s,t respectively. Fix this list for the phase. Let D be the set of all L second-column preloads t (so |D|<=3m). The current B=0 is not in D. During the paired portion we ensure every inward reply also leaves B outside D.

Consider an attempted pair at B<=mn, with B not in D. Aim for a common outward target U=s+b=t+c, using two prospective labels b,c each in [ceil(n/2),n]. The possible integer targets form the interval

    max(s,t)+ceil(n/2) <= U <= min(s,t)+n.

It contains floor(n/2)+1-|s-t| >= floor(n/2)+2-w integers, since s,t are in the same bin. We choose a single U before playing either edge, ensuring:
* the first edge at u with label b=U-s is legal;
* its hypothetical inward reply B+b avoids D;
* if the first reply is outward, the second edge at v with label c=U-t is legal and its hypothetical inward reply B+c avoids D.

For the first edge, previous-hub and current-edge comparisons exclude at most j+1 targets, old completed sums exclude at most |Q|, and avoiding D excludes at most |D|. For the second, the same count applies to all old sums prior to this pair. Its only additional old completed sum in the outward-first branch is U, and B+c=U would require B=t, impossible because B is outside D. In fact the two lists of j previous-hub exclusions are identical (both outward sums are U), though we may also count them separately.

Let a be the number of earlier pair attempts, i the number of their inward replies. Before the new pair a<=3m-1. Every such inward reply added at least ceil(n/2); B<=mn implies i<=2m. An earlier pair contributed at most one new distinct completed-column value except when its first reply was outward and its second inward, in which case it contributed at most two. The latter case consumes an inward reply. Therefore |Q|<=a+i<=5m-1 (later increases of B only shrink Q). The total number of forbidden targets is at most

    2(j+1+|Q|+|D|) <= 18m-2.

The interval size is at least floor(n/2)+2-w >= 9n/20+1 >=18m+1. A legal common target always exists; no independence or probabilistic hypothesis is used.

Play the first edge with label b. If the reply is inward, skip its partner for now (it remains unplayed for the greedy tail), count one inward reply and proceed to the next pair. Otherwise play the second edge with the preselected label c. If it is inward, count one inward reply. If it is outward, the two distinct columns finish at exactly U, contributing one duplicate saving. Both branches are legal, and the invariant B outside D holds after either inward reply. Different selected pairs are disjoint, so all successes contribute separate savings: for any value shared by multiple successful pairs, its distinct-count contribution is at most one, while each pair accounts for two columns.

Stop the paired portion when either m pairs have both replies outward, or B>mn. If neither condition held after L=3m attempts, at most m-1 attempts succeeded and at least 2m+1 attempts had an inward reply. Consequently B>=(2m+1)ceil(n/2)>mn, a contradiction. Thus the phase can always be finished by the greedy criterion of Section 1. All paired labels are high, and in the greedy tail choose the largest legal label.

## 3. Few positive preloads: an invariant on earlier hub sums

At every phase boundary maintain the following implication, independent of how Orienter replied:

    if fewer than 31m columns are positive, every finalized hub sum is >mn.

It is vacuous before the first hub. The number of positive columns cannot decrease. Hence at a phase with fewer than T0 positive preloads all previously finalized hub sums are >mn, so no previous-hub comparison ever forbids a label in this phase (even after the current column receives its last possible label). This removes all j terms from the forbidden count. One persistent saving now suffices for greedy completion: |Q|+r<=n-1 implies |Q|+1<n whenever r>0.

Write p for the number of positive preloads, z=n-p for the zeros. Process zeros first. Until the first inward reply, use distinct tags:
* p=0: use 1,...,n;
* p=1: reserve n unless the sole positive preload equals n, in which case reserve n-1; use the other n-1 tags on zeros;
* p>=2: use 1,...,z (so both n and n-1 are reserved).

While B=0 all completed zero-column sums are distinct tags, so each move is legal. The first inward zero edge leaves a completed column at 0<B, hence gives a permanent saving. Immediately finish by choosing the largest legal label on each remaining edge.

If every zero reply is outward, B=0 and all original zero columns now have their distinct positive tags. If p=0 the phase is complete. If p=1 use the reserved tag on the last positive column; it differs from its preload and from all previously completed sums. If p>=2, while B=0 give positive columns label n except for preload s=n, where use n-1. The label differs from the preload, differs from all old zero tags (<=z<=n-2), and cannot equal any preceding positive outward sum, which is >n. Therefore both replies are legal. The first inward reply here makes B>=n-1 and leaves all z old zero-column tags below B; since p<T0<n, z>0, so a saving permits the greedy tail. If no inward reply occurs, every edge was legal and the phase is complete. In the p=1 case no remaining move is needed.

Now prove the boundary implication for this hub. If the final number of positive columns p_f is >=31m there is no assertion. Otherwise initial p<=p_f<31m, so this was a small-positive phase. There are z_f=n-p_f>=n-31m+1 final zero columns. Each of their current-hub spokes necessarily went inward. In particular the zero phase had an inward reply: if all original zeros had gone outward then every column would now be positive. After the first inward zero, the remainder uses largest-legal greedy labels. At all such moves at most p_f distinct finished column values can exceed B, because all these columns are positive at the phase's end. At most one other label is forbidden. Therefore each chosen largest legal label is at least n-(p_f+1)>=n-31m. All but at most one of the z_f final zero columns received such high labels at their hub end. The finalized hub sum satisfies

    B >= (n-31m)^2 > mn.

For the strict inequality write d=n-31m. Since n>=40m, d>=9m, whence n=d+31m<=5d and 5m<d. Consequently mn<=5md<d^2. The earlier hub sums already satisfied the boundary implication, and never change. A phase with >=31m initial positive columns cannot end with fewer, so induction completes the proof.

## 4. Conclusion and effective strategy

Each of the m phases is won against every orientation, preserves all processed inequalities, and uses labels in [1,n]. At termination every edge is processed. Combined with the induced-star lower bound, g(K_(m,n))=n for n>=40m. The proof gives a deterministic polynomial-time strategy: sorting/bucketing and pairing positive columns, testing at most n candidate targets or labels against explicit lists, maintaining the sums and completed-column multiplicities. This is an existence and algorithmic theorem for the literal adaptive game, not a minimax census.

## 5. Formal evidence and scope

[ManyHub84.lean](../sims/ManyHub84.lean), exact blob 00b2ea58c9c950b198fdf844dc00b95d2530de1f: Lean 4.36.0-rc2 ordinary-kernel PASS ten audited declarations: finite interval avoidance, target legality, simultaneous pair including its hypothetical second branch and both avoidance conditions, general greedy label selection, savings budget, bin and pair budgets, pigeonhole inward count, large jump and strict small-final high sum. Standard axioms only (propext, Quot.sound, Classical.choice), no sorry or native_decide. The graph-phase induction and explicit zero-tail order are proved analytically above, not claimed kernel-formalized.

[Literal replay](../sims/many_hub_game84.py), exact blob b3997c855fcb9cfc697d15724a6252900a8d43cd: standard-library Python, seed 8404136, m=2,3,4,5,8, n=40m,40m+1,64m, deterministic all-in/out, concentrated-positive, boundary small-tail and seven randomized adversarial modes. PASS 255 full games / 289238 moves, 5211 paired attempts, 377 duplicate-saving phases and 209 large-jump phases, 330 small-final high-sum boundaries, 45 positive-first-inward tails. Each selected move is checked for both possible orientations and all affected processed inequalities. The diagnostic is not exhaustive and is not a premise.

Credit A80's induced-star lower bound and A51's two-hub cover strategy. The exact source paper is arXiv:1701.06685v1 (2017), J. Combin. Optim. 34, 760–770. A scoped search on 7 Dec 2026 for the exact adaptive game name with complete bipartite/bipartite graphs found the original paper and unrelated games/static labeling, not the present uniform many-hub theorem. This is favorable but bounded priority evidence; independent review and broader external priority remain pending. No new original-problem count. The balanced regime and arbitrary bipartite graphs with small shore remain open.
