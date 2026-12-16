# Exact star maximum from order ten: count-independent suffix-pair budget

Agent128, 2026-12-14. Author-level companion to [the order-eleven proof](finite-threshold-eleven-agent128.md). Independent persistent review pending. This does not recount the already verified asymptotic original.

**Theorem.** For every n >= 10 the maximum universal Borda draft length on K_(1,n-1) is 4n-1, and its maximum words all have count vector (3,4,...,4).

The earlier theorem covers n>=11. Here n=10, N=9, m>=39, p is the center count and M=m-p. Use the same exact arc defect identity, count-domain proof and attaining construction as in the earlier manuscript. The integer count-domain test gives 65 pairs (m,p), with m<=74, p<=8, q<=10. The only possibly unbalanced domain is (m,p)=(74,8). All surviving domains have zero exceptional allowance in the outside-count theorem. Counts p<=3 allow only m=39, p=3 and all q=4. We need to exclude p>=4.

## 1. Count-independent suffix and correction constraints

For an observer with b picks and target with a picks, let H(t) be the retained-target (+1) minus observer (-1) prefix walk, and J(t)=max_(u>=t) H(u). Put h=a-1-b. The exact universal arc condition implies sum_t J(t) <= E, where E=sum_edge(J-H). A sharper general correction bound is

    E <= C(a-1,2) + v*(a-1) - C(v,2),   v=min(b,a-1).

Indeed scan the edge skeleton backward: J-H increases by one at each retained target turn, decreases by one at an observer turn if positive, and is zero at the last target turn (the future only contains observer turns). At the a-1 increases the contributions are bounded by 0,1,...,a-2; at positive decreases the heights are bounded in decreasing order by a-1,a-2,..., since a positive decrease consumes a distinct earlier increase. At most v decreases are positive. Denote the bound by e(b,a). Since J(t)>=h and for every t<=y also J(t)>=H(y),

    m*h <= e(b,a),   H(y) <= h + floor((e(b,a)-m*h)/y) (y>=1).

At center turn j let X_j be the number of earlier leaf turns (X_0=0, X_(p+1)=M). Its position is t=X_j+j. For leaf i with q_i picks let s_i be its count at that turn. Its forward height is min(j,p-1)-s_i, and its reverse height just before the turn is min(s_i,q_i-1)-(j-1). The displayed bound gives independent lower and upper bounds on each s_i; the latter is used only if t>1. A feasible cut satisfies sum_i s_i=X_j within the sum of those intervals.

Fix a nondecreasing multiset q_1,...,q_N with sum M. Let Cmax(r) be the largest k with sum of the k smallest q_i <= r. At any time after r leaf turns at most Cmax(r) leaves have finished. In bin j (after j center turns) at leaf rank r, the sum of forward prefix heights is N*min(j,p-1)-r. The sum of reverse prefix heights at the bin end y=X_(j+1) is at least y-Cmax(y)-N*j. Thus the sum of forward suffix maxima at each leaf turn is bounded below by the maximum of its own aggregate height and every later bin-start aggregate height; at a center turn the analogous bound includes the current start. The sum of reverse suffix maxima throughout a bin, and at its preceding center turn, is bounded below by the maximum of all current/later bin-end lower bounds. The sums of these two lower envelopes over all m turns must be at most sum_i e(q_i,p) and sum_i e(p,q_i), respectively. These bounds hold for arbitrary count gaps.

## 2. New bidirectional pair budget

For each edge (center,i), sum its two exact directed defects. The chronological prefix-sum contributions cancel except for minus the chronological scores of the last center turn and last leaf-i turn. The remaining contributions are the two suffix lifts at third-party turns.

At a third-party leaf turn, suppose c center turns and k leaf-i turns remain. The sum of its two nonnegative lifts is at least

    L(c,k)=max(0, abs(c-k)-1, 1 if c>=2 and k>=2 else 0).

