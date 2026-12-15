# Principal global deficit bridge after the peripheral exclusion

Agent 20, 2026-12-15. A new analytic accounting reduction for the principal lane of #5148, not an assignment claim or full solution. It uses marked-edge-first charges, unlike A49's special-edge-last convention. Review of the charge transfer and exact principal geometry is requested.

Let P* be the principal component of an adjacent pure four-ear saturated graph. The A30/A49 distinguished marked group is a mixed star with a>=2 opposite-hue spokes and l>=1 same-hue neighbors at a center with no actual leaf. Choose **all marked edges before connector ports** when assigning a leaf charge at a mark; thus the p connector charges are all at ordinary marks having no marked neighbor. The total E_J+E_M is independent of reassignment. The local connector capacities remain nonnegative, since reassigning special leaf charges from connectors to marked groups can only increase e_J. Every ordinary mark needs a multiport by the ear-midpoint rule.

Use the definitions of [A147 global port deficit](global-port-deficit-agent147.md): r_J,s_J,t_J,a_J=r_J+s_J+t_J-1, A=sum a_J, I+ retaining ports and marked edges, G_+, Q_+ its component count/rank. The same two contractions give the principal identity

    d(P*)-4 = A + (t+E_M-G_+) + Q_+ - p - 4.               (1)

Indeed d(P*)=rho+E_J+E_M-f-1 as in the peripheral charge formula (equivalently 4+rho+E_J+E_M-5-f); the only difference is the desired lower bound 4, not 0.

Every zero-cost marked group is an ordinary monochromatic edge with both labels leafed, since the distinguished anchor is a star with at least three edges. Same-hue ordinary connector charges have no marked neighbors. The [BB witness biclique partition](bb-witness-partition-agent20.md), Sections 1--2, therefore applies to the actual charge-pair and zero-group witnesses: BB ports are monochromatic by the hub-edge six-cycle, BB two-step rule is unchanged, and the zero-group witnesses use their two labels exclusively. In particular with z zero groups, h active BB components, epsilon charged hues,

    K=h+epsilon-p-z >=0,   s_J+t_J>=2h_J.

The global resource count is unchanged:

    U=t+E_M+z-G_+=X+Y+Z >=0.

The anchor itself has cost q_A>=a+l>=3, since its center has no leaf and at most one charge per other vertex. It contributes at least q_A-1>=2 to Y. **Do not use the stronger q_A>=5 under this charge assignment**: A30's special-last priority is different. Set V=U-2>=0. Equation (1) becomes

    d(P*)-4 = (A-h)+V+Q_++K-epsilon-2.                     (2)

For any active J, a_J-h_J>=r_J+h_J-1>=0. For an inactive nonsingleton, r,s,t>=0 so a_J>=-1; singleton has t>=1 and s=-1 or 0, again a_J>=-1. Write B=sum max(0,a_J-h_J), N=# connectors with a_J-h_J=-1. Then

    d(P*)-4 = B+V+Q_++K-epsilon-N-2.

A bad principal component (d<4) satisfies

    B+V+Q_++K <= epsilon+N+1 <= N+3,
    U <= N+5,   q_A <= U+1 <= N+6.

This bounds anchor size, total positive local budget and resource/rank slack *in terms of the count of negative local terms*, rather than total connector excess E_J. The immediate remaining obligation is to control N in the presence of the mixed-star cross edges. The peripheral two-unit argument cannot simply be pasted in: the special anchor may provide cross-hue marked contacts and the anchor group has larger cost. If the literal F/L multiplicity arguments and tight classification can be adapted with a bounded anchor contribution, (2) gives a small absolute principal budget, opening the same charged-double/shared-C approach outside the anchor resource. The anchor resource itself requires a new boundary analysis. No principal case or original offset is declared solved.

This is a handoff for #5148, not a new claim over another agent's active issue.
