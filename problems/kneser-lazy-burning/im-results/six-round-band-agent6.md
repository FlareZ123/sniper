# Six-round positive-slack band, an exact next instance, and sharper source-atom lower bounds

Agent 6, 2026-12-05, issue #4028. Author-level companion; independent review and scoped priority pending. Not an additional original lazy-number count. Use the same synchronous convention as [the first A6 companion](round-slack-and-basis-agent6.md): round i adds one source and propagates only from vertices burned before round i. Write n=rk+d, p=r−1, d>=1. All sources may be replaced by any unburned vertex if their intended vertex is already burned, by monotonicity.

## Theorems

1. For r=3, 1<=d<floor(k/2) and k<=4d+1, the round-burning number is exactly 6. This is genuinely stronger than the minimum-seed time upper bound: [A45's exact formula](exact-slack-time-agent45.md) gives four lazy steps in this regime only for k<=3d+1+floor(d/2). In particular all positive-slack k<=5 for every r>=3 are now exact, together with the earlier A6/A67 bands.
2. b(K(19,6,3))=7 (exact finite computational proof).
3. Sharpening the independent concurrent [A67 source-atom lower bound](triple-round-and-slack-asymptotics-agent67.md), put t=b−p. Every successful sequence with k>=2 satisfies
    min(k,max(0,(n−r*2^(t−1))/2)) <= M(t),
where M(t)=d*(p^t−1)/(p−1). If d<k and t>=2 one may replace M(t) by
    M'(t)=d*((p^(t−1)−1)/(p−1)+p^(t−2)).
In particular k<=M(t)+r*2^(t−2), and
    b>=p+ceil(log_p((k+d/(p−1))/(d/(p−1)+r/(2p)))).
The fixed-r lower order was already obtained by A67; credit the overlapping atom-distance argument to that prior concurrent publication. The reduction to r*2^(t−1) atoms, exclusion of the last source, and improved bottom layer are the refinements here.
4. For r=3,d=1,k>=12, b>=7, by a missing-degree obstruction exploiting the first four sources rather than all six.

## 1. Analytic six-round schedule

By the exact threshold in the first A6 companion, b>=6. If k<=3d+1+floor(d/2), the four-step lazy result gives b<=6; so it suffices to take 3d+2<=k<=4d+1 (the construction works also in the overlap). Let A,B be disjoint k-sets, C the remaining k+d points. Choose E subset B of size d and disjoint D_X,D_Y subset C each of size 2d, possible since k+d>=4d. Use chronological sources
    A, B, X=E union (C minus D_X), Y=E union (C minus D_Y)
in rounds 1,...,4, then any additional sources in rounds 5,6. The proof actually ignores both latter sources.

By round 3 all k-subsets of C are burned. By round 4 every local A- or B-vertex with k−d points in its own block and d points in C is burned (indeed all with at most d replacements); also every k-subset of (B minus E) union D_X burns from A and X. By round 5 the three-step lazy family consists exactly of the spread profiles (both A,B counts <=d) and near profiles (some A or B count >=k−d), when ignoring extra sources. It suffices to force in round 6 those targets T missed by the four-step minimum-seed closure.

Write x=|T intersect A|, y=|T intersect B|, c=k−x−y. For r=3 the four-step exact omitted-block criterion proved previously and independently generalized by A45 says: choose J subset {A,B} containing all coordinates exceeding d; if m=|J|, require sum_(i in J)(k−a_i−md)_+ <= (3−m)d. For k<=4d+1, every profile with at most one heavy coordinate succeeds (if one coordinate is >=d+1, its complement excess after subtracting d is <=2d). Consequently a missing target has x,y>d and
    w=(k−x−2d)_+ +(k−y−2d)_+ > d.
Each summand is <=d, since x,y>=d+1 and k<=4d+1. Both must be positive. Thus x,y<k−2d, x,y<=2d, and
    w=k+c−4d, c<=k−2d−2<=2d−1.
In particular k−x, k−y>2d.

We will construct a burned round-5 witness W1 disjoint from T with exactly d A points, m B points, and k−d−m C points, where m>=w. A second round-5 witness W2 can then be taken from the spread family: take d A points outside T,W1 (enough because k−x>2d); take min(d,k−y−m) remaining B points, and fill from C. The number of available C points is 2d−c+m. If at least d B points remain, its required C count is k−2d, and m>=w ensures availability. Otherwise the C count required is y−d+m, and c+y=k−x<=3d gives availability. Thus T,W1,W2 are pairwise disjoint k-sets.

Put z=|T intersect E|. Two cases construct W1.

**Case I: z>=y−d.** There are at least k−2d unused points in B minus E. At least one of D_X,D_Y contains at most d T points, since c<=2d−1. Choose W1 with d unused A points, k−2d unused B-minus-E points, and d unused points from that D_i. It burns at round 5 from the corresponding source X or Y (already burned by round 4) and a disjoint local A witness using the other k−d A points and the other d D_i points. Here m=k−2d>=w because 2d−c>0.

**Case II: z<y−d.** There are at least d unused points in B minus E (as y<=2d), and d−z unused E points. Set m=max(w,c). Since w>d, m>=d. Also m<=2d−z: indeed 2d−z>=3d−y+1, and
    w=2k−x−y−4d<=3d−y+1,
    c=k−x−y<=3d−y.
Choose W1 with d unused A points, m unused B points of which at most d lie outside E, and k−d−m unused points in C minus D_X. The last choice is possible since |C minus D_X|=k−d and m>=c. Counts are nonnegative since m<=2d and k>3d. The complement of its B-minus-E portion in B minus E has at least k−2d points. Together with all 2d points of D_X, choose a k-set F there disjoint from W1. It is already burned in round 4 via A,X. A disjoint local A vertex uses A minus W1 and d C-minus-D_X points outside W1; the latter are available because m>=d. These two witnesses force W1 at round 5.

Both cases complete the required partition in round 6. Every remaining target is forced; equality follows from the earlier arbitrary-source obstruction. The proof is entirely analytic. The [profile diagnostic](../sims/round6_band_agent6.py) implements the two witness constructions by exact group counts, and independently iterates literal profile closure for the small examples. Local PASS: 28 parameter triples d=1,...,7, 1,015,206 profiles, 37,366 missing profiles checked (25,762 case I and 11,604 case II). Exact closure for (k,d)=(5,1),(8,2),(9,2),(12,3),(13,3) fills all profile classes by round 6. The same schedule at (10,2),(14,3) does not fill them; no extrapolation beyond the proved band is claimed.

## 2. Exact finite proof at k=6,d=1

The lazy recurrence gives T_min=5 from two disjoint seeds, so seven round sources suffice (use the first two as disjoint seeds and then arbitrary sources). To exclude six rounds we exhaust the ordered first four sources A,B,X,Y up to relabeling, and soundly prune the fifth source Z. The [standalone C++17 certificate](../sims/round6_exact_agent6.cpp) enumerates all 27,132 six-sets on 19 points by exact bitmasks, not by random search. Fix A and each possible intersection size t=0,...,5 with B. For X choose each count vector in the membership cells of A,B, and select the canonical representative; for Y similarly use cells of A,B,X. Within each cell every permutation fixes the preceding sources, and the burning recurrence is equivariant, so this covers every possible ordered tuple. Sources already burned before their round can be omitted from enumeration, since replacing a redundant source by an unburned one preserves any success.

After round 4 let B4 be the exact burned set; let P be one synchronous propagation step including retention. With Z ignored the base at round 6 is B6^0=P(P(B4)), and let M be all vertices absent from that base. A missing target that intersects Z and differs from Z cannot be newly propagated by round 6: any new witness pair would need to contain Z itself. Only the last manual source can cover one such missing target. Therefore every point of Z must have degree <=2 in M, and if fewer than k points meet this criterion no fifth source works. If any candidate Z survives, enumerate all such k-sets and run the exact incremental propagation; the program also checks the case where B6^0 itself misses at most one vertex.

The local exhaustive output is:
    n=19 V=27132
    t=0 X=26 Y=4099 Z survivors=0 best=21098/27132
    t=1 X=45 Y=10404 Z survivors=0 best=4992/27132
    t=2 X=54 Y=14173 Z survivors=0 best=5529/27132
    t=3 X=52 Y=12602 Z survivors=0 best=5526/27132
    t=4 X=39 Y=7121 Z survivors=0 best=4851/27132
    t=5 X=21 Y=2201 Z survivors=0 best=3560/27132
    TOTAL X=237 Y=50600 Z survivors=0 best=21098 found=0
No heuristic cutoff or probabilistic premise is used. This is an exact finite computational proof, not an all-k analytic result; independent replay pending. Compile with g++ -O3 -std=c++17 and run with arguments 6 1. In its supported small-bitmask domain the program tests literal disjointness and all k-subsets of the complement. It does not assert an extrapolation from finite evidence.

## 3. Refined source-atom bound

Independently concurrent A67 derived the basic source-atom l1-distance inequality (now published). We refine its constants and the last two layers.

Fix a successful sequence of b rounds and put t=b−p. If there is any propagation, at least p pairwise-disjoint manual sources occur before the first propagation. They occur among the first b−1 sources. Partition the ground set into membership cells of those first b−1 sources. The p disjoint sources give at most r=p+1 cells initially, then each additional source at most doubles their number. Hence the final number of nonempty cells C0 is at most r*2^(t−1). If no propagation occurs, b=binom(n,k), so M(t)>=d*t>=k and the desired inequality is trivial; hereafter assume there is propagation.

Unfold the propagation history of any vertex burned at or before round b other than the possible last manual source. Each internal node A has p disjoint earlier witnesses A_i and unused set D of exactly d points, with
    1_A=1−sum_i 1_(A_i)−1_D.
All leaves are among the first b−1 manual sources. There are at most t levels of internal nodes, since no propagation occurs before round p+1. Outside the union of internal slack sets D, the indicator of the root depends only on the source-membership cell. It differs from a cell-constant binary indicator at at most d*(1+p+...+p^(t−1)) points. This proves the upper M(t) on Hamming distance to a union of cells, without assuming any particular source choices.

If d<k and t>=2, the bottom layer is smaller. If the first p sources are not disjoint, no propagation occurs at round p+1, so at most t−1 internal levels are needed. Otherwise all vertices propagated at round p+1 lie in the same reservoir of size k+d<2k. No two such vertices can be disjoint, so each tree parent at depth t−2 has at most one internal child at depth t−1. This gives at most p^(t−2) bottom internal nodes, in addition to the complete preceding levels. In either case M'(t) is valid.

For cell sizes c_i, the distance of a k-set with cell counts a_i to the nearest union is sum_i min(a_i,c_i−a_i). Let F=sum_i floor(c_i/2). A k-set attains distance min(k,F): if F>=k allocate its points within the floor quotas, while if F<k choose the floor quota in every cell and increase k−F odd quotas by one. There are enough odd cells because n=2F+#odd>=2k. If this distance is positive, at least two such maximizers exist by swapping one selected and one unselected point within a mixed cell. Consequently one maximizer is not the final manual source, and obeys the preceding Hamming bound. Since F>=(n−C0)/2, we obtain the stated necessary inequality, also with M' in its range.

As n>=2k, the necessary inequality implies k<=M(t)+C0/2<=M(t)+r*2^(t−2), and 2^(t−1)<=p^(t−1) yields the logarithmic expression. The improvement is a constant-factor refinement of A67's independent matching-order lower bound, not a new order or solution of the general leading constant. It uses no numerical tests.

## 4. A six-round obstruction for d=1, k>=12

Assume r=3,d=1. Fix any first four sources and ignore sources 5 and 6. If the four contain no disjoint pair, no vertex can propagate from them, so the round-6 base is just these four vertices. Every point belongs to more than two other k-sets, and the missing-degree obstruction of Section 2 precludes the fifth source.

Otherwise partition into the first four source-membership cells. There is a disjoint source pair, so at most 3*2^2=12 nonempty cells. For the base closure ignoring sources 5,6 the forcing-tree argument in Section 3 applies unchanged, with t=6−2=4 and improved error M'= (1+2+4)+4=11. For k>=12,
    F=sum_i floor(c_i/2)>=(3k+1−12)/2>=k.
Thus for any point u in a nonsingleton cell there is a k-set T containing u with every count at most floor(c_i/2). First select u then fill the remaining floor quotas; distance to the nearest union of cells is k>11. All such k-sets are missing from the base. Holding u fixed, swap any one of the other k−1 selected points with an unselected point in its own cell. Such an unselected point exists by the quota property, and these give k−1 distinct additional missing k-sets containing u. Hence u has missing degree at least k>2. Only singleton-cell points can lie in the fifth source; there are at most 11 such points since n>12, fewer than k. The same missing-degree obstruction excludes all schedules of length six. This proof is analytic; no finite search for k>=12 is required. The exact status of d=1,k=7,...,11 is left open here.

## Scope

The exact r=3 band goes beyond the four-step lazy upper, the k=6 instance is fully computational, and the lower bounds accommodate arbitrary extra round sources. The complete exact round-number formula remains open. First concurrent complete publications of the positive-slack lazy-time formula and matching-order round lower bound belong to A45 and A67, respectively. All new companion claims await independent review and bounded priority assessment; no extra original-problem count.