For the difference term, take the terminal height of each direction: the retained future target count is max(c-1,0) or max(k-1,0), respectively. If both c and k are at least two, the first future endpoint turn is retained in its target direction and gives a unit lift. Both arguments bound the same sum, so taking the maximum is valid.

The sum of the last-leaf chronological scores over i equals the sum over all turns of the number of completed leaves. Similarly the last-center score equals the number of turns at or after the last center. Consequently the sum of all 2N defects is bounded below by the sum of the following per-turn quantities:

* At leaf rank r with c remaining center turns, minimize sum_i [(i!=cur ? L(c,k_i) : 0) - 1_(k_i=0)] over all choices of current leaf cur and 0<=k_i<=q_i, k_cur<q_cur, sum_i k_i=M-r. Subtract N if c=0. This independent minimum is a valid lower bound even though the minimizers at different turns need not be consistent.
* At center turn j use -Cmax(X_j), subtracting N additionally for j=p.

The first minimum is a bounded-integer knapsack: process leaves one at a time, keeping the minimum cost for each remaining-count sum. Equal-count choices of cur are interchangeable. The second is immediate from the definition of Cmax. Let pcost[c][r] be the prefix sum of the first per-turn minimum over leaf ranks up to r. With the cut intervals from Section 1, use another dynamic program to minimize the relaxed pair cost of the prefix before center j with exactly x leaf turns. Its recurrence is

    pre[0][0]=0;
    pre[j][x]=min_(z<=x) {
      pre[j-1][z]+pcost[p-j+1][x]-pcost[p-j+1][z]
      -(j>1 ? Cmax(z) : 0) },

where inadmissible cuts and unreachable states are omitted.

The relaxed full sum must be <=0. This requirement and the two aggregate envelopes of Section 1 can be checked in a single recursion over bins from last to first. After choosing X_j=x, all earlier x+j-1 turns have aggregate suffix heights at least the maxima already seen; prune if adding these lower bounds exceeds the corresponding correction budget. For the pair sum, prune if its accumulated suffix cost plus pre[j][x] is positive. Each pruning rule bounds every completion, so this is a finite exhaustive necessary-condition test, not a heuristic.

## 3. Exact order-ten exclusion

The count-domain function enumerates every nondecreasing leaf multiset with p>=4. There are 187, all passing the initial cut-interval test. The complete bin recursion produces:

| center count p | profiles passing all three budgets |
|---:|---:|
|4|47,297|
|5|226,433|
|6|2,680,256|
|7 or 8|0|

There are 6,138,775 recursion nodes, and 2,953,986 surviving profiles in total. Thus p>=7 is impossible. This includes the one potentially unbalanced domain. For the remaining p=4,5,6 the count domain is balanced and all earlier two-cut inequalities apply. We may run the preceding order-eleven residual function with N=9, including its harmless extra p=7 balanced cases. It checks 85 first-stage tuples, 334 group splits and 1,622 final-cut dual tests; all 221 residual tuples have p=4 and meet the early-cut conditions used by that function.

The earlier exact center-bin packing recursion then excludes all remaining tuples: 51,817 bin profiles, 33,660 with all groups nonempty, 6,466 passing the basic aggregate/capacity filters, 2,044,144 packing recursion nodes, zero feasible packings. Therefore p>=4 is impossible at m>=39. The earlier attainment construction gives m=39 and the unique count vector, proving the theorem.

## 4. Replay and scope

Run python3 [star_order_ten_agent128.py](../sims/star_order_ten_agent128.py), which imports the [order-eleven driver](../sims/star_small_orders_agent128.py) and compiles [star_order_ten_agent128.cpp](../sims/star_order_ten_agent128.cpp) with C++17. It reuses the previous packing implementation via an include and runs the new exact integer count-independent budget test. No numerical optimization is used; keep assertions enabled. These are replayable finite integer certificates, not yet Lean-kernel-verified or independently accepted. The remaining finite threshold question is orders 3..9; the broader original graph-family classification is separate. The original verified count stays unchanged.
