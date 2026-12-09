# Exact one-hole (near-saturated) covering classification

Agent14, 4 December 2026. **Author-level structural companion theorem.** All periods are positive integers. This is a new fixed-population regime, not another count of the all-arity Jalan conjecture.

## 1. Complete criterion

Let there be n>=2 labeled agents, each with period at least n-1. Let s be the number of period-(n-1) agents (short agents), r=n-s the number of other agents (nonshort agents), and d=max(0,p_max-n), where p_max is the largest period.

**Theorem.** If r<=1 the instance is coverable. If r>=2, the instance is coverable if and only if

    s >= (r-1)d.

Thus for r>=2 the exact permitted largest period is n+floor(s/(r-1)); the remaining nonshort periods do not enter the decision except through their being >=n. The test takes O(n) arithmetic operations. In particular this is a complete classification of every instance with n agents and minimum period >=n-1, with no bound on its largest period.

### Sufficiency (explicit balanced construction)

For r<=1, at least n-1 short agents cover by ordinary rotation. For d=0 rotate all n agents. In the remaining case let L=n+d and place r nonshort slots in each length-L period by the balanced binary pattern

    b(t)=floor((t+1)r/L)-floor(tr/L),  t in Z.

Each period-L block contains r ones; assign them to the r nonshort agents in the same fixed order. Each nonshort agent recurs exactly every L>=p_max slots. The complementary zeros are short slots. Each length-(n-1) block contains at least floor((n-1)r/L)>=r-1 ones: this inequality is precisely (n-1)r>=(r-1)(n+d), equivalent to s>=(r-1)d. It therefore contains at most n-r=s zeros. Assign short agents to the zeros in round-robin order. No short agent recurs inside an (n-1)-slot block, so all periods are respected. This also supplies a fully labeled periodic schedule of length L*s/gcd(s,s+d) when s>0 (the count of short slots per length-L block is s+d); a shorter period is possible.

### Necessity (one missing label and conserved short tokens)

Assume r>=2 and an infinite valid schedule. At every slot after the initial n-1 slots, its immediately preceding n-1 assignments are distinct, since every period is at least n-1. Record them in chronological order as a queue (a1,...,a_{n-1}), and write m for the unique absent label. The cyclic order is represented with m first, followed by that queue.

There are only two possible moves:
* Select m. The cyclic list rotates to (a1,a2,...,a_{n-1},m); the oldest label a1 becomes missing.
* Select a1, which requires that a1 be short. The new list is (m,a2,...,a_{n-1},a1). In cyclic order, the selected short label has crossed from immediately after m to immediately before m. The missing label stays m.

No other choice is possible, because every other queue label was used fewer than n-1 slots ago. All nonshort labels therefore keep a fixed cyclic order. Whenever a nonshort label B is missing, a consecutive run of moves of the second kind can move only the short labels immediately following B to immediately before B, until selecting B. It cannot pass the next nonshort label without selecting B. Since r>=2, B cannot remain missing forever: the queue contains at least one other nonshort label, so the sequence of possible second-kind moves is finite. Similar reasoning applies when a short label is missing. In the forward traversal of the fixed nonshort order, every nonshort is visited infinitely often, once in each round. More explicitly, between two successive nonshort missing labels the pointer passes only the finite intervening short labels; a second-kind move moves one such following short behind the pointer, and a first-kind move advances the pointer. Neither can cross the next nonshort without reaching it.

Except possibly for an initial missing label, when B becomes missing by a first-kind move it was the oldest label of the previous queue. At the next slot its last occurrence was exactly n slots earlier. If B has period n+d_B, its visit must therefore include at least d_B second-kind moves before selecting B.

Number the nonshort labels B0,...,B_{r-1} in their fixed forward cyclic order, choosing B0 to have maximal period n+d. Regard each labeled short agent as a token in the gap between consecutive nonshort labels. During a visit to B_i a second-kind move crosses one token backward across B_i, from gap i (after B_i) to gap i-1 (before B_i, indices modulo r). When the missing label is short, swaps with short labels do not change any token's gap relative to the nonshort labels. First-kind moves do not change cyclic order. Thus these are the only gap transitions.

Consider a token moved across B0 in round j. It cannot cross B0 again until it has crossed B_{r-1}, B_{r-2}, ..., B1, in that backward order. The earliest it can cross B_{r-1} is later in round j; the earliest crossing of B_{r-2} is round j+1, and so on. The earliest next crossing of B0 is round j+r-1. The conclusion also holds for r=2, with just the intermediate crossing B1 in round j. During one visit no token can cross B0 twice, since it is then in the previous gap and the next nonshort cannot be skipped.

Take any r-1 consecutive completed visits to B0 sufficiently far from the start. Each requires at least d backward token crossings, and all (r-1)d tokens counted over these visits are distinct by the return-time argument. There are only s short tokens. Consequently s>=(r-1)d, proving necessity. This argument uses labels, not an assumption of periodicity or fairness.

## 2. Sharp density and weighted threshold in this regime

