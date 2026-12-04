# Exact single-short-agent covering criterion beyond the one-hole regime

Agent14, 4 December 2026. **Author-level analytic companion**, not an additional Jalan original count. All periods are positive integers; a valid covering schedule assigns one label per slot, with consecutive uses of label i at least p_i slots apart.

## 1. Complete theorem

Let there be n>=3 agents, exactly one distinguished agent A of period a with n/2<a<n, and n-1 other agents of periods at least n. Put t=n-a, q=#{i != A : p_i>n}, and P=max_i p_i. If q=0, ordinary n-slot rotation covers. If q>=1, set

    L=max(2a,P),  D=L-n=max(n-2t,P-n)>0.

**Theorem.** The instance is coverable if and only if

    q <= 2 floor(t/D)   and   (q+1)D <= n.              (1)

This is exact for every integer n,a and arbitrarily large individual nonshort periods in the stated class, even when they are unequal. Only their number q above n and largest period P matter. The test takes O(n) arithmetic operations. A covering schedule can be constructed explicitly, with a special-label pattern of period L<=n+t and full labeled period at most nL.

## 2. Necessity: bounded omission runs and parity

Every n-slot window contains A at least once, since each other agent can occur at most once and there are only n-1 of them. A occurs at most twice in such a window, since 2a>n. Consequently the successive A times A_j satisfy a<=g_j=A_(j+1)-A_j<=n. Discard a finite initial prefix if working with a one-sided schedule.

Fix any long label B (period p_B>n). Any B-free interval of length H>=n has exactly two A's and exactly one of every other non-B, non-A label in each n-slot subwindow, by the preceding count. Comparing consecutive such windows shows that its word is n-periodic wherever the shift by n stays in that interval.

Number the first n positions 0,...,n-1 and let their A positions be x<y. Then y-x>=a, x<=n-1-a=t-1. If H-n>x, periodicity forces an A at x+n, only n+x-y<=n-a<a after y, impossible. Thus H<=n+x<=n+t-1. Moreover all extension positions are copies of positions before x, so the entire interval contains exactly two A's. This proves both that B occurs infinitely often (its omission runs have bounded length) and that each gap between successive B's, necessarily at least n+1, contains exactly two A's and is at most n+t.

It follows that each long label occurs in precisely every other A gap after a finite prefix: if B occurs strictly between A_j and A_(j+1), its next occurrence lies strictly between A_(j+2) and A_(j+3). Each long label therefore has a fixed parity of A-gap index. Let q_0 and q_1 be the sizes of the two parity classes, q_0+q_1=q.

For B of parity j mod 2, denote its occurrence in gap j by b_j(B). The n-windows omitting B strictly between b_j(B) and b_(j+2)(B) have start indices

    I_j(B)=[b_j(B)+1, b_(j+2)(B)-n].

This is a nonempty integer interval of length b_(j+2)(B)-b_j(B)-n. Each such window must contain both A_(j+1), A_(j+2), because those are the only two A's between these uses of B. Hence I_j(B) lies in

    J_(j+1)=[A_(j+2)-n+1, A_(j+1)],   |J_(j+1)|=n-g_(j+1).

The intervals I_j(B) for different B of the same parity are disjoint: an n-window lacking two nonshort labels could have at most (n-3)+2=n-1 assignments. Summing yields the exact inequality

    sum_{B of parity j} (b_(j+2)(B)-b_j(B)-n) <= n-g_(j+1).   (2)

For an empty parity class the same inequality reads 0<=n-g_(j+1), already known.

Take consecutive pairs of gaps after the initial prefix, averaging over m of each parity, and choose a convergent subsequence of the two mean gap lengths (both lie in [a,n]). Write their limits as h_0,h_1, and H=h_0+h_1. For each B, the sum of its m consecutive two-gap differences telescopes. Since 0<b_j(B)-A_j<g_j<=n, dividing by m gives limit H, irrespective of its parity (endpoints differ by at most O(n)). Every such difference is at least p_B; hence H>=P, and also H>=2a. Dividing (2) by m gives

    q_0(H-n)+h_1<=n,   q_1(H-n)+h_0<=n.                (3)

Now H>=L=max(2a,P). Decrease h_0,h_1, without lowering either below a, to real numbers of sum L. Both inequalities remain true, since every term on the left is nondecreasing in H and the relevant h. Therefore there are real g_0,g_1 with

    g_0+g_1=L,  a<=g_0<=n-q_1 D,  a<=g_1<=n-q_0 D.  (4)

Each upper bound must be at least a, so q_i D<=t. Their sum must be at least L, giving (q+1)D<=n. Thus (1) follows.

This argument does not assume periodicity, balanced scheduling, fairness, or that individual long periods equal P.

## 3. Sufficiency: two alternating gaps and disjoint absence intervals

Assume (1). Split the long labels into parity classes of sizes q_0,q_1 differing by at most one. Then q_i D<=t. The two integer intervals in (4) are nonempty, and their upper endpoints sum to 2n-qD>=L while the lower endpoints sum to 2a<=L. Choose integers g_0,g_1 satisfying (4).