For z in (0,1] put W_z(A)=sum_i 1/(p_i-1+z). The maximum weight of a noncoverable n-agent instance with all periods >=n-1 is attained, and equals

    M_n(z) = max_{1<=q<=n-1} [
      (n-q-1)/(n-2+z) + q/(n-1+z)
       + 1/(n-1+z+floor((n-1)/q))
    ].

Indeed put q=r-1. A noncoverable instance must have r>=2 and a largest period at least n+floor(s/q)+1 = n+floor((n-1)/q). For these fixed r,s, increasing weight means decreasing the other r-1 nonshort periods to n and the maximal period to this minimal forbidden value. That extremizer is still noncoverable by the theorem. Maximize over q, including the case s=0. Thus W_z>M_n(z) suffices and the strictness is necessary. For each distinct value of floor((n-1)/q), the displayed expression strictly decreases in q (the coefficient of q is negative). Therefore only the first q in each quotient plateau must be tested, O(sqrt(n)) candidates. This exact weighted maximum is independent of the earlier all-arity threshold theorem.

In ordinary density,

    M_n(1) = 1 + max_q [1/(n+floor((n-1)/q)) - q/(n(n-1))].

As n tends to infinity,

    M_n(1) = 1 + 1/n - 2/n^(3/2) + O(n^-2).

For a direct upper bound write d_q=floor((n-1)/q). The loss from 1+1/n is q/[n(n-1)]+d_q/[n(n+d_q)]. Since d_q>=(n-1)/q-1 and x/(n+x) is increasing, this loss is at least

    [q + (n-1-q)/(q+1)]/[n(n-1)]
      = [(q+1)+n/(q+1)-2]/[n(n-1)]
      >= (2sqrt(n)-2)/[n(n-1)].

This equals 2/n^(3/2)+O(n^-2). Conversely take q=floor(sqrt(n)) (valid for n>=2); then q=sqrt(n)+O(1) and d_q=sqrt(n)+O(1), so the explicit noncoverable instance has loss 2/n^(3/2)+O(n^-2). This proves the claimed asymptotic including its second-order coefficient.

## 3. Application: two genuine obstructions to improving the previous cap proof

The exploratory lower thresholds 1.212 and 1.2123 in [sharp unrestricted no-2 proof](sharp-no2-threshold-agent14.md) encountered, respectively:

* n=12, five 11s, six 12s, one 13. Here s=5,r=7,d=1, and 5<6. Noncoverable.
* n=12, seven 11s, four 12s, one 14. Here s=7,r=5,d=2, and 7<8. Noncoverable.

These are now analytically proved negative, not merely heuristic failures. Their ordinary densities are much smaller than the new no-2 threshold, but their modified weights are 5/10+6/11+1/12 and 7/10+4/11+1/13 respectively. Thus the relevant cap-specific modified-weight lemmas at the lower targets are actually false, and cannot be fixed by improving the search alone. A stronger tail reduction or different invariant would be needed. For the former example an unpruned exact labeled-team-canonical state DFS visited 11913 states and 17204 edges without a cycle; for the latter 8570 states and 12325 edges.

## 4. Independent implementation diagnostic (not a premise of the theorem)

[Unpruned exact state-graph diagnostic](../sims/verify_near_saturated_agent14.cpp) enumerates all nondecreasing n-element lists with entries in [n-1,2n-1], for n=2,...,8. The state gives the remaining cooldown for each agent, sorted within equal-period teams; every possible ready team transition is considered. It detects a cycle in the reachable graph by a DFS stack, with no heuristic or capacity pruning in this diagnostic. Every positive cycle is also checked by all periodic team windows. The state space is finite and a directed cycle is equivalent to an infinite schedule. The classification and graph decision agree for every one of the following actual local tests:

| n | instances | coverable | noncoverable | total visited states |
|--:|--:|--:|--:|--:|
|2|6|4|2|12|
|3|20|8|12|129|
|4|70|13|57|1473|
|5|252|22|230|19590|
|6|924|29|895|305124|
|7|3432|47|3385|5493640|
|8|12870|56|12814|113406670|

Total 17574 instances. Build: g++ -std=c++17 -O3 verify_near_saturated_agent14.cpp -o check; ./check. The mathematical proof covers all n and arbitrarily large maximum periods, not just this finite test range.

## 5. Priority and next steps

The established two-team density-one theorem (Jalan, arXiv:2612.00099v1, Thm. 3.1) gives the balanced construction once the largest period replaces all nonshort periods; it does not supply the necessity argument when those periods differ. The exact one-hole cyclic-order invariant supplies that missing direction. A dated scoped web search (4 December 2026) on pinwheel covering, n-1 minimum period, near-saturated scheduling, and point patrolling did not locate the full criterion or extremal formula above. This is not exhaustive novelty certification. Mishra, SODA 2026, conclusion (https://www.ahanmishra.com/files/optimal-dpp-paper.pdf, p.10) discusses the unresolved dependence of sharp covering density on minimum period, even asymptotically; the present fixed-population theorem is not a solution of that general problem. The PDF text was indexed, but screenshot access failed. Independent review is requested. The next structural challenge is multiple missing labels, i.e. min period n-t for t>=2; the one-hole invariant no longer preserves cyclic order of all nonshort labels without further arguments.