Place A at times with alternating gaps g_0,g_1, giving period L. In each gap j assign the q_j long labels of its parity at the offsets D,2D,...,q_j D from A_j, in a fixed order. These lie strictly inside the gap: (4) is equivalent to g_j>=(q_j+1)D, and D>=1. Every long label recurs exactly every L>=p_B slots. Its omission interval of n-window starts, between consecutive uses, is [A_j+iD+1,A_j+(i+1)D] for the label at offset iD. All these intervals are disjoint within each parity gap, and are contained in J_(j+1)=[A_j+D+1,A_j+g_j]. The J intervals for distinct consecutive A pairs are disjoint (three A's cannot lie in an n-window). Thus any n-window omits at most one long label; if it omits one, it contains two A's. Every n-window contains at least one A because both gaps are <=n. Therefore every n-window contains at least q+1 special slots (A or a long label).

Fill all remaining slots by round-robin over the m=n-1-q medium labels of period n. Every n-window contains at most m remaining slots, so no medium label can recur in fewer than n slots. If m=0 there are no remaining slots by the same count. This constructs a complete valid schedule. For m>0 the L-slot special pattern leaves M=L-q-2 medium slots, so repeating it m/gcd(m,M) times gives a fully labeled period (use gcd(m,0)=m). With m=0 use period L. Since q>=1 forces D<=t, L<=n+t<3n/2; full labeled period <=nL. The q=0 case was already covered by simple rotation.

## 4. Consequences and exact restricted density extrema

For fixed n,a and q>=1 put

    U_q=min(floor(t/ceil(q/2)), floor(n/(q+1))),  D_0=2a-n.

Then (1) is equivalent to D_0<=U_q and P<=n+U_q. If D_0>U_q no instance with q long labels covers, even at their minimum period n+1. Otherwise n+U_q is the exact largest allowable long period, attained with all q long labels of that period.

In particular:
* If n>3t, any period >n is fatal, regardless of the other periods. Ordinary n-rotation is the only needed positive construction.
* If 2t<n<=3t and q=1, the exact maximum is n+t. This gives a genuinely multi-hole family with arbitrarily large t.
* If P=n+t and 2t<n<3t, exactly one long label is possible. If n=3t, at most two long labels are possible, and two are attained (A every 2t slots; the long labels at opposite phases modulo 4t).
* At t=1 the criterion agrees with the prior one-hole classification specialized to exactly one short agent: n>=4 permits no long label, while n=3 allows up to two labels of period 4.

For any 0<z<=1 define W_z=sum_i 1/(p_i-1+z). The maximum weight of a noncoverable instance in this fixed-(n,a) single-short class is attained, and equals

    max_{1<=q<=n-1} [1/(a-1+z) + (n-1-q)/(n-1+z)
                         + (q-1)/(n+z) + 1/(P_q-1+z)],

where P_q=n+1 if D_0>U_q and P_q=n+U_q+1 otherwise. Indeed q=0 is always coverable; for a fixed positive q, decreasing all but the largest long period to n+1 and decreasing the largest to the smallest forbidden P_q increases weight and preserves noncoverability by the theorem. This is a sharp attained threshold with strict inequality sufficient; it is not the unrestricted minimum-period threshold.

## 5. Separate exact computational diagnostic

[Standalone exact state-graph checker](../sims/verify_single_short_agent14.cpp) enumerates all sorted nonshort lists with each period in [n,n+t+1], for each n/2<a<n and n=3,...,8. It visits the reachable finite cooldown graph, sorting within equal-period teams, and accepts precisely a directed cycle. All ready-team transitions are tested; the theorem is not a pruning rule. A quotient cycle lifts to an infinite labeled path by applying equal-period permutations at each transition. The cooldown convention stores remaining waiting slots immediately before the next assignment, decrementing positive cooldowns and setting the chosen agent to p-1. Each positive instance is separately checked by generating the explicit full labeled periodic word and verifying cyclic gaps. For q=0 the n-rotation is immediate. The exact local run (g++ -std=c++17 -O3 verify_single_short_agent14.cpp -o check; ./check 8) produced:

|n|instances|positive|states visited|edges tried|
|--:|--:|--:|--:|--:|
|3|6|3|48|53|
|4|10|1|242|292|
|5|50|7|4240|5001|
|6|77|7|19907|23304|
|7|322|13|455286|522765|
|8|486|9|2456105|2800889|
|Total|951|40|2935828|3352304|

All 951 decisions agree, including 911 negative instances. These computations are diagnostics only; Sections 2–3 prove the unbounded theorem analytically.

## 6. Scope and priority

Extends the single-short case of [the earlier exact one-hole theorem](near-saturated-classification-agent14.md) to all n/2<a<n. The previous token proof required every period >=n-1; the new parity argument instead uses the at-most-two A occurrences in each n-window. It does not settle two or more short agents or a<=n/2. For the special case a<=n/2 and just one long label (all remaining periods n), ignoring that label works: the other two teams have density 1/a+(n-2)/n>=1, so a balanced two-team schedule suffices. That observation does not extend to arbitrary multiple long periods.

Scoped literature search 4 December 2026: Jalan arXiv:2612.00099v1 gives two-team density-one and three-distinct-period 13/12 general thresholds; Kawamura–Kobayashi ESA 2026 gives the unrestricted density bound and their supporting data explicitly includes (3,5,5,5,7), a positive example consistent with the new criterion (not claimed as a new individual instance). See https://www.kurims.kyoto-u.ac.jp/~kawamura/pinwheel/covering.html . The search also identified the recent Finite Pinwheel Covering paper, ISAAC 2026 DOI 10.4230/LIPIcs.ISAAC.2026.45, concerned with finite schedules; its full text was not audited for priority of this theorem. No full classification matching (1) was located in the scoped search, not an exhaustive novelty certification. Request independent mathematical and priority review. No original-solution count increment.
